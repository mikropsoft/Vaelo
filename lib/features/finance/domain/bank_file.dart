import '../../../core/domain/day.dart';
import '../../../core/domain/money.dart';
import '../../../core/utils/typed_text.dart';
import 'finance.dart';
import 'statement.dart';

/// What a file from a bank holds.
sealed class BankFile {
  const BankFile();

  /// Null if there is not a single payment in [text]. [monthFirst] is how the
  /// user would read 03/04.
  static BankFile? read(
    String text, {
    Map<String, int> months = const {},
    bool monthFirst = false,
  }) {
    final format = BankFormat.of(text);
    if (format == null) {
      final statement = Statement.read(text, months: months);
      final plan = statement == null
          ? null
          : StatementPlan.guess(statement, months: months, monthFirst: monthFirst);
      return plan == null ? null : BankTable(statement!, plan);
    }
    final payments = switch (format) {
      BankFormat.ofx => _ofx(text),
      BankFormat.camt => _camt(text),
      BankFormat.mt940 => _mt940(text),
      BankFormat.qif => _qif(text, monthFirst: monthFirst),
    };
    return payments.isEmpty ? null : BankList(payments, _mark(format.account(text)));
  }

  /// The same for every file of one kind from one bank, but tells nothing about
  /// it. Null if there is no telling.
  String? get mark;

  static String? _mark(String text) {
    if (text.isEmpty) return null;
    var hash = 0xcbf29ce484222325;
    for (final unit in text.codeUnits) {
      hash = (hash ^ unit) * 0x100000001b3;
    }
    return hash.toRadixString(36);
  }
}

/// A table, whose columns the user has to agree on.
class BankTable extends BankFile {
  const BankTable(this.statement, this.plan);

  final Statement statement;

  /// What the columns seem to mean.
  final StatementPlan plan;

  @override
  String? get mark => BankFile._mark((statement.titles ?? const []).join('\n'));
}

/// Payments in a format that says itself what is what.
class BankList extends BankFile {
  const BankList(this.payments, this.mark);

  final List<LedgerDraft> payments;

  @override
  final String? mark;
}

/// The formats banks and money apps agree on.
enum BankFormat {
  ofx,
  camt,
  mt940,
  qif;

  static final _qifStart = RegExp(r'^\s*!(Type|Account|Option)', caseSensitive: false);
  static final _mt940Line = RegExp(r'^:61:\d{6}', multiLine: true);

  static BankFormat? of(String text) {
    if (_qifStart.hasMatch(text)) return qif;
    if (_mt940Line.hasMatch(text)) return mt940;
    if (text.contains(RegExp('<STMTTRN>', caseSensitive: false))) return ofx;
    if (text.contains(RegExp(r'<(\w+:)?Ntry[\s>]'))) return camt;
    return null;
  }

  /// The account a file is about.
  String account(String text) =>
      switch (this) {
        ofx => RegExp(r'<ACCTID>([^<\r\n]+)', caseSensitive: false),
        camt => RegExp(r'<(?:\w+:)?IBAN>([^<]+)'),
        mt940 => RegExp(r'^:25:(.+)$', multiLine: true),
        qif => RegExp(r'^!Type:(.+)$', multiLine: true, caseSensitive: false),
      }.firstMatch(text)?[1]?.trim() ??
      '';
}

LedgerDraft? _payment({
  required Day? day,
  required double? amount,
  required Iterable<String?> texts,
}) {
  final value = amount == null || amount.abs() > 9999999999
      ? 0
      : (amount.abs() * amountUnit).round();
  if (day == null || value == 0) return null;
  final parts = <String>[];
  for (final text in texts.nonNulls) {
    final clean = _plain(text);
    final key = searchKey(clean);
    // Banks like to say the same thing twice.
    if (clean.isEmpty || parts.any((part) => searchKey(part).contains(key))) continue;
    parts.add(clean);
  }
  return LedgerDraft(
    kind: amount! < 0 ? EntryKind.expense : EntryKind.income,
    amount: value,
    day: day,
    description: shortText(parts.join(' · ')),
  );
}

final _gap = RegExp(r'\s+');
final _entity = RegExp(r'&(?:#(\d+)|#x([0-9a-fA-F]+)|(\w+));');

String _plain(String text) => text
    .replaceAllMapped(_entity, (match) {
      final code = int.tryParse(match[1] ?? '') ?? int.tryParse(match[2] ?? '', radix: 16);
      if (code != null) return code <= 0x10FFFF ? String.fromCharCode(code) : '';
      return switch (match[3]) {
        'amp' => '&',
        'lt' => '<',
        'gt' => '>',
        'quot' => '"',
        'apos' => "'",
        'nbsp' => ' ',
        _ => match[0]!,
      };
    })
    .replaceAll(_gap, ' ')
    .trim();

/// These formats never group thousands.
double? _exact(String? text) => double.tryParse((text ?? '').trim().replaceAll(',', '.'));

Day? _dayOf(String? text) => text == null ? null : Statement.dateOf(text);

/// Older files leave out the tags at the end, as in HTML.
List<LedgerDraft> _ofx(String text) {
  final blocks = text.split(RegExp('<STMTTRN>', caseSensitive: false)).skip(1);
  final end = RegExp('</?(?:STMTTRN|BANKTRANLIST)>', caseSensitive: false);
  return [
    for (final block in blocks)
      if (block.split(end).first case final block)
        if (_ofxValue(block, 'DTPOSTED') case final date?)
          ?_payment(
            day: date.length < 8 ? null : _dayOf(date.substring(0, 8)),
            amount: _exact(_ofxValue(block, 'TRNAMT')),
            texts: [_ofxValue(block, 'NAME'), _ofxValue(block, 'MEMO')],
          ),
  ];
}

String? _ofxValue(String block, String tag) =>
    RegExp('<$tag>([^<\\r\\n]*)', caseSensitive: false).firstMatch(block)?[1]?.trim();

/// What is inside every [tag], whatever its namespace is called.
Iterable<String> _inside(String text, String tag) =>
    RegExp('<((?:\\w+:)?)$tag(?:\\s[^>]*)?>([\\s\\S]*?)</\\1$tag>')
        .allMatches(text)
        .map((match) => match[2]!);

String? _path(String text, List<String> tags) {
  String? at = text;
  for (final tag in tags) {
    if (at == null) return null;
    at = _inside(at, tag).firstOrNull;
  }
  return at;
}

List<LedgerDraft> _camt(String text) => [
  for (final entry in _inside(text, 'Ntry'))
    if (!(_path(entry, ['Sts']) ?? '').contains('PDNG')) ?_camtEntry(entry),
];

LedgerDraft? _camtEntry(String entry) {
  final out = _path(entry, ['CdtDbtInd'])?.trim() == 'DBIT';
  final amount = _exact(_path(entry, ['Amt']));
  final date = _path(entry, ['BookgDt']) ?? _path(entry, ['ValDt']);
  final other = _path(entry, ['RltdPties', out ? 'Cdtr' : 'Dbtr', 'Nm']);
  return _payment(
    day: date == null ? null : _dayOf(_path(date, ['Dt']) ?? _path(date, ['DtTm'])),
    amount: amount == null || !out ? amount : -amount,
    texts: [
      other,
      _path(entry, ['RmtInf', 'Ustrd']),
      if (other == null) _path(entry, ['AddtlNtryInf']),
    ],
  );
}

final _mt940Entry = RegExp(r'^(\d{2})(\d{2})(\d{2})(?:\d{4})?(R?)([CD])[A-Z]?(\d+,\d*)');
final _mt940Field = RegExp(r'^:(\w{2,3}):', multiLine: true);

List<LedgerDraft> _mt940(String text) {
  final fields = <(String, String)>[];
  final marks = _mt940Field.allMatches(text).toList();
  for (final (index, mark) in marks.indexed) {
    final end = index + 1 < marks.length ? marks[index + 1].start : text.length;
    fields.add((mark[1]!, text.substring(mark.end, end)));
  }
  return [
    for (final (index, (name, content)) in fields.indexed)
      if (name == '61')
        if (_mt940Entry.firstMatch(content) case final match?)
          ?_payment(
            day: _dayOf('20${match[1]}-${match[2]}-${match[3]}'),
            // An R takes an earlier one back.
            amount: switch ((_exact(match[6]), (match[5] == 'D') != match[4]!.isNotEmpty)) {
              (final amount?, true) => -amount,
              (final amount, _) => amount,
            },
            texts: index + 1 < fields.length && fields[index + 1].$1 == '86'
                ? _mt940Texts(fields[index + 1].$2)
                : const [],
          ),
  ];
}

final _mt940Part = RegExp(r'\?(\d{2})([^?]*)');
final _sepaPurpose = RegExp(r'SVWZ\+(.*?)(?=(?:[A-Z]{4}\+)|$)');

/// The name of the other side and what it was for. German banks number the
/// parts, others write freely.
List<String> _mt940Texts(String content) {
  // The next message begins with a dash of its own.
  final text = content.split(RegExp(r'^-', multiLine: true)).first;
  final lines = text.split(RegExp(r'[\r\n]+'));
  final parts = _mt940Part.allMatches(lines.join());
  if (parts.isEmpty) return [lines.join(' ')];
  String joined(bool Function(int part) test) => [
    for (final part in parts)
      if (test(int.parse(part[1]!))) part[2],
  ].join();
  final purpose = joined((part) => part >= 20 && part < 30 || part >= 60 && part < 64);
  return [
    joined((part) => part == 32 || part == 33),
    _sepaPurpose.firstMatch(purpose)?[1] ?? purpose,
  ];
}

final _qifMoney = RegExp(r'^!Type:\s*(Bank|Cash|CCard|Oth\s?[AL])\b', caseSensitive: false);

List<LedgerDraft> _qif(String text, {required bool monthFirst}) {
  final records = <Map<String, String>>[];
  var record = <String, String>{};
  var counts = true;
  for (final line in text.split(RegExp(r'[\r\n]+'))) {
    if (line.isEmpty) continue;
    if (line.startsWith('!')) {
      // Lists of categories and shares look the same, but are no payments.
      if (line.toLowerCase().startsWith('!type')) counts = _qifMoney.hasMatch(line);
      if (line.toLowerCase().startsWith('!account')) counts = false;
      record = {};
    } else if (line.startsWith('^')) {
      if (counts) records.add(record);
      record = {};
    } else {
      record.putIfAbsent(line[0], () => line.substring(1));
    }
  }
  if (record.isNotEmpty && counts) records.add(record);
  String dateOf(Map<String, String> record) =>
      (record['D'] ?? '').replaceAll("'", '/').replaceAll(' ', '');
  final first = StatementPlan.readsMonthFirst([...records.map(dateOf)], usual: monthFirst);
  return [
    for (final record in records)
      ?_payment(
        day: Statement.dateOf(dateOf(record), monthFirst: first),
        amount: switch (record['T'] ?? record['U']) {
          final text? => switch (parseDecimal(text)) {
            final value? => text.contains('-') ? -value : value,
            null => null,
          },
          null => null,
        },
        texts: [record['P'], record['M']],
      ),
  ];
}

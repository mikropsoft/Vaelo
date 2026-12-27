import '../../../core/domain/day.dart';
import '../../../core/l10n/formats.dart';
import '../../categories/domain/category.dart';
import '../../finance/domain/finance.dart';
import '../../statistics/domain/data_snapshot.dart';

enum CsvKind { tasks, habits, money, focus }

/// Builds spreadsheet files. Texts are passed in, so the columns follow the
/// chosen language while dates stay machine readable. Amounts and the mark
/// between columns are what spreadsheet apps of that language expect.
class CsvExport {
  const CsvExport({
    required this.data,
    required this.formats,
    required this.categoryName,
    required this.categories,
  });

  final DataSnapshot data;
  final Formats formats;
  final String Function(Category category) categoryName;
  final Map<int, Category> categories;

  String build(CsvKind kind) {
    final rows = switch (kind) {
      CsvKind.tasks => _tasks(),
      CsvKind.habits => _habits(),
      CsvKind.money => _money(),
      CsvKind.focus => _focus(),
    };
    // The byte order mark lets spreadsheet apps recognise UTF-8.
    return '\uFEFF${rows.map((row) => row.map(_cell).join(formats.columnMark)).join('\r\n')}\r\n';
  }

  String _cell(Object? value) {
    var text = '${value ?? ''}';
    // Texts that look like formulas must not run when the file is opened.
    if (value is String && text.isNotEmpty && '=+-@\t\r'.contains(text[0])) text = "'$text";
    return text.contains(RegExp('["${formats.columnMark}\r\n]'))
        ? '"${text.replaceAll('"', '""')}"'
        : text;
  }

  String _category(int? id) => categories[id] == null ? '' : categoryName(categories[id]!);

  static String _moment(DateTime at) {
    final local = at.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${Day.of(local).iso} ${two(local.hour)}:${two(local.minute)}';
  }

  Iterable<List<Object?>> _tasks() sync* {
    final l = formats.l10n;
    yield [
      l.csvTitle, l.csvDescription, l.csvDue, l.csvPriority, //
      l.csvCategory, l.csvTags, l.csvDone, l.csvDate,
    ];
    for (final item in data.tasks) {
      final task = item.task;
      yield [
        task.title,
        task.description,
        task.dueDay?.iso,
        task.priority.index,
        _category(task.categoryId),
        item.tags.map((t) => t.name).join('; '),
        task.isDone ? l.csvYes : l.csvNo,
        task.completedDay?.iso,
      ];
    }
  }

  Iterable<List<Object?>> _habits() sync* {
    final l = formats.l10n;
    yield [l.csvDate, l.csvHabit, l.csvCount, l.csvTarget, l.habitsFieldUnit];
    final rows = [
      for (final habit in data.habitProgress)
        for (final MapEntry(key: day, value: count) in habit.counts.entries)
          (day, habit.habit, count, habit.targetOn(day)),
    ]..sort((a, b) => a.$1.compareTo(b.$1));
    for (final (day, habit, count, target) in rows) {
      yield [day.iso, habit.name, count, target, habit.unit];
    }
  }

  Iterable<List<Object?>> _money() sync* {
    final l = formats.l10n;
    final accounts = {for (final account in data.accounts) account.id: account.name};
    yield [
      l.csvDate, l.csvType, l.csvAmount, l.csvCurrency, l.csvCategory, l.csvDescription, //
      if (accounts.isNotEmpty) l.accountsField,
    ];
    for (final entry in data.entries) {
      yield [
        entry.day.iso,
        entry.kind == EntryKind.income ? l.financeIncome : l.financeExpense,
        formats.amountCell(entry.amount),
        formats.currency,
        _category(entry.categoryId),
        entry.description,
        if (accounts.isNotEmpty) accounts[entry.accountId],
      ];
    }
  }

  Iterable<List<Object?>> _focus() sync* {
    final l = formats.l10n;
    yield [l.csvStart, l.csvEnd, l.csvMinutes, l.csvTask];
    final titles = {for (final item in data.tasks) item.id: item.task.title};
    final habits = {for (final habit in data.habits) habit.id: habit.name};
    for (final session in data.sessions) {
      yield [
        _moment(session.startedAt),
        _moment(session.endedAt),
        session.elapsedSeconds ~/ 60,
        titles[session.taskId] ?? habits[session.habitId],
      ];
    }
  }
}

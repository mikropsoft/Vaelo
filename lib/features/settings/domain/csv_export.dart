import '../../../core/domain/data_snapshot.dart';
import '../../../core/domain/day.dart';
import '../../../core/domain/recurrence.dart';
import '../../../core/l10n/formats.dart';
import '../../categories/domain/category.dart';
import '../../finance/domain/finance.dart';
import '../../goals/domain/goal.dart';
import '../../journal/domain/journal.dart';

enum CsvKind { tasks, habits, money, subscriptions, transfers, goals, journal, focus }

/// The words the interface has for things that are only a number in the data.
class CsvWords {
  const CsvWords({
    required this.category,
    required this.repeat,
    required this.cycle,
    required this.mood,
    required this.question,
  });

  final String Function(Category category) category;
  final String Function(Recurrence rule) repeat;
  final String Function(BillingCycle cycle, int interval) cycle;
  final String Function(Mood mood) mood;
  final String Function(JournalPrompt prompt) question;
}

/// Builds spreadsheet files. Texts are passed in, so the columns follow the
/// chosen language while dates stay machine readable. Amounts and the mark
/// between columns are what spreadsheet apps of that language expect.
class CsvExport {
  CsvExport({
    required this.data,
    required this.formats,
    required this.words,
    required this.categories,
  });

  final DataSnapshot data;
  final Formats formats;
  final CsvWords words;
  final Map<int, Category> categories;

  String build(CsvKind kind) {
    final rows = switch (kind) {
      CsvKind.tasks => _tasks(),
      CsvKind.habits => _habits(),
      CsvKind.money => _money(),
      CsvKind.subscriptions => _subscriptions(),
      CsvKind.transfers => _transfers(),
      CsvKind.goals => _goals(),
      CsvKind.journal => _journal(),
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

  String _category(int? id) => switch (categories[id]) {
    null => '',
    final category => words.category(category),
  };

  String _yes(bool value) => value ? formats.l10n.csvYes : formats.l10n.csvNo;

  static String _two(int n) => n.toString().padLeft(2, '0');

  static String _moment(DateTime at) {
    final local = at.toLocal();
    return '${Day.of(local).iso} ${_two(local.hour)}:${_two(local.minute)}';
  }

  late final _accounts = {for (final account in data.accounts) account.id: account.name};

  Iterable<List<Object?>> _tasks() sync* {
    final l = formats.l10n;
    yield [
      l.csvTitle, l.csvDescription, l.tasksFieldSteps, l.csvDue, l.tasksFieldTime, //
      l.tasksFieldRepeat, l.csvPriority, l.csvCategory, l.csvTags, //
      l.tasksFieldPlanned, l.tasksFieldGoal, l.csvDone, l.csvDate,
    ];
    final goals = {for (final item in data.goals) item.id: item.goal.title};
    for (final item in data.tasks) {
      final task = item.task;
      yield [
        task.title,
        task.description,
        // One line each, as they are read in the app.
        [for (final step in item.subtasks) '${step.done ? '☑' : '☐'} ${step.title}'].join('\n'),
        task.dueDay?.iso,
        if (task.dueMinutes case final at?) '${_two(at ~/ 60)}:${_two(at % 60)}' else null,
        if (task.recurrence case final rule?) words.repeat(rule) else null,
        task.priority.index,
        _category(task.categoryId),
        item.tags.map((t) => t.name).join('; '),
        task.plannedMinutes,
        goals[task.goalId],
        _yes(task.isDone),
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

  String _kind(EntryKind kind) =>
      kind == EntryKind.income ? formats.l10n.financeIncome : formats.l10n.financeExpense;

  /// An entry with several categories has a row for each, so that sums by
  /// category are right.
  Iterable<List<Object?>> _money() sync* {
    final l = formats.l10n;
    yield [
      l.csvDate, l.csvType, l.csvAmount, l.csvCurrency, l.csvCategory, l.csvDescription, //
      if (_accounts.isNotEmpty) l.accountsField,
    ];
    for (final entry in data.entries) {
      for (final share in entry.shares) {
        yield [
          entry.day.iso,
          _kind(entry.kind),
          formats.amountCell(share.amount),
          formats.currency,
          _category(share.categoryId),
          entry.description,
          if (_accounts.isNotEmpty) _accounts[entry.accountId],
        ];
      }
    }
  }

  Iterable<List<Object?>> _subscriptions() sync* {
    final l = formats.l10n;
    yield [
      l.subsFieldName, l.csvType, l.csvAmount, l.csvCurrency, l.subsFieldCycle, //
      l.csvCategory, l.csvStart, l.csvDue, l.csvEnd, l.subsPaused, l.subsFieldNote, //
      if (_accounts.isNotEmpty) l.accountsField,
    ];
    for (final sub in data.subscriptions) {
      yield [
        sub.name,
        _kind(sub.kind),
        formats.amountCell(sub.amount),
        formats.currency,
        words.cycle(sub.cycle, sub.interval),
        _category(sub.categoryId),
        sub.startDay.iso,
        sub.nextDue.iso,
        sub.untilDay?.iso,
        _yes(sub.paused),
        sub.note,
        if (_accounts.isNotEmpty) _accounts[sub.accountId],
      ];
    }
  }

  Iterable<List<Object?>> _transfers() sync* {
    final l = formats.l10n;
    yield [
      l.csvDate, l.transferFrom, l.transferTo, l.csvAmount, l.csvCurrency, l.csvDescription, //
    ];
    for (final transfer in data.transfers) {
      yield [
        transfer.day.iso,
        _accounts[transfer.fromId],
        _accounts[transfer.toId],
        formats.amountCell(transfer.amount),
        formats.currency,
        transfer.description,
      ];
    }
  }

  Iterable<List<Object?>> _goals() sync* {
    final l = formats.l10n;
    yield [
      l.csvTitle, l.csvDescription, l.goalsFieldHorizon, l.csvCategory, l.csvStart, //
      l.goalsFieldEnd, l.csvProgress, l.goalsFieldStartValue, l.csvCount, l.csvTarget, //
      l.goalsFieldUnit, l.goalsFieldMilestones, l.csvDone, l.csvDate,
    ];
    for (final item in data.goals) {
      final goal = item.goal;
      final counts = goal.tracking == GoalTracking.value;
      yield [
        goal.title,
        goal.description,
        goal.horizon == GoalHorizon.short ? l.goalsShortTerm : l.goalsLongTerm,
        _category(goal.categoryId),
        goal.startDay.iso,
        goal.endDay?.iso,
        (item.progress * 100).round(),
        if (counts) formats.numberInput(item.startValue) else null,
        if (counts) formats.numberInput(item.currentValue) else null,
        if (goal.targetValue case final target?) formats.numberInput(target) else null,
        goal.unit,
        [for (final step in item.milestones) '${step.isDone ? '☑' : '☐'} ${step.title}']
            .join('\n'),
        _yes(goal.isCompleted),
        goal.completedDay?.iso,
      ];
    }
  }

  /// One column for each question that was ever answered.
  Iterable<List<Object?>> _journal() sync* {
    final l = formats.l10n;
    final prompts = {
      for (final item in data.journal)
        for (final answer in item.answers) answer.prompt,
    }.toList()..sort((a, b) => a.index.compareTo(b.index));
    final own = {
      for (final item in data.journal)
        for (final answer in item.own) answer.question.id: answer.question.question,
    };
    yield [
      l.csvDate, l.statsMood, l.csvRating, l.journalHighlight, //
      ...own.values,
      ...prompts.map(words.question),
      l.csvText,
    ];
    final days = [...data.journal]..sort((a, b) => a.entry.day.compareTo(b.entry.day));
    for (final item in days) {
      final entry = item.entry;
      final answers = {for (final answer in item.answers) answer.prompt: answer.answer};
      final ownAnswers = {for (final own in item.own) own.question.id: own.answer};
      yield [
        entry.day.iso,
        if (entry.mood case final mood?) words.mood(mood) else null,
        entry.rating,
        entry.highlight,
        for (final id in own.keys) ownAnswers[id],
        for (final prompt in prompts) answers[prompt],
        entry.reflection,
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

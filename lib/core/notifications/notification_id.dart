import '../domain/day.dart';
import '../domain/reminders.dart';

/// Every number a notification of Vaelo can have. They stand together here, as
/// two that share one would take each other off the screen.
abstract final class NotificationId {
  static const _task = 100000000;
  static const _event = 200000000;
  static const _moreEvent = 250000000;
  static const _subscription = 300000000;
  static const _habit = 400000000;
  static const _moreHabit = 450000000;
  static const _journal = 500000000;
  static const _review = 500000100;
  static const backup = 500000200;
  static const _summary = 500000300;
  static const _goal = 600000000;
  static const _milestone = 700000000;
  static const _moreTask = 800000000;
  static const _planned = 900000000;
  static const focusEnd = 900000001;

  /// The timer that is running.
  static const focusLive = 900000002;

  /// Breaks have a number of their own, so that starting one does not take the
  /// notice about the finished round off the screen.
  static const breakEnd = 900000003;
  static const _budget = 910000000;
  static const _snoozed = 1000000000;

  /// The first reminder of a thing keeps the number it has always had, and
  /// [index] counts the ones after it.
  static int task(int id, int index) => _several(_task, _moreTask, id, index);
  static int event(int id, Day day, int index) =>
      _several(_event, _moreEvent, id, index, day: day);
  static int habit(int id, Day day, int index) =>
      _several(_habit, _moreHabit, id, index, day: day);
  static int subscription(int id) => _subscription + id;
  static int journal(Day day) => _journal + _slot(day);
  static int review(Day day) => _review + _slot(day);
  static int summary(Day day) => _summary + _slot(day);
  static int goal(int id, int notice) => _goal + id * 4 + notice;
  static int milestone(int id) => _milestone + id;

  /// The budget of a category, or the one for everything.
  static int budget(int? categoryId) => _budget + (categoryId ?? 0);

  /// The same reminder once more after a while.
  static int snoozed(int id) => isSnoozed(id) ? id : _snoozed + id;

  static bool isSnoozed(int id) => id >= _snoozed;
  static bool isMilestone(int id) => id >= _milestone && id < _moreTask;

  /// Whether the number belongs to a reminder that is worked out from the
  /// data, and not to the focus timer or a budget.
  static bool isPlanned(int id) => id >= _task && id < _planned || isSnoozed(id);

  /// One number per day, unique for longer than reminders are planned ahead.
  static int _slot(Day day) => day.epoch % _slots;
  static const _slots = 64;

  static int _several(int first, int more, int id, int index, {Day? day}) {
    final own = index == 0 ? id : id * (mostReminders - 1) + index - 1;
    return (index == 0 ? first : more) + (day == null ? own : own * _slots + _slot(day));
  }
}

import 'package:drift/drift.dart';

import '../../features/achievements/domain/experience.dart';
import '../../features/calendar/domain/calendar_event.dart';
import '../../features/categories/domain/category.dart';
import '../../features/finance/domain/account.dart';
import '../../features/finance/domain/finance.dart';
import '../../features/focus/domain/focus.dart';
import '../../features/goals/domain/goal.dart';
import '../../features/habits/domain/habit.dart';
import '../../features/journal/domain/journal.dart';
import '../../features/notes/domain/note.dart';
import '../../features/review/domain/weekly_review.dart';
import '../../features/tasks/domain/task.dart';
import '../domain/hue.dart';
import '../domain/tag.dart';
import '../domain/trash.dart';
import 'converters.dart';

const dayConverter = DayConverter();

mixin _Id on Table {
  IntColumn get id => integer().autoIncrement()();
}

@UseRowClass(Category)
class Categories extends Table with _Id {
  TextColumn get module => textEnum<CategoryModule>()();
  TextColumn get name => text()();
  TextColumn get presetKey => text().nullable()();
  TextColumn get hue => textEnum<Hue>()();
  TextColumn get icon => text()();
  IntColumn get sortOrder => integer()();
}

@UseRowClass(Goal)
class Goals extends Table with _Id {
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get horizon => textEnum<GoalHorizon>()();
  TextColumn get tracking => textEnum<GoalTracking>()();
  IntColumn get categoryId =>
      integer().nullable().references(Categories, #id, onDelete: KeyAction.setNull)();
  TextColumn get hue => textEnum<Hue>()();
  TextColumn get startDay => text().map(dayConverter)();
  TextColumn get endDay => text().map(dayConverter).nullable()();
  RealColumn get targetValue => real().nullable()();
  RealColumn get startValue => real().nullable()();
  TextColumn get unit => text()();
  DateTimeColumn get completedAt => dateTime().nullable()();
  TextColumn get completedDay => text().map(dayConverter).nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
}

@TableIndex(name: 'milestones_goal', columns: {#goalId})
@UseRowClass(Milestone)
class Milestones extends Table with _Id {
  IntColumn get goalId => integer().references(Goals, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text()();
  TextColumn get dueDay => text().map(dayConverter).nullable()();
  DateTimeColumn get completedAt => dateTime().nullable()();
  TextColumn get completedDay => text().map(dayConverter).nullable()();
  IntColumn get sortOrder => integer()();
}

@UseRowClass(GoalValue)
class GoalValues extends Table with _Id {
  IntColumn get goalId => integer().references(Goals, #id, onDelete: KeyAction.cascade)();
  TextColumn get day => text().map(dayConverter)();
  RealColumn get value => real()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {goalId, day},
  ];
}

@TableIndex(name: 'tasks_due', columns: {#dueDay})
@TableIndex(name: 'tasks_completed', columns: {#completedDay})
@TableIndex(name: 'tasks_spawned_from', columns: {#spawnedFromId})
@UseRowClass(Task)
class Tasks extends Table with _Id {
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get priority => textEnum<TaskPriority>()();
  IntColumn get categoryId =>
      integer().nullable().references(Categories, #id, onDelete: KeyAction.setNull)();
  IntColumn get goalId =>
      integer().nullable().references(Goals, #id, onDelete: KeyAction.setNull)();
  TextColumn get dueDay => text().map(dayConverter).nullable()();
  IntColumn get dueMinutes => integer().nullable()();
  IntColumn get reminderOffset => integer().nullable()();
  TextColumn get extraReminders =>
      text().map(const OffsetsConverter()).withDefault(const Constant(''))();
  TextColumn get recurrence => text().map(const RecurrenceConverter()).nullable()();
  TextColumn get untilDay => text().map(dayConverter).nullable()();
  IntColumn get timesLeft => integer().nullable()();
  TextColumn get seriesDay => text().map(dayConverter).nullable()();
  IntColumn get plannedMinutes => integer().nullable()();
  DateTimeColumn get completedAt => dateTime().nullable()();
  TextColumn get completedDay => text().map(dayConverter).nullable()();
  IntColumn get spawnedFromId =>
      integer().nullable().references(Tasks, #id, onDelete: KeyAction.setNull)();
  RealColumn get sortOrder => real()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

@TableIndex(name: 'subtasks_task', columns: {#taskId})
@UseRowClass(Subtask)
class Subtasks extends Table with _Id {
  IntColumn get taskId => integer().references(Tasks, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text()();
  BoolColumn get done => boolean()();
  IntColumn get sortOrder => integer()();
}

@UseRowClass(Postponement)
class Postponements extends Table with _Id {
  IntColumn get taskId => integer().references(Tasks, #id, onDelete: KeyAction.cascade)();
  TextColumn get fromDay => text().map(dayConverter)();
  TextColumn get toDay => text().map(dayConverter)();
  TextColumn get day => text().map(dayConverter)();
}

@UseRowClass(Tag)
class Tags extends Table with _Id {
  TextColumn get name => text().customConstraint('NOT NULL UNIQUE COLLATE NOCASE')();
}

class TaskTags extends Table {
  IntColumn get taskId => integer().references(Tasks, #id, onDelete: KeyAction.cascade)();
  IntColumn get tagId => integer().references(Tags, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column> get primaryKey => {taskId, tagId};
}

@UseRowClass(Habit)
class Habits extends Table with _Id {
  TextColumn get name => text()();
  TextColumn get description => text()();
  IntColumn get categoryId =>
      integer().nullable().references(Categories, #id, onDelete: KeyAction.setNull)();
  TextColumn get hue => textEnum<Hue>()();
  TextColumn get icon => text()();
  TextColumn get schedule => text().map(const HabitScheduleConverter())();
  IntColumn get targetCount => integer()();
  TextColumn get unit => text().withDefault(const Constant(''))();
  BoolColumn get focusMinutes => boolean().withDefault(const Constant(false))();
  IntColumn get goalId =>
      integer().nullable().references(Goals, #id, onDelete: KeyAction.setNull)();
  TextColumn get startDay => text().map(dayConverter)();
  IntColumn get reminderMinutes => integer().nullable()();
  TextColumn get extraReminders =>
      text().map(const OffsetsConverter()).withDefault(const Constant(''))();
  DateTimeColumn get archivedAt => dateTime().nullable()();
  IntColumn get sortOrder => integer()();
  DateTimeColumn get createdAt => dateTime()();
}

@UseRowClass(HabitLog)
class HabitLogs extends Table with _Id {
  IntColumn get habitId => integer().references(Habits, #id, onDelete: KeyAction.cascade)();
  TextColumn get day => text().map(dayConverter)();
  IntColumn get count => integer()();
  DateTimeColumn get loggedAt => dateTime()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {habitId, day},
  ];
}

/// The rules of a habit before [untilDay], kept so that a change never rewrites
/// the past.
@UseRowClass(HabitChange)
class HabitChanges extends Table with _Id {
  IntColumn get habitId => integer().references(Habits, #id, onDelete: KeyAction.cascade)();
  TextColumn get untilDay => text().map(dayConverter)();
  TextColumn get schedule => text().map(const HabitScheduleConverter())();
  IntColumn get targetCount => integer()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {habitId, untilDay},
  ];
}

@TableIndex(name: 'habit_pauses_habit', columns: {#habitId})
@UseRowClass(HabitPause)
class HabitPauses extends Table with _Id {
  IntColumn get habitId => integer().references(Habits, #id, onDelete: KeyAction.cascade)();
  TextColumn get fromDay => text().map(dayConverter)();
  TextColumn get untilDay => text().map(dayConverter).nullable()();
}

@TableIndex(name: 'notes_updated', columns: {#updatedAt})
@UseRowClass(Note)
class Notes extends Table with _Id {
  TextColumn get kind => textEnum<NoteKind>()();
  TextColumn get title => text()();
  TextColumn get body => text()();
  TextColumn get plainText => text()();
  IntColumn get categoryId =>
      integer().nullable().references(Categories, #id, onDelete: KeyAction.setNull)();
  TextColumn get hue => textEnum<Hue>().nullable()();
  BoolColumn get pinned => boolean()();
  BoolColumn get favorite => boolean()();
  DateTimeColumn get archivedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

@TableIndex(name: 'note_checks_note', columns: {#noteId})
@UseRowClass(NoteCheck)
class NoteChecks extends Table with _Id {
  IntColumn get noteId => integer().references(Notes, #id, onDelete: KeyAction.cascade)();
  TextColumn get content => text()();
  BoolColumn get done => boolean()();
  IntColumn get sortOrder => integer()();
}

/// Pictures live inside the encrypted database like everything else, already
/// made smaller. [content] is only read when a picture is shown.
@TableIndex(name: 'note_photos_note', columns: {#noteId})
@UseRowClass(NotePhoto)
class NotePhotos extends Table with _Id {
  IntColumn get noteId => integer().references(Notes, #id, onDelete: KeyAction.cascade)();
  BlobColumn get content => blob()();
  IntColumn get width => integer()();
  IntColumn get height => integer()();
  IntColumn get sortOrder => integer()();
  DateTimeColumn get createdAt => dateTime()();
}

class NoteTags extends Table {
  IntColumn get noteId => integer().references(Notes, #id, onDelete: KeyAction.cascade)();
  IntColumn get tagId => integer().references(Tags, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column> get primaryKey => {noteId, tagId};
}

/// A place where money lies. What is on it follows from [openingBalance] and
/// everything that was booked since.
@UseRowClass(Account)
class Accounts extends Table with _Id {
  TextColumn get name => text()();
  TextColumn get hue => textEnum<Hue>()();
  TextColumn get icon => text()();
  IntColumn get openingBalance => integer()();
  IntColumn get sortOrder => integer()();
  DateTimeColumn get createdAt => dateTime()();
}

/// Money that moved between two accounts. A side whose account was deleted is
/// empty, so what lies on the other one stays right.
@UseRowClass(Transfer)
class Transfers extends Table with _Id {
  @ReferenceName('sent')
  IntColumn get fromId =>
      integer().nullable().references(Accounts, #id, onDelete: KeyAction.setNull)();
  @ReferenceName('received')
  IntColumn get toId =>
      integer().nullable().references(Accounts, #id, onDelete: KeyAction.setNull)();
  IntColumn get amount => integer()();
  TextColumn get day => text().map(dayConverter)();
  TextColumn get description => text()();
  DateTimeColumn get createdAt => dateTime()();
}

@UseRowClass(Subscription)
class Subscriptions extends Table with _Id {
  TextColumn get name => text()();
  IntColumn get amount => integer()();
  TextColumn get kind => textEnum<EntryKind>().withDefault(Constant(EntryKind.expense.name))();
  TextColumn get cycle => textEnum<BillingCycle>()();
  IntColumn get interval => integer().withDefault(const Constant(1))();
  IntColumn get categoryId =>
      integer().nullable().references(Categories, #id, onDelete: KeyAction.setNull)();
  TextColumn get hue => textEnum<Hue>()();
  TextColumn get startDay => text().map(dayConverter)();
  TextColumn get nextDue => text().map(dayConverter)();
  TextColumn get untilDay => text().map(dayConverter).nullable()();
  IntColumn get reminderDays => integer().nullable()();
  BoolColumn get paused => boolean()();
  IntColumn get accountId =>
      integer().nullable().references(Accounts, #id, onDelete: KeyAction.setNull)();
  TextColumn get note => text()();
  DateTimeColumn get createdAt => dateTime()();
}

@TableIndex(name: 'ledger_day', columns: {#day})
@UseRowClass(LedgerEntry)
class LedgerEntries extends Table with _Id {
  TextColumn get kind => textEnum<EntryKind>()();
  IntColumn get amount => integer()();
  IntColumn get categoryId =>
      integer().nullable().references(Categories, #id, onDelete: KeyAction.setNull)();
  TextColumn get description => text()();
  TextColumn get day => text().map(dayConverter)();
  BoolColumn get starred => boolean()();
  IntColumn get subscriptionId =>
      integer().nullable().references(Subscriptions, #id, onDelete: KeyAction.setNull)();
  TextColumn get subscriptionDue => text().map(dayConverter).nullable()();
  IntColumn get accountId =>
      integer().nullable().references(Accounts, #id, onDelete: KeyAction.setNull)();
  DateTimeColumn get createdAt => dateTime()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {subscriptionId, subscriptionDue},
  ];
}

/// What an entry spent on other things than its own category. The rest of the
/// amount stays there.
@TableIndex(name: 'entry_parts_entry', columns: {#entryId})
@UseRowClass(EntryPart)
class EntryParts extends Table with _Id {
  IntColumn get entryId =>
      integer().references(LedgerEntries, #id, onDelete: KeyAction.cascade)();
  IntColumn get categoryId =>
      integer().nullable().references(Categories, #id, onDelete: KeyAction.setNull)();
  IntColumn get amount => integer()();
}

/// Pictures of receipts, kept like those of notes.
@TableIndex(name: 'entry_photos_entry', columns: {#entryId})
@UseRowClass(EntryPhoto)
class EntryPhotos extends Table with _Id {
  IntColumn get entryId =>
      integer().references(LedgerEntries, #id, onDelete: KeyAction.cascade)();
  BlobColumn get content => blob()();
  IntColumn get width => integer()();
  IntColumn get height => integer()();
  IntColumn get sortOrder => integer()();
  DateTimeColumn get createdAt => dateTime()();
}

/// Payments from the bank whose text contains [words] belong to a category.
@UseRowClass(CategoryRule)
class CategoryRules extends Table with _Id {
  TextColumn get words => text().customConstraint('NOT NULL UNIQUE COLLATE NOCASE')();
  IntColumn get categoryId =>
      integer().references(Categories, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get createdAt => dateTime()();
}

@UseRowClass(Budget)
class Budgets extends Table with _Id {
  IntColumn get categoryId =>
      integer().nullable().unique().references(Categories, #id, onDelete: KeyAction.cascade)();
  IntColumn get amount => integer()();
  TextColumn get sinceDay => text().map(dayConverter).nullable()();
  IntColumn get carried => integer().withDefault(const Constant(0))();
}

@TableIndex(name: 'events_start', columns: {#startDay})
@UseRowClass(CalendarEvent)
class CalendarEvents extends Table with _Id {
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get location => text()();
  TextColumn get startDay => text().map(dayConverter)();
  TextColumn get endDay => text().map(dayConverter)();
  IntColumn get startMinutes => integer().nullable()();
  IntColumn get endMinutes => integer().nullable()();
  TextColumn get hue => textEnum<Hue>()();
  IntColumn get reminderOffset => integer().nullable()();
  TextColumn get extraReminders =>
      text().map(const OffsetsConverter()).withDefault(const Constant(''))();
  TextColumn get recurrence => text().map(const RecurrenceConverter()).nullable()();
  TextColumn get untilDay => text().map(dayConverter).nullable()();
  TextColumn get skippedDays => text().nullable().map(const DaySetConverter())();
  DateTimeColumn get createdAt => dateTime()();
}

@TableIndex(name: 'focus_day', columns: {#day})
@UseRowClass(FocusSession)
class FocusSessions extends Table with _Id {
  IntColumn get taskId =>
      integer().nullable().references(Tasks, #id, onDelete: KeyAction.setNull)();
  IntColumn get plannedSeconds => integer()();
  IntColumn get elapsedSeconds => integer()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime()();
  TextColumn get day => text().map(dayConverter)();
  BoolColumn get completed => boolean()();
  IntColumn get habitId =>
      integer().nullable().references(Habits, #id, onDelete: KeyAction.setNull)();
}

/// Holds at most one row: the timer that is running or paused right now.
class ActiveFocusRows extends Table {
  // ignore: recursive_getters
  IntColumn get id => integer().withDefault(const Constant(1)).check(id.equals(1))();
  TextColumn get phase => textEnum<FocusPhase>()();
  IntColumn get round => integer()();
  IntColumn get plannedSeconds => integer()();
  DateTimeColumn get startedAt => dateTime()();
  IntColumn get accumulatedMs => integer()();
  DateTimeColumn get resumedAt => dateTime().nullable()();
  IntColumn get taskId =>
      integer().nullable().references(Tasks, #id, onDelete: KeyAction.setNull)();
  IntColumn get habitId =>
      integer().nullable().references(Habits, #id, onDelete: KeyAction.setNull)();

  @override
  Set<Column> get primaryKey => {id};
}

@UseRowClass(JournalEntry)
class JournalEntries extends Table with _Id {
  TextColumn get day => text().map(dayConverter).unique()();
  TextColumn get mood => textEnum<Mood>().nullable()();
  IntColumn get rating => integer().nullable()();
  TextColumn get highlight => text()();
  TextColumn get reflection => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

@UseRowClass(JournalAnswer)
class JournalAnswers extends Table with _Id {
  IntColumn get entryId =>
      integer().references(JournalEntries, #id, onDelete: KeyAction.cascade)();
  TextColumn get prompt => textEnum<JournalPrompt>()();
  TextColumn get answer => text()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {entryId, prompt},
  ];
}

/// Questions the user has added to the journal.
@UseRowClass(JournalQuestion)
class JournalQuestions extends Table with _Id {
  TextColumn get question => text()();
  IntColumn get sortOrder => integer()();
  DateTimeColumn get archivedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

@UseRowClass(OwnAnswer)
class OwnAnswers extends Table with _Id {
  IntColumn get entryId =>
      integer().references(JournalEntries, #id, onDelete: KeyAction.cascade)();
  IntColumn get questionId =>
      integer().references(JournalQuestions, #id, onDelete: KeyAction.cascade)();
  TextColumn get answer => text()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {entryId, questionId},
  ];
}

@UseRowClass(WeeklyReview)
class WeeklyReviews extends Table with _Id {
  TextColumn get weekStart => text().map(dayConverter).unique()();
  TextColumn get wins => text()();
  TextColumn get lessons => text()();
  DateTimeColumn get updatedAt => dateTime()();
}

@UseRowClass(WeeklyIntention)
class WeeklyIntentions extends Table with _Id {
  TextColumn get weekStart => text().map(dayConverter)();
  TextColumn get title => text()();
  BoolColumn get done => boolean()();
  IntColumn get sortOrder => integer()();
}

@UseRowClass(XpEvent)
class XpEvents extends Table with _Id {
  TextColumn get key => text().unique()();
  TextColumn get source => textEnum<XpSource>()();
  IntColumn get amount => integer()();
  TextColumn get day => text().map(dayConverter)();
  DateTimeColumn get createdAt => dateTime()();
}

@UseRowClass(AchievementUnlock)
class AchievementUnlocks extends Table {
  TextColumn get key => text()();
  TextColumn get day => text().map(dayConverter)();
  DateTimeColumn get unlockedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {key};
}

/// Deleted things with everything that belonged to them, until they are
/// restored or removed for good.
@DataClassName('TrashRow')
class TrashItems extends Table with _Id {
  TextColumn get kind => textEnum<TrashKind>()();
  TextColumn get title => text()();
  TextColumn get content => text()();
  IntColumn get schema => integer()();
  DateTimeColumn get deletedAt => dateTime()();
}

/// Everything as it was before the last restore, compressed. At most one row,
/// which is never part of a backup itself.
class SafetyCopies extends Table {
  // ignore: recursive_getters
  IntColumn get id => integer().withDefault(const Constant(1)).check(id.equals(1))();
  DateTimeColumn get createdAt => dateTime()();
  BlobColumn get content => blob()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Rows that came with the sample data, so they can be removed on their own.
class SampleMarks extends Table {
  TextColumn get source => text()();
  IntColumn get rowId => integer()();

  @override
  Set<Column> get primaryKey => {source, rowId};
}

/// What only concerns this phone, such as the notices it has already shown. It
/// is never part of a backup.
class DeviceRows extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

class SettingRows extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

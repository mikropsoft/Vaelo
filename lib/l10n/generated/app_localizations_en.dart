// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Close';

  @override
  String get commonBack => 'Back';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonDone => 'Done';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonClear => 'Clear';

  @override
  String get commonUndo => 'Undo';

  @override
  String get commonRedo => 'Redo';

  @override
  String get commonAdd => 'Add';

  @override
  String get tasksDuplicate => 'Duplicate';

  @override
  String get commonNone => 'None';

  @override
  String get commonAll => 'All';

  @override
  String get commonMore => 'More options';

  @override
  String get commonSearch => 'Search';

  @override
  String get commonFilter => 'Filter';

  @override
  String get commonLoading => 'Loading';

  @override
  String get commonSeeAll => 'See all';

  @override
  String get commonOff => 'Off';

  @override
  String get commonOn => 'On';

  @override
  String get commonDecrease => 'Decrease';

  @override
  String get commonIncrease => 'Increase';

  @override
  String get commonRequired => 'This field is required';

  @override
  String get commonDiscardTitle => 'Discard changes?';

  @override
  String get commonDiscardMessage => 'What you changed here will not be saved.';

  @override
  String get commonDiscard => 'Discard';

  @override
  String get commonNoResults => 'Nothing found';

  @override
  String get commonNoResultsMessage => 'Try a different word or fewer filters.';

  @override
  String get errorTitle => 'That did not work';

  @override
  String get errorMessage => 'Your data is safe on this device. Please try again.';

  @override
  String get errorRetry => 'Try again';

  @override
  String get vaultTitle => 'Vaelo cannot open your data';

  @override
  String get vaultMessage =>
      'The key that protects your data could not be read. Nothing has been deleted. Restarting your phone often helps.';

  @override
  String get vaultMessageKeyGone =>
      'The key that protects your data is gone, so nobody can open this data any more. Only a backup can bring it back.';

  @override
  String get vaultMessageFull =>
      'There is no space left on this phone. Nothing has been deleted. Free some space, then try again.';

  @override
  String get vaultMessageUpgrade =>
      'Your data could not be prepared for this version of Vaelo. It is still there, just as it was. Restart your phone, then try again.';

  @override
  String get vaultMessageOther =>
      'Something went wrong while opening your data. Nothing has been deleted. Restarting your phone often helps.';

  @override
  String get vaultRetry => 'Try again';

  @override
  String get saveFailed => 'That could not be saved. Please try again.';

  @override
  String get saveRetrying => 'Not saved yet. Vaelo keeps trying.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count texts that were not saved are now notes.',
      one: 'A text that was not saved is now a note.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'The data that cannot be opened is deleted and replaced by the backup from $date with $rows.';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'The data that cannot be opened is put aside for $days days and replaced by the backup from $date with $rows.';
  }

  @override
  String get vaultResetMessage =>
      'The data that cannot be opened is deleted for good, and Vaelo starts empty.';

  @override
  String vaultResetAside(int days) {
    return 'The data that cannot be opened is put aside for $days days, and Vaelo starts empty. Under Settings and Data you can try to open it again.';
  }

  @override
  String get dayToday => 'Today';

  @override
  String get dayTomorrow => 'Tomorrow';

  @override
  String get dayYesterday => 'Yesterday';

  @override
  String get dayNextWeek => 'Next week';

  @override
  String get timeAllDay => 'All day';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes min');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds s');
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours h');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours h');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes min');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => 'Pick a date';

  @override
  String get pickerTime => 'Pick a time';

  @override
  String get pickerHour => 'Hour';

  @override
  String get pickerMinute => 'Minute';

  @override
  String pickerUseTime(String time) {
    return 'Use $time';
  }

  @override
  String get pickerPreviousMonth => 'Previous month';

  @override
  String get pickerNextMonth => 'Next month';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Icon $_temp0';
  }

  @override
  String get hueDawn => 'Dawn orange';

  @override
  String get hueTide => 'Tide green';

  @override
  String get hueGold => 'Gold';

  @override
  String get hueSky => 'Sky blue';

  @override
  String get hueLeaf => 'Leaf green';

  @override
  String get hueRose => 'Rose';

  @override
  String get hueIris => 'Iris violet';

  @override
  String get hueClay => 'Clay';

  @override
  String get navToday => 'Today';

  @override
  String get navTasks => 'Tasks';

  @override
  String get navHabits => 'Habits';

  @override
  String get navSpaces => 'Spaces';

  @override
  String get navCreate => 'Create something new';

  @override
  String get moduleCalendar => 'Calendar';

  @override
  String get moduleGoals => 'Goals';

  @override
  String get moduleNotes => 'Notes';

  @override
  String get moduleFinance => 'Money';

  @override
  String get moduleFocus => 'Focus';

  @override
  String get moduleJournal => 'Journal';

  @override
  String get moduleReview => 'Weekly review';

  @override
  String get moduleAchievements => 'Achievements';

  @override
  String get moduleTimeline => 'Life timeline';

  @override
  String get moduleStatistics => 'Statistics';

  @override
  String get moduleSettings => 'Settings';

  @override
  String get categoryPersonal => 'Personal';

  @override
  String get categoryWork => 'Work';

  @override
  String get categoryHome => 'Home';

  @override
  String get categoryErrands => 'Errands';

  @override
  String get categoryStudy => 'Study';

  @override
  String get categoryHealth => 'Health';

  @override
  String get categoryMind => 'Mind';

  @override
  String get categoryMovement => 'Movement';

  @override
  String get categoryGrowth => 'Growth';

  @override
  String get categoryCareer => 'Career';

  @override
  String get categoryWellbeing => 'Wellbeing';

  @override
  String get categoryLearning => 'Learning';

  @override
  String get categoryFinances => 'Finances';

  @override
  String get categoryRelationships => 'Relationships';

  @override
  String get categoryIdeas => 'Ideas';

  @override
  String get categoryReference => 'Reference';

  @override
  String get categoryGroceries => 'Groceries';

  @override
  String get categoryHousing => 'Housing';

  @override
  String get categoryTransport => 'Transport';

  @override
  String get categoryDining => 'Eating out';

  @override
  String get categoryLeisure => 'Leisure';

  @override
  String get categoryShopping => 'Shopping';

  @override
  String get categorySubscriptions => 'Subscriptions';

  @override
  String get categorySalary => 'Salary';

  @override
  String get categoryFreelance => 'Freelance';

  @override
  String get categoryGifts => 'Gifts';

  @override
  String get categoryOtherIncome => 'Other income';

  @override
  String get categoryNone => 'No category';

  @override
  String get categoryField => 'Category';

  @override
  String get categoryNew => 'New category';

  @override
  String get categoryEdit => 'Edit category';

  @override
  String get categoryName => 'Name';

  @override
  String get categoryNameHint => 'For example Garden';

  @override
  String get categoryColor => 'Color';

  @override
  String get categoryIcon => 'Icon';

  @override
  String get categoryDeleteTitle => 'Delete this category?';

  @override
  String get categoryDeleteMessage =>
      'Items in it stay and simply lose their category. A budget for it is removed.';

  @override
  String get categoriesTitle => 'Categories';

  @override
  String get categoriesTasks => 'Tasks';

  @override
  String get categoriesHabits => 'Habits';

  @override
  String get categoriesGoals => 'Goals';

  @override
  String get categoriesNotes => 'Notes';

  @override
  String get reminderField => 'Reminder';

  @override
  String get reminderAdd => 'Add a time';

  @override
  String get reminderNone => 'No reminder';

  @override
  String get reminderAtTime => 'At the time';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes before',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hours before',
      one: '1 hour before',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days before',
      one: '1 day before',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Allow notifications?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo needs your permission to remind you. Reminders are created on this device only.';

  @override
  String get reminderPermissionAllow => 'Allow';

  @override
  String get reminderBlocked => 'Notifications are blocked for Vaelo in the Android settings.';

  @override
  String get reminderOpenSettings => 'Open settings';

  @override
  String get tagsField => 'Tags';

  @override
  String get tagsHint => 'Add a tag';

  @override
  String tagsRemove(String name) {
    return 'Remove tag $name';
  }

  @override
  String get tagsEmptyTitle => 'No tags yet';

  @override
  String get tagsEmptyMessage => 'Tags you give to tasks and notes gather here.';

  @override
  String get tagsPageDetail => 'Rename, merge or remove them';

  @override
  String get tagsEdit => 'Edit tag';

  @override
  String tagsMerge(String name) {
    return 'Merge with #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Everything with #$tag gets #$name instead.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Remove #$name everywhere?';
  }

  @override
  String get tagsRemoveMessage => 'The tasks and notes themselves stay.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks',
      one: '1 task',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'This is no longer here';

  @override
  String get commonMissingMessage =>
      'It may have been deleted. Go back to see everything else.';

  @override
  String dayAtTime(String day, String time) {
    return '$day at $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Due $when';
  }

  @override
  String get notifyHabitBody => 'A small step counts. Ready when you are.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Your $days-day streak is waiting for today.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name renews soon';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Budget reached';

  @override
  String get notifyBudgetCloseTitle => 'Budget almost used up';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: $spent of $budget spent this month.';
  }

  @override
  String get notifyFocusDoneTitle => 'Focus session complete';

  @override
  String get notifyFocusDoneBody => 'Well done. Time for a break.';

  @override
  String get notifyBreakDoneTitle => 'Break is over';

  @override
  String get notifyBreakDoneBody => 'Ready for the next round?';

  @override
  String get notifyFocusRunning => 'Focusing';

  @override
  String get notifyBreakRunning => 'On a break';

  @override
  String get notifyFocusLiveBody => 'Tap to return to Vaelo.';

  @override
  String get channelTasks => 'Task reminders';

  @override
  String get channelHabits => 'Habit reminders';

  @override
  String get channelEvents => 'Event reminders';

  @override
  String get channelSubscriptions => 'Subscription renewals';

  @override
  String get channelFocus => 'Focus and breaks';

  @override
  String get channelFocusLive => 'Running timer';

  @override
  String get channelBudgets => 'Budget alerts';

  @override
  String get channelJournal => 'Journal reminder';

  @override
  String get channelReview => 'Weekly review reminder';

  @override
  String get channelBackup => 'Backup reminder';

  @override
  String get channelGoals => 'Goal reminders';

  @override
  String get channelSummary => 'Overview of the day';

  @override
  String get notifyActionDone => 'Done';

  @override
  String notifyActionSnooze(String time) {
    return 'In $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name is due soon';
  }

  @override
  String get notifyJournalTitle => 'How was your day?';

  @override
  String get notifyJournalBody => 'A few words in your journal are enough.';

  @override
  String get notifyReviewTitle => 'Time to look back';

  @override
  String get notifyReviewBody => 'Your week is ready for its review.';

  @override
  String get notifyBackupTitle => 'Time for a backup';

  @override
  String get notifyBackupNever => 'You do not have a backup yet.';

  @override
  String notifyBackupLast(String date) {
    return 'Your last backup is from $date.';
  }

  @override
  String get notifySummaryTitle => 'Your day';

  @override
  String get notifyHidden => 'Open Vaelo to see it.';

  @override
  String get tasksTitle => 'Tasks';

  @override
  String get tasksViewToday => 'Today';

  @override
  String get tasksViewUpcoming => 'Upcoming';

  @override
  String get tasksViewOverdue => 'Overdue';

  @override
  String get tasksViewAll => 'Open';

  @override
  String get tasksViewDone => 'Done';

  @override
  String get tasksSearchHint => 'Search tasks, tags and steps';

  @override
  String get tasksQuickAdd => 'Add a task for today';

  @override
  String get tasksQuickAddAny => 'Add a task';

  @override
  String tasksQuickHelp(String time) {
    return 'Write a day like “tomorrow”, a rhythm like “every Monday”, a time like $time, #word for a tag, or !, !! and !!! for the priority';
  }

  @override
  String get tasksQuickDays =>
      'every, each, last, next, the, black, good, cyber, palm, easter | school | today | tomorrow | day after tomorrow, the day after tomorrow | monday, on monday, this monday | tuesday, on tuesday, this tuesday | wednesday, on wednesday, this wednesday | thursday, on thursday, this thursday | friday, on friday, this friday | saturday, on saturday, this saturday | sunday, on sunday, this sunday';

  @override
  String get tasksQuickRepeats =>
      'every day, daily | every week, weekly | every month, monthly | every year, yearly | every weekday, every workday | every monday, mondays | every tuesday, tuesdays | every wednesday, wednesdays | every thursday, thursdays | every friday, fridays | every saturday, saturdays | every sunday, sundays | every # days | every # weeks | every # months';

  @override
  String tasksQuickAdded(String day) {
    return 'Task added: $day';
  }

  @override
  String get tasksNew => 'New task';

  @override
  String get tasksEdit => 'Edit task';

  @override
  String get tasksFieldTitle => 'Title';

  @override
  String get tasksFieldTitleHint => 'What needs to be done?';

  @override
  String get tasksFieldDescription => 'Description';

  @override
  String get tasksFieldDescriptionHint => 'Details, links, context';

  @override
  String get tasksFieldPriority => 'Priority';

  @override
  String get tasksFieldDue => 'Due date';

  @override
  String get tasksFieldTime => 'Time';

  @override
  String get tasksFieldRepeat => 'Repeat';

  @override
  String get tasksFieldGoal => 'Goal';

  @override
  String get tasksFieldSteps => 'Steps';

  @override
  String get tasksNoGoal => 'Not linked to a goal';

  @override
  String get tasksNoDate => 'No date';

  @override
  String get tasksNoTime => 'Any time';

  @override
  String get tasksStepHint => 'Add a step';

  @override
  String get tasksStepRemove => 'Remove step';

  @override
  String get tasksPriorityNone => 'None';

  @override
  String get tasksPriorityLow => 'Low';

  @override
  String get tasksPriorityMedium => 'Medium';

  @override
  String get tasksPriorityHigh => 'High';

  @override
  String tasksPriorityLabel(String level) {
    return '$level priority';
  }

  @override
  String get tasksRepeatNever => 'Does not repeat';

  @override
  String get tasksRepeatDaily => 'Every day';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count days',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Every week';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count weeks',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Every month';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count months',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Every year';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count years',
    );
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule on $days';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(nth, {
      'first': 'first $name',
      'second': 'second $name',
      'third': 'third $name',
      'fourth': 'fourth $name',
      'other': 'last $name',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return 'Day $day';
  }

  @override
  String get tasksRepeatFromDone => 'after completion';

  @override
  String get tasksRepeatUnitDay => 'Day';

  @override
  String get tasksRepeatUnitWeek => 'Week';

  @override
  String get tasksRepeatUnitMonth => 'Month';

  @override
  String get tasksRepeatUnitYear => 'Year';

  @override
  String get tasksRepeatEvery => 'Every';

  @override
  String get tasksRepeatWeekdays => 'On these days';

  @override
  String get tasksRepeatWhichDay => 'Which day';

  @override
  String get tasksRepeatAfterDone => 'Count from completion';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'The next date follows the day you finish it, not the planned one.';

  @override
  String get tasksRepeatEndDate => 'Until a date';

  @override
  String get tasksRepeatEndTimes => 'A number of times';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times',
      one: 'Once',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Do not repeat';

  @override
  String get tasksComplete => 'Mark as done';

  @override
  String get tasksReopen => 'Mark as open';

  @override
  String get tasksCompletedToast => 'Done. Nice work.';

  @override
  String tasksCompletedNext(String day) {
    return 'Done. Next one: $day';
  }

  @override
  String get tasksPostponedToast => 'Moved to tomorrow';

  @override
  String get tasksDeleteTitle => 'Delete this task?';

  @override
  String tasksSkippedToast(String day) {
    return 'Skipped. Next one: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Nothing left for today';

  @override
  String get tasksEmptyTodayMessage => 'Enjoy the space, or plan something small.';

  @override
  String get tasksEmptyUpcomingTitle => 'The road ahead is clear';

  @override
  String get tasksEmptyUpcomingMessage => 'Tasks with a later date will wait here.';

  @override
  String get tasksEmptyOverdueTitle => 'All caught up';

  @override
  String get tasksEmptyOverdueMessage => 'No task is past its date.';

  @override
  String get tasksEmptyUndatedTitle => 'Every task has a date';

  @override
  String get tasksEmptyUndatedMessage =>
      'Ideas and someday tasks without a date will wait here.';

  @override
  String get tasksEmptyAllTitle => 'Start with one task';

  @override
  String get tasksEmptyAllMessage =>
      'Write down what is on your mind. You can add details later.';

  @override
  String get tasksEmptyDoneTitle => 'Nothing finished yet';

  @override
  String get tasksEmptyDoneMessage => 'Completed tasks collect here.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done of $total steps';
  }

  @override
  String get tasksDetail => 'Task';

  @override
  String tasksCompletedOn(String day) {
    return 'Completed $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Created $day';
  }

  @override
  String get tasksStartFocus => 'Focus on this';

  @override
  String get tasksFilterTitle => 'Sort and filter';

  @override
  String get tasksFilterReset => 'Reset filters';

  @override
  String filterRemove(String name) {
    return 'Remove filter: $name';
  }

  @override
  String get tasksSavedFilters => 'Saved filters';

  @override
  String get tasksFilterName => 'Save this filter as…';

  @override
  String get tasksChange => 'Change';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks changed',
      one: '1 task changed',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Estimated time';

  @override
  String get tasksNoPlanned => 'No estimate';

  @override
  String get tasksSwipePostpone => 'Postpone';

  @override
  String get tasksSwipeMove => 'Pick another day';

  @override
  String get tasksSort => 'Sort by';

  @override
  String get tasksSortOwn => 'My own order';

  @override
  String get tasksSortDue => 'Due date';

  @override
  String get tasksSortPriority => 'Priority';

  @override
  String get tasksSortTitle => 'Title';

  @override
  String get tasksSortNewest => 'Newest first';

  @override
  String get tasksSelect => 'Select tasks';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count selected');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Select all';

  @override
  String get tasksMove => 'Move';

  @override
  String tasksMovedTo(String day) {
    return 'Moved to $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks done',
      one: '1 task done',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count tasks?',
      one: 'Delete 1 task?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Overdue';

  @override
  String get habitsTitle => 'Habits';

  @override
  String get habitsNew => 'New habit';

  @override
  String get habitsEdit => 'Edit habit';

  @override
  String get habitsDetail => 'Habit';

  @override
  String habitsProgressToday(String done, String total) {
    return '$done of $total done';
  }

  @override
  String get habitsAllDone => 'Every habit done. Beautiful.';

  @override
  String get habitsKeepGoing => 'One small step at a time.';

  @override
  String get habitsNoneDue => 'Nothing scheduled for this day.';

  @override
  String get habitsEmptyTitle => 'Grow your first habit';

  @override
  String get habitsEmptyMessage => 'Pick something small enough to do on your worst day.';

  @override
  String get habitsFieldName => 'Name';

  @override
  String get habitsFieldNameHint => 'For example Read 10 pages';

  @override
  String get habitsFieldDescription => 'Why it matters';

  @override
  String get habitsFieldDescriptionHint => 'A reason to come back to';

  @override
  String get habitsFieldSchedule => 'How often';

  @override
  String get habitsFieldTarget => 'Times per day';

  @override
  String get habitsFieldUnit => 'Unit';

  @override
  String get habitsFieldUnitHint => 'glasses, minutes, pages…';

  @override
  String get habitsReachTarget => 'Fill up to the target';

  @override
  String get habitsFocusMinutes => 'Focus counts in minutes';

  @override
  String get habitsFocusMinutesDetail =>
      'A focus session adds its minutes. Otherwise it counts once.';

  @override
  String get habitsFieldStart => 'Start date';

  @override
  String get habitsFieldReminder => 'Daily reminder';

  @override
  String get habitsFieldColor => 'Color';

  @override
  String get habitsFieldIcon => 'Icon';

  @override
  String get habitsScheduleDaily => 'Daily';

  @override
  String get habitsScheduleWeekdays => 'Days';

  @override
  String get habitsSchedulePerWeek => 'Weekly';

  @override
  String get habitsScheduleInterval => 'Custom';

  @override
  String get habitsScheduleTimesPerWeek => 'Times per week';

  @override
  String get habitsScheduleEveryDays => 'Days between';

  @override
  String get habitsLabelDaily => 'Every day';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times a week',
      one: 'Once a week',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count days',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'Weekends';

  @override
  String get habitsLabelWorkdays => 'Weekdays';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
      zero: 'No streak yet',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks',
      one: '1 week',
      zero: 'No streak yet',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Current streak';

  @override
  String get habitsStatBest => 'Best streak';

  @override
  String get habitsStatMonth => 'Last 30 days';

  @override
  String get habitsStatWeek => 'This week';

  @override
  String get habitsStatTotal => 'Check-ins';

  @override
  String get habitsHistoryHint => 'Tap a past day to change it.';

  @override
  String get habitsWeeklyChart => 'Success by week';

  @override
  String get habitsWeeklyChartLabel => 'Success rate for each of the last weeks';

  @override
  String habitsMark(String name) {
    return 'Mark $name as done';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: $done of $total today. Add one';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: $done of $total today. Change the count';
  }

  @override
  String habitsUnmark(String name) {
    return 'Clear $name for this day';
  }

  @override
  String get habitsArchive => 'Archive';

  @override
  String get habitsRestore => 'Restore';

  @override
  String get habitsArchived => 'Archived habits';

  @override
  String get habitsArchivedToast => 'Habit archived';

  @override
  String get habitsRestoredToast => 'Habit restored';

  @override
  String get habitsArchivedEmpty => 'No archived habits';

  @override
  String get habitsArchivedEmptyMessage => 'Habits you archive rest here with their history.';

  @override
  String get habitsDeleteTitle => 'Delete this habit?';

  @override
  String get habitsDeleteMessage =>
      'Its whole history is deleted too. Archive it instead to keep the record.';

  @override
  String get habitsDone => 'Done';

  @override
  String get habitsNotDone => 'Not done';

  @override
  String habitsWeekOf(String day) {
    return 'Week of $day';
  }

  @override
  String get habitsReorder => 'Change order';

  @override
  String habitsPausedUntil(String day) {
    return 'Paused until $day';
  }

  @override
  String get habitsPauseTitle => 'How long do you want to pause?';

  @override
  String get habitsPauseOpen => 'Until I resume it';

  @override
  String get habitsPauseDetail => 'Your streak stays as it is';

  @override
  String get goalsTitle => 'Goals';

  @override
  String get goalsNew => 'New goal';

  @override
  String get goalsEdit => 'Edit goal';

  @override
  String get goalsDetail => 'Goal';

  @override
  String get goalsActive => 'Active';

  @override
  String get goalsCompleted => 'Completed';

  @override
  String get goalsShortTerm => 'Short term';

  @override
  String get goalsLongTerm => 'Long term';

  @override
  String get goalsEmptyTitle => 'Name your next summit';

  @override
  String get goalsEmptyMessage => 'Set a goal, split it into milestones and watch it move.';

  @override
  String get goalsEmptyCompletedTitle => 'Your archive is waiting';

  @override
  String get goalsEmptyCompletedMessage => 'Goals you complete are kept here.';

  @override
  String get goalsFieldTitle => 'Title';

  @override
  String get goalsFieldTitleHint => 'For example Run a half marathon';

  @override
  String get goalsFieldDescription => 'Description';

  @override
  String get goalsFieldDescriptionHint => 'What will be different when you get there?';

  @override
  String get goalsFieldHorizon => 'Horizon';

  @override
  String get goalsFieldStart => 'Start';

  @override
  String get goalsFieldEnd => 'Target date';

  @override
  String get goalsFieldNoEnd => 'Open end';

  @override
  String get goalsFieldTracking => 'Track progress by';

  @override
  String get goalsFieldTarget => 'Target value';

  @override
  String get goalsFieldUnit => 'Unit';

  @override
  String get goalsFieldUnitHint => 'km, pages, …';

  @override
  String get goalsFieldMilestones => 'Milestones';

  @override
  String get goalsTrackMilestones => 'Milestones';

  @override
  String get goalsTrackTasks => 'Tasks';

  @override
  String get goalsTrackValue => 'A number';

  @override
  String get goalsMilestoneHint => 'Add a milestone';

  @override
  String get goalsMilestoneRemove => 'Remove milestone';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done of $total milestones';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done of $total tasks';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value of $target';
  }

  @override
  String get goalsTargetInvalid => 'Enter a number above zero';

  @override
  String get goalsEndBeforeStart => 'The target date is before the start';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days left',
      one: '1 day left',
      zero: 'Due today',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days over',
      one: '1 day over',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Update value';

  @override
  String get goalsCurrentValue => 'Current value';

  @override
  String get goalsComplete => 'Complete goal';

  @override
  String get goalsReopen => 'Reopen goal';

  @override
  String goalsCompletedOn(String day) {
    return 'Completed $day';
  }

  @override
  String get goalsReadyTitle => 'You made it';

  @override
  String get goalsReadyMessage =>
      'Everything is done. Complete the goal to keep it in your archive.';

  @override
  String get goalsLinkedTasks => 'Linked tasks';

  @override
  String get goalsAddTask => 'Add task';

  @override
  String get goalsNoTasks => 'No tasks yet. Add the next step.';

  @override
  String get goalsNoMilestones => 'No milestones yet. Edit the goal to add some.';

  @override
  String get goalsChart => 'Progress over time';

  @override
  String get goalsDeleteTitle => 'Delete this goal?';

  @override
  String get goalsDeleteMessage => 'Its milestones are deleted. Linked tasks stay.';

  @override
  String get goalsCelebrate => 'Goal reached. That took character.';

  @override
  String get goalsLinkedHabits => 'Linked habits';

  @override
  String get goalsNoHabits =>
      'Link habits from their edit screen and every completed day counts here.';

  @override
  String get goalsTargetSame => 'Start and target cannot be the same';

  @override
  String get goalsFieldTimes => 'Completed days to reach';

  @override
  String get goalsHabitsHint => 'Every day you complete a linked habit counts as one.';

  @override
  String get goalsFieldStartValue => 'Starting value';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done of $total days';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, down to $target';
  }

  @override
  String get notesTitle => 'Notes';

  @override
  String get notesNew => 'New note';

  @override
  String get notesNewChecklist => 'New checklist';

  @override
  String get notesActive => 'Notes';

  @override
  String get notesFavorites => 'Favorites';

  @override
  String get notesArchived => 'Archive';

  @override
  String get notesSearchHint => 'Search notes and tags';

  @override
  String get notesPinned => 'Pinned';

  @override
  String get notesOthers => 'Everything else';

  @override
  String get notesSortEdited => 'Last edited';

  @override
  String get notesEmptyTitle => 'A quiet page';

  @override
  String get notesEmptyMessage =>
      'Ideas, lists and things worth keeping. Vaelo saves while you type.';

  @override
  String get notesEmptyFavorites => 'No favorites yet';

  @override
  String get notesEmptyFavoritesMessage => 'Tap the star in a note to keep it close.';

  @override
  String get notesEmptyArchive => 'The archive is empty';

  @override
  String get notesEmptyArchiveMessage => 'Notes you put away stay searchable here.';

  @override
  String get notesTitleHint => 'Title';

  @override
  String get notesBodyHint => 'Start writing…';

  @override
  String get notesItemHint => 'Add an item';

  @override
  String get notesItemRemove => 'Remove item';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Remove $count done items',
      one: 'Remove 1 done item',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items removed',
      one: '1 item removed',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Move done items down';

  @override
  String get notesToChecklist => 'Turn into a checklist';

  @override
  String get notesToText => 'Turn into text';

  @override
  String get notesNowChecklist => 'The note is a checklist now';

  @override
  String get notesNowText => 'The checklist is a text now';

  @override
  String get notesMakeTask => 'Make a task of it';

  @override
  String get notesMakeTasks => 'Make tasks of items';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks added',
      one: '1 task added',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'There is no open item';

  @override
  String get notesUntitled => 'Untitled';

  @override
  String notesEditedAt(String when) {
    return 'Edited $when';
  }

  @override
  String get notesSaving => 'Saving…';

  @override
  String get notesPin => 'Pin';

  @override
  String get notesUnpin => 'Unpin';

  @override
  String get notesFavorite => 'Add to favorites';

  @override
  String get notesUnfavorite => 'Remove from favorites';

  @override
  String get notesArchive => 'Archive';

  @override
  String get notesUnarchive => 'Restore from archive';

  @override
  String get notesArchivedToast => 'Note archived';

  @override
  String get notesRestoredToast => 'Note restored';

  @override
  String get notesDetails => 'Details';

  @override
  String get notesColor => 'Color';

  @override
  String get notesNoColor => 'No color';

  @override
  String get notesDeleteTitle => 'Delete this note?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done of $total';
  }

  @override
  String get notesFormatBold => 'Bold';

  @override
  String get notesFormatItalic => 'Italic';

  @override
  String get notesFormatUnderline => 'Underline';

  @override
  String get notesFormatStrike => 'Strikethrough';

  @override
  String get notesFormatHighlight => 'Highlight';

  @override
  String get notesFormatHeading => 'Heading';

  @override
  String get notesFormatBullets => 'Bullet list';

  @override
  String get notesSaveAs => 'Save as file';

  @override
  String get notesPhotosAdd => 'Add photos';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Photo $number of $count';
  }

  @override
  String get notesPhotoRemoved => 'Photo deleted';

  @override
  String photosFull(String count) {
    return 'No more than $count photos fit here';
  }

  @override
  String get notesPhotosFailed => 'The photos could not be added';

  @override
  String get notesFormatQuote => 'Quote';

  @override
  String get financeTitle => 'Money';

  @override
  String get financeAdd => 'New entry';

  @override
  String get financeEdit => 'Edit entry';

  @override
  String get financeNet => 'Left this month';

  @override
  String get financeNetPast => 'Left over';

  @override
  String get financeIncome => 'Income';

  @override
  String get financeExpense => 'Expense';

  @override
  String get financeExpenses => 'Expenses';

  @override
  String get financeIncomes => 'Income';

  @override
  String get financeOverallBudget => 'Whole month';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$spent of $budget spent';
  }

  @override
  String financeBudgetLeft(String amount) {
    return '$amount left';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Includes $amount left from last month';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Includes $amount left from earlier months';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount over budget';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name is $amount over its monthly budget.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name is almost used up. $amount left.';
  }

  @override
  String get financeBudgets => 'Budgets';

  @override
  String get financeBudgetsEdit => 'Edit';

  @override
  String get financeBudgetsEmpty =>
      'Set a monthly limit and Vaelo tells you when it gets tight.';

  @override
  String get financeBudgetsSet => 'Set budgets';

  @override
  String get financeBudgetsIntro =>
      'Limits apply to every month. Leave a field empty for no limit.';

  @override
  String get financeMonthStart => 'Month begins on';

  @override
  String get financeMonthStartDetail =>
      'On payday, for example. Every money figure of a month follows it.';

  @override
  String get financeCarryOver => 'Carry over what is left';

  @override
  String get financeCarryOverDetail =>
      'What was left of a budget last month is added to this month.';

  @override
  String get financeCarryLast => 'From last month only';

  @override
  String get financeCarryAll => 'Adds up every month';

  @override
  String financeBudgetField(String name) {
    return 'Monthly limit for $name';
  }

  @override
  String get financeBudgetRemove => 'Remove limit';

  @override
  String get financeNoLimit => 'No limit';

  @override
  String get financeCategories => 'Where it went';

  @override
  String get financeOther => 'Other';

  @override
  String get financeTrend => 'Spending by month';

  @override
  String get financeRecent => 'Recent entries';

  @override
  String get financeHistory => 'History';

  @override
  String get financeHistorySearch => 'Search descriptions';

  @override
  String get financeEmptyTitle => 'A clear start';

  @override
  String get financeEmptyMessage => 'Add what comes in and goes out. The month adds itself up.';

  @override
  String get financeFieldAmount => 'Amount';

  @override
  String get financeAmountInvalid => 'Enter an amount above zero';

  @override
  String get financeFieldDescription => 'Description';

  @override
  String get financeFieldDescriptionHint => 'What was it for?';

  @override
  String get financeFieldDay => 'Date';

  @override
  String get financeFieldStarred => 'Important';

  @override
  String get financeFieldStarredDetail => 'Also shown on your Life timeline';

  @override
  String get financeFromSubscription => 'Booked from a subscription';

  @override
  String get financeDeleteTitle => 'Delete this entry?';

  @override
  String get financeDeleteMessage => 'It disappears from every total.';

  @override
  String financeUpcomingRenewals(String amount) {
    return '$amount in renewals still to come this month';
  }

  @override
  String get entryPartAdd => 'Split off a part';

  @override
  String get entryPartAddDetail => 'For example the soap among the groceries';

  @override
  String get entryPartsTooMuch => 'The parts are more than the amount';

  @override
  String get entryReceipt => 'Receipt';

  @override
  String get rulesTitle => 'Category rules';

  @override
  String get rulesIntro =>
      'Payments from your bank with these words get their category by themselves.';

  @override
  String get rulesNew => 'New rule';

  @override
  String get rulesWords => 'Words in the payment';

  @override
  String get rulesWordsHint => 'For example the name of a shop';

  @override
  String get rangeAny => 'Any time';

  @override
  String get rangeOwn => 'Choose days';

  @override
  String get rangeFirst => 'First day';

  @override
  String get rangeLast => 'Last day';

  @override
  String get accountsTitle => 'Accounts';

  @override
  String get accountsField => 'Account';

  @override
  String get accountsNone => 'No account';

  @override
  String get accountsNew => 'New account';

  @override
  String get accountsEdit => 'Edit account';

  @override
  String get accountsTotal => 'All accounts together';

  @override
  String get accountsBalance => 'Balance';

  @override
  String get accountsEmptyTitle => 'Where your money lies';

  @override
  String get accountsEmptyMessage =>
      'Add your bank accounts, cards and cash to see what is on them.';

  @override
  String get accountsNameHint => 'For example Checking account';

  @override
  String get accountsOpening => 'What was on it at the start';

  @override
  String get accountsOpeningDetail => 'Before the first entry you add in Vaelo.';

  @override
  String get accountsHas => 'Money';

  @override
  String get accountsOwes => 'Debt';

  @override
  String get accountsGone => 'Deleted account';

  @override
  String get accountsNoMoves => 'What is paid from or into this account shows up here.';

  @override
  String get accountsDeleteTitle => 'Delete this account?';

  @override
  String get accountsDeleteMessage => 'Its entries stay, but belong to no account any more.';

  @override
  String get transfersTitle => 'Transfers';

  @override
  String get transferNew => 'Transfer money';

  @override
  String get transferEdit => 'Edit transfer';

  @override
  String get transferFrom => 'From';

  @override
  String get transferTo => 'To';

  @override
  String transferWay(String from, String to) {
    return '$from to $to';
  }

  @override
  String transferFromName(String name) {
    return 'From $name';
  }

  @override
  String transferToName(String name) {
    return 'To $name';
  }

  @override
  String get transferSame => 'Choose two different accounts';

  @override
  String get transferNote => 'A transfer counts neither as income nor as an expense.';

  @override
  String get transferDeleteTitle => 'Delete this transfer?';

  @override
  String get statementTitle => 'Bank statement';

  @override
  String get statementImport => 'Import bank statement';

  @override
  String get statementImportDetail =>
      'Adds the payments in a file from your bank: CSV, OFX, QIF, CAMT or MT940';

  @override
  String get statementEmpty =>
      'No payments found. Choose a CSV, OFX, QIF, CAMT or MT940 file from your bank.';

  @override
  String get statementNothing => 'No payments with these columns';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new payments',
      one: '1 new payment',
      zero: 'No new payments',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count payments are already in Vaelo and are left out.',
      one: '1 payment is already in Vaelo and is left out.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count payments added',
      one: '1 payment added',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Columns in the file';

  @override
  String statementColumn(String number) {
    return 'Column $number';
  }

  @override
  String get statementOrder => 'Order in the date';

  @override
  String get statementDayFirst => 'Day, then month';

  @override
  String get statementMonthFirst => 'Month, then day';

  @override
  String get statementIncome => 'Separate column for income';

  @override
  String get statementPlus => 'Amounts without a minus';

  @override
  String get subsTitle => 'Subscriptions';

  @override
  String get subsNew => 'New subscription';

  @override
  String get subsEdit => 'Edit subscription';

  @override
  String get subsPerMonth => 'Per month';

  @override
  String get subsPerYear => 'Per year';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active subscriptions',
      one: '1 active subscription',
      zero: 'No active subscriptions',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Next: $name, $day';
  }

  @override
  String get subsUpcoming => 'Coming up';

  @override
  String get subsPaused => 'Paused';

  @override
  String get subsOver => 'Finished';

  @override
  String subsInstalment(String number, String total) {
    return '$number of $total';
  }

  @override
  String get subsEmptyTitle => 'Nothing renews yet';

  @override
  String get subsEmptyMessage =>
      'Add what you pay for regularly. Each renewal is booked as one expense on its due day.';

  @override
  String get subsFieldName => 'Name';

  @override
  String get subsFieldNameHint => 'For example Music streaming';

  @override
  String get subsFieldCycle => 'Billing cycle';

  @override
  String get subsWeekly => 'Weekly';

  @override
  String get subsMonthly => 'Monthly';

  @override
  String get subsQuarterly => 'Quarterly';

  @override
  String get subsYearly => 'Yearly';

  @override
  String get subsPerWeekShort => '/ week';

  @override
  String get subsPerMonthShort => '/ month';

  @override
  String get subsPerQuarterShort => '/ quarter';

  @override
  String get subsPerYearShort => '/ year';

  @override
  String get subsFieldStart => 'First payment';

  @override
  String get subsFieldStartDetail => 'Renewals before today are not booked';

  @override
  String get subsFieldNote => 'Note';

  @override
  String get subsFieldNoteHint => 'Plan, account or how to cancel';

  @override
  String get subsReminderDay => 'On the day';

  @override
  String get subsPause => 'Pause';

  @override
  String get subsResume => 'Resume';

  @override
  String get subsPausedToast => 'Paused. No renewals until you resume it.';

  @override
  String get subsResumedToast => 'Resumed';

  @override
  String get subsDeleteTitle => 'Delete this subscription?';

  @override
  String get subsDeleteMessage => 'Payments already booked stay in your history.';

  @override
  String subsRenews(String day) {
    return 'Renews $day';
  }

  @override
  String get subsBookedOnce =>
      'Renewals are added to your expenses automatically, exactly once.';

  @override
  String get subsIncome => 'Regular income';

  @override
  String get subsIncomeNew => 'New regular income';

  @override
  String get subsIncomeEdit => 'Edit regular income';

  @override
  String subsIncomeNext(String day) {
    return 'Next payment $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Delete this regular income?';

  @override
  String get calendarTitle => 'Calendar';

  @override
  String get calendarMonth => 'Month';

  @override
  String get calendarWeek => 'Week';

  @override
  String get calendarDay => 'Day';

  @override
  String get calendarPreviousDay => 'Previous day';

  @override
  String get calendarNextDay => 'Next day';

  @override
  String get calendarNewEvent => 'New event';

  @override
  String get calendarEditEvent => 'Edit event';

  @override
  String get calendarToday => 'Go to today';

  @override
  String get calendarEvents => 'Events';

  @override
  String get calendarFilterTasks => 'Tasks';

  @override
  String get calendarFilterHabits => 'Habits';

  @override
  String get calendarFilterGoals => 'Goals';

  @override
  String get calendarFilterMoney => 'Renewals';

  @override
  String get calendarNothing => 'Nothing planned';

  @override
  String get calendarNothingMessage => 'A free day. Enjoy it or fill it.';

  @override
  String get calendarUpcoming => 'Upcoming events';

  @override
  String get calendarNoUpcoming => 'No events in the next 60 days.';

  @override
  String get calendarFieldTitle => 'Title';

  @override
  String get calendarFieldTitleHint => 'What is happening?';

  @override
  String get calendarFieldAllDay => 'All day';

  @override
  String get calendarFieldStarts => 'Starts';

  @override
  String get calendarFieldEnds => 'Ends';

  @override
  String get calendarFieldLocation => 'Place';

  @override
  String get calendarFieldLocationHint => 'Where?';

  @override
  String get calendarFieldNotes => 'Notes';

  @override
  String get calendarFieldNotesHint => 'Anything to remember';

  @override
  String get calendarEndInvalid => 'The end is before the start';

  @override
  String get calendarDeleteTitle => 'Delete this event?';

  @override
  String get calendarDeleteMessage => 'The event and its reminder are removed.';

  @override
  String get calendarGoalDue => 'Goal target date';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Milestone of $goal';
  }

  @override
  String get calendarHabitDone => 'Done';

  @override
  String get calendarRenewal => 'Subscription renewal';

  @override
  String get calendarPreviousWeek => 'Previous week';

  @override
  String get calendarNextWeek => 'Next week';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'nothing planned',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'until $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Only $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day and later';
  }

  @override
  String get calendarDeleteAll => 'Every date';

  @override
  String get calendarFieldUntil => 'Repeat until';

  @override
  String get calendarSaveTitle => 'What should change?';

  @override
  String get focusTitle => 'Focus';

  @override
  String get focusToday => 'Focused today';

  @override
  String focusGoalOf(String goal) {
    return 'of $goal goal';
  }

  @override
  String get focusStart => 'Start focusing';

  @override
  String get focusPhaseFocus => 'Focus';

  @override
  String get focusPhaseShortBreak => 'Short break';

  @override
  String get focusPhaseLongBreak => 'Long break';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Round $round of $rounds';
  }

  @override
  String get focusPause => 'Pause';

  @override
  String get focusResume => 'Resume';

  @override
  String get focusFinish => 'Finish now';

  @override
  String get focusSkipBreak => 'Skip break';

  @override
  String get focusFinishTitle => 'Finish this session?';

  @override
  String focusFinishMessage(String minutes) {
    return 'The $minutes you focused so far are kept.';
  }

  @override
  String get focusFinishShortMessage =>
      'Less than a minute has passed, so nothing is recorded.';

  @override
  String get focusPausedState => 'Paused';

  @override
  String get focusReturn => 'Open session';

  @override
  String focusEndsAt(String time) {
    return 'Ends at $time';
  }

  @override
  String focusSince(String time) {
    return 'Since $time';
  }

  @override
  String get focusPlanTitle => 'Rhythm';

  @override
  String get focusPlanEdit => 'Adjust rhythm';

  @override
  String get focusFieldLength => 'Focus';

  @override
  String get focusFieldShortBreak => 'Short break';

  @override
  String get focusFieldLongBreak => 'Long break';

  @override
  String get focusFieldRounds => 'Rounds before a long break';

  @override
  String get focusFieldGoal => 'Daily goal';

  @override
  String get focusOpenEnded => 'Stopwatch';

  @override
  String get focusOpenEndedDetail => 'Counts up until you finish';

  @override
  String get focusPresets => 'Your rhythms';

  @override
  String get focusPresetName => 'Save this rhythm as …';

  @override
  String get focusAutoStart => 'Go on by itself';

  @override
  String get focusAutoStartDetail =>
      'Breaks and rounds follow without a tap while Vaelo is open';

  @override
  String get focusKeepAwake => 'Keep the screen on';

  @override
  String get focusKeepAwakeDetail => 'While the timer is running in front';

  @override
  String get focusTask => 'Working on';

  @override
  String get focusTaskNone => 'Nothing specific';

  @override
  String get focusTaskPick => 'What will you work on?';

  @override
  String get focusDoneTitle => 'Well done';

  @override
  String focusDoneMessage(String time) {
    return '$time of undivided attention.';
  }

  @override
  String get focusBreakDoneTitle => 'Refreshed?';

  @override
  String get focusBreakDoneMessage => 'Your break is over. Ready when you are.';

  @override
  String get focusStartShortBreak => 'Start short break';

  @override
  String get focusStartLongBreak => 'Start long break';

  @override
  String get focusStartNext => 'Start next round';

  @override
  String get focusLeave => 'Done for now';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'This week';

  @override
  String get focusGoalLine => 'Goal';

  @override
  String get focusHistory => 'Session history';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions',
      one: '1 session',
      zero: 'No sessions',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Add a session';

  @override
  String get focusSessionEdit => 'Edit session';

  @override
  String get focusSessionLength => 'Focused for';

  @override
  String get focusSessionAhead => 'This session would end in the future';

  @override
  String get focusAverage => 'Average per active day';

  @override
  String get focusBestDay => 'Best day';

  @override
  String get focusSessionFull => 'Completed';

  @override
  String get focusSessionPart => 'Ended early';

  @override
  String get focusDeleteTitle => 'Delete this session?';

  @override
  String get focusDeleteMessage => 'Its time and XP are removed.';

  @override
  String get focusEmptyTitle => 'Room to think';

  @override
  String get focusEmptyMessage => 'Pick one thing, start the timer, and let the rest wait.';

  @override
  String get focusExactTitle => 'Let the timer ring on time';

  @override
  String get focusExactMessage =>
      'Android may delay the end signal unless Vaelo is allowed to set exact alarms.';

  @override
  String get focusExactAllow => 'Allow';

  @override
  String get focusMinimize => 'Minimize';

  @override
  String get journalTitle => 'Journal';

  @override
  String get journalToday => 'How was today?';

  @override
  String get journalWrite => 'Write today\'s entry';

  @override
  String get journalContinue => 'Continue today\'s entry';

  @override
  String get journalSearch => 'Search your entries';

  @override
  String get journalMoodQuestion => 'How do you feel?';

  @override
  String get journalMoodRough => 'Rough';

  @override
  String get journalMoodLow => 'Low';

  @override
  String get journalMoodSteady => 'Steady';

  @override
  String get journalMoodGood => 'Good';

  @override
  String get journalMoodRadiant => 'Radiant';

  @override
  String get journalHighlight => 'Best moment of the day';

  @override
  String get journalHighlightHint => 'Something small counts too';

  @override
  String get journalRating => 'How did the day go overall?';

  @override
  String journalRatingValue(String rating) {
    return '$rating of 10';
  }

  @override
  String get journalQuestions => 'Three questions';

  @override
  String get journalOwnQuestions => 'Your own questions';

  @override
  String get journalOwnIntro => 'The journal asks these every day.';

  @override
  String get journalQuestionNew => 'New question';

  @override
  String get journalQuestionEdit => 'Edit question';

  @override
  String get journalQuestionHint => 'For example What made me laugh?';

  @override
  String get journalQuestionDrop => 'Stop asking';

  @override
  String get journalQuestionsAside => 'No longer asked';

  @override
  String get journalQuestionAgain => 'Ask again';

  @override
  String get journalVaeloQuestions => 'Questions from Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Three every day, always different ones';

  @override
  String get journalAnswerHint => 'Your answer';

  @override
  String get journalReflection => 'Anything else on your mind?';

  @override
  String get journalReflectionHint => 'Write freely. This stays on your device.';

  @override
  String get journalPromptGrateful => 'What are you grateful for today?';

  @override
  String get journalPromptLearned => 'What did you learn today?';

  @override
  String get journalPromptProud => 'What are you proud of today?';

  @override
  String get journalPromptChallenge => 'What was difficult, and how did you handle it?';

  @override
  String get journalPromptEnergy => 'What gave you energy, and what took it?';

  @override
  String get journalPromptKindness => 'Who was kind to you, or whom did you help?';

  @override
  String get journalPromptDifferently => 'What would you do differently?';

  @override
  String get journalPromptLookingForward => 'What are you looking forward to?';

  @override
  String get journalPromptLetGo => 'What can you let go of tonight?';

  @override
  String get journalEmptyTitle => 'Your story starts here';

  @override
  String get journalEmptyMessage =>
      'A few honest lines a day. Encrypted, and only on this device.';

  @override
  String get journalEntries => 'Entries';

  @override
  String get journalMonthEmpty => 'No entries in this month.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days in a row',
      one: '1 day in a row',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Delete this entry?';

  @override
  String get journalNoWords => 'Mood only';

  @override
  String get journalPrivate => 'Private. Never leaves this device.';

  @override
  String get journalFuture => 'This day has not come yet.';

  @override
  String get reviewTitle => 'Weekly review';

  @override
  String get reviewScore => 'Week score';

  @override
  String reviewScoreUp(String points) {
    return '$points points up from the week before';
  }

  @override
  String reviewScoreDown(String points) {
    return '$points points down from the week before';
  }

  @override
  String get reviewScoreSame => 'Same as the week before';

  @override
  String get reviewScoreNone =>
      'Not enough data yet. The score appears once you plan, track or focus.';

  @override
  String get reviewCompleted => 'Completed';

  @override
  String get reviewPostponed => 'Postponed';

  @override
  String get reviewHabitRate => 'Habits kept';

  @override
  String get reviewFocusTime => 'Focus time';

  @override
  String get reviewCompletedTasks => 'What you got done';

  @override
  String get reviewPostponedTasks => 'What moved on';

  @override
  String get reviewNoCompleted => 'No tasks finished this week.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'and $count more');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Habits';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done of $expected';
  }

  @override
  String get reviewGoals => 'Goals in motion';

  @override
  String reviewGoalChange(String before, String after) {
    return '$before to $after';
  }

  @override
  String get reviewNoGoals => 'No goal moved this week.';

  @override
  String get reviewMoney => 'Money';

  @override
  String get reviewMoneyNet => 'Left over';

  @override
  String get reviewMood => 'Average mood';

  @override
  String get reviewNotes => 'Your notes';

  @override
  String get reviewWins => 'What went well?';

  @override
  String get reviewWinsHint => 'Wins, big and small';

  @override
  String get reviewLessons => 'What do you take with you?';

  @override
  String get reviewLessonsHint => 'Something to keep, change or stop';

  @override
  String get reviewIntentions => 'Intentions for this week';

  @override
  String get reviewNextIntentions => 'Set for next week';

  @override
  String get reviewIntentionHint => 'One thing that matters';

  @override
  String get reviewIntentionRemove => 'Remove intention';

  @override
  String get reviewIntention => 'Intention';

  @override
  String get reviewNoIntentions => 'Nothing set for this week.';

  @override
  String get achTitle => 'Achievements';

  @override
  String achLevel(String level) {
    return 'Level $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP to level $level';
  }

  @override
  String get achBadges => 'Badges';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked of $total';
  }

  @override
  String get achGroupTasks => 'Getting things done';

  @override
  String get achGroupHabits => 'Habits';

  @override
  String get achGroupFocus => 'Focus';

  @override
  String get achGroupGoals => 'Goals';

  @override
  String get achGroupReflection => 'Reflection';

  @override
  String get achGroupConsistency => 'Consistency';

  @override
  String achProgress(String value, String target) {
    return '$value of $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Earned $day';
  }

  @override
  String get achLocked => 'Not earned yet';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Color worlds';

  @override
  String get achRewardsMessage => 'New levels unlock new colors for the whole app.';

  @override
  String achRewardLocked(String level) {
    return 'Unlocks at level $level';
  }

  @override
  String get achRewardApplied => 'Applied';

  @override
  String get achHistory => 'XP history';

  @override
  String get achHistoryEmpty => 'XP appears here as soon as you finish something.';

  @override
  String get achXpWeek => 'XP in the last 7 days';

  @override
  String get achSourceTask => 'Task completed';

  @override
  String get achSourceHabit => 'Habit kept';

  @override
  String get achSourceFocus => 'Focus session';

  @override
  String get achSourceGoal => 'Goal reached';

  @override
  String get achSourceMilestone => 'Milestone reached';

  @override
  String get achSourceJournal => 'Journal entry';

  @override
  String get achSourceReview => 'Weekly review';

  @override
  String get achSourceAchievement => 'Badge earned';

  @override
  String get achUnlockedTitle => 'Badge earned';

  @override
  String achLevelUpTitle(String level) {
    return 'Level $level';
  }

  @override
  String get achLevelUpMessage => 'Your steady work is showing.';

  @override
  String achLevelUpReward(String name) {
    return '$name is now available in Color worlds.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count badges earned',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'You have been busy. Find them all under Achievements.';

  @override
  String get achContinue => 'Continue';

  @override
  String get achView => 'View all';

  @override
  String get auraDawn => 'Dawn';

  @override
  String get auraTide => 'Tide';

  @override
  String get auraPolar => 'Polar';

  @override
  String get auraRosewood => 'Rosewood';

  @override
  String get auraMeadow => 'Meadow';

  @override
  String get auraTwilight => 'Twilight';

  @override
  String get auraSolar => 'Solar';

  @override
  String get badgeFirstStep => 'First step';

  @override
  String get badgeFirstStepInfo => 'Complete your first task';

  @override
  String get badgeSteadyHands => 'Steady hands';

  @override
  String get badgeSteadyHandsInfo => 'Complete 25 tasks';

  @override
  String get badgeCentury => 'Century';

  @override
  String get badgeCenturyInfo => 'Complete 100 tasks';

  @override
  String get badgeUnstoppable => 'Unstoppable';

  @override
  String get badgeUnstoppableInfo => 'Complete 500 tasks';

  @override
  String get badgeEyeOnTheBall => 'Eye on the ball';

  @override
  String get badgeEyeOnTheBallInfo => 'Complete 20 high priority tasks';

  @override
  String get badgeThreeInARow => 'Three in a row';

  @override
  String get badgeThreeInARowInfo => 'Complete a task on 3 days in a row';

  @override
  String get badgeWeekOfWins => 'Week of wins';

  @override
  String get badgeWeekOfWinsInfo => 'Complete a task on 7 days in a row';

  @override
  String get badgeMonthOfWins => 'Month of wins';

  @override
  String get badgeMonthOfWinsInfo => 'Complete a task on 30 days in a row';

  @override
  String get badgeSeedPlanted => 'Seed planted';

  @override
  String get badgeSeedPlantedInfo => 'Check off a habit for the first time';

  @override
  String get badgeWeekStreak => 'Rhythm';

  @override
  String get badgeWeekStreakInfo => 'Reach a habit streak of 7';

  @override
  String get badgeTakingRoot => 'Taking root';

  @override
  String get badgeTakingRootInfo => 'Reach a habit streak of 21';

  @override
  String get badgeSecondNature => 'Second nature';

  @override
  String get badgeSecondNatureInfo => 'Reach a habit streak of 66';

  @override
  String get badgeHundredCheckIns => 'One hundred times';

  @override
  String get badgeHundredCheckInsInfo => 'Check off habits 100 times';

  @override
  String get badgeDeepBreath => 'Deep breath';

  @override
  String get badgeDeepBreathInfo => 'Finish your first focus session';

  @override
  String get badgeInTheZone => 'In the zone';

  @override
  String get badgeInTheZoneInfo => 'Focus for 2 hours in one day';

  @override
  String get badgeTenHours => 'Ten hours deep';

  @override
  String get badgeTenHoursInfo => 'Focus for 10 hours in total';

  @override
  String get badgeFiftyHours => 'Master of quiet';

  @override
  String get badgeFiftyHoursInfo => 'Focus for 50 hours in total';

  @override
  String get badgeFirstMilestone => 'On the map';

  @override
  String get badgeFirstMilestoneInfo => 'Reach your first milestone';

  @override
  String get badgeSummit => 'Summit';

  @override
  String get badgeSummitInfo => 'Complete a goal';

  @override
  String get badgeMountainRange => 'Mountain range';

  @override
  String get badgeMountainRangeInfo => 'Complete 5 goals';

  @override
  String get badgeDearDiary => 'Dear diary';

  @override
  String get badgeDearDiaryInfo => 'Write your first journal entry';

  @override
  String get badgeHonestWeek => 'Honest week';

  @override
  String get badgeHonestWeekInfo => 'Write in your journal 7 days in a row';

  @override
  String get badgePenInHand => 'Pen in hand';

  @override
  String get badgePenInHandInfo => 'Write 25 notes';

  @override
  String get badgeLookingBack => 'Looking back';

  @override
  String get badgeLookingBackInfo => 'Write your first weekly review';

  @override
  String get badgeFourSundays => 'Four Sundays';

  @override
  String get badgeFourSundaysInfo => 'Write 4 weekly reviews';

  @override
  String get badgeLevelFive => 'Rising';

  @override
  String get badgeLevelFiveInfo => 'Reach level 5';

  @override
  String get badgeLevelTen => 'High noon';

  @override
  String get badgeLevelTenInfo => 'Reach level 10';

  @override
  String get badgeSaveTheDate => 'Save the date';

  @override
  String get badgeSaveTheDateInfo => 'Add your first event to the calendar';

  @override
  String get badgeWellPlanned => 'Well planned';

  @override
  String get badgeWellPlannedInfo => 'Add 25 events to the calendar';

  @override
  String get badgeEveryCoin => 'Every coin counts';

  @override
  String get badgeEveryCoinInfo => 'Record your first income or expense';

  @override
  String get badgeClearView => 'Clear view';

  @override
  String get badgeClearViewInfo => 'Record income or expenses on 30 different days';

  @override
  String get badgeInThePlus => 'In the black';

  @override
  String get badgeInThePlusInfo => 'Finish a month with more income than expenses';

  @override
  String get timelineTitle => 'Life timeline';

  @override
  String get timelineTasks => 'Tasks';

  @override
  String get timelineHabits => 'Habits';

  @override
  String get timelineGoals => 'Goals';

  @override
  String get timelineFocus => 'Focus';

  @override
  String get timelineJournal => 'Journal';

  @override
  String get timelineNotes => 'Notes';

  @override
  String get timelineMoney => 'Money';

  @override
  String get timelineBadges => 'Badges';

  @override
  String get timelineTaskDone => 'Completed a task';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Reached a streak of $days',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Reached a milestone';

  @override
  String get timelineGoal => 'Completed a goal';

  @override
  String timelineFocused(String time) {
    return 'Focused for $time';
  }

  @override
  String get timelineJournalWritten => 'Wrote in the journal';

  @override
  String get timelineNoteWritten => 'Wrote a note';

  @override
  String get timelineEvent => 'Event';

  @override
  String get timelineReview => 'Looked back on a week';

  @override
  String timelineMoneyIn(String amount) {
    return 'Received $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Spent $amount';
  }

  @override
  String get timelineBadge => 'Earned a badge';

  @override
  String get timelineEmptyTitle => 'Your line begins today';

  @override
  String get timelineEmptyMessage =>
      'Finished tasks, streaks, notes and milestones gather here.';

  @override
  String get timelineAllTime => 'All time';

  @override
  String get statsTitle => 'Statistics';

  @override
  String get statsDay => 'Day';

  @override
  String get statsWeek => 'Week';

  @override
  String get statsMonth => 'Month';

  @override
  String get statsYear => 'Year';

  @override
  String statsYearTitle(String year) {
    return 'Your $year';
  }

  @override
  String get statsYearBest => 'Strongest month';

  @override
  String get statsYearHabit => 'Most kept habit';

  @override
  String get statsScore => 'Productivity score';

  @override
  String get statsScoreInfo => 'How the score works';

  @override
  String get statsScoreExplain =>
      'The score weighs completed tasks (40), kept habits (30), focus against your goal (20) and journal days (10). Areas you do not use are left out, so they never pull it down.';

  @override
  String get statsNoData => 'Nothing recorded in this period';

  @override
  String get statsNoDataMessage => 'Plan a task, check off a habit or focus for a while.';

  @override
  String get statsGrowth => 'Growth over time';

  @override
  String get statsTasks => 'Tasks';

  @override
  String get statsTaskRate => 'Completion rate';

  @override
  String get statsTasksDone => 'Completed per day';

  @override
  String get statsTasksDoneMonth => 'Completed per month';

  @override
  String statsDoneOf(String done, String total) {
    return '$done of $total done';
  }

  @override
  String get statsHabits => 'Habits';

  @override
  String get statsHabitRate => 'Success rate';

  @override
  String statsHabitDone(String done, String expected) {
    return '$done of $expected kept';
  }

  @override
  String get statsFocus => 'Focus';

  @override
  String get statsFocusPerDay => 'Focused per day';

  @override
  String get statsFocusPerMonth => 'Focused per month';

  @override
  String get statsGoals => 'Goal progress';

  @override
  String get statsMoney => 'Money';

  @override
  String get statsMoneyPerDay => 'Spent per day';

  @override
  String get statsMood => 'Mood';

  @override
  String get statsPrevious => 'Previous period';

  @override
  String get statsNext => 'Next period';

  @override
  String statsPoints(String points) {
    return '$points pts';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points compared with the period before';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points compared with the period before';
  }

  @override
  String get statsVersusSame => 'No change from the period before';

  @override
  String get dashMorning => 'Good morning';

  @override
  String get dashAfternoon => 'Good afternoon';

  @override
  String get dashEvening => 'Good evening';

  @override
  String get dashNight => 'Good night';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'of today done';

  @override
  String get dashNothingPlanned => 'Nothing planned yet';

  @override
  String get dashClear => 'All done for today';

  @override
  String get dashArcLabel => 'Today\'s progress';

  @override
  String get dashAgenda => 'Up next';

  @override
  String get dashAgendaEmpty => 'Your day is open. Add what matters most.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count priorities',
      one: '1 priority',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Coming up';

  @override
  String get dashOverdue => 'Overdue';

  @override
  String get dashOverdueMove => 'Move all to today';

  @override
  String get dashOverdueMoved => 'Moved to today';

  @override
  String get dashHabits => 'Habits';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done of $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count habits were missed yesterday',
      one: '1 habit was missed yesterday',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Start with one small habit.';

  @override
  String get dashGoals => 'Goals';

  @override
  String get dashGoalsEmpty => 'What would you like to reach?';

  @override
  String get dashFocus => 'Focus today';

  @override
  String get dashFocusStart => 'Start';

  @override
  String get dashMoney => 'Money this month';

  @override
  String dashMoneySpent(String month) {
    return 'spent in $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Track the first expense of $month.';
  }

  @override
  String get dashMood => 'How are you?';

  @override
  String get dashReviewReady => 'Your weekly review is ready';

  @override
  String get dashReviewReadyMessage => 'See how the week went and set the next one up.';

  @override
  String get dashIntentions => 'This week\'s intentions';

  @override
  String get dashIntentionsEmpty => 'Choose what matters this week.';

  @override
  String get dashSpark => 'A thought for today';

  @override
  String get dashMemories => 'On this day';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months ago',
      one: '1 month ago',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count years ago',
      one: '1 year ago',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Customize Today';

  @override
  String get dashCustomizeMessage => 'Drag to reorder. Switch off what you do not need.';

  @override
  String get dashQuickTask => 'Task';

  @override
  String get dashQuickHabit => 'Habit';

  @override
  String get dashQuickGoal => 'Goal';

  @override
  String get dashQuickNote => 'Note';

  @override
  String get dashQuickExpense => 'Expense';

  @override
  String get dashQuickIncome => 'Income';

  @override
  String get dashQuickEvent => 'Event';

  @override
  String get dashQuickFocus => 'Focus';

  @override
  String get dashQuickJournal => 'Journal';

  @override
  String get dashCreateTitle => 'What is on your mind?';

  @override
  String get shareTitle => 'What should it become?';

  @override
  String get shareUnknown => 'Vaelo cannot open this file.';

  @override
  String get spark1 => 'One finished thing beats five started ones.';

  @override
  String get spark2 => 'Small steps, taken daily, turn into distance.';

  @override
  String get spark3 => 'Begin before you feel ready.';

  @override
  String get spark4 => 'Rest is part of the work, not a break from it.';

  @override
  String get spark5 => 'Do the hard thing while the day is young.';

  @override
  String get spark6 => 'What you repeat is what you become.';

  @override
  String get spark7 => 'Leave some room in the day for luck.';

  @override
  String get spark8 => 'Progress likes company. Pair a habit with something you already do.';

  @override
  String get spark9 => 'A clear plan is a kind of calm.';

  @override
  String get spark10 => 'You do not have to do it all. You have to do the next thing.';

  @override
  String get spark11 => 'Attention is the rarest gift. Give it to one thing.';

  @override
  String get spark12 => 'Yesterday is a lesson, not a sentence.';

  @override
  String get spark13 => 'Make it easy to start and hard to skip.';

  @override
  String get spark14 => 'Say no once, and you say yes to something better.';

  @override
  String get spark15 => 'Slow is smooth, and smooth gets there.';

  @override
  String get spark16 => 'Celebrate the ordinary days. They carry the rest.';

  @override
  String get spark17 => 'If it takes two minutes, let it take two minutes now.';

  @override
  String get spark18 => 'The sun rises quietly. So does good work.';

  @override
  String get spark19 => 'Finish the day and be done with it.';

  @override
  String get spark20 => 'Curiosity will take you further than pressure.';

  @override
  String get spark21 => 'Write it down, and your mind can let it go.';

  @override
  String get hubTitle => 'Spaces';

  @override
  String get hubPlan => 'Plan';

  @override
  String get hubReflect => 'Reflect';

  @override
  String get hubGrow => 'Grow';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count events today',
      one: '1 event today',
      zero: 'No events today',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active goals',
      one: '1 active goal',
      zero: 'No active goals',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes',
      one: '1 note',
      zero: 'No notes yet',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '$amount spent this month';
  }

  @override
  String hubFocus(String time) {
    return '$time today';
  }

  @override
  String get hubFocusRunning => 'Session running';

  @override
  String get hubJournalToday => 'Written today';

  @override
  String get hubJournalOpen => 'Nothing written today';

  @override
  String hubReview(String day) {
    return 'Week of $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Level $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Since $date';
  }

  @override
  String get hubStatistics => 'Reports and growth';

  @override
  String get hubSettings => 'Look, reminders, backup';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsName => 'Your name';

  @override
  String get settingsNameHint => 'How Vaelo greets you';

  @override
  String get settingsNameNone => 'Not set';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsPureBlack => 'Pure black';

  @override
  String get settingsPureBlackDetail => 'Saves power on OLED screens';

  @override
  String get settingsReducedEffects => 'Reduce effects';

  @override
  String get settingsReducedEffectsDetail => 'Less blur and motion, smoother on older phones';

  @override
  String get settingsCelebrations => 'Celebrations';

  @override
  String get settingsCelebrationsDetail => 'Shows a message for every new level and badge';

  @override
  String get settingsRegion => 'Language and region';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageName => 'English';

  @override
  String get settingsLanguageSystem => 'Same as device';

  @override
  String get settingsCurrency => 'Currency';

  @override
  String get settingsCurrencyDetail => 'Changes the symbol, amounts stay as they are';

  @override
  String get settingsOrganize => 'Organize';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsNotificationsOn => 'On';

  @override
  String get settingsNotificationsOff => 'Off';

  @override
  String get settingsData => 'Data and backup';

  @override
  String get settingsAbout => 'About Vaelo';

  @override
  String get settingsMore => 'More';

  @override
  String get settingsFirstWeekday => 'Weeks begin on';

  @override
  String get settingsDayHours => 'My day';

  @override
  String get settingsDayHoursDetail =>
      'The arc on Today runs from the first to the second time.';

  @override
  String get settingsSwipeRight => 'Swipe tasks right';

  @override
  String get settingsSwipeLeft => 'Swipe tasks left';

  @override
  String get settingsDayStart => 'My day begins at';

  @override
  String get settingsDayEnd => 'My day ends at';

  @override
  String get settingsLock => 'App lock';

  @override
  String get settingsLockDetail => 'Opens with your fingerprint, face or phone PIN';

  @override
  String get settingsLockMissing => 'Set up a screen lock for your phone first.';

  @override
  String get settingsLockAfter => 'Lock after';

  @override
  String get settingsHideButtons => 'No buttons on reminders';

  @override
  String get settingsHideButtonsDetail =>
      'Without opening the app, nobody can tick anything off or put it off.';

  @override
  String get settingsLockAtOnce => 'Immediately';

  @override
  String get settingsHide => 'Hide in recent apps';

  @override
  String get settingsHideDetail =>
      'Shows an empty card there. On Android 12 and older this also blocks screenshots.';

  @override
  String get settingsHideTitles => 'Hide titles in reminders and widgets';

  @override
  String get settingsHideTitlesDetail => 'They only say that something is due, not what.';

  @override
  String get settingsPromise => 'How your data is protected';

  @override
  String get notifTitle => 'Notifications';

  @override
  String get notifBlockedTitle => 'Notifications are off';

  @override
  String get notifBlockedMessage => 'Android currently does not let Vaelo notify you.';

  @override
  String get notifAllow => 'Allow';

  @override
  String get notifTopics => 'Remind me about';

  @override
  String get notifTopicTasks => 'Tasks';

  @override
  String get notifTopicHabits => 'Habits';

  @override
  String get notifTopicEvents => 'Events';

  @override
  String get notifTopicSubscriptions => 'Subscription renewals';

  @override
  String get notifTopicFocus => 'Focus sessions and breaks';

  @override
  String get notifTopicBudgets => 'Budgets that run low';

  @override
  String get notifTopicGoals => 'Goals and milestones';

  @override
  String get notifSummary => 'Overview of the day';

  @override
  String get notifSummaryDetail => 'What is planned, every day at this time';

  @override
  String get notifSnooze => 'Snooze for';

  @override
  String get notifSnoozeDetail => 'When you put a reminder off';

  @override
  String get notifAllDay => 'Time for all-day items';

  @override
  String get notifAllDayDetail => 'Tasks and events without a time, and renewals';

  @override
  String get notifExact => 'Exact timing';

  @override
  String get notifExactOn => 'Reminders ring to the minute';

  @override
  String get notifExactOff => 'Android may delay reminders by some minutes';

  @override
  String get notifLocal =>
      'Every reminder is created on this device. Nothing is sent over the internet.';

  @override
  String get notifJournalDetail => 'Every day, unless you have already written';

  @override
  String get notifReviewDetail => 'On the last day of the week';

  @override
  String get notifBackupDetail => '30 days after the last one';

  @override
  String get dataTitle => 'Data and backup';

  @override
  String get dataBackup => 'Backup';

  @override
  String get dataBackupCreate => 'Create backup';

  @override
  String get dataBackupPlain => 'Without a password, anyone who has the file can read it.';

  @override
  String get dataBackupSaved => 'Backup saved';

  @override
  String get dataRestore => 'Restore backup';

  @override
  String get dataRestoreDetail => 'Replaces what is on this device';

  @override
  String get dataRestoreParts => 'What should come back?';

  @override
  String get dataRestoreTitle => 'Restore this backup?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Backup from $date with $rows. Everything currently in Vaelo is replaced.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'What the backup from $date has for these parts replaces what is there now: $parts. Everything else stays as it is.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count records',
      one: '1 record',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Restore';

  @override
  String get dataRestored => 'Backup restored';

  @override
  String get dataExport => 'Export';

  @override
  String get dataExportDetail => 'CSV files for spreadsheets';

  @override
  String get dataExportTasks => 'Tasks';

  @override
  String get dataExportHabits => 'Habit records';

  @override
  String get dataExportMoney => 'Money entries';

  @override
  String get dataExportFocus => 'Focus sessions';

  @override
  String get dataExportSaved => 'File saved';

  @override
  String get dataExportPages => 'PDF or text files';

  @override
  String get dataExportNotesPhotos =>
      'Without photos. A single note can be saved together with its photos.';

  @override
  String get exportFormat => 'Save as';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Looks good on paper and on every screen';

  @override
  String get exportText => 'Text file';

  @override
  String get exportTextDetail => 'Only the words, opens everywhere';

  @override
  String get exportNothing => 'There is nothing to save yet.';

  @override
  String get calendarFileExport => 'Export calendar';

  @override
  String get calendarFileExportDetail => 'Events and open tasks for other calendar apps (.ics)';

  @override
  String get calendarFileImport => 'Import calendar';

  @override
  String get calendarFileImportDetail => 'Adds the events and tasks of an .ics file';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count entries?',
      one: 'Add 1 entry?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'What is already in Vaelo stays as it is.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries are already there and are left out.',
      one: '1 entry is already there and is left out.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count entries repeat in a way Vaelo does not know. Only their first dates are added.',
      one: '1 entry repeats in a way Vaelo does not know. Only its first date is added.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries added',
      one: '1 entry added',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'There is nothing new in this file.';

  @override
  String get calendarFileError => 'This file is not a calendar.';

  @override
  String get dataReset => 'Start over';

  @override
  String get dataResetAction => 'Delete all data';

  @override
  String get dataResetDetail => 'Clears every task, note, entry and setting';

  @override
  String get dataResetTitle => 'Delete everything?';

  @override
  String get dataResetMessage =>
      'All data in Vaelo is removed from this device for good. Create a backup first if you may need it.';

  @override
  String get dataResetAgainTitle => 'Are you sure?';

  @override
  String get dataResetAgainMessage => 'This is the last step. It cannot be undone.';

  @override
  String get dataResetConfirm => 'Delete all';

  @override
  String get dataErrorNotJson => 'This file is not a Vaelo backup.';

  @override
  String get dataErrorNewer =>
      'This backup comes from a newer version of Vaelo. Please update the app first.';

  @override
  String get dataErrorCorrupted => 'This backup is damaged. Your current data was not changed.';

  @override
  String get dataErrorSave => 'The file could not be saved.';

  @override
  String get dataErrorRead => 'The file could not be read.';

  @override
  String get dataErrorPassword => 'That password does not open this backup.';

  @override
  String get dataErrorTooLarge => 'This file is too large for Vaelo.';

  @override
  String get passwordField => 'Password';

  @override
  String get passwordRepeat => 'Repeat password';

  @override
  String get passwordShow => 'Show password';

  @override
  String get passwordHide => 'Hide password';

  @override
  String passwordShort(int count) {
    return 'Use at least $count characters';
  }

  @override
  String get passwordDiffers => 'The two passwords are different';

  @override
  String get dataBackupWithPassword => 'Save with password';

  @override
  String get dataBackupWithout => 'Save without password';

  @override
  String get dataBackupPasswordNote =>
      'The backup only opens with this password. Nobody can recover it, so keep it somewhere safe.';

  @override
  String get dataBackupNone => 'No backup yet';

  @override
  String dataBackupLast(String date) {
    return 'Last backup: $date';
  }

  @override
  String get autoBackup => 'Automatic backup';

  @override
  String get autoBackupOff => 'Saves a copy every day in a folder you choose';

  @override
  String autoBackupOn(String folder) {
    return 'Every day in “$folder”. Copies of the last days, weeks and months are kept.';
  }

  @override
  String get autoBackupFailed => 'The last copy could not be saved';

  @override
  String get autoBackupNow => 'Save a copy now';

  @override
  String get autoBackupChange => 'Change folder or password';

  @override
  String get autoBackupStop => 'Turn off';

  @override
  String get autoBackupStarted => 'Automatic backup is on';

  @override
  String get autoBackupFolderError =>
      'Vaelo cannot save anything in this folder. Please choose another one.';

  @override
  String get autoBackupToast =>
      'The automatic backup could not be saved. Please check the folder.';

  @override
  String get autoBackupLost => 'The automatic backup has stopped. Please set it up again.';

  @override
  String get dataPasswordTitle => 'This backup has a password';

  @override
  String get dataPasswordOpen => 'Open';

  @override
  String dataRestoreUndoNote(int days) {
    return 'You can undo this for $days days.';
  }

  @override
  String get dataUndoRestore => 'Undo the last restore';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Restored: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'What was in Vaelo before the restore comes back and replaces what is there now.';

  @override
  String get vaultAside => 'Data that could not be opened';

  @override
  String vaultAsideDetail(String day) {
    return 'Put aside: $day. Tap to try again.';
  }

  @override
  String get vaultAsideTitle => 'Bring this data back?';

  @override
  String get vaultAsideMessage => 'It replaces everything currently in Vaelo.';

  @override
  String get vaultAsideFailed => 'This data still cannot be opened.';

  @override
  String get dataSamples => 'Delete sample data';

  @override
  String get dataSamplesDetail => 'What you added or edited yourself stays';

  @override
  String get dataSamplesTitle => 'Delete the sample data?';

  @override
  String get dataSamplesMessage =>
      'Every sample you have not edited is deleted for good, with the XP and badges it earned. Your own things stay.';

  @override
  String get dataSamplesDone => 'Sample data deleted';

  @override
  String get searchHint => 'Search everything';

  @override
  String get searchIdleTitle => 'What are you looking for?';

  @override
  String get searchIdleMessage =>
      'Tasks, habits, goals, notes, events, money and journal in one place.';

  @override
  String get searchNothingMessage => 'Try a different or shorter word.';

  @override
  String get searchRecent => 'Recent searches';

  @override
  String get searchForget => 'Clear';

  @override
  String get widgetAllDone => 'Everything done for today';

  @override
  String get widgetFree => 'Nothing planned';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count things to do',
      one: '1 thing to do',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Open Vaelo to see your day';

  @override
  String get lockTitle => 'Vaelo is locked';

  @override
  String get lockOpen => 'Unlock';

  @override
  String get lockReason => 'Unlock Vaelo';

  @override
  String get lockGone => 'The app lock is off because this phone has no screen lock any more.';

  @override
  String get trashToast => 'Deleted';

  @override
  String get trashRestored => 'Restored';

  @override
  String get trashTitle => 'Recently deleted';

  @override
  String trashNote(int days) {
    return 'You can bring it back for $days days under Data and backup.';
  }

  @override
  String get trashDayTaken => 'There is already an entry for this day. Delete that one first.';

  @override
  String get trashEventGone =>
      'The event this date belongs to is gone. Bring that one back first.';

  @override
  String get trashEmptyAction => 'Empty';

  @override
  String get trashEmptyTitle => 'Nothing here';

  @override
  String trashEmptyMessage(int days) {
    return 'What you delete stays here for $days days before it is gone for good.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Deleted $day';
  }

  @override
  String get csvDate => 'Date';

  @override
  String get csvTitle => 'Title';

  @override
  String get csvDone => 'Done';

  @override
  String get csvDue => 'Due';

  @override
  String get csvPriority => 'Priority';

  @override
  String get csvCategory => 'Category';

  @override
  String get csvTags => 'Tags';

  @override
  String get csvHabit => 'Habit';

  @override
  String get csvCount => 'Count';

  @override
  String get csvTarget => 'Target';

  @override
  String get csvProgress => 'Progress in percent';

  @override
  String get csvRating => 'Rating';

  @override
  String get csvText => 'Text';

  @override
  String get csvType => 'Type';

  @override
  String get csvAmount => 'Amount';

  @override
  String get csvCurrency => 'Currency';

  @override
  String get csvDescription => 'Description';

  @override
  String get csvStart => 'Start';

  @override
  String get csvEnd => 'End';

  @override
  String get csvMinutes => 'Minutes';

  @override
  String get csvTask => 'Task';

  @override
  String get csvYes => 'yes';

  @override
  String get csvNo => 'no';

  @override
  String get aboutTitle => 'About';

  @override
  String get aboutTagline => 'Your day, in the right light.';

  @override
  String aboutVersion(String version, String build) {
    return 'Version $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo brings tasks, habits, goals, notes, money and focus together in one calm place. It works without an account and without the internet.';

  @override
  String get aboutPrivacy => 'Privacy';

  @override
  String get aboutLicenses => 'Open source licenses';

  @override
  String get errorsTitle => 'Error list';

  @override
  String get errorsNote =>
      'This list stays on your phone. It only names the place in the app where something went wrong and holds nothing you wrote. If you report a problem, you can save it and send it along.';

  @override
  String get errorsEmptyTitle => 'No errors';

  @override
  String get errorsEmptyMessage => 'If something goes wrong, it is written down here.';

  @override
  String get errorsClear => 'Clear list';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licenses',
      one: '1 license',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Free and open source under the MIT License';

  @override
  String get creditsTitle => 'Credits';

  @override
  String get creditsRole => 'Developer';

  @override
  String creditsText(String name) {
    return 'Vaelo was designed and developed by $name.';
  }

  @override
  String get creditsOpen => 'Open GitHub profile';

  @override
  String get creditsFailed => 'No app could open the link.';

  @override
  String get privacyTitle => 'Privacy';

  @override
  String get privacyIntro => 'Vaelo is built so that your life stays yours.';

  @override
  String get privacyLocalTitle => 'Everything stays here';

  @override
  String get privacyLocal =>
      'Your data is stored only on this device. There is no account, no server and no cloud.';

  @override
  String get privacyEncryptedTitle => 'Encrypted at rest';

  @override
  String get privacyEncrypted =>
      'The database is encrypted with a random key that the Android Keystore protects.';

  @override
  String get privacyOfflineTitle => 'No internet permission';

  @override
  String get privacyOffline => 'Vaelo cannot go online. No analytics, no ads, no tracking.';

  @override
  String get privacyRemindersTitle => 'Local reminders';

  @override
  String get privacyReminders =>
      'Notifications are created on your device and hide their content on the lock screen if you set Android to do so. For reminders and the widget, the titles to show are also kept outside the encrypted database, in a folder that other apps cannot read.';

  @override
  String get privacyBackupTitle => 'You decide about copies';

  @override
  String get privacyBackup =>
      'Data leaves Vaelo only when you create a backup, choose a folder for automatic backups, or save something as a file. Android\'s automatic cloud backup is switched off for this app.';

  @override
  String get welcomeTitle => 'Welcome to Vaelo';

  @override
  String get welcomeMessage =>
      'Tasks, habits, goals, notes, money and focus. One calm place, entirely on your phone.';

  @override
  String get welcomeStart => 'Get started';

  @override
  String get welcomePointOffline => 'Works without internet or account';

  @override
  String get welcomePointPrivate => 'Encrypted and only on this device';

  @override
  String get welcomePointTogether => 'Everything connected in one view';

  @override
  String get setupTitle => 'Make it yours';

  @override
  String get setupName => 'What should Vaelo call you?';

  @override
  String get setupNameHint => 'Your name (optional)';

  @override
  String get setupTheme => 'Which light do you prefer?';

  @override
  String get setupCurrency => 'Your currency';

  @override
  String get setupContinue => 'Continue';

  @override
  String get readyTitle => 'Ready when you are';

  @override
  String get readyMessage => 'Begin with a clean page, or look around with sample data first.';

  @override
  String get readyFresh => 'Start fresh';

  @override
  String get readySample => 'Explore with sample data';

  @override
  String get readySampleNote =>
      'You can delete the sample data any time under Settings, Data and backup.';

  @override
  String get readyRestore => 'I have a backup';

  @override
  String get readyLoading => 'Preparing your day…';

  @override
  String get sampleHabitWalk => 'Morning walk';

  @override
  String get sampleHabitRead => 'Read 20 pages';

  @override
  String get sampleHabitWater => 'Drink water';

  @override
  String get sampleHabitStrength => 'Strength training';

  @override
  String get sampleHabitMeditate => 'Meditate';

  @override
  String get sampleHabitPlan => 'Plan tomorrow';

  @override
  String get sampleGoalRun => 'Run 10 kilometers';

  @override
  String get sampleGoalRunInfo => 'Build up slowly, two easy runs and one long run a week.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Launch my portfolio';

  @override
  String get sampleGoalPortfolioInfo => 'A small site with five projects I am proud of.';

  @override
  String get sampleGoalPortfolioStep1 => 'Choose five projects';

  @override
  String get sampleGoalPortfolioStep2 => 'Write the case studies';

  @override
  String get sampleGoalPortfolioStep3 => 'Design the home page';

  @override
  String get sampleGoalPortfolioStep4 => 'Build and test on mobile';

  @override
  String get sampleGoalPortfolioStep5 => 'Publish and share';

  @override
  String get sampleGoalTrip => 'Save for Japan';

  @override
  String get sampleGoalTripInfo => 'Two weeks in spring: Tokyo, Kyoto and the coast.';

  @override
  String get sampleGoalPhoto => 'Finish the photography course';

  @override
  String get sampleGoalPhotoStep1 => 'Light and composition';

  @override
  String get sampleGoalPhotoStep2 => 'Street photography';

  @override
  String get sampleGoalPhotoStep3 => 'Final project';

  @override
  String get sampleTaskSlides => 'Finish the quarterly presentation';

  @override
  String get sampleTaskSlidesInfo => 'Keep it to ten slides. Lead with the customer story.';

  @override
  String get sampleTaskSlidesStep1 => 'Update the numbers';

  @override
  String get sampleTaskSlidesStep2 => 'Simplify the charts';

  @override
  String get sampleTaskSlidesStep3 => 'Rehearse once out loud';

  @override
  String get sampleTaskInbox => 'Answer three important emails';

  @override
  String get sampleTaskStandup => 'Team check-in';

  @override
  String get sampleTaskCase => 'Write the second case study';

  @override
  String get sampleTaskGroceries => 'Buy groceries for the week';

  @override
  String get sampleTaskPlants => 'Water the plants';

  @override
  String get sampleTaskCall => 'Call grandma';

  @override
  String get sampleTaskDentist => 'Book the car inspection';

  @override
  String get sampleTaskBill => 'Send the invoice';

  @override
  String get sampleTaskHero => 'Sketch the portfolio home page';

  @override
  String get sampleTaskShoes => 'Get new running shoes';

  @override
  String get sampleTaskHotel => 'Compare hotels in Kyoto';

  @override
  String get sampleTaskReport => 'Review the team report';

  @override
  String get sampleTaskPassport => 'Renew my passport';

  @override
  String get samplePast1 => 'Prepare the meeting agenda';

  @override
  String get samplePast2 => 'Clean up the desktop';

  @override
  String get samplePast3 => 'Pay the electricity bill';

  @override
  String get samplePast4 => 'Outline the blog post';

  @override
  String get samplePast5 => 'Fix the kitchen lamp';

  @override
  String get samplePast6 => 'Back up the photos';

  @override
  String get samplePast7 => 'Send feedback to the design team';

  @override
  String get samplePast8 => 'Pick up the parcel';

  @override
  String get samplePast9 => 'Plan the weekend trip';

  @override
  String get samplePast10 => 'Update the project timeline';

  @override
  String get samplePast11 => 'Tidy the workspace';

  @override
  String get samplePast12 => 'Learn ten new words';

  @override
  String get samplePast13 => 'Prepare lunch for tomorrow';

  @override
  String get samplePast14 => 'Write the release notes';

  @override
  String get samplePast15 => 'Return the library books';

  @override
  String get samplePast16 => 'Stretch for ten minutes';

  @override
  String get sampleTagDeep => 'deep work';

  @override
  String get sampleTagQuick => 'quick';

  @override
  String get sampleTagTravel => 'travel';

  @override
  String get sampleTagKitchen => 'kitchen';

  @override
  String get sampleNoteKyotoTitle => 'Kyoto in four days';

  @override
  String get sampleNoteKyoto =>
      'Start early\n• Fushimi Inari before eight\n• Tea in Uji on day two\n• Leave one afternoon without a plan\nThe quiet streets behind the temples are the best part.';

  @override
  String get sampleNoteIdeasTitle => 'Portfolio ideas';

  @override
  String get sampleNoteIdeas =>
      'Show the process, not only the result.\nOne page per project, one sentence that explains why it mattered.';

  @override
  String get sampleNoteMarketTitle => 'Weekend market';

  @override
  String get sampleNoteMarket1 => 'Tomatoes';

  @override
  String get sampleNoteMarket2 => 'Fresh basil';

  @override
  String get sampleNoteMarket3 => 'Sourdough bread';

  @override
  String get sampleNoteMarket4 => 'Olives';

  @override
  String get sampleNotePastaTitle => 'Lemon pasta';

  @override
  String get sampleNotePasta =>
      'Zest first, juice last. Save a cup of the pasta water and finish everything in the pan.';

  @override
  String get sampleNoteBooksTitle => 'Books to read';

  @override
  String get sampleNoteBooks1 => 'A novel set by the sea';

  @override
  String get sampleNoteBooks2 => 'Something about architecture';

  @override
  String get sampleNoteBooks3 => 'Essays for the train';

  @override
  String get sampleNoteMeetingTitle => 'Team workshop';

  @override
  String get sampleNoteMeeting =>
      'Decisions\n• Ship the new onboarding first\n• Test with five people before the end of the month';

  @override
  String get sampleNoteQuoteTitle => 'Worth remembering';

  @override
  String get sampleNoteQuote => 'Clarity comes from doing, not from thinking about doing.';

  @override
  String get sampleMoneySalary => 'Salary';

  @override
  String get sampleMoneyFreelance => 'Logo design';

  @override
  String get sampleMoneyRent => 'Rent';

  @override
  String get sampleMoneyMarket => 'Farmers market';

  @override
  String get sampleMoneySupermarket => 'Supermarket';

  @override
  String get sampleMoneyTrain => 'Train ticket';

  @override
  String get sampleMoneyFuel => 'Fuel';

  @override
  String get sampleMoneyCoffee => 'Coffee with a friend';

  @override
  String get sampleMoneyDinner => 'Dinner out';

  @override
  String get sampleMoneyLunch => 'Lunch at the corner place';

  @override
  String get sampleMoneyCinema => 'Cinema';

  @override
  String get sampleMoneyBooks => 'Bookshop';

  @override
  String get sampleMoneyPharmacy => 'Pharmacy';

  @override
  String get sampleMoneyShoes => 'Winter jacket';

  @override
  String get sampleSubMusic => 'Music streaming';

  @override
  String get sampleSubCloud => 'Cloud storage';

  @override
  String get sampleSubGym => 'Climbing gym';

  @override
  String get sampleSubMagazine => 'Design magazine';

  @override
  String get sampleAccountBank => 'Checking account';

  @override
  String get sampleAccountCash => 'Cash';

  @override
  String get sampleAccountSavings => 'Savings';

  @override
  String get sampleEventDinner => 'Dinner with Maya';

  @override
  String get sampleEventDinnerPlace => 'Little Garden';

  @override
  String get sampleEventWorkshop => 'Team workshop';

  @override
  String get sampleEventWorkshopPlace => 'Room 4';

  @override
  String get sampleEventDentist => 'Dentist';

  @override
  String get sampleEventTrip => 'Weekend in the mountains';

  @override
  String get sampleEventConcert => 'Open air concert';

  @override
  String get sampleDay1 => 'Coffee in the sun before anyone else was awake.';

  @override
  String get sampleDay2 => 'The presentation went better than expected.';

  @override
  String get sampleDay3 => 'A long call with an old friend.';

  @override
  String get sampleDay4 => 'Found the bug that had bothered us for a week.';

  @override
  String get sampleDay5 => 'Cooked something new, and it worked.';

  @override
  String get sampleDay6 => 'Ran further than ever before.';

  @override
  String get sampleDay7 => 'An evening without any screens.';

  @override
  String get sampleDay8 => 'Someone thanked me for a small thing I had forgotten.';

  @override
  String get sampleDay9 => 'The first page of a very good book.';

  @override
  String get sampleDay10 => 'Rain on the window and nowhere to be.';

  @override
  String get sampleReflection1 =>
      'Calm day. I noticed that I work better when the phone is in another room.';

  @override
  String get sampleReflection2 =>
      'Too many meetings, but the walk home put things back in place.';

  @override
  String get sampleReflection3 =>
      'I want to keep the mornings slow. They decide how the rest goes.';

  @override
  String get sampleAnswer1 => 'That there was enough time today.';

  @override
  String get sampleAnswer2 => 'Starting is most of the work.';

  @override
  String get sampleWin1 => 'Kept the walking streak and finished the presentation.';

  @override
  String get sampleWin2 => 'Three evenings of real focus on the portfolio.';

  @override
  String get sampleLesson1 => 'Plan fewer things on Mondays.';

  @override
  String get sampleLesson2 => 'Focus in the morning, meetings in the afternoon.';

  @override
  String get sampleIntention1 => 'Finish the second case study';

  @override
  String get sampleIntention2 => 'Two runs and one long walk';

  @override
  String get sampleIntention3 => 'One evening offline';
}

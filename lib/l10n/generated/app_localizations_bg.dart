// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Затвори';

  @override
  String get commonBack => 'Назад';

  @override
  String get commonCancel => 'Отказ';

  @override
  String get commonSave => 'Запази';

  @override
  String get commonDone => 'Готово';

  @override
  String get commonDelete => 'Изтрий';

  @override
  String get commonEdit => 'Редактирай';

  @override
  String get commonClear => 'Изчисти';

  @override
  String get commonUndo => 'Върни';

  @override
  String get commonRedo => 'Повтори';

  @override
  String get commonAdd => 'Добави';

  @override
  String get tasksDuplicate => 'Дублирай';

  @override
  String get commonNone => 'Няма';

  @override
  String get commonAll => 'Всички';

  @override
  String get commonMore => 'Още';

  @override
  String get commonSearch => 'Търси';

  @override
  String get commonFilter => 'Филтър';

  @override
  String get commonLoading => 'Зареждане';

  @override
  String get commonSeeAll => 'Виж всички';

  @override
  String get commonOff => 'Изключено';

  @override
  String get commonOn => 'Включено';

  @override
  String get commonDecrease => 'Намали';

  @override
  String get commonIncrease => 'Увеличи';

  @override
  String get commonRequired => 'Това поле е задължително';

  @override
  String get commonDiscardTitle => 'Отхвърляне на промените?';

  @override
  String get commonDiscardMessage => 'Промените тук няма да се запазят.';

  @override
  String get commonDiscard => 'Отхвърли';

  @override
  String get commonNoResults => 'Нищо не е намерено';

  @override
  String get commonNoResultsMessage => 'Опитайте с друга дума или по-малко филтри.';

  @override
  String get errorTitle => 'Не се получи';

  @override
  String get errorMessage => 'Данните ви са в безопасност на това устройство. Опитайте отново.';

  @override
  String get errorRetry => 'Опитай отново';

  @override
  String get vaultTitle => 'Vaelo не може да отвори данните ви';

  @override
  String get vaultMessage =>
      'Ключът, който пази данните ви, не можа да се прочете. Нищо не е изтрито. Често помага рестартиране на телефона.';

  @override
  String get vaultMessageKeyGone =>
      'Ключът, който пази данните ви, вече го няма, затова никой не може да ги отвори. Само резервно копие може да ги върне.';

  @override
  String get vaultMessageFull =>
      'На телефона няма повече място. Нищо не е изтрито. Освободете малко място и опитайте отново.';

  @override
  String get vaultMessageUpgrade =>
      'Данните ви не можаха да се подготвят за тази версия на Vaelo. Те са си там, точно както бяха. Рестартирайте телефона и опитайте отново.';

  @override
  String get vaultMessageOther =>
      'Нещо се обърка при отварянето на данните ви. Нищо не е изтрито. Често помага рестартиране на телефона.';

  @override
  String get vaultRetry => 'Опитай отново';

  @override
  String get saveFailed => 'Записването не успя. Опитайте отново.';

  @override
  String get saveRetrying => 'Още не е записано. Vaelo продължава да опитва.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count текста, които не бяха запазени, вече са бележки.',
      one: 'Текст, който не беше запазен, вече е бележка.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Данните, които не могат да се отворят, се изтриват и се заменят с копието от $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Данните, които не могат да се отворят, се оставят настрана за $days дни и се заменят с копието от $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'Данните, които не могат да се отворят, се изтриват завинаги и Vaelo започва празно.';

  @override
  String vaultResetAside(int days) {
    return 'Данните, които не могат да се отворят, се оставят настрана за $days дни и Vaelo започва празно. В Настройки → Данни и копие можете да опитате да ги отворите отново.';
  }

  @override
  String get dayToday => 'Днес';

  @override
  String get dayTomorrow => 'Утре';

  @override
  String get dayYesterday => 'Вчера';

  @override
  String get dayNextWeek => 'Другата седмица';

  @override
  String get timeAllDay => 'Цял ден';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes мин');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds сек');
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours ч');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours ч');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes мин');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => 'Изберете дата';

  @override
  String get pickerTime => 'Изберете час';

  @override
  String get pickerHour => 'Час';

  @override
  String get pickerMinute => 'Минута';

  @override
  String pickerUseTime(String time) {
    return 'Избери $time';
  }

  @override
  String get pickerPreviousMonth => 'Предишен месец';

  @override
  String get pickerNextMonth => 'Следващ месец';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Икона $_temp0';
  }

  @override
  String get hueDawn => 'Оранжево на зората';

  @override
  String get hueTide => 'Морско зелено';

  @override
  String get hueGold => 'Златно';

  @override
  String get hueSky => 'Небесносиньо';

  @override
  String get hueLeaf => 'Листно зелено';

  @override
  String get hueRose => 'Розово';

  @override
  String get hueIris => 'Виолетов ирис';

  @override
  String get hueClay => 'Глина';

  @override
  String get navToday => 'Днес';

  @override
  String get navTasks => 'Задачи';

  @override
  String get navHabits => 'Навици';

  @override
  String get navSpaces => 'Раздели';

  @override
  String get navCreate => 'Създай нещо ново';

  @override
  String get moduleCalendar => 'Календар';

  @override
  String get moduleGoals => 'Цели';

  @override
  String get moduleNotes => 'Бележки';

  @override
  String get moduleFinance => 'Пари';

  @override
  String get moduleFocus => 'Фокус';

  @override
  String get moduleJournal => 'Дневник';

  @override
  String get moduleReview => 'Преглед на седмицата';

  @override
  String get moduleAchievements => 'Постижения';

  @override
  String get moduleTimeline => 'Линия на живота';

  @override
  String get moduleStatistics => 'Статистика';

  @override
  String get moduleSettings => 'Настройки';

  @override
  String get categoryPersonal => 'Лично';

  @override
  String get categoryWork => 'Работа';

  @override
  String get categoryHome => 'Дом';

  @override
  String get categoryErrands => 'Задължения';

  @override
  String get categoryStudy => 'Учене';

  @override
  String get categoryHealth => 'Здраве';

  @override
  String get categoryMind => 'Ум';

  @override
  String get categoryMovement => 'Движение';

  @override
  String get categoryGrowth => 'Развитие';

  @override
  String get categoryCareer => 'Кариера';

  @override
  String get categoryWellbeing => 'Благополучие';

  @override
  String get categoryLearning => 'Обучение';

  @override
  String get categoryFinances => 'Финанси';

  @override
  String get categoryRelationships => 'Отношения';

  @override
  String get categoryIdeas => 'Идеи';

  @override
  String get categoryReference => 'Справки';

  @override
  String get categoryGroceries => 'Храна';

  @override
  String get categoryHousing => 'Жилище';

  @override
  String get categoryTransport => 'Транспорт';

  @override
  String get categoryDining => 'Хранене навън';

  @override
  String get categoryLeisure => 'Свободно време';

  @override
  String get categoryShopping => 'Покупки';

  @override
  String get categorySubscriptions => 'Абонаменти';

  @override
  String get categorySalary => 'Заплата';

  @override
  String get categoryFreelance => 'Фрийланс';

  @override
  String get categoryGifts => 'Подаръци';

  @override
  String get categoryOtherIncome => 'Други приходи';

  @override
  String get categoryNone => 'Без категория';

  @override
  String get categoryField => 'Категория';

  @override
  String get categoryNew => 'Нова категория';

  @override
  String get categoryEdit => 'Редактирай категория';

  @override
  String get categoryName => 'Име';

  @override
  String get categoryNameHint => 'Например Градина';

  @override
  String get categoryColor => 'Цвят';

  @override
  String get categoryIcon => 'Икона';

  @override
  String get categoryDeleteTitle => 'Изтриване на тази категория?';

  @override
  String get categoryDeleteMessage =>
      'Съдържанието остава и само губи категорията си. Бюджетът ѝ се премахва.';

  @override
  String get categoriesTitle => 'Категории';

  @override
  String get categoriesTasks => 'Задачи';

  @override
  String get categoriesHabits => 'Навици';

  @override
  String get categoriesGoals => 'Цели';

  @override
  String get categoriesNotes => 'Бележки';

  @override
  String get reminderField => 'Напомняне';

  @override
  String get reminderAdd => 'Добавяне на час';

  @override
  String get reminderNone => 'Без напомняне';

  @override
  String get reminderAtTime => 'Точно навреме';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минути по-рано',
      one: '$minutes минута по-рано',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа по-рано',
      one: '$hours час по-рано',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дни по-рано',
      one: '$days ден по-рано',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Да се разрешат ли известия?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo има нужда от вашето разрешение, за да ви напомня. Напомнянията се създават само на това устройство.';

  @override
  String get reminderPermissionAllow => 'Разреши';

  @override
  String get reminderBlocked => 'Известията на Vaelo са блокирани в настройките на Android.';

  @override
  String get reminderOpenSettings => 'Отвори настройките';

  @override
  String get tagsField => 'Етикети';

  @override
  String get tagsHint => 'Добави етикет';

  @override
  String tagsRemove(String name) {
    return 'Премахни етикета $name';
  }

  @override
  String get tagsEmptyTitle => 'Все още няма етикети';

  @override
  String get tagsEmptyMessage => 'Етикетите, които давате на задачи и бележки, се събират тук.';

  @override
  String get tagsPageDetail => 'Преименуване, обединяване или премахване';

  @override
  String get tagsEdit => 'Редактиране на етикет';

  @override
  String tagsMerge(String name) {
    return 'Обединяване с #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Всичко с #$tag получава вместо него #$name.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Премахване на #$name отвсякъде?';
  }

  @override
  String get tagsRemoveMessage => 'Самите задачи и бележки остават.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count задачи',
      one: '$count задача',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Това вече не е тук';

  @override
  String get commonMissingMessage =>
      'Може да е било изтрито. Върнете се назад, за да видите всичко останало.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Срок: $when';
  }

  @override
  String get notifyHabitBody => 'И малката крачка се брои. Започнете, когато сте готови.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Серията ви от $days дни очаква днешния.',
      one: 'Серията ви от $days ден очаква днешния.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name: скоро се подновява';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Бюджетът е изчерпан';

  @override
  String get notifyBudgetCloseTitle => 'Бюджетът почти свърши';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: този месец са похарчени $spent от $budget.';
  }

  @override
  String get notifyFocusDoneTitle => 'Сесията на фокус приключи';

  @override
  String get notifyFocusDoneBody => 'Браво. Време е за почивка.';

  @override
  String get notifyBreakDoneTitle => 'Почивката свърши';

  @override
  String get notifyBreakDoneBody => 'Готови ли сте за следващия рунд?';

  @override
  String get notifyFocusRunning => 'Във фокус';

  @override
  String get notifyBreakRunning => 'В почивка';

  @override
  String get notifyFocusLiveBody => 'Докоснете, за да се върнете във Vaelo.';

  @override
  String get channelTasks => 'Напомняния за задачи';

  @override
  String get channelHabits => 'Напомняния за навици';

  @override
  String get channelEvents => 'Напомняния за събития';

  @override
  String get channelSubscriptions => 'Подновяване на абонаменти';

  @override
  String get channelFocus => 'Фокус и почивки';

  @override
  String get channelFocusLive => 'Работещ таймер';

  @override
  String get channelBudgets => 'Предупреждения за бюджет';

  @override
  String get channelJournal => 'Напомняне за дневника';

  @override
  String get channelReview => 'Напомняне за прегледа на седмицата';

  @override
  String get channelBackup => 'Напомняне за копие';

  @override
  String get channelGoals => 'Напомняния за цели';

  @override
  String get channelSummary => 'Преглед на деня';

  @override
  String get notifyActionDone => 'Готово';

  @override
  String notifyActionSnooze(String time) {
    return 'След $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name: скоро постъпва';
  }

  @override
  String get notifyJournalTitle => 'Как мина денят?';

  @override
  String get notifyJournalBody => 'Няколко думи в дневника са достатъчни.';

  @override
  String get notifyReviewTitle => 'Време е да погледнете назад';

  @override
  String get notifyReviewBody => 'Седмицата Ви е готова за преглед.';

  @override
  String get notifyBackupTitle => 'Време е за копие';

  @override
  String get notifyBackupNever => 'Все още нямате копие.';

  @override
  String notifyBackupLast(String date) {
    return 'Последното Ви копие е от $date.';
  }

  @override
  String get notifySummaryTitle => 'Вашият ден';

  @override
  String get notifyHidden => 'Отворете Vaelo, за да го видите.';

  @override
  String get tasksTitle => 'Задачи';

  @override
  String get tasksViewToday => 'Днес';

  @override
  String get tasksViewUpcoming => 'Предстоящи';

  @override
  String get tasksViewOverdue => 'Просрочени';

  @override
  String get tasksViewAll => 'Отворени';

  @override
  String get tasksViewDone => 'Готови';

  @override
  String get tasksSearchHint => 'Търси задачи, етикети и стъпки';

  @override
  String get tasksQuickAdd => 'Добави задача за днес';

  @override
  String get tasksQuickAddAny => 'Добави задача';

  @override
  String tasksQuickHelp(String time) {
    return 'Напишете ден като „утре“, ритъм като „всеки понеделник“, час като $time, #дума за етикет или !, !! и !!! за приоритет';
  }

  @override
  String get tasksQuickDays =>
      'всеки, всяка, минал, миналия, миналата, следващия, следващата, другия, другата, черен, черния, разпети |  | днес | утре | вдругиден | понеделник, в понеделник | вторник, във вторник | сряда, в сряда | четвъртък, в четвъртък | петък, в петък | събота, в събота | неделя, в неделя';

  @override
  String get tasksQuickRepeats =>
      'всеки ден, ежедневно | всяка седмица, ежеседмично, седмично | всеки месец, ежемесечно, месечно | всяка година, ежегодно, годишно | всеки работен ден, в работни дни | всеки понеделник | всеки вторник | всяка сряда | всеки четвъртък | всеки петък | всяка събота | всяка неделя | на всеки # дни, всеки # дни | на всеки # седмици, всеки # седмици | на всеки # месеца, всеки # месеца';

  @override
  String tasksQuickAdded(String day) {
    return 'Задачата е добавена: $day';
  }

  @override
  String get tasksNew => 'Нова задача';

  @override
  String get tasksEdit => 'Редактирай задача';

  @override
  String get tasksFieldTitle => 'Заглавие';

  @override
  String get tasksFieldTitleHint => 'Какво трябва да се направи?';

  @override
  String get tasksFieldDescription => 'Описание';

  @override
  String get tasksFieldDescriptionHint => 'Подробности, връзки, контекст';

  @override
  String get tasksFieldPriority => 'Приоритет';

  @override
  String get tasksFieldDue => 'Краен срок';

  @override
  String get tasksFieldTime => 'Час';

  @override
  String get tasksFieldRepeat => 'Повтаряне';

  @override
  String get tasksFieldGoal => 'Цел';

  @override
  String get tasksFieldSteps => 'Стъпки';

  @override
  String get tasksNoGoal => 'Не е свързана с цел';

  @override
  String get tasksNoDate => 'Без дата';

  @override
  String get tasksNoTime => 'По всяко време';

  @override
  String get tasksStepHint => 'Добави стъпка';

  @override
  String get tasksStepRemove => 'Премахни стъпка';

  @override
  String get tasksPriorityNone => 'Няма';

  @override
  String get tasksPriorityLow => 'Нисък';

  @override
  String get tasksPriorityMedium => 'Среден';

  @override
  String get tasksPriorityHigh => 'Висок';

  @override
  String tasksPriorityLabel(String level) {
    return 'Приоритет: $level';
  }

  @override
  String get tasksRepeatNever => 'Не се повтаря';

  @override
  String get tasksRepeatDaily => 'Всеки ден';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На всеки $count дни',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Всяка седмица';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На всеки $count седмици',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Всеки месец';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На всеки $count месеца',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Всяка година';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На всеки $count години',
    );
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule: $days';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'wed': 'първа',
      'sat': 'първа',
      'sun': 'първа',
      'other': 'първи',
    });
    String _temp1 = intl.Intl.selectLogic(day, {
      'wed': 'втора',
      'sat': 'втора',
      'sun': 'втора',
      'other': 'втори',
    });
    String _temp2 = intl.Intl.selectLogic(day, {
      'wed': 'трета',
      'sat': 'трета',
      'sun': 'трета',
      'other': 'трети',
    });
    String _temp3 = intl.Intl.selectLogic(day, {
      'wed': 'четвърта',
      'sat': 'четвърта',
      'sun': 'четвърта',
      'other': 'четвърти',
    });
    String _temp4 = intl.Intl.selectLogic(day, {
      'wed': 'последна',
      'sat': 'последна',
      'sun': 'последна',
      'other': 'последен',
    });
    String _temp5 = intl.Intl.selectLogic(nth, {
      'first': '$_temp0 $name',
      'second': '$_temp1 $name',
      'third': '$_temp2 $name',
      'fourth': '$_temp3 $name',
      'other': '$_temp4 $name',
    });
    return '$_temp5';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return 'Ден $day';
  }

  @override
  String get tasksRepeatFromDone => 'след изпълнението';

  @override
  String get tasksRepeatUnitDay => 'Ден';

  @override
  String get tasksRepeatUnitWeek => 'Седмица';

  @override
  String get tasksRepeatUnitMonth => 'Месец';

  @override
  String get tasksRepeatUnitYear => 'Година';

  @override
  String get tasksRepeatEvery => 'Интервал';

  @override
  String get tasksRepeatWeekdays => 'В тези дни';

  @override
  String get tasksRepeatWhichDay => 'Кой ден';

  @override
  String get tasksRepeatAfterDone => 'Брой от изпълнението';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'Следващата дата зависи от деня, в който приключите, а не от планирания.';

  @override
  String get tasksRepeatEndDate => 'До дата';

  @override
  String get tasksRepeatEndTimes => 'Определен брой пъти';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пъти',
      one: 'Веднъж',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Не повтаряй';

  @override
  String get tasksComplete => 'Отбележи като готова';

  @override
  String get tasksReopen => 'Отвори отново';

  @override
  String get tasksCompletedToast => 'Готово. Чудесна работа.';

  @override
  String tasksCompletedNext(String day) {
    return 'Готово. Следващата: $day';
  }

  @override
  String get tasksPostponedToast => 'Преместена за утре';

  @override
  String get tasksDeleteTitle => 'Изтриване на тази задача?';

  @override
  String tasksSkippedToast(String day) {
    return 'Пропусната. Следващата: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'За днес няма повече';

  @override
  String get tasksEmptyTodayMessage =>
      'Насладете се на свободното време или планирайте нещо малко.';

  @override
  String get tasksEmptyUpcomingTitle => 'Пътят напред е свободен';

  @override
  String get tasksEmptyUpcomingMessage => 'Тук ще чакат задачи с по-късна дата.';

  @override
  String get tasksEmptyOverdueTitle => 'Всичко е наред';

  @override
  String get tasksEmptyOverdueMessage => 'Няма просрочени задачи.';

  @override
  String get tasksEmptyUndatedTitle => 'Всяка задача има дата';

  @override
  String get tasksEmptyUndatedMessage => 'Идеите и задачите за някой ден чакат тук без дата.';

  @override
  String get tasksEmptyAllTitle => 'Започнете с една задача';

  @override
  String get tasksEmptyAllMessage =>
      'Запишете какво ви е на ума. Подробностите могат да дойдат по-късно.';

  @override
  String get tasksEmptyDoneTitle => 'Още нищо не е завършено';

  @override
  String get tasksEmptyDoneMessage => 'Тук се събират завършените задачи.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done от $total стъпки';
  }

  @override
  String get tasksDetail => 'Задача';

  @override
  String tasksCompletedOn(String day) {
    return 'Завършена: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Създадена: $day';
  }

  @override
  String get tasksStartFocus => 'Фокусирай се върху това';

  @override
  String get tasksFilterTitle => 'Подреждане и филтър';

  @override
  String get tasksFilterReset => 'Изчисти филтрите';

  @override
  String filterRemove(String name) {
    return 'Премахване на филтър: $name';
  }

  @override
  String get tasksSavedFilters => 'Запазени филтри';

  @override
  String get tasksFilterName => 'Запазване на филтъра като…';

  @override
  String get tasksChange => 'Промяна';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count задачи са променени',
      one: '$count задача е променена',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Очаквано време';

  @override
  String get tasksNoPlanned => 'Без оценка';

  @override
  String get tasksSwipePostpone => 'Отлагане';

  @override
  String get tasksSwipeMove => 'Избор на друг ден';

  @override
  String get tasksSort => 'Подреди по';

  @override
  String get tasksSortOwn => 'Моя подредба';

  @override
  String get tasksSortDue => 'Краен срок';

  @override
  String get tasksSortPriority => 'Приоритет';

  @override
  String get tasksSortTitle => 'Заглавие';

  @override
  String get tasksSortNewest => 'Първо най-новите';

  @override
  String get tasksSelect => 'Избери задачи';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Избрани: $count');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Избери всички';

  @override
  String get tasksMove => 'Премести';

  @override
  String tasksMovedTo(String day) {
    return 'Нова дата: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count задачи са готови',
      one: '$count задача е готова',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Да се изтрият ли $count задачи?',
      one: 'Да се изтрие ли $count задача?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Просрочена';

  @override
  String get habitsTitle => 'Навици';

  @override
  String get habitsNew => 'Нов навик';

  @override
  String get habitsEdit => 'Редактирай навик';

  @override
  String get habitsDetail => 'Навик';

  @override
  String habitsProgressToday(String done, String total) {
    return 'Готови $done от $total';
  }

  @override
  String get habitsAllDone => 'Всички навици са изпълнени. Прекрасно.';

  @override
  String get habitsKeepGoing => 'По една малка крачка.';

  @override
  String get habitsNoneDue => 'Няма нищо за този ден.';

  @override
  String get habitsEmptyTitle => 'Отгледайте първия си навик';

  @override
  String get habitsEmptyMessage =>
      'Изберете нещо толкова малко, че да го правите и в най-лошия си ден.';

  @override
  String get habitsFieldName => 'Име';

  @override
  String get habitsFieldNameHint => 'Например Прочети 10 страници';

  @override
  String get habitsFieldDescription => 'Защо е важно';

  @override
  String get habitsFieldDescriptionHint => 'Причина, към която да се върнете';

  @override
  String get habitsFieldSchedule => 'Колко често';

  @override
  String get habitsFieldTarget => 'Пъти на ден';

  @override
  String get habitsFieldUnit => 'Единица';

  @override
  String get habitsFieldUnitHint => 'чаши, минути, страници…';

  @override
  String get habitsReachTarget => 'Попълни до целта';

  @override
  String get habitsFocusMinutes => 'Фокусът се брои в минути';

  @override
  String get habitsFocusMinutesDetail =>
      'Сесията на фокус добавя минутите си. Иначе се брои веднъж.';

  @override
  String get habitsFieldStart => 'Начална дата';

  @override
  String get habitsFieldReminder => 'Ежедневно напомняне';

  @override
  String get habitsFieldColor => 'Цвят';

  @override
  String get habitsFieldIcon => 'Икона';

  @override
  String get habitsScheduleDaily => 'Всеки ден';

  @override
  String get habitsScheduleWeekdays => 'Дни';

  @override
  String get habitsSchedulePerWeek => 'Седмично';

  @override
  String get habitsScheduleInterval => 'Друго';

  @override
  String get habitsScheduleTimesPerWeek => 'Пъти седмично';

  @override
  String get habitsScheduleEveryDays => 'През колко дни';

  @override
  String get habitsLabelDaily => 'Всеки ден';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пъти седмично',
      one: 'Веднъж седмично',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На всеки $count дни',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'Почивни дни';

  @override
  String get habitsLabelWorkdays => 'Делнични дни';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дни',
      one: '$count ден',
      zero: 'Още няма серия',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count седмици',
      one: '$count седмица',
      zero: 'Още няма серия',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Текуща серия';

  @override
  String get habitsStatBest => 'Най-добра серия';

  @override
  String get habitsStatMonth => 'Последните 30 дни';

  @override
  String get habitsStatWeek => 'Тази седмица';

  @override
  String get habitsStatTotal => 'Общо';

  @override
  String get habitsHistoryHint => 'Докоснете минал ден, за да го промените.';

  @override
  String get habitsWeeklyChart => 'Успех по седмици';

  @override
  String get habitsWeeklyChartLabel => 'Процент на успех за всяка от последните седмици';

  @override
  String habitsMark(String name) {
    return 'Отбележи като изпълнен: $name';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: днес $done от $total. Добави едно';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: днес $done от $total. Промени броя';
  }

  @override
  String habitsUnmark(String name) {
    return 'Изчисти за този ден: $name';
  }

  @override
  String get habitsArchive => 'Архивирай';

  @override
  String get habitsRestore => 'Възстанови';

  @override
  String get habitsArchived => 'Архивирани навици';

  @override
  String get habitsArchivedToast => 'Навикът е архивиран';

  @override
  String get habitsRestoredToast => 'Навикът е възстановен';

  @override
  String get habitsArchivedEmpty => 'Няма архивирани навици';

  @override
  String get habitsArchivedEmptyMessage =>
      'Архивираните навици почиват тук заедно с историята си.';

  @override
  String get habitsDeleteTitle => 'Изтриване на този навик?';

  @override
  String get habitsDeleteMessage =>
      'Изтрива се и цялата му история. Архивирайте го, ако искате да я запазите.';

  @override
  String get habitsDone => 'Изпълнено';

  @override
  String get habitsNotDone => 'Неизпълнено';

  @override
  String habitsWeekOf(String day) {
    return 'Седмицата от $day';
  }

  @override
  String get habitsReorder => 'Промени реда';

  @override
  String habitsPausedUntil(String day) {
    return 'На пауза до $day';
  }

  @override
  String get habitsPauseTitle => 'За колко време искате пауза?';

  @override
  String get habitsPauseOpen => 'Докато не го продължа';

  @override
  String get habitsPauseDetail => 'Серията Ви остава каквато е';

  @override
  String get goalsTitle => 'Цели';

  @override
  String get goalsNew => 'Нова цел';

  @override
  String get goalsEdit => 'Редактирай цел';

  @override
  String get goalsDetail => 'Цел';

  @override
  String get goalsActive => 'Активни';

  @override
  String get goalsCompleted => 'Постигнати';

  @override
  String get goalsShortTerm => 'Краткосрочна';

  @override
  String get goalsLongTerm => 'Дългосрочна';

  @override
  String get goalsEmptyTitle => 'Назовете следващия си връх';

  @override
  String get goalsEmptyMessage =>
      'Поставете цел, разделете я на етапи и гледайте как напредва.';

  @override
  String get goalsEmptyCompletedTitle => 'Архивът ви чака';

  @override
  String get goalsEmptyCompletedMessage => 'Тук се пазят постигнатите цели.';

  @override
  String get goalsFieldTitle => 'Заглавие';

  @override
  String get goalsFieldTitleHint => 'Например Пробягай полумаратон';

  @override
  String get goalsFieldDescription => 'Описание';

  @override
  String get goalsFieldDescriptionHint => 'Какво ще е различно, когато стигнете?';

  @override
  String get goalsFieldHorizon => 'Хоризонт';

  @override
  String get goalsFieldStart => 'Начало';

  @override
  String get goalsFieldEnd => 'Целева дата';

  @override
  String get goalsFieldNoEnd => 'Без край';

  @override
  String get goalsFieldTracking => 'Измервай напредъка по';

  @override
  String get goalsFieldTarget => 'Целева стойност';

  @override
  String get goalsFieldUnit => 'Единица';

  @override
  String get goalsFieldUnitHint => 'км, страници, …';

  @override
  String get goalsFieldMilestones => 'Етапи';

  @override
  String get goalsTrackMilestones => 'Етапи';

  @override
  String get goalsTrackTasks => 'Задачи';

  @override
  String get goalsTrackValue => 'Число';

  @override
  String get goalsMilestoneHint => 'Добави етап';

  @override
  String get goalsMilestoneRemove => 'Премахни етап';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done от $total етапа';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done от $total задачи';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value от $target';
  }

  @override
  String get goalsTargetInvalid => 'Въведете число, по-голямо от нула';

  @override
  String get goalsEndBeforeStart => 'Целевата дата е преди началото';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Остават $days дни',
      one: 'Остава $days ден',
      zero: 'Срокът е днес',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дни след срока',
      one: '$days ден след срока',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Обнови стойността';

  @override
  String get goalsCurrentValue => 'Текуща стойност';

  @override
  String get goalsComplete => 'Завърши целта';

  @override
  String get goalsReopen => 'Отвори целта отново';

  @override
  String goalsCompletedOn(String day) {
    return 'Постигната: $day';
  }

  @override
  String get goalsReadyTitle => 'Успяхте';

  @override
  String get goalsReadyMessage =>
      'Всичко е направено. Завършете целта, за да остане в архива ви.';

  @override
  String get goalsLinkedTasks => 'Свързани задачи';

  @override
  String get goalsAddTask => 'Добави задача';

  @override
  String get goalsNoTasks => 'Още няма задачи. Добавете следващата стъпка.';

  @override
  String get goalsNoMilestones => 'Още няма етапи. Редактирайте целта, за да добавите.';

  @override
  String get goalsChart => 'Напредък във времето';

  @override
  String get goalsDeleteTitle => 'Изтриване на тази цел?';

  @override
  String get goalsDeleteMessage => 'Етапите ѝ се изтриват. Свързаните задачи остават.';

  @override
  String get goalsCelebrate => 'Целта е постигната. Искаше се характер.';

  @override
  String get goalsLinkedHabits => 'Свързани навици';

  @override
  String get goalsNoHabits =>
      'Свържете навици, когато ги редактирате, и всеки изпълнен ден се брои тук.';

  @override
  String get goalsTargetSame => 'Началото и целта не може да са еднакви';

  @override
  String get goalsFieldTimes => 'Изпълнени дни до целта';

  @override
  String get goalsHabitsHint => 'Всеки ден, в който изпълните свързан навик, се брои за един.';

  @override
  String get goalsFieldStartValue => 'Начална стойност';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done от $total дни';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, надолу до $target';
  }

  @override
  String get notesTitle => 'Бележки';

  @override
  String get notesNew => 'Нова бележка';

  @override
  String get notesNewChecklist => 'Нов списък';

  @override
  String get notesActive => 'Бележки';

  @override
  String get notesFavorites => 'Любими';

  @override
  String get notesArchived => 'Архив';

  @override
  String get notesSearchHint => 'Търси бележки и етикети';

  @override
  String get notesPinned => 'Закачени';

  @override
  String get notesOthers => 'Всичко останало';

  @override
  String get notesSortEdited => 'Последно променени';

  @override
  String get notesEmptyTitle => 'Тиха страница';

  @override
  String get notesEmptyMessage =>
      'Идеи, списъци и неща, които си струва да се запазят. Vaelo записва, докато пишете.';

  @override
  String get notesEmptyFavorites => 'Още няма любими';

  @override
  String get notesEmptyFavoritesMessage => 'Докоснете звездата в бележка, за да ви е подръка.';

  @override
  String get notesEmptyArchive => 'Архивът е празен';

  @override
  String get notesEmptyArchiveMessage => 'Прибраните бележки могат да се намерят тук.';

  @override
  String get notesTitleHint => 'Заглавие';

  @override
  String get notesBodyHint => 'Започнете да пишете…';

  @override
  String get notesItemHint => 'Добави елемент';

  @override
  String get notesItemRemove => 'Премахни елемент';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Премахване на $count готови елемента',
      one: 'Премахване на $count готов елемент',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента са премахнати',
      one: '$count елемент е премахнат',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Готовите елементи отиват най-долу';

  @override
  String get notesToChecklist => 'Превръщане в списък';

  @override
  String get notesToText => 'Превръщане в текст';

  @override
  String get notesNowChecklist => 'Бележката вече е списък';

  @override
  String get notesNowText => 'Списъкът вече е текст';

  @override
  String get notesMakeTask => 'Превръщане в задача';

  @override
  String get notesMakeTasks => 'Превръщане на елементи в задачи';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count задачи са добавени',
      one: '$count задача е добавена',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Няма неотметнати елементи';

  @override
  String get notesUntitled => 'Без заглавие';

  @override
  String notesEditedAt(String when) {
    return 'Променена: $when';
  }

  @override
  String get notesSaving => 'Записване…';

  @override
  String get notesPin => 'Закачи';

  @override
  String get notesUnpin => 'Откачи';

  @override
  String get notesFavorite => 'Добави към любими';

  @override
  String get notesUnfavorite => 'Премахни от любими';

  @override
  String get notesArchive => 'Архивирай';

  @override
  String get notesUnarchive => 'Извади от архива';

  @override
  String get notesArchivedToast => 'Бележката е архивирана';

  @override
  String get notesRestoredToast => 'Бележката е възстановена';

  @override
  String get notesDetails => 'Подробности';

  @override
  String get notesColor => 'Цвят';

  @override
  String get notesNoColor => 'Без цвят';

  @override
  String get notesDeleteTitle => 'Изтриване на тази бележка?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done от $total';
  }

  @override
  String get notesFormatBold => 'Удебелен';

  @override
  String get notesFormatItalic => 'Курсив';

  @override
  String get notesFormatUnderline => 'Подчертан';

  @override
  String get notesFormatStrike => 'Зачертан';

  @override
  String get notesFormatHighlight => 'Маркиран';

  @override
  String get notesFormatHeading => 'Заглавие';

  @override
  String get notesFormatBullets => 'Списък с точки';

  @override
  String get notesSaveAs => 'Запази като файл';

  @override
  String get notesPhotosAdd => 'Добави снимки';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Снимка $number от $count';
  }

  @override
  String get notesPhotoRemoved => 'Снимката е изтрита';

  @override
  String photosFull(String count) {
    return 'Тук се побират най-много $count снимки';
  }

  @override
  String get notesPhotosFailed => 'Снимките не можаха да се добавят';

  @override
  String get notesFormatQuote => 'Цитат';

  @override
  String get financeTitle => 'Пари';

  @override
  String get financeAdd => 'Нов запис';

  @override
  String get financeEdit => 'Редактирай запис';

  @override
  String get financeNet => 'Остават този месец';

  @override
  String get financeNetPast => 'Остатък';

  @override
  String get financeIncome => 'Приход';

  @override
  String get financeExpense => 'Разход';

  @override
  String get financeExpenses => 'Разходи';

  @override
  String get financeIncomes => 'Приходи';

  @override
  String get financeOverallBudget => 'Целият месец';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return 'Похарчени $spent от $budget';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'Остават $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Включва $amount, останали от миналия месец';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Включва $amount, останали от предишни месеци';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount над бюджета';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name: месечният бюджет е надхвърлен с $amount.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name: бюджетът е почти изчерпан. Остават $amount.';
  }

  @override
  String get financeBudgets => 'Бюджети';

  @override
  String get financeBudgetsEdit => 'Редактирай';

  @override
  String get financeBudgetsEmpty =>
      'Задайте месечен лимит и Vaelo ще ви каже, когато стане тясно.';

  @override
  String get financeBudgetsSet => 'Задай бюджети';

  @override
  String get financeBudgetsIntro =>
      'Лимитите важат за всеки месец. Оставете полето празно, ако не искате лимит.';

  @override
  String get financeMonthStart => 'Месецът започва на';

  @override
  String get financeMonthStartDetail =>
      'Например в деня на заплатата. Всички суми за месеца се броят от него.';

  @override
  String get financeCarryOver => 'Прехвърляй остатъка';

  @override
  String get financeCarryOverDetail =>
      'Каквото е останало от бюджета миналия месец, се добавя към този.';

  @override
  String get financeCarryLast => 'Само от миналия месец';

  @override
  String get financeCarryAll => 'Натрупва се всеки месец';

  @override
  String financeBudgetField(String name) {
    return 'Месечен лимит: $name';
  }

  @override
  String get financeBudgetRemove => 'Премахни лимита';

  @override
  String get financeNoLimit => 'Без лимит';

  @override
  String get financeCategories => 'Къде отидоха';

  @override
  String get financeOther => 'Други';

  @override
  String get financeTrend => 'Разходи по месеци';

  @override
  String get financeRecent => 'Последни записи';

  @override
  String get financeHistory => 'История';

  @override
  String get financeHistorySearch => 'Търси в описанията';

  @override
  String get financeEmptyTitle => 'Чисто начало';

  @override
  String get financeEmptyMessage =>
      'Добавяйте какво влиза и какво излиза. Месецът се събира сам.';

  @override
  String get financeFieldAmount => 'Сума';

  @override
  String get financeAmountInvalid => 'Въведете сума, по-голяма от нула';

  @override
  String get financeFieldDescription => 'Описание';

  @override
  String get financeFieldDescriptionHint => 'За какво беше?';

  @override
  String get financeFieldDay => 'Дата';

  @override
  String get financeFieldStarred => 'Важно';

  @override
  String get financeFieldStarredDetail => 'Вижда се и на линията на живота ви';

  @override
  String get financeFromSubscription => 'Записано от абонамент';

  @override
  String get financeDeleteTitle => 'Изтриване на този запис?';

  @override
  String get financeDeleteMessage => 'Изчезва от всички суми.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Подновявания, които още предстоят този месец: $amount';
  }

  @override
  String get entryPartAdd => 'Отделяне на част';

  @override
  String get entryPartAddDetail => 'Например сапунът сред хранителните стоки';

  @override
  String get entryPartsTooMuch => 'Частите са повече от сумата';

  @override
  String get entryReceipt => 'Касова бележка';

  @override
  String get rulesTitle => 'Правила за категории';

  @override
  String get rulesIntro =>
      'Плащанията от банката Ви с тези думи сами получават категорията си.';

  @override
  String get rulesNew => 'Ново правило';

  @override
  String get rulesWords => 'Думи в плащането';

  @override
  String get rulesWordsHint => 'Например име на магазин';

  @override
  String get rangeAny => 'По всяко време';

  @override
  String get rangeOwn => 'Избор на дни';

  @override
  String get rangeFirst => 'Първи ден';

  @override
  String get rangeLast => 'Последен ден';

  @override
  String get accountsTitle => 'Сметки';

  @override
  String get accountsField => 'Сметка';

  @override
  String get accountsNone => 'Без сметка';

  @override
  String get accountsNew => 'Нова сметка';

  @override
  String get accountsEdit => 'Редактирай сметка';

  @override
  String get accountsTotal => 'Всички сметки заедно';

  @override
  String get accountsBalance => 'Наличност';

  @override
  String get accountsEmptyTitle => 'Къде са парите ви';

  @override
  String get accountsEmptyMessage =>
      'Добавете банковите си сметки, картите и парите в брой, за да виждате колко има в тях.';

  @override
  String get accountsNameHint => 'Например Разплащателна сметка';

  @override
  String get accountsOpening => 'Колко имаше в началото';

  @override
  String get accountsOpeningDetail => 'Преди първия запис, който добавяте във Vaelo.';

  @override
  String get accountsHas => 'Пари';

  @override
  String get accountsOwes => 'Дълг';

  @override
  String get accountsGone => 'Изтрита сметка';

  @override
  String get accountsNoMoves =>
      'Тук се показва какво излиза от тази сметка и какво влиза в нея.';

  @override
  String get accountsDeleteTitle => 'Изтриване на тази сметка?';

  @override
  String get accountsDeleteMessage => 'Записите ѝ остават, но вече не са към никоя сметка.';

  @override
  String get transfersTitle => 'Преводи';

  @override
  String get transferNew => 'Преведи пари';

  @override
  String get transferEdit => 'Редактирай превод';

  @override
  String get transferFrom => 'От';

  @override
  String get transferTo => 'Към';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return 'От $name';
  }

  @override
  String transferToName(String name) {
    return 'Към $name';
  }

  @override
  String get transferSame => 'Изберете две различни сметки';

  @override
  String get transferNote => 'Преводът не се брои нито за приход, нито за разход.';

  @override
  String get transferDeleteTitle => 'Изтриване на този превод?';

  @override
  String get statementTitle => 'Банково извлечение';

  @override
  String get statementImport => 'Импортирай извлечение';

  @override
  String get statementImportDetail =>
      'Добавя плащанията от файл от банката Ви: CSV, OFX, QIF, CAMT или MT940';

  @override
  String get statementEmpty =>
      'Не са намерени плащания. Изберете файл CSV, OFX, QIF, CAMT или MT940 от банката си.';

  @override
  String get statementNothing => 'Няма плащания с тези колони';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нови плащания',
      one: '$count ново плащане',
      zero: 'Няма нови плащания',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count плащания вече са във Vaelo и се пропускат.',
      one: '$count плащане вече е във Vaelo и се пропуска.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавени са $count плащания',
      one: 'Добавено е $count плащане',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Колони във файла';

  @override
  String statementColumn(String number) {
    return 'Колона $number';
  }

  @override
  String get statementOrder => 'Ред в датата';

  @override
  String get statementDayFirst => 'Ден, после месец';

  @override
  String get statementMonthFirst => 'Месец, после ден';

  @override
  String get statementIncome => 'Отделна колона за приходи';

  @override
  String get statementPlus => 'Суми без минус';

  @override
  String get subsTitle => 'Абонаменти';

  @override
  String get subsNew => 'Нов абонамент';

  @override
  String get subsEdit => 'Редактирай абонамент';

  @override
  String get subsPerMonth => 'На месец';

  @override
  String get subsPerYear => 'На година';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count активни абонамента',
      one: '$count активен абонамент',
      zero: 'Няма активни абонаменти',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Следващ: $name, $day';
  }

  @override
  String get subsUpcoming => 'Скоро';

  @override
  String get subsPaused => 'На пауза';

  @override
  String get subsOver => 'Приключило';

  @override
  String subsInstalment(String number, String total) {
    return '$number от $total';
  }

  @override
  String get subsEmptyTitle => 'Още нищо не се подновява';

  @override
  String get subsEmptyMessage =>
      'Добавете какво плащате редовно. Всяко подновяване се записва като един разход в деня си.';

  @override
  String get subsFieldName => 'Име';

  @override
  String get subsFieldNameHint => 'Например Музикална услуга';

  @override
  String get subsFieldCycle => 'Период на плащане';

  @override
  String get subsWeekly => 'Седмично';

  @override
  String get subsMonthly => 'Месечно';

  @override
  String get subsQuarterly => 'Тримесечно';

  @override
  String get subsYearly => 'Годишно';

  @override
  String get subsPerWeekShort => '/ седмица';

  @override
  String get subsPerMonthShort => '/ месец';

  @override
  String get subsPerQuarterShort => '/ тримесечие';

  @override
  String get subsPerYearShort => '/ година';

  @override
  String get subsFieldStart => 'Първо плащане';

  @override
  String get subsFieldStartDetail => 'Подновявания преди днес не се записват';

  @override
  String get subsFieldNote => 'Бележка';

  @override
  String get subsFieldNoteHint => 'План, профил или как се отказва';

  @override
  String get subsReminderDay => 'В същия ден';

  @override
  String get subsPause => 'Пауза';

  @override
  String get subsResume => 'Продължи';

  @override
  String get subsPausedToast => 'На пауза. Няма подновявания, докато не го продължите.';

  @override
  String get subsResumedToast => 'Продължен';

  @override
  String get subsDeleteTitle => 'Изтриване на този абонамент?';

  @override
  String get subsDeleteMessage => 'Вече записаните плащания остават в историята.';

  @override
  String subsRenews(String day) {
    return 'Подновява се: $day';
  }

  @override
  String get subsBookedOnce => 'Подновяванията се добавят към разходите сами, точно веднъж.';

  @override
  String get subsIncome => 'Редовен приход';

  @override
  String get subsIncomeNew => 'Нов редовен приход';

  @override
  String get subsIncomeEdit => 'Редактирай редовен приход';

  @override
  String subsIncomeNext(String day) {
    return 'Следващо плащане: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Изтриване на този редовен приход?';

  @override
  String get calendarTitle => 'Календар';

  @override
  String get calendarMonth => 'Месец';

  @override
  String get calendarWeek => 'Седмица';

  @override
  String get calendarDay => 'Ден';

  @override
  String get calendarPreviousDay => 'Предишен ден';

  @override
  String get calendarNextDay => 'Следващ ден';

  @override
  String get calendarNewEvent => 'Ново събитие';

  @override
  String get calendarEditEvent => 'Редактирай събитие';

  @override
  String get calendarToday => 'Към днес';

  @override
  String get calendarEvents => 'Събития';

  @override
  String get calendarFilterTasks => 'Задачи';

  @override
  String get calendarFilterHabits => 'Навици';

  @override
  String get calendarFilterGoals => 'Цели';

  @override
  String get calendarFilterMoney => 'Подновявания';

  @override
  String get calendarNothing => 'Няма планове';

  @override
  String get calendarNothingMessage => 'Свободен ден. Насладете му се или го запълнете.';

  @override
  String get calendarUpcoming => 'Предстоящи събития';

  @override
  String get calendarNoUpcoming => 'Няма събития през следващите 60 дни.';

  @override
  String get calendarFieldTitle => 'Заглавие';

  @override
  String get calendarFieldTitleHint => 'Какво ще се случи?';

  @override
  String get calendarFieldAllDay => 'Цял ден';

  @override
  String get calendarFieldStarts => 'Начало';

  @override
  String get calendarFieldEnds => 'Край';

  @override
  String get calendarFieldLocation => 'Място';

  @override
  String get calendarFieldLocationHint => 'Къде?';

  @override
  String get calendarFieldNotes => 'Бележки';

  @override
  String get calendarFieldNotesHint => 'Нещо за запомняне';

  @override
  String get calendarEndInvalid => 'Краят е преди началото';

  @override
  String get calendarDeleteTitle => 'Изтриване на това събитие?';

  @override
  String get calendarDeleteMessage => 'Събитието и напомнянето му се премахват.';

  @override
  String get calendarGoalDue => 'Целева дата';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Етап от $goal';
  }

  @override
  String get calendarHabitDone => 'Изпълнено';

  @override
  String get calendarRenewal => 'Подновяване на абонамент';

  @override
  String get calendarPreviousWeek => 'Предишна седмица';

  @override
  String get calendarNextWeek => 'Следваща седмица';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записа',
      one: '$count запис',
      zero: 'няма планове',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'до $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Само $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day и по-късно';
  }

  @override
  String get calendarDeleteAll => 'Всички дати';

  @override
  String get calendarFieldUntil => 'Повтаряй до';

  @override
  String get calendarSaveTitle => 'Какво да се промени?';

  @override
  String get focusTitle => 'Фокус';

  @override
  String get focusToday => 'Фокус днес';

  @override
  String focusGoalOf(String goal) {
    return 'цел: $goal';
  }

  @override
  String get focusStart => 'Започни';

  @override
  String get focusPhaseFocus => 'Фокус';

  @override
  String get focusPhaseShortBreak => 'Кратка почивка';

  @override
  String get focusPhaseLongBreak => 'Дълга почивка';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Рунд $round от $rounds';
  }

  @override
  String get focusPause => 'Пауза';

  @override
  String get focusResume => 'Продължи';

  @override
  String get focusFinish => 'Приключи сега';

  @override
  String get focusSkipBreak => 'Пропусни почивката';

  @override
  String get focusFinishTitle => 'Приключване на тази сесия?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Времето досега се запазва: $minutes.';
  }

  @override
  String get focusFinishShortMessage => 'Мина по-малко от минута, затова нищо не се записва.';

  @override
  String get focusPausedState => 'На пауза';

  @override
  String get focusReturn => 'Отвори сесията';

  @override
  String focusEndsAt(String time) {
    return 'Край в $time';
  }

  @override
  String focusSince(String time) {
    return 'От $time';
  }

  @override
  String get focusPlanTitle => 'Ритъм';

  @override
  String get focusPlanEdit => 'Настрой ритъма';

  @override
  String get focusFieldLength => 'Фокус';

  @override
  String get focusFieldShortBreak => 'Кратка почивка';

  @override
  String get focusFieldLongBreak => 'Дълга почивка';

  @override
  String get focusFieldRounds => 'Рундове преди дълга почивка';

  @override
  String get focusFieldGoal => 'Дневна цел';

  @override
  String get focusOpenEnded => 'Хронометър';

  @override
  String get focusOpenEndedDetail => 'Брои нагоре, докато приключите';

  @override
  String get focusPresets => 'Вашите ритми';

  @override
  String get focusPresetName => 'Запазване на ритъма като…';

  @override
  String get focusAutoStart => 'Продължавай автоматично';

  @override
  String get focusAutoStartDetail =>
      'Почивките и рундовете се редуват без докосване, докато Vaelo е отворено';

  @override
  String get focusKeepAwake => 'Не гаси екрана';

  @override
  String get focusKeepAwakeDetail => 'Докато таймерът работи на екрана';

  @override
  String get focusTask => 'Работите по';

  @override
  String get focusTaskNone => 'Нищо конкретно';

  @override
  String get focusTaskPick => 'По какво ще работите?';

  @override
  String get focusDoneTitle => 'Браво';

  @override
  String focusDoneMessage(String time) {
    return '$time пълно внимание.';
  }

  @override
  String get focusBreakDoneTitle => 'По-добре ли е?';

  @override
  String get focusBreakDoneMessage => 'Почивката ви свърши. Започнете, когато сте готови.';

  @override
  String get focusStartShortBreak => 'Започни кратка почивка';

  @override
  String get focusStartLongBreak => 'Започни дълга почивка';

  @override
  String get focusStartNext => 'Започни следващия рунд';

  @override
  String get focusLeave => 'Засега стига';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Тази седмица';

  @override
  String get focusGoalLine => 'Цел';

  @override
  String get focusHistory => 'История на сесиите';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сесии',
      one: '$count сесия',
      zero: 'Няма сесии',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Добавяне на сесия';

  @override
  String get focusSessionEdit => 'Редактиране на сесия';

  @override
  String get focusSessionLength => 'Време на фокус';

  @override
  String get focusSessionAhead => 'Тази сесия би завършила в бъдещето';

  @override
  String get focusAverage => 'Средно за активен ден';

  @override
  String get focusBestDay => 'Най-добър ден';

  @override
  String get focusSessionFull => 'Завършена';

  @override
  String get focusSessionPart => 'Приключена по-рано';

  @override
  String get focusDeleteTitle => 'Изтриване на тази сесия?';

  @override
  String get focusDeleteMessage => 'Времето и XP от нея се премахват.';

  @override
  String get focusEmptyTitle => 'Място за мисли';

  @override
  String get focusEmptyMessage =>
      'Изберете едно нещо, пуснете таймера и оставете другото да почака.';

  @override
  String get focusExactTitle => 'Нека таймерът звъни навреме';

  @override
  String get focusExactMessage =>
      'Android може да забави сигнала за край, ако Vaelo няма право да задава точни аларми.';

  @override
  String get focusExactAllow => 'Разреши';

  @override
  String get focusMinimize => 'Смали';

  @override
  String get journalTitle => 'Дневник';

  @override
  String get journalToday => 'Как мина денят?';

  @override
  String get journalWrite => 'Напиши за днес';

  @override
  String get journalContinue => 'Продължи написаното за днес';

  @override
  String get journalSearch => 'Търси в записите';

  @override
  String get journalMoodQuestion => 'Как се чувствате?';

  @override
  String get journalMoodRough => 'Зле';

  @override
  String get journalMoodLow => 'Тъжно';

  @override
  String get journalMoodSteady => 'Спокойно';

  @override
  String get journalMoodGood => 'Добре';

  @override
  String get journalMoodRadiant => 'Чудесно';

  @override
  String get journalHighlight => 'Най-хубавият миг от деня';

  @override
  String get journalHighlightHint => 'И малкото нещо се брои';

  @override
  String get journalRating => 'Как мина денят като цяло?';

  @override
  String journalRatingValue(String rating) {
    return '$rating от 10';
  }

  @override
  String get journalQuestions => 'Три въпроса';

  @override
  String get journalOwnQuestions => 'Вашите собствени въпроси';

  @override
  String get journalOwnIntro => 'Дневникът ги задава всеки ден.';

  @override
  String get journalQuestionNew => 'Нов въпрос';

  @override
  String get journalQuestionEdit => 'Редактиране на въпрос';

  @override
  String get journalQuestionHint => 'Например: Какво ме разсмя?';

  @override
  String get journalQuestionDrop => 'Без повече питане';

  @override
  String get journalQuestionsAside => 'Вече не се задават';

  @override
  String get journalQuestionAgain => 'Питане отново';

  @override
  String get journalVaeloQuestions => 'Въпроси от Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Три всеки ден, винаги различни';

  @override
  String get journalAnswerHint => 'Вашият отговор';

  @override
  String get journalReflection => 'Има ли още нещо на ума ви?';

  @override
  String get journalReflectionHint => 'Пишете свободно. Остава на вашето устройство.';

  @override
  String get journalPromptGrateful => 'За какво сте благодарни днес?';

  @override
  String get journalPromptLearned => 'Какво научихте днес?';

  @override
  String get journalPromptProud => 'С какво се гордеете днес?';

  @override
  String get journalPromptChallenge => 'Какво беше трудно и как се справихте?';

  @override
  String get journalPromptEnergy => 'Какво ви даде сили и какво ви ги отне?';

  @override
  String get journalPromptKindness => 'Кой беше мил с вас или на кого помогнахте?';

  @override
  String get journalPromptDifferently => 'Какво бихте направили различно?';

  @override
  String get journalPromptLookingForward => 'Какво очаквате с радост?';

  @override
  String get journalPromptLetGo => 'Какво можете да пуснете тази вечер?';

  @override
  String get journalEmptyTitle => 'Историята ви започва тук';

  @override
  String get journalEmptyMessage =>
      'Няколко честни реда на ден. Шифровани и само на това устройство.';

  @override
  String get journalEntries => 'Записи';

  @override
  String get journalMonthEmpty => 'Няма записи този месец.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дни подред',
      one: '$days ден подред',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Изтриване на този запис?';

  @override
  String get journalNoWords => 'Само настроение';

  @override
  String get journalPrivate => 'Лично. Никога не напуска това устройство.';

  @override
  String get journalFuture => 'Този ден още не е дошъл.';

  @override
  String get reviewTitle => 'Преглед на седмицата';

  @override
  String get reviewScore => 'Резултат за седмицата';

  @override
  String reviewScoreUp(String points) {
    return 'С $points точки повече от предната седмица';
  }

  @override
  String reviewScoreDown(String points) {
    return 'С $points точки по-малко от предната седмица';
  }

  @override
  String get reviewScoreSame => 'Същият като предната седмица';

  @override
  String get reviewScoreNone =>
      'Още няма достатъчно данни. Резултатът се появява, щом планирате, отмятате или се фокусирате.';

  @override
  String get reviewCompleted => 'Завършени';

  @override
  String get reviewPostponed => 'Отложени';

  @override
  String get reviewHabitRate => 'Навици';

  @override
  String get reviewFocusTime => 'Време на фокус';

  @override
  String get reviewCompletedTasks => 'Какво свършихте';

  @override
  String get reviewPostponedTasks => 'Какво се премести';

  @override
  String get reviewNoCompleted => 'Няма завършени задачи тази седмица.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'и още $count');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Навици';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done от $expected';
  }

  @override
  String get reviewGoals => 'Цели в движение';

  @override
  String reviewGoalChange(String before, String after) {
    return 'От $before до $after';
  }

  @override
  String get reviewNoGoals => 'Нито една цел не помръдна тази седмица.';

  @override
  String get reviewMoney => 'Пари';

  @override
  String get reviewMoneyNet => 'Остатък';

  @override
  String get reviewMood => 'Средно настроение';

  @override
  String get reviewNotes => 'Вашите бележки';

  @override
  String get reviewWins => 'Какво мина добре?';

  @override
  String get reviewWinsHint => 'Победи, големи и малки';

  @override
  String get reviewLessons => 'Какво взимате със себе си?';

  @override
  String get reviewLessonsHint => 'Нещо за запазване, промяна или спиране';

  @override
  String get reviewIntentions => 'Намерения за седмицата';

  @override
  String get reviewNextIntentions => 'Задай за другата седмица';

  @override
  String get reviewIntentionHint => 'Едно нещо, което има значение';

  @override
  String get reviewIntentionRemove => 'Премахни намерение';

  @override
  String get reviewIntention => 'Намерение';

  @override
  String get reviewNoIntentions => 'Нищо не е зададено за тази седмица.';

  @override
  String get achTitle => 'Постижения';

  @override
  String achLevel(String level) {
    return 'Ниво $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP до ниво $level';
  }

  @override
  String get achBadges => 'Значки';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked от $total';
  }

  @override
  String get achGroupTasks => 'Свършени неща';

  @override
  String get achGroupHabits => 'Навици';

  @override
  String get achGroupFocus => 'Фокус';

  @override
  String get achGroupGoals => 'Цели';

  @override
  String get achGroupReflection => 'Размисъл';

  @override
  String get achGroupConsistency => 'Постоянство';

  @override
  String achProgress(String value, String target) {
    return '$value от $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Спечелена: $day';
  }

  @override
  String get achLocked => 'Още не е спечелена';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Светове от цвят';

  @override
  String get achRewardsMessage => 'Новите нива отключват нови цветове за цялото приложение.';

  @override
  String achRewardLocked(String level) {
    return 'От ниво $level';
  }

  @override
  String get achRewardApplied => 'Избран';

  @override
  String get achHistory => 'История на XP';

  @override
  String get achHistoryEmpty => 'XP се появяват тук, щом завършите нещо.';

  @override
  String get achXpWeek => 'XP за последните 7 дни';

  @override
  String get achSourceTask => 'Завършена задача';

  @override
  String get achSourceHabit => 'Изпълнен навик';

  @override
  String get achSourceFocus => 'Сесия на фокус';

  @override
  String get achSourceGoal => 'Постигната цел';

  @override
  String get achSourceMilestone => 'Постигнат етап';

  @override
  String get achSourceJournal => 'Запис в дневника';

  @override
  String get achSourceReview => 'Преглед на седмицата';

  @override
  String get achSourceAchievement => 'Спечелена значка';

  @override
  String get achUnlockedTitle => 'Спечелена значка';

  @override
  String achLevelUpTitle(String level) {
    return 'Ниво $level';
  }

  @override
  String get achLevelUpMessage => 'Постоянната ви работа си личи.';

  @override
  String achLevelUpReward(String name) {
    return '$name вече е достъпен в Светове от цвят.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count спечелени значки',
      one: '$count спечелена значка',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Не сте стояли без работа. Вижте ги всички в Постижения.';

  @override
  String get achContinue => 'Продължи';

  @override
  String get achView => 'Виж всички';

  @override
  String get auraDawn => 'Зора';

  @override
  String get auraTide => 'Прилив';

  @override
  String get auraPolar => 'Сияние';

  @override
  String get auraRosewood => 'Палисандър';

  @override
  String get auraMeadow => 'Поляна';

  @override
  String get auraTwilight => 'Здрач';

  @override
  String get auraSolar => 'Слънце';

  @override
  String get badgeFirstStep => 'Първа крачка';

  @override
  String get badgeFirstStepInfo => 'Завършете първата си задача';

  @override
  String get badgeSteadyHands => 'Сигурна ръка';

  @override
  String get badgeSteadyHandsInfo => 'Завършете 25 задачи';

  @override
  String get badgeCentury => 'Стотица';

  @override
  String get badgeCenturyInfo => 'Завършете 100 задачи';

  @override
  String get badgeUnstoppable => 'Неудържимо';

  @override
  String get badgeUnstoppableInfo => 'Завършете 500 задачи';

  @override
  String get badgeEyeOnTheBall => 'Поглед в целта';

  @override
  String get badgeEyeOnTheBallInfo => 'Завършете 20 задачи с висок приоритет';

  @override
  String get badgeThreeInARow => 'Три подред';

  @override
  String get badgeThreeInARowInfo => 'Завършете задача 3 дни подред';

  @override
  String get badgeWeekOfWins => 'Седмица на победи';

  @override
  String get badgeWeekOfWinsInfo => 'Завършете задача 7 дни подред';

  @override
  String get badgeMonthOfWins => 'Месец на победи';

  @override
  String get badgeMonthOfWinsInfo => 'Завършете задача 30 дни подред';

  @override
  String get badgeSeedPlanted => 'Посято семе';

  @override
  String get badgeSeedPlantedInfo => 'Отметнете навик за първи път';

  @override
  String get badgeWeekStreak => 'Ритъм';

  @override
  String get badgeWeekStreakInfo => 'Стигнете серия от 7 с навик';

  @override
  String get badgeTakingRoot => 'Пуска корени';

  @override
  String get badgeTakingRootInfo => 'Стигнете серия от 21 с навик';

  @override
  String get badgeSecondNature => 'Втора природа';

  @override
  String get badgeSecondNatureInfo => 'Стигнете серия от 66 с навик';

  @override
  String get badgeHundredCheckIns => 'Сто пъти';

  @override
  String get badgeHundredCheckInsInfo => 'Отметнете навици 100 пъти';

  @override
  String get badgeDeepBreath => 'Дълбок дъх';

  @override
  String get badgeDeepBreathInfo => 'Завършете първата си сесия на фокус';

  @override
  String get badgeInTheZone => 'В потока';

  @override
  String get badgeInTheZoneInfo => 'Фокусирайте се 2 часа за един ден';

  @override
  String get badgeTenHours => 'Десет часа дълбочина';

  @override
  String get badgeTenHoursInfo => 'Фокусирайте се общо 10 часа';

  @override
  String get badgeFiftyHours => 'Майстор на тишината';

  @override
  String get badgeFiftyHoursInfo => 'Фокусирайте се общо 50 часа';

  @override
  String get badgeFirstMilestone => 'На картата';

  @override
  String get badgeFirstMilestoneInfo => 'Стигнете първия си етап';

  @override
  String get badgeSummit => 'Връх';

  @override
  String get badgeSummitInfo => 'Постигнете цел';

  @override
  String get badgeMountainRange => 'Планинска верига';

  @override
  String get badgeMountainRangeInfo => 'Постигнете 5 цели';

  @override
  String get badgeDearDiary => 'Мило дневниче';

  @override
  String get badgeDearDiaryInfo => 'Направете първия си запис в дневника';

  @override
  String get badgeHonestWeek => 'Честна седмица';

  @override
  String get badgeHonestWeekInfo => 'Пишете в дневника 7 дни подред';

  @override
  String get badgePenInHand => 'С перо в ръка';

  @override
  String get badgePenInHandInfo => 'Напишете 25 бележки';

  @override
  String get badgeLookingBack => 'Поглед назад';

  @override
  String get badgeLookingBackInfo => 'Напишете първия си преглед на седмицата';

  @override
  String get badgeFourSundays => 'Четири недели';

  @override
  String get badgeFourSundaysInfo => 'Напишете 4 прегледа на седмицата';

  @override
  String get badgeLevelFive => 'Нагоре';

  @override
  String get badgeLevelFiveInfo => 'Стигнете ниво 5';

  @override
  String get badgeLevelTen => 'Точно по пладне';

  @override
  String get badgeLevelTenInfo => 'Стигнете ниво 10';

  @override
  String get badgeSaveTheDate => 'Запазена дата';

  @override
  String get badgeSaveTheDateInfo => 'Добавете първото си събитие в календара';

  @override
  String get badgeWellPlanned => 'Добре планирано';

  @override
  String get badgeWellPlannedInfo => 'Добавете 25 събития в календара';

  @override
  String get badgeEveryCoin => 'Всяка стотинка е важна';

  @override
  String get badgeEveryCoinInfo => 'Запишете първия си приход или разход';

  @override
  String get badgeClearView => 'Ясна картина';

  @override
  String get badgeClearViewInfo => 'Записвайте приходи или разходи в 30 различни дни';

  @override
  String get badgeInThePlus => 'На плюс';

  @override
  String get badgeInThePlusInfo => 'Завършете месец с повече приходи, отколкото разходи';

  @override
  String get timelineTitle => 'Линия на живота';

  @override
  String get timelineTasks => 'Задачи';

  @override
  String get timelineHabits => 'Навици';

  @override
  String get timelineGoals => 'Цели';

  @override
  String get timelineFocus => 'Фокус';

  @override
  String get timelineJournal => 'Дневник';

  @override
  String get timelineNotes => 'Бележки';

  @override
  String get timelineMoney => 'Пари';

  @override
  String get timelineBadges => 'Значки';

  @override
  String get timelineTaskDone => 'Завършена задача';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Достигната серия от $days дни',
      one: 'Достигната серия от $days ден',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Достигнат етап';

  @override
  String get timelineGoal => 'Постигната цел';

  @override
  String timelineFocused(String time) {
    return 'Фокус: $time';
  }

  @override
  String get timelineJournalWritten => 'Запис в дневника';

  @override
  String get timelineNoteWritten => 'Написана бележка';

  @override
  String get timelineEvent => 'Събитие';

  @override
  String get timelineReview => 'Поглед назад към седмица';

  @override
  String timelineMoneyIn(String amount) {
    return 'Получени $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Похарчени $amount';
  }

  @override
  String get timelineBadge => 'Спечелена значка';

  @override
  String get timelineEmptyTitle => 'Линията ви започва днес';

  @override
  String get timelineEmptyMessage => 'Тук се събират завършени задачи, серии, бележки и етапи.';

  @override
  String get timelineAllTime => 'Цялото време';

  @override
  String get statsTitle => 'Статистика';

  @override
  String get statsDay => 'Ден';

  @override
  String get statsWeek => 'Седмица';

  @override
  String get statsMonth => 'Месец';

  @override
  String get statsYear => 'Година';

  @override
  String statsYearTitle(String year) {
    return 'Вашата $year';
  }

  @override
  String get statsYearBest => 'Най-силен месец';

  @override
  String get statsYearHabit => 'Най-спазван навик';

  @override
  String get statsScore => 'Продуктивност';

  @override
  String get statsScoreInfo => 'Как работи резултатът';

  @override
  String get statsScoreExplain =>
      'Резултатът претегля завършените задачи (40), изпълнените навици (30), фокуса спрямо целта ви (20) и дните с дневник (10). Това, което не използвате, не се брои и затова никога не го понижава.';

  @override
  String get statsNoData => 'Няма записи за този период';

  @override
  String get statsNoDataMessage =>
      'Планирайте задача, отметнете навик или се фокусирайте за малко.';

  @override
  String get statsGrowth => 'Растеж във времето';

  @override
  String get statsTasks => 'Задачи';

  @override
  String get statsTaskRate => 'Дял на завършените';

  @override
  String get statsTasksDone => 'Завършени на ден';

  @override
  String get statsTasksDoneMonth => 'Завършени на месец';

  @override
  String statsDoneOf(String done, String total) {
    return 'Готови $done от $total';
  }

  @override
  String get statsHabits => 'Навици';

  @override
  String get statsHabitRate => 'Процент на успех';

  @override
  String statsHabitDone(String done, String expected) {
    return 'Изпълнени $done от $expected';
  }

  @override
  String get statsFocus => 'Фокус';

  @override
  String get statsFocusPerDay => 'Фокус на ден';

  @override
  String get statsFocusPerMonth => 'Фокус на месец';

  @override
  String get statsGoals => 'Напредък на целите';

  @override
  String get statsMoney => 'Пари';

  @override
  String get statsMoneyPerDay => 'Разходи на ден';

  @override
  String get statsMood => 'Настроение';

  @override
  String get statsPrevious => 'Предишен период';

  @override
  String get statsNext => 'Следващ период';

  @override
  String statsPoints(String points) {
    return '$points т.';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points спрямо предишния период';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points спрямо предишния период';
  }

  @override
  String get statsVersusSame => 'Без промяна спрямо предишния период';

  @override
  String get dashMorning => 'Добро утро';

  @override
  String get dashAfternoon => 'Добър ден';

  @override
  String get dashEvening => 'Добър вечер';

  @override
  String get dashNight => 'Лека нощ';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'от деня е готово';

  @override
  String get dashNothingPlanned => 'Още няма планове';

  @override
  String get dashClear => 'За днес всичко е готово';

  @override
  String get dashArcLabel => 'Напредък днес';

  @override
  String get dashAgenda => 'Следва';

  @override
  String get dashAgendaEmpty => 'Денят ви е свободен. Добавете най-важното.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приоритета',
      one: '$count приоритет',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Скоро';

  @override
  String get dashOverdue => 'Просрочени';

  @override
  String get dashOverdueMove => 'Премести всички за днес';

  @override
  String get dashOverdueMoved => 'Преместени за днес';

  @override
  String get dashHabits => 'Навици';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done от $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вчера са пропуснати $count навика',
      one: 'Вчера е пропуснат $count навик',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Започнете с един малък навик.';

  @override
  String get dashGoals => 'Цели';

  @override
  String get dashGoalsEmpty => 'Какво бихте искали да постигнете?';

  @override
  String get dashFocus => 'Фокус днес';

  @override
  String get dashFocusStart => 'Започни';

  @override
  String get dashMoney => 'Пари този месец';

  @override
  String dashMoneySpent(String month) {
    return 'разходи през $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Запишете първия разход за $month.';
  }

  @override
  String get dashMood => 'Как сте?';

  @override
  String get dashReviewReady => 'Прегледът на седмицата е готов';

  @override
  String get dashReviewReadyMessage => 'Вижте как мина седмицата и подгответе следващата.';

  @override
  String get dashIntentions => 'Намерения за седмицата';

  @override
  String get dashIntentionsEmpty => 'Изберете какво е важно тази седмица.';

  @override
  String get dashSpark => 'Мисъл за днес';

  @override
  String get dashMemories => 'На този ден';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Преди $count месеца',
      one: 'Преди 1 месец',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Преди $count години',
      one: 'Преди 1 година',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Персонализирай Днес';

  @override
  String get dashCustomizeMessage =>
      'Плъзнете, за да пренаредите. Изключете каквото не ви трябва.';

  @override
  String get dashQuickTask => 'Задача';

  @override
  String get dashQuickHabit => 'Навик';

  @override
  String get dashQuickGoal => 'Цел';

  @override
  String get dashQuickNote => 'Бележка';

  @override
  String get dashQuickExpense => 'Разход';

  @override
  String get dashQuickIncome => 'Приход';

  @override
  String get dashQuickEvent => 'Събитие';

  @override
  String get dashQuickFocus => 'Фокус';

  @override
  String get dashQuickJournal => 'Дневник';

  @override
  String get dashCreateTitle => 'Какво ви е на ума?';

  @override
  String get shareTitle => 'Какво да стане от това?';

  @override
  String get shareUnknown => 'Vaelo не може да отвори този файл.';

  @override
  String get spark1 => 'Едно завършено нещо струва повече от пет започнати.';

  @override
  String get spark2 => 'Малките крачки, правени всеки ден, стават разстояние.';

  @override
  String get spark3 => 'Започнете, преди да се почувствате готови.';

  @override
  String get spark4 => 'Почивката е част от работата, а не бягство от нея.';

  @override
  String get spark5 => 'Свършете трудното, докато денят е млад.';

  @override
  String get spark6 => 'Това, което повтаряте, това ставате.';

  @override
  String get spark7 => 'Оставете в деня малко място за късмета.';

  @override
  String get spark8 => 'Напредъкът обича компания. Свържете навик с нещо, което вече правите.';

  @override
  String get spark9 => 'Ясният план е вид спокойствие.';

  @override
  String get spark10 => 'Не е нужно да правите всичко. Само следващото.';

  @override
  String get spark11 => 'Вниманието е най-редкият подарък. Дайте го на едно нещо.';

  @override
  String get spark12 => 'Вчера е урок, а не присъда.';

  @override
  String get spark13 => 'Нека да е лесно да започнете и трудно да пропуснете.';

  @override
  String get spark14 => 'Кажете веднъж „не“ и ще кажете „да“ на нещо по-добро.';

  @override
  String get spark15 => 'Бавното е плавно, а плавното стига до целта.';

  @override
  String get spark16 => 'Празнувайте обикновените дни. Те носят останалите.';

  @override
  String get spark17 => 'Ако отнема две минути, нека са две минути сега.';

  @override
  String get spark18 => 'Слънцето изгрява тихо. Добрата работа също.';

  @override
  String get spark19 => 'Завършете деня и го пуснете да си иде.';

  @override
  String get spark20 => 'Любопитството ще ви отведе по-далеч от натиска.';

  @override
  String get spark21 => 'Запишете го и умът ви ще може да го пусне.';

  @override
  String get hubTitle => 'Раздели';

  @override
  String get hubPlan => 'Планиране';

  @override
  String get hubReflect => 'Размисъл';

  @override
  String get hubGrow => 'Развитие';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count събития днес',
      one: '$count събитие днес',
      zero: 'Няма събития днес',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count активни цели',
      one: '$count активна цел',
      zero: 'Няма активни цели',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бележки',
      one: '$count бележка',
      zero: 'Още няма бележки',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return 'Похарчени този месец: $amount';
  }

  @override
  String hubFocus(String time) {
    return 'Днес $time';
  }

  @override
  String get hubFocusRunning => 'Тече сесия';

  @override
  String get hubJournalToday => 'Днес е написано';

  @override
  String get hubJournalOpen => 'Днес още нищо';

  @override
  String hubReview(String day) {
    return 'Седмицата от $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Ниво $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'От $date';
  }

  @override
  String get hubStatistics => 'Отчети и развитие';

  @override
  String get hubSettings => 'Изглед, напомняния, копие';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsName => 'Вашето име';

  @override
  String get settingsNameHint => 'Така ви поздравява Vaelo';

  @override
  String get settingsNameNone => 'Не е зададено';

  @override
  String get settingsAppearance => 'Изглед';

  @override
  String get settingsThemeSystem => 'Системен';

  @override
  String get settingsThemeLight => 'Светъл';

  @override
  String get settingsThemeDark => 'Тъмен';

  @override
  String get settingsPureBlack => 'Чисто черно';

  @override
  String get settingsPureBlackDetail => 'Пести батерия при екрани OLED';

  @override
  String get settingsReducedEffects => 'По-малко ефекти';

  @override
  String get settingsReducedEffectsDetail =>
      'По-малко размиване и движение, по-плавно на по-стари телефони';

  @override
  String get settingsCelebrations => 'Поздравления';

  @override
  String get settingsCelebrationsDetail => 'Показва съобщение за всяко ново ниво и значка';

  @override
  String get settingsRegion => 'Език и регион';

  @override
  String get settingsLanguage => 'Език';

  @override
  String get settingsLanguageName => 'Български';

  @override
  String get settingsLanguageSystem => 'Като на устройството';

  @override
  String get settingsCurrency => 'Валута';

  @override
  String get settingsCurrencyDetail => 'Сменя знака, сумите остават същите';

  @override
  String get settingsOrganize => 'Подредба';

  @override
  String get settingsNotifications => 'Известия';

  @override
  String get settingsNotificationsOn => 'Включени';

  @override
  String get settingsNotificationsOff => 'Изключени';

  @override
  String get settingsData => 'Данни и копие';

  @override
  String get settingsAbout => 'За Vaelo';

  @override
  String get settingsMore => 'Още';

  @override
  String get settingsFirstWeekday => 'Седмицата започва в';

  @override
  String get settingsDayHours => 'Моят ден';

  @override
  String get settingsDayHoursDetail => 'Дъгата в Днес върви от първия до втория час.';

  @override
  String get settingsSwipeRight => 'Плъзгане на задачи надясно';

  @override
  String get settingsSwipeLeft => 'Плъзгане на задачи наляво';

  @override
  String get settingsDayStart => 'Денят ми започва в';

  @override
  String get settingsDayEnd => 'Денят ми свършва в';

  @override
  String get settingsLock => 'Заключване на приложението';

  @override
  String get settingsLockDetail => 'Отваря се с пръстов отпечатък, лице или ПИН на телефона';

  @override
  String get settingsLockMissing => 'Първо задайте заключване на екрана на телефона.';

  @override
  String get settingsLockAfter => 'Заключване след';

  @override
  String get settingsHideButtons => 'Напомняния без бутони';

  @override
  String get settingsHideButtonsDetail =>
      'Без да отвори приложението, никой не може да отметне или отложи нещо.';

  @override
  String get settingsLockAtOnce => 'Веднага';

  @override
  String get settingsHide => 'Скрий в скорошните приложения';

  @override
  String get settingsHideDetail =>
      'Там се показва празна карта. В Android 12 и по-стари това спира и снимките на екрана.';

  @override
  String get settingsHideTitles => 'Скриване на заглавията в напомнянията и джаджите';

  @override
  String get settingsHideTitlesDetail => 'Казват само, че нещо предстои, но не и какво.';

  @override
  String get settingsPromise => 'Как са защитени данните Ви';

  @override
  String get notifTitle => 'Известия';

  @override
  String get notifBlockedTitle => 'Известията са изключени';

  @override
  String get notifBlockedMessage => 'В момента Android не позволява на Vaelo да ви известява.';

  @override
  String get notifAllow => 'Разреши';

  @override
  String get notifTopics => 'Напомняй ми за';

  @override
  String get notifTopicTasks => 'Задачи';

  @override
  String get notifTopicHabits => 'Навици';

  @override
  String get notifTopicEvents => 'Събития';

  @override
  String get notifTopicSubscriptions => 'Подновяване на абонаменти';

  @override
  String get notifTopicFocus => 'Сесии на фокус и почивки';

  @override
  String get notifTopicBudgets => 'Бюджети, които са на привършване';

  @override
  String get notifTopicGoals => 'Цели и етапи';

  @override
  String get notifSummary => 'Преглед на деня';

  @override
  String get notifSummaryDetail => 'Какво е планирано, всеки ден по това време';

  @override
  String get notifSnooze => 'Отлагане с';

  @override
  String get notifSnoozeDetail => 'Когато отложите напомняне';

  @override
  String get notifAllDay => 'Час за целодневните неща';

  @override
  String get notifAllDayDetail => 'Задачи и събития без час, както и подновявания';

  @override
  String get notifExact => 'Точен час';

  @override
  String get notifExactOn => 'Напомнянията звънят на минутата';

  @override
  String get notifExactOff => 'Android може да забави напомнянията с няколко минути';

  @override
  String get notifLocal =>
      'Всяко напомняне се създава на това устройство. Нищо не се изпраща по интернет.';

  @override
  String get notifJournalDetail => 'Всеки ден, освен ако вече сте писали';

  @override
  String get notifReviewDetail => 'В последния ден от седмицата';

  @override
  String get notifBackupDetail => '30 дни след последното';

  @override
  String get dataTitle => 'Данни и копие';

  @override
  String get dataBackup => 'Резервно копие';

  @override
  String get dataBackupCreate => 'Създай копие';

  @override
  String get dataBackupPlain => 'Без парола всеки, който има файла, може да го прочете.';

  @override
  String get dataBackupSaved => 'Копието е запазено';

  @override
  String get dataRestore => 'Възстанови копие';

  @override
  String get dataRestoreDetail => 'Замества всичко на това устройство';

  @override
  String get dataRestoreParts => 'Какво да се върне?';

  @override
  String get dataRestoreTitle => 'Възстановяване на това копие?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Копие от $date ($rows). Всичко, което сега е във Vaelo, се заменя.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Каквото копието от $date има за тези части, заменя сегашното: $parts. Всичко останало остава, както е.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записа',
      one: '$count запис',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Възстанови';

  @override
  String get dataRestored => 'Копието е възстановено';

  @override
  String get dataExport => 'Експорт';

  @override
  String get dataExportDetail => 'Файлове CSV за таблици';

  @override
  String get dataExportTasks => 'Задачи';

  @override
  String get dataExportHabits => 'Записи на навици';

  @override
  String get dataExportMoney => 'Парични записи';

  @override
  String get dataExportFocus => 'Сесии на фокус';

  @override
  String get dataExportSaved => 'Файлът е запазен';

  @override
  String get dataExportPages => 'PDF или текстови файлове';

  @override
  String get dataExportNotesPhotos =>
      'Без снимки. Отделна бележка може да се запази заедно със снимките си.';

  @override
  String get exportFormat => 'Запази като';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Изглежда добре на хартия и на всеки екран';

  @override
  String get exportText => 'Текстов файл';

  @override
  String get exportTextDetail => 'Само думите, отваря се навсякъде';

  @override
  String get exportNothing => 'Още няма нищо за запазване.';

  @override
  String get calendarFileExport => 'Експортирай календара';

  @override
  String get calendarFileExportDetail =>
      'Събития и отворени задачи за други календарни приложения (.ics)';

  @override
  String get calendarFileImport => 'Импортирай календар';

  @override
  String get calendarFileImportDetail => 'Добавя събитията и задачите от файл .ics';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавяне на $count записа?',
      one: 'Добавяне на $count запис?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Каквото вече е във Vaelo, остава, както е.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записа вече съществуват и се пропускат.',
      one: '$count запис вече съществува и се пропуска.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count записа се повтарят по начин, който Vaelo не познава. Добавят се само първите им дати.',
      one:
          '$count запис се повтаря по начин, който Vaelo не познава. Добавя се само първата му дата.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записа са добавени',
      one: '$count запис е добавен',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'В този файл няма нищо ново.';

  @override
  String get calendarFileError => 'Този файл не е календар.';

  @override
  String get dataReset => 'Започни отначало';

  @override
  String get dataResetAction => 'Изтрий всички данни';

  @override
  String get dataResetDetail => 'Изтрива всички задачи, бележки, записи и настройки';

  @override
  String get dataResetTitle => 'Изтриване на всичко?';

  @override
  String get dataResetMessage =>
      'Всички данни във Vaelo се премахват завинаги от това устройство. Създайте първо копие, ако може да ви потрябват.';

  @override
  String get dataResetAgainTitle => 'Сигурни ли сте?';

  @override
  String get dataResetAgainMessage => 'Това е последната стъпка. Не може да се върне.';

  @override
  String get dataResetConfirm => 'Изтрий всичко';

  @override
  String get dataErrorNotJson => 'Този файл не е копие на Vaelo.';

  @override
  String get dataErrorNewer =>
      'Това копие е от по-нова версия на Vaelo. Първо обновете приложението.';

  @override
  String get dataErrorCorrupted =>
      'Това копие е повредено. Сегашните ви данни не са променени.';

  @override
  String get dataErrorSave => 'Файлът не можа да се запази.';

  @override
  String get dataErrorRead => 'Файлът не можа да се прочете.';

  @override
  String get dataErrorPassword => 'Тази парола не отваря копието.';

  @override
  String get dataErrorTooLarge => 'Този файл е твърде голям за Vaelo.';

  @override
  String get passwordField => 'Парола';

  @override
  String get passwordRepeat => 'Повторете паролата';

  @override
  String get passwordShow => 'Покажи паролата';

  @override
  String get passwordHide => 'Скрий паролата';

  @override
  String passwordShort(int count) {
    return 'Използвайте поне $count знака';
  }

  @override
  String get passwordDiffers => 'Двете пароли са различни';

  @override
  String get dataBackupWithPassword => 'Запази с парола';

  @override
  String get dataBackupWithout => 'Запази без парола';

  @override
  String get dataBackupPasswordNote =>
      'Копието се отваря само с тази парола. Никой не може да я възстанови, затова я пазете на сигурно място.';

  @override
  String get dataBackupNone => 'Още няма копие';

  @override
  String dataBackupLast(String date) {
    return 'Последно копие: $date';
  }

  @override
  String get autoBackup => 'Автоматично копие';

  @override
  String get autoBackupOff => 'Запазва всеки ден копие в избрана от вас папка';

  @override
  String autoBackupOn(String folder) {
    return 'Всеки ден в „$folder“. Пазят се копия от последните дни, седмици и месеци.';
  }

  @override
  String get autoBackupFailed => 'Последното копие не можа да се запази';

  @override
  String get autoBackupNow => 'Запази копие сега';

  @override
  String get autoBackupChange => 'Промени папката или паролата';

  @override
  String get autoBackupStop => 'Изключи';

  @override
  String get autoBackupStarted => 'Автоматичното копие е включено';

  @override
  String get autoBackupFolderError =>
      'Vaelo не може да запазва в тази папка. Моля, изберете друга.';

  @override
  String get autoBackupToast =>
      'Автоматичното копие не можа да се запази. Моля, проверете папката.';

  @override
  String get autoBackupLost => 'Автоматичното копие спря. Моля, настройте го отново.';

  @override
  String get dataPasswordTitle => 'Това копие има парола';

  @override
  String get dataPasswordOpen => 'Отвори';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Можете да върнете това в рамките на $days дни.';
  }

  @override
  String get dataUndoRestore => 'Върни последното възстановяване';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Възстановено: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Това, което е било във Vaelo преди възстановяването, се връща и заменя сегашното.';

  @override
  String get vaultAside => 'Данни, които не се отвориха';

  @override
  String vaultAsideDetail(String day) {
    return 'Оставени настрана: $day. Докоснете, за да опитате отново.';
  }

  @override
  String get vaultAsideTitle => 'Да се върнат ли тези данни?';

  @override
  String get vaultAsideMessage => 'Те заменят всичко, което сега е във Vaelo.';

  @override
  String get vaultAsideFailed => 'Тези данни все още не могат да се отворят.';

  @override
  String get dataSamples => 'Изтрий примерите';

  @override
  String get dataSamplesDetail => 'Това, което сте добавили или променили, остава';

  @override
  String get dataSamplesTitle => 'Изтриване на примерите?';

  @override
  String get dataSamplesMessage =>
      'Всички примери, които не сте променяли, се изтриват завинаги заедно с XP и значките от тях. Вашите неща остават.';

  @override
  String get dataSamplesDone => 'Примерите са изтрити';

  @override
  String get searchHint => 'Търси навсякъде';

  @override
  String get searchIdleTitle => 'Какво търсите?';

  @override
  String get searchIdleMessage =>
      'Задачи, навици, цели, бележки, събития, пари и дневник на едно място.';

  @override
  String get searchNothingMessage => 'Опитайте с друга или по-кратка дума.';

  @override
  String get searchRecent => 'Скорошни търсения';

  @override
  String get searchForget => 'Изчистване';

  @override
  String get widgetAllDone => 'Всичко за днес е готово';

  @override
  String get widgetFree => 'Нищо планирано';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count неща за вършене',
      one: '1 нещо за вършене',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Отворете Vaelo, за да видите деня си';

  @override
  String get lockTitle => 'Vaelo е заключено';

  @override
  String get lockOpen => 'Отключи';

  @override
  String get lockReason => 'Отключи Vaelo';

  @override
  String get lockGone =>
      'Заключването на приложението е изключено, защото телефонът вече няма заключване на екрана.';

  @override
  String get trashToast => 'Изтрито';

  @override
  String get trashRestored => 'Върнато';

  @override
  String get trashTitle => 'Наскоро изтрити';

  @override
  String trashNote(int days) {
    return 'Можете да го върнете в рамките на $days дни от Данни и копие.';
  }

  @override
  String get trashDayTaken => 'За този ден вече има запис. Първо изтрийте него.';

  @override
  String get trashEventGone =>
      'Събитието, към което принадлежи тази дата, вече го няма. Първо върнете него.';

  @override
  String get trashEmptyAction => 'Изпразни';

  @override
  String get trashEmptyTitle => 'Тук няма нищо';

  @override
  String trashEmptyMessage(int days) {
    return 'Изтритото остава тук $days дни, преди да изчезне завинаги.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Изтрито: $day';
  }

  @override
  String get csvDate => 'Дата';

  @override
  String get csvTitle => 'Заглавие';

  @override
  String get csvDone => 'Готово';

  @override
  String get csvDue => 'Срок';

  @override
  String get csvPriority => 'Приоритет';

  @override
  String get csvCategory => 'Категория';

  @override
  String get csvTags => 'Етикети';

  @override
  String get csvHabit => 'Навик';

  @override
  String get csvCount => 'Брой';

  @override
  String get csvTarget => 'Цел';

  @override
  String get csvProgress => 'Напредък в проценти';

  @override
  String get csvRating => 'Оценка';

  @override
  String get csvText => 'Текст';

  @override
  String get csvType => 'Вид';

  @override
  String get csvAmount => 'Сума';

  @override
  String get csvCurrency => 'Валута';

  @override
  String get csvDescription => 'Описание';

  @override
  String get csvStart => 'Начало';

  @override
  String get csvEnd => 'Край';

  @override
  String get csvMinutes => 'Минути';

  @override
  String get csvTask => 'Задача';

  @override
  String get csvYes => 'да';

  @override
  String get csvNo => 'не';

  @override
  String get aboutTitle => 'За приложението';

  @override
  String get aboutTagline => 'Денят ви, в правилната светлина.';

  @override
  String aboutVersion(String version, String build) {
    return 'Версия $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo събира задачи, навици, цели, бележки, пари и фокус на едно спокойно място. Работи без профил и без интернет.';

  @override
  String get aboutPrivacy => 'Поверителност';

  @override
  String get aboutLicenses => 'Лицензи с отворен код';

  @override
  String get errorsTitle => 'Списък с грешки';

  @override
  String get errorsNote =>
      'Този списък остава на телефона Ви. Той посочва само мястото в приложението, където нещо се е объркало, и не съдържа нищо от написаното от Вас. Ако съобщите за проблем, можете да го запазите и изпратите заедно със съобщението.';

  @override
  String get errorsEmptyTitle => 'Няма грешки';

  @override
  String get errorsEmptyMessage => 'Ако нещо се обърка, то се записва тук.';

  @override
  String get errorsClear => 'Изчистване на списъка';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лиценза',
      one: '$count лиценз',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Безплатно и с отворен код под лиценза MIT';

  @override
  String get creditsTitle => 'Автори';

  @override
  String get creditsRole => 'Разработка';

  @override
  String creditsText(String name) {
    return 'Дизайн и разработка на Vaelo: $name.';
  }

  @override
  String get creditsOpen => 'Отвори профила в GitHub';

  @override
  String get creditsFailed => 'Никое приложение не можа да отвори връзката.';

  @override
  String get privacyTitle => 'Поверителност';

  @override
  String get privacyIntro => 'Vaelo е направено така, че животът ви да си остане ваш.';

  @override
  String get privacyLocalTitle => 'Всичко остава тук';

  @override
  String get privacyLocal =>
      'Данните ви се пазят само на това устройство. Няма профил, няма сървър, няма облак.';

  @override
  String get privacyEncryptedTitle => 'Шифровано съхранение';

  @override
  String get privacyEncrypted =>
      'Базата данни е шифрована със случаен ключ, който Android Keystore пази.';

  @override
  String get privacyOfflineTitle => 'Без достъп до интернет';

  @override
  String get privacyOffline =>
      'Vaelo не може да излезе онлайн. Без анализи, без реклами, без проследяване.';

  @override
  String get privacyRemindersTitle => 'Локални напомняния';

  @override
  String get privacyReminders =>
      'Известията се създават на устройството ви и скриват съдържанието си на заключения екран, ако Android е настроен така. За напомнянията и уиджета показваните заглавия се пазят и извън шифрованата база данни, в папка, която другите приложения не могат да четат.';

  @override
  String get privacyBackupTitle => 'Вие решавате за копията';

  @override
  String get privacyBackup =>
      'Данните напускат Vaelo само когато създадете копие, изберете папка за автоматични копия или запазите нещо като файл. Автоматичното облачно копиране на Android е изключено за това приложение.';

  @override
  String get welcomeTitle => 'Добре дошли във Vaelo';

  @override
  String get welcomeMessage =>
      'Задачи, навици, цели, бележки, пари и фокус. Едно спокойно място, изцяло на телефона ви.';

  @override
  String get welcomeStart => 'Започни';

  @override
  String get welcomePointOffline => 'Работи без интернет и без профил';

  @override
  String get welcomePointPrivate => 'Шифровано и само на това устройство';

  @override
  String get welcomePointTogether => 'Всичко свързано в един изглед';

  @override
  String get setupTitle => 'Направете го свое';

  @override
  String get setupName => 'Как да ви нарича Vaelo?';

  @override
  String get setupNameHint => 'Вашето име (по желание)';

  @override
  String get setupTheme => 'Каква светлина предпочитате?';

  @override
  String get setupCurrency => 'Вашата валута';

  @override
  String get setupContinue => 'Продължи';

  @override
  String get readyTitle => 'Започнете, когато сте готови';

  @override
  String get readyMessage =>
      'Започнете с чиста страница или първо разгледайте с примерни данни.';

  @override
  String get readyFresh => 'Започни на чисто';

  @override
  String get readySample => 'Разгледай с примери';

  @override
  String get readySampleNote =>
      'Можете да изтриете примерите по всяко време в Настройки, Данни и копие.';

  @override
  String get readyRestore => 'Имам копие';

  @override
  String get readyLoading => 'Подготвяме деня ви…';

  @override
  String get sampleHabitWalk => 'Сутрешна разходка';

  @override
  String get sampleHabitRead => 'Прочети 20 страници';

  @override
  String get sampleHabitWater => 'Пий вода';

  @override
  String get sampleHabitStrength => 'Силова тренировка';

  @override
  String get sampleHabitMeditate => 'Медитация';

  @override
  String get sampleHabitPlan => 'Планирай утре';

  @override
  String get sampleGoalRun => 'Пробягай 10 километра';

  @override
  String get sampleGoalRunInfo => 'Постепенно нагоре: две леки бягания и едно дълго седмично.';

  @override
  String get sampleGoalRunUnit => 'км';

  @override
  String get sampleGoalPortfolio => 'Пусни портфолиото ми';

  @override
  String get sampleGoalPortfolioInfo => 'Малък сайт с пет проекта, които са ми важни.';

  @override
  String get sampleGoalPortfolioStep1 => 'Избери пет проекта';

  @override
  String get sampleGoalPortfolioStep2 => 'Напиши описанията';

  @override
  String get sampleGoalPortfolioStep3 => 'Нарисувай началната страница';

  @override
  String get sampleGoalPortfolioStep4 => 'Направи и пробвай на телефон';

  @override
  String get sampleGoalPortfolioStep5 => 'Публикувай и сподели';

  @override
  String get sampleGoalTrip => 'Спести за Япония';

  @override
  String get sampleGoalTripInfo => 'Две седмици през пролетта: Токио, Киото и брегът.';

  @override
  String get sampleGoalPhoto => 'Завърши курса по фотография';

  @override
  String get sampleGoalPhotoStep1 => 'Светлина и композиция';

  @override
  String get sampleGoalPhotoStep2 => 'Улична фотография';

  @override
  String get sampleGoalPhotoStep3 => 'Финален проект';

  @override
  String get sampleTaskSlides => 'Довърши тримесечната презентация';

  @override
  String get sampleTaskSlidesInfo => 'Най-много десет слайда. Започни с историята на клиента.';

  @override
  String get sampleTaskSlidesStep1 => 'Обнови числата';

  @override
  String get sampleTaskSlidesStep2 => 'Опрости графиките';

  @override
  String get sampleTaskSlidesStep3 => 'Репетирай веднъж на глас';

  @override
  String get sampleTaskInbox => 'Отговори на три важни имейла';

  @override
  String get sampleTaskStandup => 'Кратка среща на екипа';

  @override
  String get sampleTaskCase => 'Напиши второто описание на проект';

  @override
  String get sampleTaskGroceries => 'Напазарувай за седмицата';

  @override
  String get sampleTaskPlants => 'Полей цветята';

  @override
  String get sampleTaskCall => 'Обади се на баба';

  @override
  String get sampleTaskDentist => 'Запиши час за технически преглед';

  @override
  String get sampleTaskBill => 'Изпрати фактурата';

  @override
  String get sampleTaskHero => 'Скицирай началната страница';

  @override
  String get sampleTaskShoes => 'Купи нови маратонки за бягане';

  @override
  String get sampleTaskHotel => 'Сравни хотели в Киото';

  @override
  String get sampleTaskReport => 'Прегледай отчета на екипа';

  @override
  String get sampleTaskPassport => 'Поднови паспорта';

  @override
  String get samplePast1 => 'Подготви дневния ред на срещата';

  @override
  String get samplePast2 => 'Подреди работния плот';

  @override
  String get samplePast3 => 'Плати сметката за ток';

  @override
  String get samplePast4 => 'Направи план на статията';

  @override
  String get samplePast5 => 'Поправи лампата в кухнята';

  @override
  String get samplePast6 => 'Направи копие на снимките';

  @override
  String get samplePast7 => 'Изпрати мнение на дизайнерите';

  @override
  String get samplePast8 => 'Вземи пратката';

  @override
  String get samplePast9 => 'Планирай пътуването за уикенда';

  @override
  String get samplePast10 => 'Обнови графика на проекта';

  @override
  String get samplePast11 => 'Подреди работното място';

  @override
  String get samplePast12 => 'Научи десет нови думи';

  @override
  String get samplePast13 => 'Приготви обяд за утре';

  @override
  String get samplePast14 => 'Напиши бележките към версията';

  @override
  String get samplePast15 => 'Върни книгите в библиотеката';

  @override
  String get samplePast16 => 'Разтягай се десет минути';

  @override
  String get sampleTagDeep => 'дълбока работа';

  @override
  String get sampleTagQuick => 'бързо';

  @override
  String get sampleTagTravel => 'пътуване';

  @override
  String get sampleTagKitchen => 'кухня';

  @override
  String get sampleNoteKyotoTitle => 'Киото за четири дни';

  @override
  String get sampleNoteKyoto =>
      'Тръгни рано\n• Фушими Инари преди осем\n• Чай в Уджи на втория ден\n• Остави един следобед без план\nТихите улици зад храмовете са най-хубавото.';

  @override
  String get sampleNoteIdeasTitle => 'Идеи за портфолио';

  @override
  String get sampleNoteIdeas =>
      'Покажи пътя, а не само резултата.\nЕдна страница на проект, едно изречение защо е бил важен.';

  @override
  String get sampleNoteMarketTitle => 'Пазар в събота';

  @override
  String get sampleNoteMarket1 => 'Домати';

  @override
  String get sampleNoteMarket2 => 'Пресен босилек';

  @override
  String get sampleNoteMarket3 => 'Хляб с квас';

  @override
  String get sampleNoteMarket4 => 'Маслини';

  @override
  String get sampleNotePastaTitle => 'Паста с лимон';

  @override
  String get sampleNotePasta =>
      'Първо кората, накрая сокът. Запази чаша от водата на пастата и довърши всичко в тигана.';

  @override
  String get sampleNoteBooksTitle => 'Книги за четене';

  @override
  String get sampleNoteBooks1 => 'Роман край морето';

  @override
  String get sampleNoteBooks2 => 'Нещо за архитектура';

  @override
  String get sampleNoteBooks3 => 'Есета за влака';

  @override
  String get sampleNoteMeetingTitle => 'Среща на екипа';

  @override
  String get sampleNoteMeeting =>
      'Решения\n• Първо пусни новото посрещане\n• До края на месеца го пробвай с петима души';

  @override
  String get sampleNoteQuoteTitle => 'Струва си да се помни';

  @override
  String get sampleNoteQuote => 'Яснотата идва от правене, а не от мислене за правене.';

  @override
  String get sampleMoneySalary => 'Заплата';

  @override
  String get sampleMoneyFreelance => 'Дизайн на лого';

  @override
  String get sampleMoneyRent => 'Наем';

  @override
  String get sampleMoneyMarket => 'Фермерски пазар';

  @override
  String get sampleMoneySupermarket => 'Супермаркет';

  @override
  String get sampleMoneyTrain => 'Билет за влак';

  @override
  String get sampleMoneyFuel => 'Гориво';

  @override
  String get sampleMoneyCoffee => 'Кафе с приятел';

  @override
  String get sampleMoneyDinner => 'Вечеря навън';

  @override
  String get sampleMoneyLunch => 'Обяд на ъгъла';

  @override
  String get sampleMoneyCinema => 'Кино';

  @override
  String get sampleMoneyBooks => 'Книжарница';

  @override
  String get sampleMoneyPharmacy => 'Аптека';

  @override
  String get sampleMoneyShoes => 'Зимно яке';

  @override
  String get sampleSubMusic => 'Музикална услуга';

  @override
  String get sampleSubCloud => 'Облачно хранилище';

  @override
  String get sampleSubGym => 'Зала за катерене';

  @override
  String get sampleSubMagazine => 'Списание за дизайн';

  @override
  String get sampleAccountBank => 'Разплащателна сметка';

  @override
  String get sampleAccountCash => 'Пари в брой';

  @override
  String get sampleAccountSavings => 'Спестявания';

  @override
  String get sampleEventDinner => 'Вечеря с Мая';

  @override
  String get sampleEventDinnerPlace => 'Малката градина';

  @override
  String get sampleEventWorkshop => 'Среща на екипа';

  @override
  String get sampleEventWorkshopPlace => 'Стая 4';

  @override
  String get sampleEventDentist => 'Зъболекар';

  @override
  String get sampleEventTrip => 'Уикенд в планината';

  @override
  String get sampleEventConcert => 'Концерт на открито';

  @override
  String get sampleDay1 => 'Кафе на слънце, преди да се събуди някой друг.';

  @override
  String get sampleDay2 => 'Презентацията мина по-добре от очакваното.';

  @override
  String get sampleDay3 => 'Дълъг разговор със стар приятел.';

  @override
  String get sampleDay4 => 'Намери се грешката, която ни мъчеше цяла седмица.';

  @override
  String get sampleDay5 => 'Сготвих нещо ново и се получи.';

  @override
  String get sampleDay6 => 'Най-дългото ми бягане досега.';

  @override
  String get sampleDay7 => 'Вечер без никакви екрани.';

  @override
  String get sampleDay8 => 'Някой ми благодари за дреболия, която вече не помнех.';

  @override
  String get sampleDay9 => 'Първата страница на много хубава книга.';

  @override
  String get sampleDay10 => 'Дъжд по прозореца и никъде не трябва да ходя.';

  @override
  String get sampleReflection1 =>
      'Спокоен ден. Забелязвам, че работя по-добре, когато телефонът е в другата стая.';

  @override
  String get sampleReflection2 => 'Твърде много срещи, но пътят пеша до вкъщи подреди всичко.';

  @override
  String get sampleReflection3 =>
      'Искам сутрините да са бавни. Те решават как ще мине останалото.';

  @override
  String get sampleAnswer1 => 'Че днес имаше достатъчно време.';

  @override
  String get sampleAnswer2 => 'Започването е по-голямата част от работата.';

  @override
  String get sampleWin1 => 'Запазена серия от разходки и готова презентация.';

  @override
  String get sampleWin2 => 'Три вечери истински фокус върху портфолиото.';

  @override
  String get sampleLesson1 => 'По-малко планове за понеделник.';

  @override
  String get sampleLesson2 => 'Сутрин фокус, следобед срещи.';

  @override
  String get sampleIntention1 => 'Довърши второто описание на проект';

  @override
  String get sampleIntention2 => 'Две бягания и една дълга разходка';

  @override
  String get sampleIntention3 => 'Една вечер офлайн';
}

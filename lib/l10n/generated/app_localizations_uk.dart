// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Закрити';

  @override
  String get commonBack => 'Назад';

  @override
  String get commonCancel => 'Скасувати';

  @override
  String get commonSave => 'Зберегти';

  @override
  String get commonDone => 'Готово';

  @override
  String get commonDelete => 'Видалити';

  @override
  String get commonEdit => 'Змінити';

  @override
  String get commonClear => 'Очистити';

  @override
  String get commonUndo => 'Повернути';

  @override
  String get commonRedo => 'Повторити';

  @override
  String get commonAdd => 'Додати';

  @override
  String get tasksDuplicate => 'Дублювати';

  @override
  String get commonNone => 'Немає';

  @override
  String get commonAll => 'Усі';

  @override
  String get commonMore => 'Ще';

  @override
  String get commonSearch => 'Пошук';

  @override
  String get commonFilter => 'Фільтр';

  @override
  String get commonLoading => 'Завантаження';

  @override
  String get commonSeeAll => 'Показати все';

  @override
  String get commonOff => 'Вимкнено';

  @override
  String get commonOn => 'Увімкнено';

  @override
  String get commonDecrease => 'Зменшити';

  @override
  String get commonIncrease => 'Збільшити';

  @override
  String get commonRequired => 'Обов\'язкове поле';

  @override
  String get commonDiscardTitle => 'Відкинути зміни?';

  @override
  String get commonDiscardMessage => 'Зміни на цьому екрані не збережуться.';

  @override
  String get commonDiscard => 'Відкинути';

  @override
  String get commonNoResults => 'Нічого не знайдено';

  @override
  String get commonNoResultsMessage => 'Спробуйте інше слово або менше фільтрів.';

  @override
  String get errorTitle => 'Не вийшло';

  @override
  String get errorMessage => 'Ваші дані в безпеці на цьому пристрої. Спробуйте ще раз.';

  @override
  String get errorRetry => 'Повторити';

  @override
  String get vaultTitle => 'Vaelo не може відкрити ваші дані';

  @override
  String get vaultMessage =>
      'Не вдалося прочитати ключ, який захищає дані. Нічого не видалено. Часто допомагає перезапуск телефона.';

  @override
  String get vaultMessageKeyGone =>
      'Ключа, який захищає дані, більше немає, тому відкрити їх уже ніхто не зможе. Повернути їх може лише резервна копія.';

  @override
  String get vaultMessageFull =>
      'На телефоні закінчилося місце. Нічого не видалено. Звільніть трохи місця й спробуйте ще раз.';

  @override
  String get vaultMessageUpgrade =>
      'Не вдалося підготувати дані для цієї версії Vaelo. Вони на місці й не змінилися. Перезапустіть телефон і спробуйте ще раз.';

  @override
  String get vaultMessageOther =>
      'Під час відкриття даних щось пішло не так. Нічого не видалено. Часто допомагає перезапуск телефона.';

  @override
  String get vaultRetry => 'Повторити';

  @override
  String get saveFailed => 'Не вдалося зберегти. Спробуйте ще раз.';

  @override
  String get saveRetrying => 'Ще не збережено. Vaelo продовжує спроби.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тексту, які не вдалося зберегти, тепер стали нотатками.',
      many: '$count текстів, які не вдалося зберегти, тепер стали нотатками.',
      few: '$count тексти, які не вдалося зберегти, тепер стали нотатками.',
      one: 'Текст, який не вдалося зберегти, тепер став нотаткою.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Дані, які не відкриваються, буде видалено й замінено копією від $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Дані, які не відкриваються, буде відкладено на $days днів і замінено копією від $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'Дані, які не відкриваються, буде видалено назавжди, і Vaelo почне з чистого аркуша.';

  @override
  String vaultResetAside(int days) {
    return 'Дані, які не відкриваються, буде відкладено на $days днів, і Vaelo почне з чистого аркуша. У розділі Налаштування → Дані й копія можна спробувати відкрити їх знову.';
  }

  @override
  String get dayToday => 'Сьогодні';

  @override
  String get dayTomorrow => 'Завтра';

  @override
  String get dayYesterday => 'Вчора';

  @override
  String get dayNextWeek => 'За тиждень';

  @override
  String get timeAllDay => 'Увесь день';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes хв');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds с');
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours год');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours год');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes хв');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => 'Виберіть дату';

  @override
  String get pickerTime => 'Виберіть час';

  @override
  String get pickerHour => 'Години';

  @override
  String get pickerMinute => 'Хвилини';

  @override
  String pickerUseTime(String time) {
    return 'Вибрати $time';
  }

  @override
  String get pickerPreviousMonth => 'Попередній місяць';

  @override
  String get pickerNextMonth => 'Наступний місяць';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Значок $_temp0';
  }

  @override
  String get hueDawn => 'Світанковий оранжевий';

  @override
  String get hueTide => 'Морський зелений';

  @override
  String get hueGold => 'Золотий';

  @override
  String get hueSky => 'Небесно-блакитний';

  @override
  String get hueLeaf => 'Зелень листя';

  @override
  String get hueRose => 'Рожевий';

  @override
  String get hueIris => 'Фіолетовий ірис';

  @override
  String get hueClay => 'Глина';

  @override
  String get navToday => 'Сьогодні';

  @override
  String get navTasks => 'Завдання';

  @override
  String get navHabits => 'Звички';

  @override
  String get navSpaces => 'Розділи';

  @override
  String get navCreate => 'Створити нове';

  @override
  String get moduleCalendar => 'Календар';

  @override
  String get moduleGoals => 'Цілі';

  @override
  String get moduleNotes => 'Нотатки';

  @override
  String get moduleFinance => 'Гроші';

  @override
  String get moduleFocus => 'Фокус';

  @override
  String get moduleJournal => 'Щоденник';

  @override
  String get moduleReview => 'Підсумки тижня';

  @override
  String get moduleAchievements => 'Досягнення';

  @override
  String get moduleTimeline => 'Лінія життя';

  @override
  String get moduleStatistics => 'Статистика';

  @override
  String get moduleSettings => 'Налаштування';

  @override
  String get categoryPersonal => 'Особисте';

  @override
  String get categoryWork => 'Робота';

  @override
  String get categoryHome => 'Дім';

  @override
  String get categoryErrands => 'Справи';

  @override
  String get categoryStudy => 'Навчання';

  @override
  String get categoryHealth => 'Здоров\'я';

  @override
  String get categoryMind => 'Розум';

  @override
  String get categoryMovement => 'Рух';

  @override
  String get categoryGrowth => 'Розвиток';

  @override
  String get categoryCareer => 'Кар\'єра';

  @override
  String get categoryWellbeing => 'Самопочуття';

  @override
  String get categoryLearning => 'Освіта';

  @override
  String get categoryFinances => 'Фінанси';

  @override
  String get categoryRelationships => 'Стосунки';

  @override
  String get categoryIdeas => 'Ідеї';

  @override
  String get categoryReference => 'Довідка';

  @override
  String get categoryGroceries => 'Продукти';

  @override
  String get categoryHousing => 'Житло';

  @override
  String get categoryTransport => 'Транспорт';

  @override
  String get categoryDining => 'Кафе й ресторани';

  @override
  String get categoryLeisure => 'Дозвілля';

  @override
  String get categoryShopping => 'Покупки';

  @override
  String get categorySubscriptions => 'Підписки';

  @override
  String get categorySalary => 'Зарплата';

  @override
  String get categoryFreelance => 'Фриланс';

  @override
  String get categoryGifts => 'Подарунки';

  @override
  String get categoryOtherIncome => 'Інші доходи';

  @override
  String get categoryNone => 'Без категорії';

  @override
  String get categoryField => 'Категорія';

  @override
  String get categoryNew => 'Нова категорія';

  @override
  String get categoryEdit => 'Змінити категорію';

  @override
  String get categoryName => 'Назва';

  @override
  String get categoryNameHint => 'Наприклад, Сад';

  @override
  String get categoryColor => 'Колір';

  @override
  String get categoryIcon => 'Значок';

  @override
  String get categoryDeleteTitle => 'Видалити цю категорію?';

  @override
  String get categoryDeleteMessage =>
      'Усе, що в ній, залишиться, але вже без категорії. Бюджет категорії буде видалено.';

  @override
  String get categoriesTitle => 'Категорії';

  @override
  String get categoriesTasks => 'Завдання';

  @override
  String get categoriesHabits => 'Звички';

  @override
  String get categoriesGoals => 'Цілі';

  @override
  String get categoriesNotes => 'Нотатки';

  @override
  String get reminderField => 'Нагадування';

  @override
  String get reminderAdd => 'Додати час';

  @override
  String get reminderNone => 'Без нагадування';

  @override
  String get reminderAtTime => 'Точно вчасно';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'За $minutes хвилини',
      many: 'За $minutes хвилин',
      few: 'За $minutes хвилини',
      one: 'За $minutes хвилину',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'За $hours години',
      many: 'За $hours годин',
      few: 'За $hours години',
      one: 'За $hours годину',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'За $days дня',
      many: 'За $days днів',
      few: 'За $days дні',
      one: 'За $days день',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Дозволити сповіщення?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo потрібен ваш дозвіл, щоб нагадувати. Нагадування створюються лише на цьому пристрої.';

  @override
  String get reminderPermissionAllow => 'Дозволити';

  @override
  String get reminderBlocked => 'Сповіщення Vaelo заблоковано в налаштуваннях Android.';

  @override
  String get reminderOpenSettings => 'Відкрити налаштування';

  @override
  String get tagsField => 'Мітки';

  @override
  String get tagsHint => 'Додати мітку';

  @override
  String tagsRemove(String name) {
    return 'Прибрати мітку $name';
  }

  @override
  String get tagsEmptyTitle => 'Міток ще немає';

  @override
  String get tagsEmptyMessage => 'Тут збираються мітки, які ви даєте завданням і нотаткам.';

  @override
  String get tagsPageDetail => 'Перейменувати, об’єднати або прибрати';

  @override
  String get tagsEdit => 'Змінити мітку';

  @override
  String tagsMerge(String name) {
    return 'Об’єднати з #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Усе з міткою #$tag отримає замість неї #$name.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Прибрати #$name звідусіль?';
  }

  @override
  String get tagsRemoveMessage => 'Самі завдання й нотатки залишаться.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count завдання',
      many: '$count завдань',
      few: '$count завдання',
      one: '$count завдання',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Цього тут більше немає';

  @override
  String get commonMissingMessage =>
      'Можливо, запис видалено. Поверніться назад, щоб побачити решту.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Термін: $when';
  }

  @override
  String get notifyHabitBody => 'Маленький крок теж рахується. Почніть, коли будете готові.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Серія: $days дня. Лишилося відмітити сьогодні.',
      many: 'Серія: $days днів. Лишилося відмітити сьогодні.',
      few: 'Серія: $days дні. Лишилося відмітити сьогодні.',
      one: 'Серія: $days день. Лишилося відмітити сьогодні.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name: скоро продовження';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Бюджет вичерпано';

  @override
  String get notifyBudgetCloseTitle => 'Бюджет майже вичерпано';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: цього місяця витрачено $spent з $budget.';
  }

  @override
  String get notifyFocusDoneTitle => 'Сеанс фокусу завершено';

  @override
  String get notifyFocusDoneBody => 'Чудово. Час перепочити.';

  @override
  String get notifyBreakDoneTitle => 'Перерву закінчено';

  @override
  String get notifyBreakDoneBody => 'Готові до наступного раунду?';

  @override
  String get notifyFocusRunning => 'Триває сеанс фокусу';

  @override
  String get notifyBreakRunning => 'Триває перерва';

  @override
  String get notifyFocusLiveBody => 'Торкніться, щоб повернутися до Vaelo.';

  @override
  String get channelTasks => 'Нагадування про завдання';

  @override
  String get channelHabits => 'Нагадування про звички';

  @override
  String get channelEvents => 'Нагадування про події';

  @override
  String get channelSubscriptions => 'Продовження підписок';

  @override
  String get channelFocus => 'Фокус і перерви';

  @override
  String get channelFocusLive => 'Таймер, що працює';

  @override
  String get channelBudgets => 'Попередження про бюджет';

  @override
  String get channelJournal => 'Нагадування про щоденник';

  @override
  String get channelReview => 'Нагадування про підсумки тижня';

  @override
  String get channelBackup => 'Нагадування про копію';

  @override
  String get channelGoals => 'Нагадування про цілі';

  @override
  String get channelSummary => 'Огляд дня';

  @override
  String get notifyActionDone => 'Готово';

  @override
  String notifyActionSnooze(String time) {
    return 'Через $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name: скоро надходження';
  }

  @override
  String get notifyJournalTitle => 'Як минув день?';

  @override
  String get notifyJournalBody => 'Досить кількох слів у щоденнику.';

  @override
  String get notifyReviewTitle => 'Час озирнутися назад';

  @override
  String get notifyReviewBody => 'Тиждень готовий до підсумків.';

  @override
  String get notifyBackupTitle => 'Час зробити копію';

  @override
  String get notifyBackupNever => 'У вас ще немає копії.';

  @override
  String notifyBackupLast(String date) {
    return 'Остання копія від $date.';
  }

  @override
  String get notifySummaryTitle => 'Ваш день';

  @override
  String get notifyHidden => 'Відкрийте Vaelo, щоб побачити.';

  @override
  String get tasksTitle => 'Завдання';

  @override
  String get tasksViewToday => 'Сьогодні';

  @override
  String get tasksViewUpcoming => 'Попереду';

  @override
  String get tasksViewOverdue => 'Прострочені';

  @override
  String get tasksViewAll => 'Відкриті';

  @override
  String get tasksViewDone => 'Готові';

  @override
  String get tasksSearchHint => 'Пошук завдань, міток і кроків';

  @override
  String get tasksQuickAdd => 'Додати завдання на сьогодні';

  @override
  String get tasksQuickAddAny => 'Додати завдання';

  @override
  String tasksQuickHelp(String time) {
    return 'Напишіть день, як-от «завтра», повтор, як-от «щопонеділка», час, як-от $time, #слово як мітку або !, !! і !!! як пріоритет';
  }

  @override
  String get tasksQuickDays =>
      'кожен, кожний, кожну, кожної, кожного, минулий, минулу, наступний, наступну, чорна, чорну, на |  | сьогодні | завтра | післязавтра | понеділок, у понеділок, в понеділок | вівторок, у вівторок, в вівторок | середа, у середу, в середу | четвер, у четвер, в четвер | п\'ятниця, у п\'ятницю, в п\'ятницю | субота, у суботу, в суботу | неділя, у неділю, в неділю';

  @override
  String get tasksQuickRepeats =>
      'щодня, кожного дня, кожен день | щотижня, кожного тижня, кожен тиждень | щомісяця, кожного місяця, кожен місяць | щороку, кожного року, кожен рік | кожного робочого дня, у будні, по буднях | щопонеділка, кожного понеділка, кожен понеділок | щовівторка, кожного вівторка, кожен вівторок | щосереди, кожної середи, кожну середу | щочетверга, кожного четверга, кожен четвер | щоп’ятниці, щопʼятниці, щоп\'ятниці, кожної п’ятниці, кожну п’ятницю | щосуботи, кожної суботи, кожну суботу | щонеділі, кожної неділі, кожну неділю | кожні # дні, кожні # днів | кожні # тижні, кожні # тижнів | кожні # місяці, кожні # місяців';

  @override
  String tasksQuickAdded(String day) {
    return 'Завдання додано: $day';
  }

  @override
  String get tasksNew => 'Нове завдання';

  @override
  String get tasksEdit => 'Змінити завдання';

  @override
  String get tasksFieldTitle => 'Назва';

  @override
  String get tasksFieldTitleHint => 'Що потрібно зробити?';

  @override
  String get tasksFieldDescription => 'Опис';

  @override
  String get tasksFieldDescriptionHint => 'Подробиці, посилання, контекст';

  @override
  String get tasksFieldPriority => 'Пріоритет';

  @override
  String get tasksFieldDue => 'Термін';

  @override
  String get tasksFieldTime => 'Час';

  @override
  String get tasksFieldRepeat => 'Повтор';

  @override
  String get tasksFieldGoal => 'Ціль';

  @override
  String get tasksFieldSteps => 'Кроки';

  @override
  String get tasksNoGoal => 'Не пов\'язане з ціллю';

  @override
  String get tasksNoDate => 'Без дати';

  @override
  String get tasksNoTime => 'Будь-коли';

  @override
  String get tasksStepHint => 'Додати крок';

  @override
  String get tasksStepRemove => 'Прибрати крок';

  @override
  String get tasksPriorityNone => 'Немає';

  @override
  String get tasksPriorityLow => 'Низький';

  @override
  String get tasksPriorityMedium => 'Середній';

  @override
  String get tasksPriorityHigh => 'Високий';

  @override
  String tasksPriorityLabel(String level) {
    return 'Пріоритет: $level';
  }

  @override
  String get tasksRepeatNever => 'Не повторюється';

  @override
  String get tasksRepeatDaily => 'Щодня';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Кожні $count дня',
      many: 'Кожні $count днів',
      few: 'Кожні $count дні',
      one: 'Кожен $count день',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Щотижня';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Кожні $count тижня',
      many: 'Кожні $count тижнів',
      few: 'Кожні $count тижні',
      one: 'Кожен $count тиждень',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Щомісяця';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Кожні $count місяця',
      many: 'Кожні $count місяців',
      few: 'Кожні $count місяці',
      one: 'Кожен $count місяць',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Щороку';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Кожні $count року',
      many: 'Кожні $count років',
      few: 'Кожні $count роки',
      one: 'Кожен $count рік',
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
      'wed': 'перша',
      'fri': 'перша',
      'sat': 'перша',
      'sun': 'перша',
      'other': 'перший',
    });
    String _temp1 = intl.Intl.selectLogic(day, {
      'wed': 'друга',
      'fri': 'друга',
      'sat': 'друга',
      'sun': 'друга',
      'other': 'другий',
    });
    String _temp2 = intl.Intl.selectLogic(day, {
      'wed': 'третя',
      'fri': 'третя',
      'sat': 'третя',
      'sun': 'третя',
      'other': 'третій',
    });
    String _temp3 = intl.Intl.selectLogic(day, {
      'wed': 'четверта',
      'fri': 'четверта',
      'sat': 'четверта',
      'sun': 'четверта',
      'other': 'четвертий',
    });
    String _temp4 = intl.Intl.selectLogic(day, {
      'wed': 'остання',
      'fri': 'остання',
      'sat': 'остання',
      'sun': 'остання',
      'other': 'останній',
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
    return '$day числа';
  }

  @override
  String get tasksRepeatFromDone => 'після виконання';

  @override
  String get tasksRepeatUnitDay => 'День';

  @override
  String get tasksRepeatUnitWeek => 'Тиждень';

  @override
  String get tasksRepeatUnitMonth => 'Місяць';

  @override
  String get tasksRepeatUnitYear => 'Рік';

  @override
  String get tasksRepeatEvery => 'Інтервал';

  @override
  String get tasksRepeatWeekdays => 'У ці дні';

  @override
  String get tasksRepeatWhichDay => 'Який день';

  @override
  String get tasksRepeatAfterDone => 'Рахувати від виконання';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'Наступна дата залежить від дня виконання, а не від запланованого.';

  @override
  String get tasksRepeatEndDate => 'До дати';

  @override
  String get tasksRepeatEndTimes => 'Певну кількість разів';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раза',
      many: '$count разів',
      few: '$count рази',
      one: 'Один раз',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Не повторювати';

  @override
  String get tasksComplete => 'Позначити як готове';

  @override
  String get tasksReopen => 'Відкрити знову';

  @override
  String get tasksCompletedToast => 'Готово. Чудова робота.';

  @override
  String tasksCompletedNext(String day) {
    return 'Готово. Наступне: $day';
  }

  @override
  String get tasksPostponedToast => 'Перенесено на завтра';

  @override
  String get tasksDeleteTitle => 'Видалити це завдання?';

  @override
  String tasksSkippedToast(String day) {
    return 'Пропущено. Наступний раз: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'На сьогодні все';

  @override
  String get tasksEmptyTodayMessage =>
      'Насолоджуйтеся вільним часом або заплануйте щось невелике.';

  @override
  String get tasksEmptyUpcomingTitle => 'Попереду вільно';

  @override
  String get tasksEmptyUpcomingMessage => 'Тут чекатимуть завдання з пізнішою датою.';

  @override
  String get tasksEmptyOverdueTitle => 'Усе за планом';

  @override
  String get tasksEmptyOverdueMessage => 'Прострочених завдань немає.';

  @override
  String get tasksEmptyUndatedTitle => 'Кожне завдання має дату';

  @override
  String get tasksEmptyUndatedMessage => 'Ідеї та завдання на колись чекають тут без дати.';

  @override
  String get tasksEmptyAllTitle => 'Почніть з одного завдання';

  @override
  String get tasksEmptyAllMessage =>
      'Запишіть, що у вас на думці. Подробиці можна додати пізніше.';

  @override
  String get tasksEmptyDoneTitle => 'Поки що нічого не завершено';

  @override
  String get tasksEmptyDoneMessage => 'Тут збираються виконані завдання.';

  @override
  String tasksStepsProgress(String done, String total) {
    return 'Кроки: $done з $total';
  }

  @override
  String get tasksDetail => 'Завдання';

  @override
  String tasksCompletedOn(String day) {
    return 'Виконано: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Створено: $day';
  }

  @override
  String get tasksStartFocus => 'Зосередитися на цьому';

  @override
  String get tasksFilterTitle => 'Сортування й фільтр';

  @override
  String get tasksFilterReset => 'Скинути фільтри';

  @override
  String filterRemove(String name) {
    return 'Прибрати фільтр: $name';
  }

  @override
  String get tasksSavedFilters => 'Збережені фільтри';

  @override
  String get tasksFilterName => 'Зберегти фільтр як…';

  @override
  String get tasksChange => 'Змінити';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Змінено $count завдання',
      many: 'Змінено $count завдань',
      few: 'Змінено $count завдання',
      one: 'Змінено $count завдання',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Оцінка часу';

  @override
  String get tasksNoPlanned => 'Без оцінки';

  @override
  String get tasksSwipePostpone => 'Відкласти';

  @override
  String get tasksSwipeMove => 'Вибрати інший день';

  @override
  String get tasksSort => 'Сортувати';

  @override
  String get tasksSortOwn => 'У власному порядку';

  @override
  String get tasksSortDue => 'Термін';

  @override
  String get tasksSortPriority => 'Пріоритет';

  @override
  String get tasksSortTitle => 'Назва';

  @override
  String get tasksSortNewest => 'Спочатку нові';

  @override
  String get tasksSelect => 'Вибрати завдання';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Вибрано: $count');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Вибрати все';

  @override
  String get tasksMove => 'Перенести';

  @override
  String tasksMovedTo(String day) {
    return 'Нова дата: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count завдання виконано',
      many: '$count завдань виконано',
      few: '$count завдання виконано',
      one: '$count завдання виконано',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалити $count завдання?',
      many: 'Видалити $count завдань?',
      few: 'Видалити $count завдання?',
      one: 'Видалити $count завдання?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Прострочено';

  @override
  String get habitsTitle => 'Звички';

  @override
  String get habitsNew => 'Нова звичка';

  @override
  String get habitsEdit => 'Змінити звичку';

  @override
  String get habitsDetail => 'Звичка';

  @override
  String habitsProgressToday(String done, String total) {
    return 'Готово $done з $total';
  }

  @override
  String get habitsAllDone => 'Усі звички виконано. Прекрасно.';

  @override
  String get habitsKeepGoing => 'По одному маленькому кроку.';

  @override
  String get habitsNoneDue => 'На цей день нічого немає.';

  @override
  String get habitsEmptyTitle => 'Виростіть першу звичку';

  @override
  String get habitsEmptyMessage =>
      'Виберіть щось таке невелике, щоб виходило навіть у найважчий день.';

  @override
  String get habitsFieldName => 'Назва';

  @override
  String get habitsFieldNameHint => 'Наприклад, Прочитати 10 сторінок';

  @override
  String get habitsFieldDescription => 'Чому це важливо';

  @override
  String get habitsFieldDescriptionHint => 'Причина, до якої хочеться повернутися';

  @override
  String get habitsFieldSchedule => 'Як часто';

  @override
  String get habitsFieldTarget => 'Разів на день';

  @override
  String get habitsFieldUnit => 'Одиниця';

  @override
  String get habitsFieldUnitHint => 'склянки, хвилини, сторінки…';

  @override
  String get habitsReachTarget => 'Заповнити до цілі';

  @override
  String get habitsFocusMinutes => 'Фокус рахується у хвилинах';

  @override
  String get habitsFocusMinutesDetail =>
      'Сеанс фокусу додає свої хвилини. Інакше він рахується один раз.';

  @override
  String get habitsFieldStart => 'Дата початку';

  @override
  String get habitsFieldReminder => 'Щоденне нагадування';

  @override
  String get habitsFieldColor => 'Колір';

  @override
  String get habitsFieldIcon => 'Значок';

  @override
  String get habitsScheduleDaily => 'Щодня';

  @override
  String get habitsScheduleWeekdays => 'Дні';

  @override
  String get habitsSchedulePerWeek => 'Тиждень';

  @override
  String get habitsScheduleInterval => 'Своє';

  @override
  String get habitsScheduleTimesPerWeek => 'Разів на тиждень';

  @override
  String get habitsScheduleEveryDays => 'Інтервал у днях';

  @override
  String get habitsLabelDaily => 'Щодня';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count разу на тиждень',
      many: '$count разів на тиждень',
      few: '$count рази на тиждень',
      one: '$count раз на тиждень',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Кожні $count дня',
      many: 'Кожні $count днів',
      few: 'Кожні $count дні',
      one: 'Кожен $count день',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'У вихідні';

  @override
  String get habitsLabelWorkdays => 'У будні';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count днів',
      few: '$count дні',
      one: '$count день',
      zero: 'Серії ще немає',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тижня',
      many: '$count тижнів',
      few: '$count тижні',
      one: '$count тиждень',
      zero: 'Серії ще немає',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Поточна серія';

  @override
  String get habitsStatBest => 'Найкраща серія';

  @override
  String get habitsStatMonth => 'Останні 30 днів';

  @override
  String get habitsStatWeek => 'Цей тиждень';

  @override
  String get habitsStatTotal => 'Усього';

  @override
  String get habitsHistoryHint => 'Торкніться минулого дня, щоб змінити його.';

  @override
  String get habitsWeeklyChart => 'Успіх за тижнями';

  @override
  String get habitsWeeklyChartLabel => 'Частка успіху за кожен з останніх тижнів';

  @override
  String habitsMark(String name) {
    return 'Позначити як виконане: $name';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: сьогодні $done з $total. Додати ще';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: сьогодні $done з $total. Змінити кількість';
  }

  @override
  String habitsUnmark(String name) {
    return 'Скинути за цей день: $name';
  }

  @override
  String get habitsArchive => 'До архіву';

  @override
  String get habitsRestore => 'Відновити';

  @override
  String get habitsArchived => 'Звички в архіві';

  @override
  String get habitsArchivedToast => 'Звичка в архіві';

  @override
  String get habitsRestoredToast => 'Звичку відновлено';

  @override
  String get habitsArchivedEmpty => 'В архіві немає звичок';

  @override
  String get habitsArchivedEmptyMessage =>
      'Тут відпочивають звички з архіву разом зі своєю історією.';

  @override
  String get habitsDeleteTitle => 'Видалити цю звичку?';

  @override
  String get habitsDeleteMessage =>
      'Усю її історію теж буде видалено. Щоб зберегти записи, відправте звичку до архіву.';

  @override
  String get habitsDone => 'Зроблено';

  @override
  String get habitsNotDone => 'Не зроблено';

  @override
  String habitsWeekOf(String day) {
    return 'Тиждень з $day';
  }

  @override
  String get habitsReorder => 'Змінити порядок';

  @override
  String habitsPausedUntil(String day) {
    return 'На паузі до $day';
  }

  @override
  String get habitsPauseTitle => 'На скільки поставити на паузу?';

  @override
  String get habitsPauseOpen => 'Поки не відновлю';

  @override
  String get habitsPauseDetail => 'Серія залишиться, як є';

  @override
  String get goalsTitle => 'Цілі';

  @override
  String get goalsNew => 'Нова ціль';

  @override
  String get goalsEdit => 'Змінити ціль';

  @override
  String get goalsDetail => 'Ціль';

  @override
  String get goalsActive => 'Активні';

  @override
  String get goalsCompleted => 'Досягнуті';

  @override
  String get goalsShortTerm => 'Короткострокова';

  @override
  String get goalsLongTerm => 'Довгострокова';

  @override
  String get goalsEmptyTitle => 'Назвіть свою наступну вершину';

  @override
  String get goalsEmptyMessage =>
      'Поставте ціль, розділіть її на етапи й дивіться, як вона наближається.';

  @override
  String get goalsEmptyCompletedTitle => 'Ваш архів чекає';

  @override
  String get goalsEmptyCompletedMessage => 'Тут зберігаються досягнуті цілі.';

  @override
  String get goalsFieldTitle => 'Назва';

  @override
  String get goalsFieldTitleHint => 'Наприклад, Пробігти півмарафон';

  @override
  String get goalsFieldDescription => 'Опис';

  @override
  String get goalsFieldDescriptionHint => 'Що зміниться, коли ви дійдете?';

  @override
  String get goalsFieldHorizon => 'Горизонт';

  @override
  String get goalsFieldStart => 'Початок';

  @override
  String get goalsFieldEnd => 'Дата цілі';

  @override
  String get goalsFieldNoEnd => 'Без терміну';

  @override
  String get goalsFieldTracking => 'Чим вимірювати прогрес';

  @override
  String get goalsFieldTarget => 'Цільове значення';

  @override
  String get goalsFieldUnit => 'Одиниця';

  @override
  String get goalsFieldUnitHint => 'км, сторінки, …';

  @override
  String get goalsFieldMilestones => 'Етапи';

  @override
  String get goalsTrackMilestones => 'Етапи';

  @override
  String get goalsTrackTasks => 'Завдання';

  @override
  String get goalsTrackValue => 'Число';

  @override
  String get goalsMilestoneHint => 'Додати етап';

  @override
  String get goalsMilestoneRemove => 'Прибрати етап';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return 'Етапи: $done з $total';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return 'Завдання: $done з $total';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value з $target';
  }

  @override
  String get goalsTargetInvalid => 'Введіть число, більше за нуль';

  @override
  String get goalsEndBeforeStart => 'Дата цілі раніша за початок';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Лишилося $days дня',
      many: 'Лишилося $days днів',
      few: 'Лишилося $days дні',
      one: 'Лишився $days день',
      zero: 'Термін сьогодні',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Прострочено на $days дня',
      many: 'Прострочено на $days днів',
      few: 'Прострочено на $days дні',
      one: 'Прострочено на $days день',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Оновити значення';

  @override
  String get goalsCurrentValue => 'Поточне значення';

  @override
  String get goalsComplete => 'Завершити ціль';

  @override
  String get goalsReopen => 'Відкрити ціль знову';

  @override
  String goalsCompletedOn(String day) {
    return 'Досягнуто: $day';
  }

  @override
  String get goalsReadyTitle => 'У вас вийшло';

  @override
  String get goalsReadyMessage => 'Усе зроблено. Завершіть ціль, щоб зберегти її в архіві.';

  @override
  String get goalsLinkedTasks => 'Пов\'язані завдання';

  @override
  String get goalsAddTask => 'Додати завдання';

  @override
  String get goalsNoTasks => 'Завдань ще немає. Додайте наступний крок.';

  @override
  String get goalsNoMilestones => 'Етапів ще немає. Їх можна додати, змінивши ціль.';

  @override
  String get goalsChart => 'Прогрес із часом';

  @override
  String get goalsDeleteTitle => 'Видалити цю ціль?';

  @override
  String get goalsDeleteMessage => 'Її етапи буде видалено. Пов\'язані завдання залишаться.';

  @override
  String get goalsCelebrate => 'Ціль досягнуто. Для цього потрібен характер.';

  @override
  String get goalsLinkedHabits => 'Пов\'язані звички';

  @override
  String get goalsNoHabits =>
      'Пов\'яжіть звички на екрані їх зміни, і кожен виконаний день зарахується тут.';

  @override
  String get goalsTargetSame => 'Початок і ціль не можуть збігатися';

  @override
  String get goalsFieldTimes => 'Скільки днів виконати';

  @override
  String get goalsHabitsHint =>
      'Кожен день, коли виконано пов\'язану звичку, зараховується як один.';

  @override
  String get goalsFieldStartValue => 'Початкове значення';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done з $total днів';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, знизити до $target';
  }

  @override
  String get notesTitle => 'Нотатки';

  @override
  String get notesNew => 'Нова нотатка';

  @override
  String get notesNewChecklist => 'Новий список';

  @override
  String get notesActive => 'Нотатки';

  @override
  String get notesFavorites => 'Вибране';

  @override
  String get notesArchived => 'Архів';

  @override
  String get notesSearchHint => 'Пошук нотаток і міток';

  @override
  String get notesPinned => 'Закріплені';

  @override
  String get notesOthers => 'Усе інше';

  @override
  String get notesSortEdited => 'Нещодавно змінені';

  @override
  String get notesEmptyTitle => 'Тиха сторінка';

  @override
  String get notesEmptyMessage =>
      'Ідеї, списки й те, що варто зберегти. Vaelo зберігає, поки ви пишете.';

  @override
  String get notesEmptyFavorites => 'У вибраному ще порожньо';

  @override
  String get notesEmptyFavoritesMessage =>
      'Торкніться зірки в нотатці, щоб тримати її під рукою.';

  @override
  String get notesEmptyArchive => 'Архів порожній';

  @override
  String get notesEmptyArchiveMessage => 'Прибрані нотатки можна знайти тут пошуком.';

  @override
  String get notesTitleHint => 'Назва';

  @override
  String get notesBodyHint => 'Почніть писати…';

  @override
  String get notesItemHint => 'Додати пункт';

  @override
  String get notesItemRemove => 'Прибрати пункт';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Прибрати $count готового пункту',
      many: 'Прибрати $count готових пунктів',
      few: 'Прибрати $count готові пункти',
      one: 'Прибрати $count готовий пункт',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Прибрано $count пункту',
      many: 'Прибрано $count пунктів',
      few: 'Прибрано $count пункти',
      one: 'Прибрано $count пункт',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Переносити готове вниз';

  @override
  String get notesToChecklist => 'Перетворити на список';

  @override
  String get notesToText => 'Перетворити на текст';

  @override
  String get notesNowChecklist => 'Нотатка тепер список';

  @override
  String get notesNowText => 'Список тепер текст';

  @override
  String get notesMakeTask => 'Зробити завданням';

  @override
  String get notesMakeTasks => 'Зробити завдання з пунктів';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Додано $count завдання',
      many: 'Додано $count завдань',
      few: 'Додано $count завдання',
      one: 'Додано $count завдання',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Немає відкритих пунктів';

  @override
  String get notesUntitled => 'Без назви';

  @override
  String notesEditedAt(String when) {
    return 'Змінено: $when';
  }

  @override
  String get notesSaving => 'Збереження…';

  @override
  String get notesPin => 'Закріпити';

  @override
  String get notesUnpin => 'Відкріпити';

  @override
  String get notesFavorite => 'Додати до вибраного';

  @override
  String get notesUnfavorite => 'Прибрати з вибраного';

  @override
  String get notesArchive => 'До архіву';

  @override
  String get notesUnarchive => 'Повернути з архіву';

  @override
  String get notesArchivedToast => 'Нотатка в архіві';

  @override
  String get notesRestoredToast => 'Нотатку відновлено';

  @override
  String get notesDetails => 'Подробиці';

  @override
  String get notesColor => 'Колір';

  @override
  String get notesNoColor => 'Без кольору';

  @override
  String get notesDeleteTitle => 'Видалити цю нотатку?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done з $total';
  }

  @override
  String get notesFormatBold => 'Жирний';

  @override
  String get notesFormatItalic => 'Курсив';

  @override
  String get notesFormatUnderline => 'Підкреслений';

  @override
  String get notesFormatStrike => 'Закреслений';

  @override
  String get notesFormatHighlight => 'Виділення';

  @override
  String get notesFormatHeading => 'Заголовок';

  @override
  String get notesFormatBullets => 'Маркований список';

  @override
  String get notesSaveAs => 'Зберегти як файл';

  @override
  String get notesPhotosAdd => 'Додати фото';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Фото $number з $count';
  }

  @override
  String get notesPhotoRemoved => 'Фото видалено';

  @override
  String photosFull(String count) {
    return 'Сюди вміщується не більше $count фото';
  }

  @override
  String get notesPhotosFailed => 'Не вдалося додати фото';

  @override
  String get notesFormatQuote => 'Цитата';

  @override
  String get financeTitle => 'Гроші';

  @override
  String get financeAdd => 'Новий запис';

  @override
  String get financeEdit => 'Змінити запис';

  @override
  String get financeNet => 'Лишилося цього місяця';

  @override
  String get financeNetPast => 'Залишок';

  @override
  String get financeIncome => 'Дохід';

  @override
  String get financeExpense => 'Витрата';

  @override
  String get financeExpenses => 'Витрати';

  @override
  String get financeIncomes => 'Доходи';

  @override
  String get financeOverallBudget => 'Увесь місяць';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return 'Витрачено $spent з $budget';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'Лишилося $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Разом із $amount з минулого місяця';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Разом із $amount з попередніх місяців';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount понад бюджет';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name: місячний бюджет перевищено на $amount.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name: бюджет майже вичерпано. Лишилося $amount.';
  }

  @override
  String get financeBudgets => 'Бюджети';

  @override
  String get financeBudgetsEdit => 'Змінити';

  @override
  String get financeBudgetsEmpty =>
      'Задайте місячний ліміт, і Vaelo підкаже, коли стане тісно.';

  @override
  String get financeBudgetsSet => 'Задати бюджети';

  @override
  String get financeBudgetsIntro =>
      'Ліміти діють щомісяця. Залиште поле порожнім, якщо ліміт не потрібен.';

  @override
  String get financeMonthStart => 'Початок місяця';

  @override
  String get financeMonthStartDetail =>
      'Наприклад, у день зарплати. Від нього рахуються всі суми місяця.';

  @override
  String get financeCarryOver => 'Переносити залишок';

  @override
  String get financeCarryOverDetail =>
      'Те, що лишилося від бюджету минулого місяця, додається до цього.';

  @override
  String get financeCarryLast => 'Лише з минулого місяця';

  @override
  String get financeCarryAll => 'Накопичується щомісяця';

  @override
  String financeBudgetField(String name) {
    return 'Місячний ліміт: $name';
  }

  @override
  String get financeBudgetRemove => 'Прибрати ліміт';

  @override
  String get financeNoLimit => 'Без ліміту';

  @override
  String get financeCategories => 'Куди пішли';

  @override
  String get financeOther => 'Інше';

  @override
  String get financeTrend => 'Витрати за місяцями';

  @override
  String get financeRecent => 'Останні записи';

  @override
  String get financeHistory => 'Історія';

  @override
  String get financeHistorySearch => 'Пошук в описах';

  @override
  String get financeEmptyTitle => 'Чистий початок';

  @override
  String get financeEmptyMessage => 'Додавайте доходи й витрати. Місяць порахує себе сам.';

  @override
  String get financeFieldAmount => 'Сума';

  @override
  String get financeAmountInvalid => 'Введіть суму, більшу за нуль';

  @override
  String get financeFieldDescription => 'Опис';

  @override
  String get financeFieldDescriptionHint => 'На що це було?';

  @override
  String get financeFieldDay => 'Дата';

  @override
  String get financeFieldStarred => 'Важливо';

  @override
  String get financeFieldStarredDetail => 'Видно й на вашій лінії життя';

  @override
  String get financeFromSubscription => 'Записано з підписки';

  @override
  String get financeDeleteTitle => 'Видалити цей запис?';

  @override
  String get financeDeleteMessage => 'Він зникне з усіх підсумків.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Продовження, які ще будуть цього місяця: $amount';
  }

  @override
  String get entryPartAdd => 'Відокремити частину';

  @override
  String get entryPartAddDetail => 'Наприклад, мило серед продуктів';

  @override
  String get entryPartsTooMuch => 'Частини більші за загальну суму';

  @override
  String get entryReceipt => 'Чек';

  @override
  String get rulesTitle => 'Правила категорій';

  @override
  String get rulesIntro => 'Платежі з вашого банку з цими словами самі отримують категорію.';

  @override
  String get rulesNew => 'Нове правило';

  @override
  String get rulesWords => 'Слова в платежі';

  @override
  String get rulesWordsHint => 'Наприклад, назва магазину';

  @override
  String get rangeAny => 'За весь час';

  @override
  String get rangeOwn => 'Вибрати дні';

  @override
  String get rangeFirst => 'Перший день';

  @override
  String get rangeLast => 'Останній день';

  @override
  String get accountsTitle => 'Рахунки';

  @override
  String get accountsField => 'Рахунок';

  @override
  String get accountsNone => 'Без рахунку';

  @override
  String get accountsNew => 'Новий рахунок';

  @override
  String get accountsEdit => 'Змінити рахунок';

  @override
  String get accountsTotal => 'Усі рахунки разом';

  @override
  String get accountsBalance => 'Баланс';

  @override
  String get accountsEmptyTitle => 'Де лежать ваші гроші';

  @override
  String get accountsEmptyMessage =>
      'Додайте банківські рахунки, картки та готівку, щоб бачити, скільки на них.';

  @override
  String get accountsNameHint => 'Наприклад, Поточний рахунок';

  @override
  String get accountsOpening => 'Скільки було на початку';

  @override
  String get accountsOpeningDetail => 'До першого запису, який ви додасте у Vaelo.';

  @override
  String get accountsHas => 'Гроші';

  @override
  String get accountsOwes => 'Борг';

  @override
  String get accountsGone => 'Видалений рахунок';

  @override
  String get accountsNoMoves =>
      'Тут з\'явиться все, що списано з цього рахунку або надійшло на нього.';

  @override
  String get accountsDeleteTitle => 'Видалити цей рахунок?';

  @override
  String get accountsDeleteMessage =>
      'Його записи залишаться, але не належатимуть жодному рахунку.';

  @override
  String get transfersTitle => 'Перекази';

  @override
  String get transferNew => 'Переказати гроші';

  @override
  String get transferEdit => 'Змінити переказ';

  @override
  String get transferFrom => 'Звідки';

  @override
  String get transferTo => 'Куди';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return 'З рахунку $name';
  }

  @override
  String transferToName(String name) {
    return 'На рахунок $name';
  }

  @override
  String get transferSame => 'Виберіть два різні рахунки';

  @override
  String get transferNote => 'Переказ не вважається ні доходом, ні витратою.';

  @override
  String get transferDeleteTitle => 'Видалити цей переказ?';

  @override
  String get statementTitle => 'Банківська виписка';

  @override
  String get statementImport => 'Імпорт банківської виписки';

  @override
  String get statementImportDetail =>
      'Додає платежі з файлу вашого банку: CSV, OFX, QIF, CAMT або MT940';

  @override
  String get statementEmpty =>
      'Платежів не знайдено. Виберіть файл CSV, OFX, QIF, CAMT або MT940 із вашого банку.';

  @override
  String get statementNothing => 'З цими стовпцями платежів немає';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нового платежу',
      many: '$count нових платежів',
      few: '$count нові платежі',
      one: '$count новий платіж',
      zero: 'Нових платежів немає',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count платежу вже є у Vaelo, їх буде пропущено.',
      many: '$count платежів уже є у Vaelo, їх буде пропущено.',
      few: '$count платежі вже є у Vaelo, їх буде пропущено.',
      one: '$count платіж уже є у Vaelo, його буде пропущено.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Додано $count платежу',
      many: 'Додано $count платежів',
      few: 'Додано $count платежі',
      one: 'Додано $count платіж',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Стовпці у файлі';

  @override
  String statementColumn(String number) {
    return 'Стовпець $number';
  }

  @override
  String get statementOrder => 'Порядок у даті';

  @override
  String get statementDayFirst => 'День, потім місяць';

  @override
  String get statementMonthFirst => 'Місяць, потім день';

  @override
  String get statementIncome => 'Окремий стовпець для доходів';

  @override
  String get statementPlus => 'Суми без мінуса';

  @override
  String get subsTitle => 'Підписки';

  @override
  String get subsNew => 'Нова підписка';

  @override
  String get subsEdit => 'Змінити підписку';

  @override
  String get subsPerMonth => 'На місяць';

  @override
  String get subsPerYear => 'На рік';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count активної підписки',
      many: '$count активних підписок',
      few: '$count активні підписки',
      one: '$count активна підписка',
      zero: 'Немає активних підписок',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Наступна: $name, $day';
  }

  @override
  String get subsUpcoming => 'Скоро';

  @override
  String get subsPaused => 'На паузі';

  @override
  String get subsOver => 'Завершено';

  @override
  String subsInstalment(String number, String total) {
    return '$number із $total';
  }

  @override
  String get subsEmptyTitle => 'Поки що нічого не продовжується';

  @override
  String get subsEmptyMessage =>
      'Додайте те, за що платите регулярно. Кожне продовження записується як одна витрата у свій день.';

  @override
  String get subsFieldName => 'Назва';

  @override
  String get subsFieldNameHint => 'Наприклад, Музичний сервіс';

  @override
  String get subsFieldCycle => 'Період оплати';

  @override
  String get subsWeekly => 'Щотижня';

  @override
  String get subsMonthly => 'Щомісяця';

  @override
  String get subsQuarterly => 'Щокварталу';

  @override
  String get subsYearly => 'Щороку';

  @override
  String get subsPerWeekShort => '/ тиждень';

  @override
  String get subsPerMonthShort => '/ місяць';

  @override
  String get subsPerQuarterShort => '/ квартал';

  @override
  String get subsPerYearShort => '/ рік';

  @override
  String get subsFieldStart => 'Перший платіж';

  @override
  String get subsFieldStartDetail => 'Продовження до сьогодні не записуються';

  @override
  String get subsFieldNote => 'Нотатка';

  @override
  String get subsFieldNoteHint => 'Тариф, акаунт або як скасувати';

  @override
  String get subsReminderDay => 'Того ж дня';

  @override
  String get subsPause => 'На паузу';

  @override
  String get subsResume => 'Відновити';

  @override
  String get subsPausedToast => 'На паузі. Продовжень не буде, доки ви її не відновите.';

  @override
  String get subsResumedToast => 'Відновлено';

  @override
  String get subsDeleteTitle => 'Видалити цю підписку?';

  @override
  String get subsDeleteMessage => 'Уже записані платежі залишаться в історії.';

  @override
  String subsRenews(String day) {
    return 'Продовження: $day';
  }

  @override
  String get subsBookedOnce => 'Продовження додаються до витрат самі, рівно один раз.';

  @override
  String get subsIncome => 'Постійний дохід';

  @override
  String get subsIncomeNew => 'Новий постійний дохід';

  @override
  String get subsIncomeEdit => 'Змінити постійний дохід';

  @override
  String subsIncomeNext(String day) {
    return 'Наступне надходження: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Видалити цей постійний дохід?';

  @override
  String get calendarTitle => 'Календар';

  @override
  String get calendarMonth => 'Місяць';

  @override
  String get calendarWeek => 'Тиждень';

  @override
  String get calendarDay => 'День';

  @override
  String get calendarPreviousDay => 'Попередній день';

  @override
  String get calendarNextDay => 'Наступний день';

  @override
  String get calendarNewEvent => 'Нова подія';

  @override
  String get calendarEditEvent => 'Змінити подію';

  @override
  String get calendarToday => 'До сьогоднішнього дня';

  @override
  String get calendarEvents => 'Події';

  @override
  String get calendarFilterTasks => 'Завдання';

  @override
  String get calendarFilterHabits => 'Звички';

  @override
  String get calendarFilterGoals => 'Цілі';

  @override
  String get calendarFilterMoney => 'Продовження';

  @override
  String get calendarNothing => 'Планів немає';

  @override
  String get calendarNothingMessage => 'Вільний день. Насолоджуйтеся ним або наповніть його.';

  @override
  String get calendarUpcoming => 'Майбутні події';

  @override
  String get calendarNoUpcoming => 'У найближчі 60 днів подій немає.';

  @override
  String get calendarFieldTitle => 'Назва';

  @override
  String get calendarFieldTitleHint => 'Що буде?';

  @override
  String get calendarFieldAllDay => 'Увесь день';

  @override
  String get calendarFieldStarts => 'Початок';

  @override
  String get calendarFieldEnds => 'Кінець';

  @override
  String get calendarFieldLocation => 'Місце';

  @override
  String get calendarFieldLocationHint => 'Де?';

  @override
  String get calendarFieldNotes => 'Нотатки';

  @override
  String get calendarFieldNotesHint => 'Що важливо не забути';

  @override
  String get calendarEndInvalid => 'Кінець раніший за початок';

  @override
  String get calendarDeleteTitle => 'Видалити цю подію?';

  @override
  String get calendarDeleteMessage => 'Подію та її нагадування буде видалено.';

  @override
  String get calendarGoalDue => 'Дата цілі';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Етап цілі $goal';
  }

  @override
  String get calendarHabitDone => 'Зроблено';

  @override
  String get calendarRenewal => 'Продовження підписки';

  @override
  String get calendarPreviousWeek => 'Попередній тиждень';

  @override
  String get calendarNextWeek => 'Наступний тиждень';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запису',
      many: '$count записів',
      few: '$count записи',
      one: '$count запис',
      zero: 'планів немає',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'до $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Лише $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day і пізніше';
  }

  @override
  String get calendarDeleteAll => 'Усі дати';

  @override
  String get calendarFieldUntil => 'Повторювати до';

  @override
  String get calendarSaveTitle => 'Що змінити?';

  @override
  String get focusTitle => 'Фокус';

  @override
  String get focusToday => 'Фокус сьогодні';

  @override
  String focusGoalOf(String goal) {
    return 'ціль: $goal';
  }

  @override
  String get focusStart => 'Почати';

  @override
  String get focusPhaseFocus => 'Фокус';

  @override
  String get focusPhaseShortBreak => 'Коротка перерва';

  @override
  String get focusPhaseLongBreak => 'Довга перерва';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Раунд $round з $rounds';
  }

  @override
  String get focusPause => 'Пауза';

  @override
  String get focusResume => 'Продовжити';

  @override
  String get focusFinish => 'Завершити зараз';

  @override
  String get focusSkipBreak => 'Пропустити перерву';

  @override
  String get focusFinishTitle => 'Завершити цей сеанс?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Час, що вже минув, збережеться: $minutes.';
  }

  @override
  String get focusFinishShortMessage => 'Минуло менше хвилини, тому нічого не записано.';

  @override
  String get focusPausedState => 'На паузі';

  @override
  String get focusReturn => 'Відкрити сеанс';

  @override
  String focusEndsAt(String time) {
    return 'Кінець о $time';
  }

  @override
  String focusSince(String time) {
    return 'Від $time';
  }

  @override
  String get focusPlanTitle => 'Ритм';

  @override
  String get focusPlanEdit => 'Налаштувати ритм';

  @override
  String get focusFieldLength => 'Фокус';

  @override
  String get focusFieldShortBreak => 'Коротка перерва';

  @override
  String get focusFieldLongBreak => 'Довга перерва';

  @override
  String get focusFieldRounds => 'Раундів до довгої перерви';

  @override
  String get focusFieldGoal => 'Ціль на день';

  @override
  String get focusOpenEnded => 'Секундомір';

  @override
  String get focusOpenEndedDetail => 'Рахує час, доки ви не закінчите';

  @override
  String get focusPresets => 'Ваші ритми';

  @override
  String get focusPresetName => 'Зберегти ритм як…';

  @override
  String get focusAutoStart => 'Продовжувати автоматично';

  @override
  String get focusAutoStartDetail =>
      'Перерви й раунди змінюються без дотиків, поки Vaelo відкрито';

  @override
  String get focusKeepAwake => 'Не вимикати екран';

  @override
  String get focusKeepAwakeDetail => 'Поки таймер працює на екрані';

  @override
  String get focusTask => 'Робота над';

  @override
  String get focusTaskNone => 'Нічого конкретного';

  @override
  String get focusTaskPick => 'Над чим працюватимете?';

  @override
  String get focusDoneTitle => 'Чудово';

  @override
  String focusDoneMessage(String time) {
    return 'Повна увага: $time.';
  }

  @override
  String get focusBreakDoneTitle => 'Полегшало?';

  @override
  String get focusBreakDoneMessage => 'Перерву закінчено. Почніть, коли будете готові.';

  @override
  String get focusStartShortBreak => 'Почати коротку перерву';

  @override
  String get focusStartLongBreak => 'Почати довгу перерву';

  @override
  String get focusStartNext => 'Почати наступний раунд';

  @override
  String get focusLeave => 'Поки що досить';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Цей тиждень';

  @override
  String get focusGoalLine => 'Ціль';

  @override
  String get focusHistory => 'Історія сеансів';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сеансу',
      many: '$count сеансів',
      few: '$count сеанси',
      one: '$count сеанс',
      zero: 'Немає сеансів',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Додати сеанс';

  @override
  String get focusSessionEdit => 'Змінити сеанс';

  @override
  String get focusSessionLength => 'Час фокусу';

  @override
  String get focusSessionAhead => 'Цей сеанс закінчився б у майбутньому';

  @override
  String get focusAverage => 'У середньому за активний день';

  @override
  String get focusBestDay => 'Найкращий день';

  @override
  String get focusSessionFull => 'Завершено';

  @override
  String get focusSessionPart => 'Завершено раніше';

  @override
  String get focusDeleteTitle => 'Видалити цей сеанс?';

  @override
  String get focusDeleteMessage => 'Його час і XP буде видалено.';

  @override
  String get focusEmptyTitle => 'Місце для думок';

  @override
  String get focusEmptyMessage =>
      'Виберіть одну справу, запустіть таймер, а решта нехай зачекає.';

  @override
  String get focusExactTitle => 'Нехай таймер дзвонить вчасно';

  @override
  String get focusExactMessage =>
      'Android може затримати сигнал завершення, якщо Vaelo не можна ставити точні будильники.';

  @override
  String get focusExactAllow => 'Дозволити';

  @override
  String get focusMinimize => 'Згорнути';

  @override
  String get journalTitle => 'Щоденник';

  @override
  String get journalToday => 'Як минув день?';

  @override
  String get journalWrite => 'Написати про сьогодні';

  @override
  String get journalContinue => 'Продовжити запис за сьогодні';

  @override
  String get journalSearch => 'Пошук у записах';

  @override
  String get journalMoodQuestion => 'Як ви почуваєтеся?';

  @override
  String get journalMoodRough => 'Важко';

  @override
  String get journalMoodLow => 'Сумно';

  @override
  String get journalMoodSteady => 'Рівно';

  @override
  String get journalMoodGood => 'Добре';

  @override
  String get journalMoodRadiant => 'Чудово';

  @override
  String get journalHighlight => 'Найкраща мить дня';

  @override
  String get journalHighlightHint => 'Дрібниця теж рахується';

  @override
  String get journalRating => 'Як загалом минув день?';

  @override
  String journalRatingValue(String rating) {
    return '$rating з 10';
  }

  @override
  String get journalQuestions => 'Три запитання';

  @override
  String get journalOwnQuestions => 'Ваші запитання';

  @override
  String get journalOwnIntro => 'Щоденник ставить їх щодня.';

  @override
  String get journalQuestionNew => 'Нове запитання';

  @override
  String get journalQuestionEdit => 'Змінити запитання';

  @override
  String get journalQuestionHint => 'Наприклад: Що мене розсмішило?';

  @override
  String get journalQuestionDrop => 'Більше не питати';

  @override
  String get journalQuestionsAside => 'Більше не ставляться';

  @override
  String get journalQuestionAgain => 'Питати знову';

  @override
  String get journalVaeloQuestions => 'Запитання від Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Три щодня, завжди різні';

  @override
  String get journalAnswerHint => 'Ваша відповідь';

  @override
  String get journalReflection => 'Є ще щось на душі?';

  @override
  String get journalReflectionHint => 'Пишіть вільно. Це залишиться на вашому пристрої.';

  @override
  String get journalPromptGrateful => 'За що ви сьогодні вдячні?';

  @override
  String get journalPromptLearned => 'Що ви сьогодні дізналися?';

  @override
  String get journalPromptProud => 'Чим ви сьогодні пишаєтеся?';

  @override
  String get journalPromptChallenge => 'Що було важко і як ви з цим упоралися?';

  @override
  String get journalPromptEnergy => 'Що дало вам сили, а що їх забрало?';

  @override
  String get journalPromptKindness => 'Хто був до вас добрий або кому ви допомогли?';

  @override
  String get journalPromptDifferently => 'Що б ви зробили інакше?';

  @override
  String get journalPromptLookingForward => 'Чого ви чекаєте з радістю?';

  @override
  String get journalPromptLetGo => 'Що можна відпустити сьогодні ввечері?';

  @override
  String get journalEmptyTitle => 'Ваша історія починається тут';

  @override
  String get journalEmptyMessage =>
      'Кілька чесних рядків на день. Зашифровано й лише на цьому пристрої.';

  @override
  String get journalEntries => 'Записи';

  @override
  String get journalMonthEmpty => 'Цього місяця записів немає.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня поспіль',
      many: '$days днів поспіль',
      few: '$days дні поспіль',
      one: '$days день поспіль',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Видалити цей запис?';

  @override
  String get journalNoWords => 'Лише настрій';

  @override
  String get journalPrivate => 'Особисте. Ніколи не залишає цей пристрій.';

  @override
  String get journalFuture => 'Цей день ще не настав.';

  @override
  String get reviewTitle => 'Підсумки тижня';

  @override
  String get reviewScore => 'Рахунок тижня';

  @override
  String reviewScoreUp(String points) {
    return 'На $points більше, ніж тижнем раніше';
  }

  @override
  String reviewScoreDown(String points) {
    return 'На $points менше, ніж тижнем раніше';
  }

  @override
  String get reviewScoreSame => 'Так само, як тижнем раніше';

  @override
  String get reviewScoreNone =>
      'Поки що мало даних. Рахунок з\'явиться, коли ви почнете планувати, відмічати або працювати у фокусі.';

  @override
  String get reviewCompleted => 'Виконано';

  @override
  String get reviewPostponed => 'Перенесено';

  @override
  String get reviewHabitRate => 'Звички';

  @override
  String get reviewFocusTime => 'Час фокусу';

  @override
  String get reviewCompletedTasks => 'Що вдалося зробити';

  @override
  String get reviewPostponedTasks => 'Що перенесено далі';

  @override
  String get reviewNoCompleted => 'Цього тижня немає завершених завдань.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'і ще $count');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Звички';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done з $expected';
  }

  @override
  String get reviewGoals => 'Цілі в русі';

  @override
  String reviewGoalChange(String before, String after) {
    return 'З $before до $after';
  }

  @override
  String get reviewNoGoals => 'Цього тижня жодна ціль не зрушила.';

  @override
  String get reviewMoney => 'Гроші';

  @override
  String get reviewMoneyNet => 'Залишок';

  @override
  String get reviewMood => 'Середній настрій';

  @override
  String get reviewNotes => 'Ваші нотатки';

  @override
  String get reviewWins => 'Що вийшло добре?';

  @override
  String get reviewWinsHint => 'Перемоги, великі й маленькі';

  @override
  String get reviewLessons => 'Що ви візьмете із собою?';

  @override
  String get reviewLessonsHint => 'Що залишити, змінити або припинити';

  @override
  String get reviewIntentions => 'Наміри на цей тиждень';

  @override
  String get reviewNextIntentions => 'Задати на наступний тиждень';

  @override
  String get reviewIntentionHint => 'Одна важлива справа';

  @override
  String get reviewIntentionRemove => 'Прибрати намір';

  @override
  String get reviewIntention => 'Намір';

  @override
  String get reviewNoIntentions => 'На цей тиждень нічого не задано.';

  @override
  String get achTitle => 'Досягнення';

  @override
  String achLevel(String level) {
    return 'Рівень $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP до рівня $level';
  }

  @override
  String get achBadges => 'Відзнаки';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked з $total';
  }

  @override
  String get achGroupTasks => 'Зроблені справи';

  @override
  String get achGroupHabits => 'Звички';

  @override
  String get achGroupFocus => 'Фокус';

  @override
  String get achGroupGoals => 'Цілі';

  @override
  String get achGroupReflection => 'Роздуми';

  @override
  String get achGroupConsistency => 'Сталість';

  @override
  String achProgress(String value, String target) {
    return '$value з $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Отримано: $day';
  }

  @override
  String get achLocked => 'Ще не отримано';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Світи кольору';

  @override
  String get achRewardsMessage => 'Нові рівні відкривають нові кольори для всього застосунку.';

  @override
  String achRewardLocked(String level) {
    return 'З рівня $level';
  }

  @override
  String get achRewardApplied => 'Вибрано';

  @override
  String get achHistory => 'Історія XP';

  @override
  String get achHistoryEmpty => 'XP з\'являться тут, щойно ви щось завершите.';

  @override
  String get achXpWeek => 'XP за останні 7 днів';

  @override
  String get achSourceTask => 'Завдання виконано';

  @override
  String get achSourceHabit => 'Звичку виконано';

  @override
  String get achSourceFocus => 'Сеанс фокусу';

  @override
  String get achSourceGoal => 'Ціль досягнуто';

  @override
  String get achSourceMilestone => 'Етап досягнуто';

  @override
  String get achSourceJournal => 'Запис у щоденнику';

  @override
  String get achSourceReview => 'Підсумки тижня';

  @override
  String get achSourceAchievement => 'Відзнаку отримано';

  @override
  String get achUnlockedTitle => 'Відзнаку отримано';

  @override
  String achLevelUpTitle(String level) {
    return 'Рівень $level';
  }

  @override
  String get achLevelUpMessage => 'Ваша наполеглива праця помітна.';

  @override
  String achLevelUpReward(String name) {
    return '$name: тепер доступно у Світах кольору.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отримано $count відзнаки',
      many: 'Отримано $count відзнак',
      few: 'Отримано $count відзнаки',
      one: 'Отримано $count відзнаку',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Ви не гаяли часу. Усі вони в розділі Досягнення.';

  @override
  String get achContinue => 'Далі';

  @override
  String get achView => 'Показати все';

  @override
  String get auraDawn => 'Світанок';

  @override
  String get auraTide => 'Приплив';

  @override
  String get auraPolar => 'Сяйво';

  @override
  String get auraRosewood => 'Палісандр';

  @override
  String get auraMeadow => 'Лука';

  @override
  String get auraTwilight => 'Сутінки';

  @override
  String get auraSolar => 'Сонце';

  @override
  String get badgeFirstStep => 'Перший крок';

  @override
  String get badgeFirstStepInfo => 'Виконайте перше завдання';

  @override
  String get badgeSteadyHands => 'Впевнені руки';

  @override
  String get badgeSteadyHandsInfo => 'Виконайте 25 завдань';

  @override
  String get badgeCentury => 'Сотня';

  @override
  String get badgeCenturyInfo => 'Виконайте 100 завдань';

  @override
  String get badgeUnstoppable => 'Не зупинити';

  @override
  String get badgeUnstoppableInfo => 'Виконайте 500 завдань';

  @override
  String get badgeEyeOnTheBall => 'Точно в ціль';

  @override
  String get badgeEyeOnTheBallInfo => 'Виконайте 20 завдань з високим пріоритетом';

  @override
  String get badgeThreeInARow => 'Три поспіль';

  @override
  String get badgeThreeInARowInfo => 'Виконуйте завдання 3 дні поспіль';

  @override
  String get badgeWeekOfWins => 'Тиждень перемог';

  @override
  String get badgeWeekOfWinsInfo => 'Виконуйте завдання 7 днів поспіль';

  @override
  String get badgeMonthOfWins => 'Місяць перемог';

  @override
  String get badgeMonthOfWinsInfo => 'Виконуйте завдання 30 днів поспіль';

  @override
  String get badgeSeedPlanted => 'Насінину посаджено';

  @override
  String get badgeSeedPlantedInfo => 'Відмітьте звичку вперше';

  @override
  String get badgeWeekStreak => 'Ритм';

  @override
  String get badgeWeekStreakInfo => 'Досягніть серії 7 в одній звичці';

  @override
  String get badgeTakingRoot => 'Пускає коріння';

  @override
  String get badgeTakingRootInfo => 'Досягніть серії 21 в одній звичці';

  @override
  String get badgeSecondNature => 'Друга натура';

  @override
  String get badgeSecondNatureInfo => 'Досягніть серії 66 в одній звичці';

  @override
  String get badgeHundredCheckIns => 'Сто разів';

  @override
  String get badgeHundredCheckInsInfo => 'Відмітьте звички 100 разів';

  @override
  String get badgeDeepBreath => 'Глибокий вдих';

  @override
  String get badgeDeepBreathInfo => 'Завершіть перший сеанс фокусу';

  @override
  String get badgeInTheZone => 'У потоці';

  @override
  String get badgeInTheZoneInfo => 'Проведіть у фокусі 2 години за день';

  @override
  String get badgeTenHours => 'Десять годин глибини';

  @override
  String get badgeTenHoursInfo => 'Проведіть у фокусі 10 годин загалом';

  @override
  String get badgeFiftyHours => 'Майстер тиші';

  @override
  String get badgeFiftyHoursInfo => 'Проведіть у фокусі 50 годин загалом';

  @override
  String get badgeFirstMilestone => 'На мапі';

  @override
  String get badgeFirstMilestoneInfo => 'Досягніть першого етапу';

  @override
  String get badgeSummit => 'Вершина';

  @override
  String get badgeSummitInfo => 'Досягніть цілі';

  @override
  String get badgeMountainRange => 'Гірський хребет';

  @override
  String get badgeMountainRangeInfo => 'Досягніть 5 цілей';

  @override
  String get badgeDearDiary => 'Любий щоденнику';

  @override
  String get badgeDearDiaryInfo => 'Зробіть перший запис у щоденнику';

  @override
  String get badgeHonestWeek => 'Чесний тиждень';

  @override
  String get badgeHonestWeekInfo => 'Пишіть у щоденник 7 днів поспіль';

  @override
  String get badgePenInHand => 'Перо в руці';

  @override
  String get badgePenInHandInfo => 'Напишіть 25 нотаток';

  @override
  String get badgeLookingBack => 'Погляд назад';

  @override
  String get badgeLookingBackInfo => 'Підбийте підсумки першого тижня';

  @override
  String get badgeFourSundays => 'Чотири неділі';

  @override
  String get badgeFourSundaysInfo => 'Підбийте підсумки 4 тижнів';

  @override
  String get badgeLevelFive => 'На підйомі';

  @override
  String get badgeLevelFiveInfo => 'Досягніть рівня 5';

  @override
  String get badgeLevelTen => 'Самий полудень';

  @override
  String get badgeLevelTenInfo => 'Досягніть рівня 10';

  @override
  String get badgeSaveTheDate => 'Дату записано';

  @override
  String get badgeSaveTheDateInfo => 'Додайте першу подію до календаря';

  @override
  String get badgeWellPlanned => 'Усе за планом';

  @override
  String get badgeWellPlannedInfo => 'Додайте 25 подій до календаря';

  @override
  String get badgeEveryCoin => 'Кожна копійка важлива';

  @override
  String get badgeEveryCoinInfo => 'Запишіть перший дохід або витрату';

  @override
  String get badgeClearView => 'Ясна картина';

  @override
  String get badgeClearViewInfo => 'Записуйте доходи або витрати у 30 різних днів';

  @override
  String get badgeInThePlus => 'У плюсі';

  @override
  String get badgeInThePlusInfo => 'Завершіть місяць, у якому доходи більші за витрати';

  @override
  String get timelineTitle => 'Лінія життя';

  @override
  String get timelineTasks => 'Завдання';

  @override
  String get timelineHabits => 'Звички';

  @override
  String get timelineGoals => 'Цілі';

  @override
  String get timelineFocus => 'Фокус';

  @override
  String get timelineJournal => 'Щоденник';

  @override
  String get timelineNotes => 'Нотатки';

  @override
  String get timelineMoney => 'Гроші';

  @override
  String get timelineBadges => 'Відзнаки';

  @override
  String get timelineTaskDone => 'Виконано завдання';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Досягнуто серії: $days дня',
      many: 'Досягнуто серії: $days днів',
      few: 'Досягнуто серії: $days дні',
      one: 'Досягнуто серії: $days день',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Досягнуто етапу';

  @override
  String get timelineGoal => 'Досягнуто цілі';

  @override
  String timelineFocused(String time) {
    return 'У фокусі: $time';
  }

  @override
  String get timelineJournalWritten => 'Запис у щоденнику';

  @override
  String get timelineNoteWritten => 'Написано нотатку';

  @override
  String get timelineEvent => 'Подія';

  @override
  String get timelineReview => 'Погляд на минулий тиждень';

  @override
  String timelineMoneyIn(String amount) {
    return 'Отримано $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Витрачено $amount';
  }

  @override
  String get timelineBadge => 'Отримано відзнаку';

  @override
  String get timelineEmptyTitle => 'Ваша лінія починається сьогодні';

  @override
  String get timelineEmptyMessage =>
      'Тут збираються виконані завдання, серії, нотатки й етапи.';

  @override
  String get timelineAllTime => 'Увесь час';

  @override
  String get statsTitle => 'Статистика';

  @override
  String get statsDay => 'День';

  @override
  String get statsWeek => 'Тиждень';

  @override
  String get statsMonth => 'Місяць';

  @override
  String get statsYear => 'Рік';

  @override
  String statsYearTitle(String year) {
    return 'Ваш $year рік';
  }

  @override
  String get statsYearBest => 'Найкращий місяць';

  @override
  String get statsYearHabit => 'Найстійкіша звичка';

  @override
  String get statsScore => 'Продуктивність';

  @override
  String get statsScoreInfo => 'Як рахується рахунок';

  @override
  String get statsScoreExplain =>
      'Рахунок складається з виконаних завдань (40), звичок (30), фокусу відносно вашої цілі (20) і днів зі щоденником (10). Те, чим ви не користуєтеся, не враховується й тому ніколи не знижує рахунок.';

  @override
  String get statsNoData => 'За цей період нічого немає';

  @override
  String get statsNoDataMessage =>
      'Заплануйте завдання, відмітьте звичку або попрацюйте у фокусі.';

  @override
  String get statsGrowth => 'Зростання з часом';

  @override
  String get statsTasks => 'Завдання';

  @override
  String get statsTaskRate => 'Частка виконаних';

  @override
  String get statsTasksDone => 'Виконано за день';

  @override
  String get statsTasksDoneMonth => 'Виконано за місяць';

  @override
  String statsDoneOf(String done, String total) {
    return 'Готово $done з $total';
  }

  @override
  String get statsHabits => 'Звички';

  @override
  String get statsHabitRate => 'Частка успіху';

  @override
  String statsHabitDone(String done, String expected) {
    return 'Виконано $done з $expected';
  }

  @override
  String get statsFocus => 'Фокус';

  @override
  String get statsFocusPerDay => 'Фокус за день';

  @override
  String get statsFocusPerMonth => 'Фокус за місяць';

  @override
  String get statsGoals => 'Прогрес цілей';

  @override
  String get statsMoney => 'Гроші';

  @override
  String get statsMoneyPerDay => 'Витрати за день';

  @override
  String get statsMood => 'Настрій';

  @override
  String get statsPrevious => 'Попередній період';

  @override
  String get statsNext => 'Наступний період';

  @override
  String statsPoints(String points) {
    return '$points б.';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points до попереднього періоду';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points до попереднього періоду';
  }

  @override
  String get statsVersusSame => 'Без змін до попереднього періоду';

  @override
  String get dashMorning => 'Доброго ранку';

  @override
  String get dashAfternoon => 'Добрий день';

  @override
  String get dashEvening => 'Добрий вечір';

  @override
  String get dashNight => 'Доброї ночі';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'дня виконано';

  @override
  String get dashNothingPlanned => 'Поки що нічого не заплановано';

  @override
  String get dashClear => 'На сьогодні все зроблено';

  @override
  String get dashArcLabel => 'Прогрес за сьогодні';

  @override
  String get dashAgenda => 'Далі';

  @override
  String get dashAgendaEmpty => 'Ваш день вільний. Додайте найважливіше.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count важливих',
      many: '$count важливих',
      few: '$count важливі',
      one: '$count важлива',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Скоро';

  @override
  String get dashOverdue => 'Прострочені';

  @override
  String get dashOverdueMove => 'Перенести все на сьогодні';

  @override
  String get dashOverdueMoved => 'Перенесено на сьогодні';

  @override
  String get dashHabits => 'Звички';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done з $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вчора пропущено $count звички',
      many: 'Вчора пропущено $count звичок',
      few: 'Вчора пропущено $count звички',
      one: 'Вчора пропущено $count звичку',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Почніть з однієї маленької звички.';

  @override
  String get dashGoals => 'Цілі';

  @override
  String get dashGoalsEmpty => 'Чого ви хочете досягти?';

  @override
  String get dashFocus => 'Фокус сьогодні';

  @override
  String get dashFocusStart => 'Почати';

  @override
  String get dashMoney => 'Гроші цього місяця';

  @override
  String dashMoneySpent(String month) {
    return 'витрати $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Запишіть першу витрату $month.';
  }

  @override
  String get dashMood => 'Як ви?';

  @override
  String get dashReviewReady => 'Підсумки тижня готові';

  @override
  String get dashReviewReadyMessage =>
      'Подивіться, як минув тиждень, і налаштуйтеся на наступний.';

  @override
  String get dashIntentions => 'Наміри на тиждень';

  @override
  String get dashIntentionsEmpty => 'Виберіть, що важливо цього тижня.';

  @override
  String get dashSpark => 'Думка на сьогодні';

  @override
  String get dashMemories => 'Цього дня';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count місяця тому',
      many: '$count місяців тому',
      few: '$count місяці тому',
      one: '1 місяць тому',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count року тому',
      many: '$count років тому',
      few: '$count роки тому',
      one: '1 рік тому',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Налаштувати екран Сьогодні';

  @override
  String get dashCustomizeMessage => 'Перетягніть, щоб змінити порядок. Вимкніть непотрібне.';

  @override
  String get dashQuickTask => 'Завдання';

  @override
  String get dashQuickHabit => 'Звичка';

  @override
  String get dashQuickGoal => 'Ціль';

  @override
  String get dashQuickNote => 'Нотатка';

  @override
  String get dashQuickExpense => 'Витрата';

  @override
  String get dashQuickIncome => 'Дохід';

  @override
  String get dashQuickEvent => 'Подія';

  @override
  String get dashQuickFocus => 'Фокус';

  @override
  String get dashQuickJournal => 'Щоденник';

  @override
  String get dashCreateTitle => 'Що у вас на думці?';

  @override
  String get shareTitle => 'Що з цього зробити?';

  @override
  String get shareUnknown => 'Vaelo не може відкрити цей файл.';

  @override
  String get spark1 => 'Одна закінчена справа краща за п\'ять початих.';

  @override
  String get spark2 => 'Маленькі кроки, якщо робити їх щодня, стають відстанню.';

  @override
  String get spark3 => 'Почніть раніше, ніж відчуєте готовність.';

  @override
  String get spark4 => 'Відпочинок — частина роботи, а не перерва в ній.';

  @override
  String get spark5 => 'Зробіть важке, поки день молодий.';

  @override
  String get spark6 => 'Ми стаємо тим, що повторюємо.';

  @override
  String get spark7 => 'Залиште в дні трохи місця для удачі.';

  @override
  String get spark8 => 'Прогрес любить компанію. Поєднайте звичку з тим, що вже робите.';

  @override
  String get spark9 => 'Ясний план — це різновид спокою.';

  @override
  String get spark10 => 'Не треба робити все. Треба зробити наступне.';

  @override
  String get spark11 => 'Увага — найрідкісніший подарунок. Віддайте її одній справі.';

  @override
  String get spark12 => 'Вчора — це урок, а не вирок.';

  @override
  String get spark13 => 'Нехай почати буде легко, а пропустити важко.';

  @override
  String get spark14 => 'Скажіть «ні» один раз, і ви скажете «так» чомусь кращому.';

  @override
  String get spark15 => 'Повільно означає плавно, а плавно доходить до мети.';

  @override
  String get spark16 => 'Святкуйте звичайні дні. На них тримається решта.';

  @override
  String get spark17 => 'Якщо справа на дві хвилини, нехай це будуть дві хвилини зараз.';

  @override
  String get spark18 => 'Сонце сходить тихо. Добра робота теж.';

  @override
  String get spark19 => 'Завершіть день і відпустіть його.';

  @override
  String get spark20 => 'Цікавість заведе вас далі, ніж тиск.';

  @override
  String get spark21 => 'Запишіть це, і голова зможе відпустити.';

  @override
  String get hubTitle => 'Розділи';

  @override
  String get hubPlan => 'Планувати';

  @override
  String get hubReflect => 'Осмислювати';

  @override
  String get hubGrow => 'Зростати';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count події сьогодні',
      many: '$count подій сьогодні',
      few: '$count події сьогодні',
      one: '$count подія сьогодні',
      zero: 'Сьогодні подій немає',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count активної цілі',
      many: '$count активних цілей',
      few: '$count активні цілі',
      one: '$count активна ціль',
      zero: 'Немає активних цілей',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нотатки',
      many: '$count нотаток',
      few: '$count нотатки',
      one: '$count нотатка',
      zero: 'Нотаток ще немає',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return 'Витрачено за місяць: $amount';
  }

  @override
  String hubFocus(String time) {
    return 'Сьогодні $time';
  }

  @override
  String get hubFocusRunning => 'Триває сеанс';

  @override
  String get hubJournalToday => 'Сьогодні записано';

  @override
  String get hubJournalOpen => 'Сьогодні записів немає';

  @override
  String hubReview(String day) {
    return 'Тиждень з $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Рівень $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Від $date';
  }

  @override
  String get hubStatistics => 'Звіти й зростання';

  @override
  String get hubSettings => 'Вигляд, нагадування, копія';

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get settingsName => 'Ваше ім\'я';

  @override
  String get settingsNameHint => 'Як Vaelo вас вітає';

  @override
  String get settingsNameNone => 'Не задано';

  @override
  String get settingsAppearance => 'Вигляд';

  @override
  String get settingsThemeSystem => 'Системний';

  @override
  String get settingsThemeLight => 'Світлий';

  @override
  String get settingsThemeDark => 'Темний';

  @override
  String get settingsPureBlack => 'Чисто чорний';

  @override
  String get settingsPureBlackDetail => 'Заощаджує заряд на екранах OLED';

  @override
  String get settingsReducedEffects => 'Менше ефектів';

  @override
  String get settingsReducedEffectsDetail =>
      'Менше розмиття й руху, плавніше на старших телефонах';

  @override
  String get settingsCelebrations => 'Вітання';

  @override
  String get settingsCelebrationsDetail =>
      'Показує повідомлення про кожен новий рівень і відзнаку';

  @override
  String get settingsRegion => 'Мова й регіон';

  @override
  String get settingsLanguage => 'Мова';

  @override
  String get settingsLanguageName => 'Українська';

  @override
  String get settingsLanguageSystem => 'Як на пристрої';

  @override
  String get settingsCurrency => 'Валюта';

  @override
  String get settingsCurrencyDetail => 'Змінюється лише знак, суми лишаються ті самі';

  @override
  String get settingsOrganize => 'Порядок';

  @override
  String get settingsNotifications => 'Сповіщення';

  @override
  String get settingsNotificationsOn => 'Увімкнено';

  @override
  String get settingsNotificationsOff => 'Вимкнено';

  @override
  String get settingsData => 'Дані й копія';

  @override
  String get settingsAbout => 'Про застосунок Vaelo';

  @override
  String get settingsMore => 'Ще';

  @override
  String get settingsFirstWeekday => 'Початок тижня';

  @override
  String get settingsDayHours => 'Мій день';

  @override
  String get settingsDayHoursDetail =>
      'Дуга на екрані Сьогодні йде від першого часу до другого.';

  @override
  String get settingsSwipeRight => 'Змахування завдання праворуч';

  @override
  String get settingsSwipeLeft => 'Змахування завдання ліворуч';

  @override
  String get settingsDayStart => 'Мій день починається о';

  @override
  String get settingsDayEnd => 'Мій день закінчується о';

  @override
  String get settingsLock => 'Блокування застосунку';

  @override
  String get settingsLockDetail =>
      'Відкривається відбитком пальця, обличчям або PIN-кодом телефону';

  @override
  String get settingsLockMissing => 'Спершу налаштуйте блокування екрана на телефоні.';

  @override
  String get settingsLockAfter => 'Блокувати через';

  @override
  String get settingsHideButtons => 'Нагадування без кнопок';

  @override
  String get settingsHideButtonsDetail =>
      'Не відкривши застосунок, ніхто не зможе нічого позначити чи відкласти.';

  @override
  String get settingsLockAtOnce => 'Одразу';

  @override
  String get settingsHide => 'Ховати в недавніх';

  @override
  String get settingsHideDetail =>
      'Там показується порожня картка. В Android 12 і старіших це забороняє й знімки екрана.';

  @override
  String get settingsHideTitles => 'Приховувати назви в нагадуваннях і віджетах';

  @override
  String get settingsHideTitlesDetail => 'Вони кажуть лише, що щось чекає, але не що саме.';

  @override
  String get settingsPromise => 'Як захищено ваші дані';

  @override
  String get notifTitle => 'Сповіщення';

  @override
  String get notifBlockedTitle => 'Сповіщення вимкнено';

  @override
  String get notifBlockedMessage => 'Зараз Android не дозволяє Vaelo надсилати сповіщення.';

  @override
  String get notifAllow => 'Дозволити';

  @override
  String get notifTopics => 'Нагадувати мені';

  @override
  String get notifTopicTasks => 'Завдання';

  @override
  String get notifTopicHabits => 'Звички';

  @override
  String get notifTopicEvents => 'Події';

  @override
  String get notifTopicSubscriptions => 'Продовження підписок';

  @override
  String get notifTopicFocus => 'Сеанси фокусу й перерви';

  @override
  String get notifTopicBudgets => 'Бюджети, що закінчуються';

  @override
  String get notifTopicGoals => 'Цілі та етапи';

  @override
  String get notifSummary => 'Огляд дня';

  @override
  String get notifSummaryDetail => 'Що заплановано, щодня о цій порі';

  @override
  String get notifSnooze => 'Відкласти на';

  @override
  String get notifSnoozeDetail => 'Коли ви відкладаєте нагадування';

  @override
  String get notifAllDay => 'Час для справ на весь день';

  @override
  String get notifAllDayDetail => 'Завдання й події без часу, а також продовження';

  @override
  String get notifExact => 'Точний час';

  @override
  String get notifExactOn => 'Нагадування дзвонять хвилина в хвилину';

  @override
  String get notifExactOff => 'Android може затримати нагадування на кілька хвилин';

  @override
  String get notifLocal =>
      'Кожне нагадування створюється на цьому пристрої. Нічого не надсилається через інтернет.';

  @override
  String get notifJournalDetail => 'Щодня, якщо запису ще немає';

  @override
  String get notifReviewDetail => 'В останній день тижня';

  @override
  String get notifBackupDetail => 'Через 30 днів після останньої';

  @override
  String get dataTitle => 'Дані й копія';

  @override
  String get dataBackup => 'Резервна копія';

  @override
  String get dataBackupCreate => 'Створити копію';

  @override
  String get dataBackupPlain => 'Без пароля файл може прочитати кожен, хто його має.';

  @override
  String get dataBackupSaved => 'Копію збережено';

  @override
  String get dataRestore => 'Відновити копію';

  @override
  String get dataRestoreDetail => 'Замінює те, що є на цьому пристрої';

  @override
  String get dataRestoreParts => 'Що повернути?';

  @override
  String get dataRestoreTitle => 'Відновити цю копію?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Копія від $date ($rows). Усе, що зараз є у Vaelo, буде замінено.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Те, що є в копії від $date для цих розділів, замінить нинішній вміст: $parts. Усе інше залишиться як є.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запису',
      many: '$count записів',
      few: '$count записи',
      one: '$count запис',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Відновити';

  @override
  String get dataRestored => 'Копію відновлено';

  @override
  String get dataExport => 'Експорт';

  @override
  String get dataExportDetail => 'Файли CSV для таблиць';

  @override
  String get dataExportTasks => 'Завдання';

  @override
  String get dataExportHabits => 'Записи звичок';

  @override
  String get dataExportMoney => 'Грошові записи';

  @override
  String get dataExportFocus => 'Сеанси фокусу';

  @override
  String get dataExportSaved => 'Файл збережено';

  @override
  String get dataExportPages => 'Файли PDF або текстові файли';

  @override
  String get dataExportNotesPhotos =>
      'Без фотографій. Окрему нотатку можна зберегти разом з її фото.';

  @override
  String get exportFormat => 'Зберегти як';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Гарно виглядає на папері й на будь-якому екрані';

  @override
  String get exportText => 'Текстовий файл';

  @override
  String get exportTextDetail => 'Лише слова, відкривається всюди';

  @override
  String get exportNothing => 'Поки що нічого зберігати.';

  @override
  String get calendarFileExport => 'Експорт календаря';

  @override
  String get calendarFileExportDetail =>
      'Події та відкриті завдання для інших календарів (.ics)';

  @override
  String get calendarFileImport => 'Імпорт календаря';

  @override
  String get calendarFileImportDetail => 'Додає події та завдання з файлу .ics';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Додати $count запису?',
      many: 'Додати $count записів?',
      few: 'Додати $count записи?',
      one: 'Додати $count запис?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Те, що вже є у Vaelo, залишиться як є.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запису вже є, їх буде пропущено.',
      many: '$count записів уже є, їх буде пропущено.',
      few: '$count записи вже є, їх буде пропущено.',
      one: '$count запис уже є, його буде пропущено.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count запису повторюються так, як Vaelo не вміє. Буде додано лише їхні перші дати.',
      many:
          '$count записів повторюються так, як Vaelo не вміє. Буде додано лише їхні перші дати.',
      few:
          '$count записи повторюються так, як Vaelo не вміє. Буде додано лише їхні перші дати.',
      one: '$count запис повторюється так, як Vaelo не вміє. Буде додано лише його першу дату.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Додано $count запису',
      many: 'Додано $count записів',
      few: 'Додано $count записи',
      one: 'Додано $count запис',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'У цьому файлі немає нічого нового.';

  @override
  String get calendarFileError => 'Цей файл не календар.';

  @override
  String get dataReset => 'Почати заново';

  @override
  String get dataResetAction => 'Видалити всі дані';

  @override
  String get dataResetDetail => 'Стирає всі завдання, нотатки, записи й налаштування';

  @override
  String get dataResetTitle => 'Видалити все?';

  @override
  String get dataResetMessage =>
      'Усі дані Vaelo буде назавжди видалено з цього пристрою. Якщо вони можуть знадобитися, спершу створіть копію.';

  @override
  String get dataResetAgainTitle => 'Ви впевнені?';

  @override
  String get dataResetAgainMessage => 'Це останній крок. Його не можна скасувати.';

  @override
  String get dataResetConfirm => 'Видалити все';

  @override
  String get dataErrorNotJson => 'Цей файл не є копією Vaelo.';

  @override
  String get dataErrorNewer => 'Ця копія з новішої версії Vaelo. Спершу оновіть застосунок.';

  @override
  String get dataErrorCorrupted => 'Цю копію пошкоджено. Ваші поточні дані не змінилися.';

  @override
  String get dataErrorSave => 'Не вдалося зберегти файл.';

  @override
  String get dataErrorRead => 'Не вдалося прочитати файл.';

  @override
  String get dataErrorPassword => 'Цей пароль не відкриває копію.';

  @override
  String get dataErrorTooLarge => 'Цей файл завеликий для Vaelo.';

  @override
  String get passwordField => 'Пароль';

  @override
  String get passwordRepeat => 'Повторіть пароль';

  @override
  String get passwordShow => 'Показати пароль';

  @override
  String get passwordHide => 'Сховати пароль';

  @override
  String passwordShort(int count) {
    return 'Щонайменше $count символів';
  }

  @override
  String get passwordDiffers => 'Паролі не збігаються';

  @override
  String get dataBackupWithPassword => 'Зберегти з паролем';

  @override
  String get dataBackupWithout => 'Зберегти без пароля';

  @override
  String get dataBackupPasswordNote =>
      'Копія відкривається лише цим паролем. Ніхто не зможе його відновити, тож зберігайте його в надійному місці.';

  @override
  String get dataBackupNone => 'Копій ще немає';

  @override
  String dataBackupLast(String date) {
    return 'Остання копія: $date';
  }

  @override
  String get autoBackup => 'Автоматична копія';

  @override
  String get autoBackupOff => 'Щодня зберігає копію у вибраній теці';

  @override
  String autoBackupOn(String folder) {
    return 'Щодня в «$folder». Зберігаються копії за останні дні, тижні та місяці.';
  }

  @override
  String get autoBackupFailed => 'Не вдалося зберегти останню копію';

  @override
  String get autoBackupNow => 'Зберегти копію зараз';

  @override
  String get autoBackupChange => 'Змінити теку або пароль';

  @override
  String get autoBackupStop => 'Вимкнути';

  @override
  String get autoBackupStarted => 'Автоматичну копію ввімкнено';

  @override
  String get autoBackupFolderError =>
      'Vaelo не може нічого зберегти в цій теці. Виберіть іншу.';

  @override
  String get autoBackupToast => 'Не вдалося зберегти автоматичну копію. Перевірте теку.';

  @override
  String get autoBackupLost => 'Автоматичне копіювання зупинилося. Налаштуйте його знову.';

  @override
  String get dataPasswordTitle => 'Ця копія має пароль';

  @override
  String get dataPasswordOpen => 'Відкрити';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Це можна скасувати протягом $days днів.';
  }

  @override
  String get dataUndoRestore => 'Скасувати останнє відновлення';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Відновлено: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Те, що було у Vaelo до відновлення, повернеться й замінить те, що є зараз.';

  @override
  String get vaultAside => 'Дані, які не відкрилися';

  @override
  String vaultAsideDetail(String day) {
    return 'Відкладено: $day. Торкніться, щоб спробувати ще раз.';
  }

  @override
  String get vaultAsideTitle => 'Повернути ці дані?';

  @override
  String get vaultAsideMessage => 'Вони замінять усе, що зараз є у Vaelo.';

  @override
  String get vaultAsideFailed => 'Ці дані досі не відкриваються.';

  @override
  String get dataSamples => 'Видалити приклади';

  @override
  String get dataSamplesDetail => 'Додане або змінене вами залишиться';

  @override
  String get dataSamplesTitle => 'Видалити приклади?';

  @override
  String get dataSamplesMessage =>
      'Усі приклади, яких ви не змінювали, буде видалено назавжди разом з XP і відзнаками за них. Усе ваше залишиться.';

  @override
  String get dataSamplesDone => 'Приклади видалено';

  @override
  String get searchHint => 'Шукати всюди';

  @override
  String get searchIdleTitle => 'Що ви шукаєте?';

  @override
  String get searchIdleMessage =>
      'Завдання, звички, цілі, нотатки, події, гроші й щоденник в одному місці.';

  @override
  String get searchNothingMessage => 'Спробуйте інше або коротше слово.';

  @override
  String get searchRecent => 'Недавні пошуки';

  @override
  String get searchForget => 'Очистити';

  @override
  String get widgetAllDone => 'На сьогодні все готово';

  @override
  String get widgetFree => 'Нічого не заплановано';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count справи',
      many: '$count справ',
      few: '$count справи',
      one: '1 справа',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Відкрийте Vaelo, щоб побачити свій день';

  @override
  String get lockTitle => 'Vaelo заблоковано';

  @override
  String get lockOpen => 'Розблокувати';

  @override
  String get lockReason => 'Розблокувати Vaelo';

  @override
  String get lockGone =>
      'Блокування застосунку вимкнено, бо на телефоні більше немає блокування екрана.';

  @override
  String get trashToast => 'Видалено';

  @override
  String get trashRestored => 'Повернуто';

  @override
  String get trashTitle => 'Нещодавно видалені';

  @override
  String trashNote(int days) {
    return 'Це можна повернути протягом $days днів у розділі «Дані й копія».';
  }

  @override
  String get trashDayTaken => 'За цей день уже є запис. Спершу видаліть його.';

  @override
  String get trashEventGone =>
      'Події, до якої належить ця дата, більше немає. Спершу відновіть її.';

  @override
  String get trashEmptyAction => 'Очистити';

  @override
  String get trashEmptyTitle => 'Тут порожньо';

  @override
  String trashEmptyMessage(int days) {
    return 'Видалене зберігається тут $days днів, а потім зникає назавжди.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Видалено: $day';
  }

  @override
  String get csvDate => 'Дата';

  @override
  String get csvTitle => 'Назва';

  @override
  String get csvDone => 'Готово';

  @override
  String get csvDue => 'Термін';

  @override
  String get csvPriority => 'Пріоритет';

  @override
  String get csvCategory => 'Категорія';

  @override
  String get csvTags => 'Мітки';

  @override
  String get csvHabit => 'Звичка';

  @override
  String get csvCount => 'Кількість';

  @override
  String get csvTarget => 'Ціль';

  @override
  String get csvProgress => 'Поступ у відсотках';

  @override
  String get csvRating => 'Оцінка';

  @override
  String get csvText => 'Текст';

  @override
  String get csvType => 'Тип';

  @override
  String get csvAmount => 'Сума';

  @override
  String get csvCurrency => 'Валюта';

  @override
  String get csvDescription => 'Опис';

  @override
  String get csvStart => 'Початок';

  @override
  String get csvEnd => 'Кінець';

  @override
  String get csvMinutes => 'Хвилини';

  @override
  String get csvTask => 'Завдання';

  @override
  String get csvYes => 'так';

  @override
  String get csvNo => 'ні';

  @override
  String get aboutTitle => 'Про застосунок';

  @override
  String get aboutTagline => 'Ваш день у правильному світлі.';

  @override
  String aboutVersion(String version, String build) {
    return 'Версія $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo збирає завдання, звички, цілі, нотатки, гроші й фокус в одному спокійному місці. Працює без акаунта й без інтернету.';

  @override
  String get aboutPrivacy => 'Конфіденційність';

  @override
  String get aboutLicenses => 'Ліцензії відкритого коду';

  @override
  String get errorsTitle => 'Список помилок';

  @override
  String get errorsNote =>
      'Цей список залишається у вашому телефоні. У ньому вказано лише місце в застосунку, де щось пішло не так, і немає нічого з того, що ви написали. Якщо ви повідомляєте про проблему, його можна зберегти й додати.';

  @override
  String get errorsEmptyTitle => 'Помилок немає';

  @override
  String get errorsEmptyMessage => 'Якщо щось піде не так, це буде записано тут.';

  @override
  String get errorsClear => 'Очистити список';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ліцензії',
      many: '$count ліцензій',
      few: '$count ліцензії',
      one: '$count ліцензія',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Безкоштовно й з відкритим кодом за ліцензією MIT';

  @override
  String get creditsTitle => 'Автори';

  @override
  String get creditsRole => 'Розробка';

  @override
  String creditsText(String name) {
    return 'Дизайн і розробка Vaelo: $name.';
  }

  @override
  String get creditsOpen => 'Відкрити профіль на GitHub';

  @override
  String get creditsFailed => 'Жоден застосунок не зміг відкрити посилання.';

  @override
  String get privacyTitle => 'Конфіденційність';

  @override
  String get privacyIntro => 'Vaelo створено так, щоб ваше життя залишалося вашим.';

  @override
  String get privacyLocalTitle => 'Усе залишається тут';

  @override
  String get privacyLocal =>
      'Ваші дані зберігаються лише на цьому пристрої. Немає ні акаунта, ні сервера, ні хмари.';

  @override
  String get privacyEncryptedTitle => 'Зберігається в зашифрованому вигляді';

  @override
  String get privacyEncrypted =>
      'Базу даних зашифровано випадковим ключем, який захищає Android Keystore.';

  @override
  String get privacyOfflineTitle => 'Без доступу до інтернету';

  @override
  String get privacyOffline =>
      'Vaelo не може вийти в мережу. Жодної аналітики, реклами чи стеження.';

  @override
  String get privacyRemindersTitle => 'Локальні нагадування';

  @override
  String get privacyReminders =>
      'Сповіщення створюються на вашому пристрої й приховують вміст на екрані блокування, якщо так налаштовано Android. Для нагадувань і віджета потрібні заголовки зберігаються також поза зашифрованою базою, у теці, яку інші застосунки не можуть прочитати.';

  @override
  String get privacyBackupTitle => 'Копіями розпоряджаєтеся ви';

  @override
  String get privacyBackup =>
      'Дані залишають Vaelo, лише коли ви створюєте копію, вибираєте теку для автоматичних копій або зберігаєте щось як файл. Автоматичне хмарне копіювання Android для цього застосунку вимкнено.';

  @override
  String get welcomeTitle => 'Вітаємо у Vaelo';

  @override
  String get welcomeMessage =>
      'Завдання, звички, цілі, нотатки, гроші й фокус. Одне спокійне місце, цілком у вашому телефоні.';

  @override
  String get welcomeStart => 'Почати';

  @override
  String get welcomePointOffline => 'Працює без інтернету й акаунта';

  @override
  String get welcomePointPrivate => 'Зашифровано й лише на цьому пристрої';

  @override
  String get welcomePointTogether => 'Усе пов\'язано в одному поданні';

  @override
  String get setupTitle => 'Налаштуйте під себе';

  @override
  String get setupName => 'Як Vaelo до вас звертатися?';

  @override
  String get setupNameHint => 'Ваше ім\'я (необов\'язково)';

  @override
  String get setupTheme => 'Яке світло вам ближче?';

  @override
  String get setupCurrency => 'Ваша валюта';

  @override
  String get setupContinue => 'Далі';

  @override
  String get readyTitle => 'Почніть, коли будете готові';

  @override
  String get readyMessage => 'Почніть з чистої сторінки або спершу роздивіться з прикладами.';

  @override
  String get readyFresh => 'Почати з нуля';

  @override
  String get readySample => 'Подивитися з прикладами';

  @override
  String get readySampleNote =>
      'Приклади можна видалити будь-коли: Налаштування, Дані й копія.';

  @override
  String get readyRestore => 'У мене є копія';

  @override
  String get readyLoading => 'Готуємо ваш день…';

  @override
  String get sampleHabitWalk => 'Ранкова прогулянка';

  @override
  String get sampleHabitRead => 'Прочитати 20 сторінок';

  @override
  String get sampleHabitWater => 'Пити воду';

  @override
  String get sampleHabitStrength => 'Силове тренування';

  @override
  String get sampleHabitMeditate => 'Медитація';

  @override
  String get sampleHabitPlan => 'Спланувати завтра';

  @override
  String get sampleGoalRun => 'Пробігти 10 кілометрів';

  @override
  String get sampleGoalRunInfo =>
      'Нарощувати поступово: дві легкі пробіжки й одна довга на тиждень.';

  @override
  String get sampleGoalRunUnit => 'км';

  @override
  String get sampleGoalPortfolio => 'Запустити своє портфоліо';

  @override
  String get sampleGoalPortfolioInfo =>
      'Невеликий сайт із п\'ятьма проєктами, які мені дорогі.';

  @override
  String get sampleGoalPortfolioStep1 => 'Вибрати п\'ять проєктів';

  @override
  String get sampleGoalPortfolioStep2 => 'Описати проєкти';

  @override
  String get sampleGoalPortfolioStep3 => 'Намалювати головну сторінку';

  @override
  String get sampleGoalPortfolioStep4 => 'Зібрати й перевірити на телефоні';

  @override
  String get sampleGoalPortfolioStep5 => 'Опублікувати й поділитися';

  @override
  String get sampleGoalTrip => 'Назбирати на Японію';

  @override
  String get sampleGoalTripInfo => 'Два тижні навесні: Токіо, Кіото й узбережжя.';

  @override
  String get sampleGoalPhoto => 'Закінчити курс фотографії';

  @override
  String get sampleGoalPhotoStep1 => 'Світло й композиція';

  @override
  String get sampleGoalPhotoStep2 => 'Вулична фотографія';

  @override
  String get sampleGoalPhotoStep3 => 'Підсумковий проєкт';

  @override
  String get sampleTaskSlides => 'Закінчити квартальну презентацію';

  @override
  String get sampleTaskSlidesInfo => 'Не більше десяти слайдів. Почати з історії клієнта.';

  @override
  String get sampleTaskSlidesStep1 => 'Оновити цифри';

  @override
  String get sampleTaskSlidesStep2 => 'Спростити графіки';

  @override
  String get sampleTaskSlidesStep3 => 'Один раз відрепетирувати вголос';

  @override
  String get sampleTaskInbox => 'Відповісти на три важливі листи';

  @override
  String get sampleTaskStandup => 'Коротка зустріч команди';

  @override
  String get sampleTaskCase => 'Написати другий опис проєкту';

  @override
  String get sampleTaskGroceries => 'Купити продукти на тиждень';

  @override
  String get sampleTaskPlants => 'Полити квіти';

  @override
  String get sampleTaskCall => 'Зателефонувати бабусі';

  @override
  String get sampleTaskDentist => 'Записати авто на техогляд';

  @override
  String get sampleTaskBill => 'Надіслати рахунок';

  @override
  String get sampleTaskHero => 'Накидати головну сторінку портфоліо';

  @override
  String get sampleTaskShoes => 'Купити нові бігові кросівки';

  @override
  String get sampleTaskHotel => 'Порівняти готелі в Кіото';

  @override
  String get sampleTaskReport => 'Переглянути звіт команди';

  @override
  String get sampleTaskPassport => 'Оновити закордонний паспорт';

  @override
  String get samplePast1 => 'Підготувати порядок денний зустрічі';

  @override
  String get samplePast2 => 'Навести лад на робочому столі';

  @override
  String get samplePast3 => 'Сплатити рахунок за світло';

  @override
  String get samplePast4 => 'Накидати план статті';

  @override
  String get samplePast5 => 'Полагодити лампу на кухні';

  @override
  String get samplePast6 => 'Зробити копію фотографій';

  @override
  String get samplePast7 => 'Надіслати відгук дизайнерам';

  @override
  String get samplePast8 => 'Забрати посилку';

  @override
  String get samplePast9 => 'Спланувати поїздку на вихідні';

  @override
  String get samplePast10 => 'Оновити графік проєкту';

  @override
  String get samplePast11 => 'Прибрати робоче місце';

  @override
  String get samplePast12 => 'Вивчити десять нових слів';

  @override
  String get samplePast13 => 'Приготувати обід на завтра';

  @override
  String get samplePast14 => 'Написати опис випуску';

  @override
  String get samplePast15 => 'Повернути книжки до бібліотеки';

  @override
  String get samplePast16 => 'Розтяжка десять хвилин';

  @override
  String get sampleTagDeep => 'глибока робота';

  @override
  String get sampleTagQuick => 'швидко';

  @override
  String get sampleTagTravel => 'подорожі';

  @override
  String get sampleTagKitchen => 'кухня';

  @override
  String get sampleNoteKyotoTitle => 'Кіото за чотири дні';

  @override
  String get sampleNoteKyoto =>
      'Починати рано\n• Фушімі Інарі до восьмої\n• Чай в Уджі на другий день\n• Залишити один вечір без планів\nНайкраще — тихі вулиці за храмами.';

  @override
  String get sampleNoteIdeasTitle => 'Ідеї для портфоліо';

  @override
  String get sampleNoteIdeas =>
      'Показати шлях, а не лише результат.\nОдна сторінка на проєкт, одне речення про те, чому це було важливо.';

  @override
  String get sampleNoteMarketTitle => 'Ринок на вихідних';

  @override
  String get sampleNoteMarket1 => 'Помідори';

  @override
  String get sampleNoteMarket2 => 'Свіжий базилік';

  @override
  String get sampleNoteMarket3 => 'Хліб на заквасці';

  @override
  String get sampleNoteMarket4 => 'Оливки';

  @override
  String get sampleNotePastaTitle => 'Лимонна паста';

  @override
  String get sampleNotePasta =>
      'Спершу цедра, наприкінці сік. Залишити чашку води від пасти й довести все на пательні.';

  @override
  String get sampleNoteBooksTitle => 'Що почитати';

  @override
  String get sampleNoteBooks1 => 'Роман біля моря';

  @override
  String get sampleNoteBooks2 => 'Щось про архітектуру';

  @override
  String get sampleNoteBooks3 => 'Есеї для потяга';

  @override
  String get sampleNoteMeetingTitle => 'Командна зустріч';

  @override
  String get sampleNoteMeeting =>
      'Рішення\n• Спершу випустити нове привітання\n• До кінця місяця перевірити на п\'ятьох людях';

  @override
  String get sampleNoteQuoteTitle => 'Варто запам\'ятати';

  @override
  String get sampleNoteQuote => 'Ясність приходить від справи, а не від думок про справу.';

  @override
  String get sampleMoneySalary => 'Зарплата';

  @override
  String get sampleMoneyFreelance => 'Дизайн логотипа';

  @override
  String get sampleMoneyRent => 'Оренда';

  @override
  String get sampleMoneyMarket => 'Фермерський ринок';

  @override
  String get sampleMoneySupermarket => 'Супермаркет';

  @override
  String get sampleMoneyTrain => 'Квиток на потяг';

  @override
  String get sampleMoneyFuel => 'Пальне';

  @override
  String get sampleMoneyCoffee => 'Кава з другом';

  @override
  String get sampleMoneyDinner => 'Вечеря в ресторані';

  @override
  String get sampleMoneyLunch => 'Обід за рогом';

  @override
  String get sampleMoneyCinema => 'Кіно';

  @override
  String get sampleMoneyBooks => 'Книгарня';

  @override
  String get sampleMoneyPharmacy => 'Аптека';

  @override
  String get sampleMoneyShoes => 'Зимова куртка';

  @override
  String get sampleSubMusic => 'Музичний сервіс';

  @override
  String get sampleSubCloud => 'Хмарне сховище';

  @override
  String get sampleSubGym => 'Скеледром';

  @override
  String get sampleSubMagazine => 'Журнал про дизайн';

  @override
  String get sampleAccountBank => 'Поточний рахунок';

  @override
  String get sampleAccountCash => 'Готівка';

  @override
  String get sampleAccountSavings => 'Заощадження';

  @override
  String get sampleEventDinner => 'Вечеря з Маєю';

  @override
  String get sampleEventDinnerPlace => 'Маленький сад';

  @override
  String get sampleEventWorkshop => 'Командна зустріч';

  @override
  String get sampleEventWorkshopPlace => 'Кімната 4';

  @override
  String get sampleEventDentist => 'Стоматолог';

  @override
  String get sampleEventTrip => 'Вихідні в горах';

  @override
  String get sampleEventConcert => 'Концерт просто неба';

  @override
  String get sampleDay1 => 'Кава на сонці, поки всі ще сплять.';

  @override
  String get sampleDay2 => 'Презентація пройшла краще, ніж очікувалося.';

  @override
  String get sampleDay3 => 'Довга розмова зі старим другом.';

  @override
  String get sampleDay4 => 'Знайшлася помилка, яка мучила нас цілий тиждень.';

  @override
  String get sampleDay5 => 'Нова страва, і вона вдалася.';

  @override
  String get sampleDay6 => 'Найдовша пробіжка в житті.';

  @override
  String get sampleDay7 => 'Вечір зовсім без екранів.';

  @override
  String get sampleDay8 => 'Мені подякували за дрібницю, про яку вже й не згадати.';

  @override
  String get sampleDay9 => 'Перша сторінка дуже доброї книжки.';

  @override
  String get sampleDay10 => 'Дощ за вікном, і нікуди не треба йти.';

  @override
  String get sampleReflection1 =>
      'Спокійний день. Помітно, що працюється краще, коли телефон в іншій кімнаті.';

  @override
  String get sampleReflection2 =>
      'Забагато зустрічей, але дорога додому пішки розставила все по місцях.';

  @override
  String get sampleReflection3 =>
      'Хочу, щоб ранки були неквапливі. Вони вирішують, якою буде решта.';

  @override
  String get sampleAnswer1 => 'За те, що сьогодні вистачило часу.';

  @override
  String get sampleAnswer2 => 'Почати — це головна частина роботи.';

  @override
  String get sampleWin1 => 'Серію прогулянок збережено, презентацію закінчено.';

  @override
  String get sampleWin2 => 'Три вечори справжнього фокусу на портфоліо.';

  @override
  String get sampleLesson1 => 'Менше планувати на понеділок.';

  @override
  String get sampleLesson2 => 'Уранці фокус, удень зустрічі.';

  @override
  String get sampleIntention1 => 'Закінчити другий опис проєкту';

  @override
  String get sampleIntention2 => 'Дві пробіжки й одна довга прогулянка';

  @override
  String get sampleIntention3 => 'Один вечір без інтернету';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Закрыть';

  @override
  String get commonBack => 'Назад';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonSave => 'Сохранить';

  @override
  String get commonDone => 'Готово';

  @override
  String get commonDelete => 'Удалить';

  @override
  String get commonEdit => 'Изменить';

  @override
  String get commonClear => 'Очистить';

  @override
  String get commonUndo => 'Вернуть';

  @override
  String get commonRedo => 'Повторить';

  @override
  String get commonAdd => 'Добавить';

  @override
  String get tasksDuplicate => 'Дублировать';

  @override
  String get commonNone => 'Нет';

  @override
  String get commonAll => 'Все';

  @override
  String get commonMore => 'Ещё';

  @override
  String get commonSearch => 'Поиск';

  @override
  String get commonFilter => 'Фильтр';

  @override
  String get commonLoading => 'Загрузка';

  @override
  String get commonSeeAll => 'Показать все';

  @override
  String get commonOff => 'Выключено';

  @override
  String get commonOn => 'Включено';

  @override
  String get commonDecrease => 'Уменьшить';

  @override
  String get commonIncrease => 'Увеличить';

  @override
  String get commonRequired => 'Обязательное поле';

  @override
  String get commonDiscardTitle => 'Отменить изменения?';

  @override
  String get commonDiscardMessage => 'Изменения на этом экране не сохранятся.';

  @override
  String get commonDiscard => 'Не сохранять';

  @override
  String get commonNoResults => 'Ничего не найдено';

  @override
  String get commonNoResultsMessage => 'Попробуйте другое слово или меньше фильтров.';

  @override
  String get errorTitle => 'Не получилось';

  @override
  String get errorMessage =>
      'Ваши данные в безопасности на этом устройстве. Попробуйте ещё раз.';

  @override
  String get errorRetry => 'Повторить';

  @override
  String get vaultTitle => 'Vaelo не может открыть ваши данные';

  @override
  String get vaultMessage =>
      'Не удалось прочитать ключ, который защищает данные. Ничего не удалено. Часто помогает перезапуск телефона.';

  @override
  String get vaultMessageKeyGone =>
      'Ключа, который защищает данные, больше нет, поэтому открыть их уже никто не сможет. Вернуть их может только резервная копия.';

  @override
  String get vaultMessageFull =>
      'На телефоне закончилось место. Ничего не удалено. Освободите немного места и попробуйте снова.';

  @override
  String get vaultMessageUpgrade =>
      'Не удалось подготовить данные для этой версии Vaelo. Они на месте и не изменились. Перезапустите телефон и попробуйте снова.';

  @override
  String get vaultMessageOther =>
      'При открытии данных что-то пошло не так. Ничего не удалено. Часто помогает перезапуск телефона.';

  @override
  String get vaultRetry => 'Повторить';

  @override
  String get saveFailed => 'Не удалось сохранить. Попробуйте ещё раз.';

  @override
  String get saveRetrying => 'Пока не сохранено. Vaelo продолжает попытки.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count текста, которые не удалось сохранить, теперь стали заметками.',
      many: '$count текстов, которые не удалось сохранить, теперь стали заметками.',
      few: '$count текста, которые не удалось сохранить, теперь стали заметками.',
      one: 'Текст, который не удалось сохранить, теперь стал заметкой.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Данные, которые не открываются, будут удалены и заменены копией от $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Данные, которые не открываются, будут отложены на $days дней и заменены копией от $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'Данные, которые не открываются, будут удалены навсегда, и Vaelo начнёт с чистого листа.';

  @override
  String vaultResetAside(int days) {
    return 'Данные, которые не открываются, будут отложены на $days дней, и Vaelo начнёт с чистого листа. В разделе Настройки → Данные и копия можно попробовать открыть их снова.';
  }

  @override
  String get dayToday => 'Сегодня';

  @override
  String get dayTomorrow => 'Завтра';

  @override
  String get dayYesterday => 'Вчера';

  @override
  String get dayNextWeek => 'Через неделю';

  @override
  String get timeAllDay => 'Весь день';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes мин');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds с');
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
  String get pickerDate => 'Выберите дату';

  @override
  String get pickerTime => 'Выберите время';

  @override
  String get pickerHour => 'Часы';

  @override
  String get pickerMinute => 'Минуты';

  @override
  String pickerUseTime(String time) {
    return 'Выбрать $time';
  }

  @override
  String get pickerPreviousMonth => 'Предыдущий месяц';

  @override
  String get pickerNextMonth => 'Следующий месяц';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Значок $_temp0';
  }

  @override
  String get hueDawn => 'Рассветный оранжевый';

  @override
  String get hueTide => 'Морской зелёный';

  @override
  String get hueGold => 'Золотой';

  @override
  String get hueSky => 'Небесно-голубой';

  @override
  String get hueLeaf => 'Зелень листвы';

  @override
  String get hueRose => 'Розовый';

  @override
  String get hueIris => 'Фиолетовый ирис';

  @override
  String get hueClay => 'Глина';

  @override
  String get navToday => 'Сегодня';

  @override
  String get navTasks => 'Задачи';

  @override
  String get navHabits => 'Привычки';

  @override
  String get navSpaces => 'Разделы';

  @override
  String get navCreate => 'Создать новое';

  @override
  String get moduleCalendar => 'Календарь';

  @override
  String get moduleGoals => 'Цели';

  @override
  String get moduleNotes => 'Заметки';

  @override
  String get moduleFinance => 'Деньги';

  @override
  String get moduleFocus => 'Фокус';

  @override
  String get moduleJournal => 'Дневник';

  @override
  String get moduleReview => 'Итоги недели';

  @override
  String get moduleAchievements => 'Достижения';

  @override
  String get moduleTimeline => 'Линия жизни';

  @override
  String get moduleStatistics => 'Статистика';

  @override
  String get moduleSettings => 'Настройки';

  @override
  String get categoryPersonal => 'Личное';

  @override
  String get categoryWork => 'Работа';

  @override
  String get categoryHome => 'Дом';

  @override
  String get categoryErrands => 'Дела';

  @override
  String get categoryStudy => 'Учёба';

  @override
  String get categoryHealth => 'Здоровье';

  @override
  String get categoryMind => 'Разум';

  @override
  String get categoryMovement => 'Движение';

  @override
  String get categoryGrowth => 'Развитие';

  @override
  String get categoryCareer => 'Карьера';

  @override
  String get categoryWellbeing => 'Самочувствие';

  @override
  String get categoryLearning => 'Обучение';

  @override
  String get categoryFinances => 'Финансы';

  @override
  String get categoryRelationships => 'Отношения';

  @override
  String get categoryIdeas => 'Идеи';

  @override
  String get categoryReference => 'Справка';

  @override
  String get categoryGroceries => 'Продукты';

  @override
  String get categoryHousing => 'Жильё';

  @override
  String get categoryTransport => 'Транспорт';

  @override
  String get categoryDining => 'Кафе и рестораны';

  @override
  String get categoryLeisure => 'Досуг';

  @override
  String get categoryShopping => 'Покупки';

  @override
  String get categorySubscriptions => 'Подписки';

  @override
  String get categorySalary => 'Зарплата';

  @override
  String get categoryFreelance => 'Фриланс';

  @override
  String get categoryGifts => 'Подарки';

  @override
  String get categoryOtherIncome => 'Другие доходы';

  @override
  String get categoryNone => 'Без категории';

  @override
  String get categoryField => 'Категория';

  @override
  String get categoryNew => 'Новая категория';

  @override
  String get categoryEdit => 'Изменить категорию';

  @override
  String get categoryName => 'Название';

  @override
  String get categoryNameHint => 'Например, Сад';

  @override
  String get categoryColor => 'Цвет';

  @override
  String get categoryIcon => 'Значок';

  @override
  String get categoryDeleteTitle => 'Удалить эту категорию?';

  @override
  String get categoryDeleteMessage =>
      'Всё, что в ней, останется, но уже без категории. Бюджет категории будет удалён.';

  @override
  String get categoriesTitle => 'Категории';

  @override
  String get categoriesTasks => 'Задачи';

  @override
  String get categoriesHabits => 'Привычки';

  @override
  String get categoriesGoals => 'Цели';

  @override
  String get categoriesNotes => 'Заметки';

  @override
  String get reminderField => 'Напоминание';

  @override
  String get reminderAdd => 'Добавить время';

  @override
  String get reminderNone => 'Без напоминания';

  @override
  String get reminderAtTime => 'Точно в срок';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'За $minutes минуты',
      many: 'За $minutes минут',
      few: 'За $minutes минуты',
      one: 'За $minutes минуту',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'За $hours часа',
      many: 'За $hours часов',
      few: 'За $hours часа',
      one: 'За $hours час',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'За $days дня',
      many: 'За $days дней',
      few: 'За $days дня',
      one: 'За $days день',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Разрешить уведомления?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo нужно ваше разрешение, чтобы напоминать. Напоминания создаются только на этом устройстве.';

  @override
  String get reminderPermissionAllow => 'Разрешить';

  @override
  String get reminderBlocked => 'Уведомления Vaelo заблокированы в настройках Android.';

  @override
  String get reminderOpenSettings => 'Открыть настройки';

  @override
  String get tagsField => 'Метки';

  @override
  String get tagsHint => 'Добавить метку';

  @override
  String tagsRemove(String name) {
    return 'Убрать метку $name';
  }

  @override
  String get tagsEmptyTitle => 'Меток пока нет';

  @override
  String get tagsEmptyMessage => 'Здесь собираются метки, которые вы даёте задачам и заметкам.';

  @override
  String get tagsPageDetail => 'Переименовать, объединить или убрать';

  @override
  String get tagsEdit => 'Изменить метку';

  @override
  String tagsMerge(String name) {
    return 'Объединить с #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Всё с меткой #$tag получит вместо неё #$name.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Убрать #$name везде?';
  }

  @override
  String get tagsRemoveMessage => 'Сами задачи и заметки останутся.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count задачи',
      many: '$count задач',
      few: '$count задачи',
      one: '$count задача',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Этого здесь больше нет';

  @override
  String get commonMissingMessage =>
      'Возможно, запись удалена. Вернитесь назад, чтобы увидеть остальное.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Срок: $when';
  }

  @override
  String get notifyHabitBody => 'Маленький шаг тоже считается. Начните, когда будете готовы.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Серия: $days дня. Осталось отметить сегодня.',
      many: 'Серия: $days дней. Осталось отметить сегодня.',
      few: 'Серия: $days дня. Осталось отметить сегодня.',
      one: 'Серия: $days день. Осталось отметить сегодня.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name: скоро продление';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Бюджет исчерпан';

  @override
  String get notifyBudgetCloseTitle => 'Бюджет почти исчерпан';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: в этом месяце потрачено $spent из $budget.';
  }

  @override
  String get notifyFocusDoneTitle => 'Сеанс фокуса завершён';

  @override
  String get notifyFocusDoneBody => 'Отлично. Время передохнуть.';

  @override
  String get notifyBreakDoneTitle => 'Перерыв окончен';

  @override
  String get notifyBreakDoneBody => 'Готовы к следующему раунду?';

  @override
  String get notifyFocusRunning => 'Идёт сеанс фокуса';

  @override
  String get notifyBreakRunning => 'Идёт перерыв';

  @override
  String get notifyFocusLiveBody => 'Нажмите, чтобы вернуться в Vaelo.';

  @override
  String get channelTasks => 'Напоминания о задачах';

  @override
  String get channelHabits => 'Напоминания о привычках';

  @override
  String get channelEvents => 'Напоминания о событиях';

  @override
  String get channelSubscriptions => 'Продление подписок';

  @override
  String get channelFocus => 'Фокус и перерывы';

  @override
  String get channelFocusLive => 'Работающий таймер';

  @override
  String get channelBudgets => 'Предупреждения о бюджете';

  @override
  String get channelJournal => 'Напоминание о дневнике';

  @override
  String get channelReview => 'Напоминание об итогах недели';

  @override
  String get channelBackup => 'Напоминание о копии';

  @override
  String get channelGoals => 'Напоминания о целях';

  @override
  String get channelSummary => 'Обзор дня';

  @override
  String get notifyActionDone => 'Готово';

  @override
  String notifyActionSnooze(String time) {
    return 'Через $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name: скоро поступление';
  }

  @override
  String get notifyJournalTitle => 'Как прошёл день?';

  @override
  String get notifyJournalBody => 'Достаточно пары слов в дневнике.';

  @override
  String get notifyReviewTitle => 'Время оглянуться назад';

  @override
  String get notifyReviewBody => 'Неделя готова к подведению итогов.';

  @override
  String get notifyBackupTitle => 'Пора сделать копию';

  @override
  String get notifyBackupNever => 'У вас ещё нет копии.';

  @override
  String notifyBackupLast(String date) {
    return 'Последняя копия от $date.';
  }

  @override
  String get notifySummaryTitle => 'Ваш день';

  @override
  String get notifyHidden => 'Откройте Vaelo, чтобы увидеть.';

  @override
  String get tasksTitle => 'Задачи';

  @override
  String get tasksViewToday => 'Сегодня';

  @override
  String get tasksViewUpcoming => 'Впереди';

  @override
  String get tasksViewOverdue => 'Просрочено';

  @override
  String get tasksViewAll => 'Открытые';

  @override
  String get tasksViewDone => 'Готово';

  @override
  String get tasksSearchHint => 'Поиск задач, меток и шагов';

  @override
  String get tasksQuickAdd => 'Добавить задачу на сегодня';

  @override
  String get tasksQuickAddAny => 'Добавить задачу';

  @override
  String tasksQuickHelp(String time) {
    return 'Напишите день, например «завтра», повтор, например «каждый понедельник», время, например $time, #слово как метку или !, !! и !!! как приоритет';
  }

  @override
  String get tasksQuickDays =>
      'каждый, каждую, каждое, прошлый, прошлую, прошлое, следующий, следующую, следующее, чёрная, чёрную, на |  | сегодня | завтра | послезавтра | понедельник, в понедельник | вторник, во вторник | в среду | четверг, в четверг | пятница, в пятницу, пятницу | суббота, в субботу, субботу | воскресенье, в воскресенье';

  @override
  String get tasksQuickRepeats =>
      'каждый день, ежедневно | каждую неделю, еженедельно | каждый месяц, ежемесячно | каждый год, ежегодно | каждый рабочий день, по будням, по рабочим дням | каждый понедельник, по понедельникам | каждый вторник, по вторникам | каждую среду, по средам | каждый четверг, по четвергам | каждую пятницу, по пятницам | каждую субботу, по субботам | каждое воскресенье, по воскресеньям | каждые # дня, каждые # дней, каждый # день | каждые # недели, каждые # недель, каждую # неделю | каждые # месяца, каждые # месяцев, каждый # месяц';

  @override
  String tasksQuickAdded(String day) {
    return 'Задача добавлена: $day';
  }

  @override
  String get tasksNew => 'Новая задача';

  @override
  String get tasksEdit => 'Изменить задачу';

  @override
  String get tasksFieldTitle => 'Название';

  @override
  String get tasksFieldTitleHint => 'Что нужно сделать?';

  @override
  String get tasksFieldDescription => 'Описание';

  @override
  String get tasksFieldDescriptionHint => 'Подробности, ссылки, контекст';

  @override
  String get tasksFieldPriority => 'Приоритет';

  @override
  String get tasksFieldDue => 'Срок';

  @override
  String get tasksFieldTime => 'Время';

  @override
  String get tasksFieldRepeat => 'Повтор';

  @override
  String get tasksFieldGoal => 'Цель';

  @override
  String get tasksFieldSteps => 'Шаги';

  @override
  String get tasksNoGoal => 'Не связана с целью';

  @override
  String get tasksNoDate => 'Без даты';

  @override
  String get tasksNoTime => 'В любое время';

  @override
  String get tasksStepHint => 'Добавить шаг';

  @override
  String get tasksStepRemove => 'Убрать шаг';

  @override
  String get tasksPriorityNone => 'Нет';

  @override
  String get tasksPriorityLow => 'Низкий';

  @override
  String get tasksPriorityMedium => 'Средний';

  @override
  String get tasksPriorityHigh => 'Высокий';

  @override
  String tasksPriorityLabel(String level) {
    return 'Приоритет: $level';
  }

  @override
  String get tasksRepeatNever => 'Не повторяется';

  @override
  String get tasksRepeatDaily => 'Каждый день';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Каждые $count дня',
      many: 'Каждые $count дней',
      few: 'Каждые $count дня',
      one: 'Каждый $count день',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Каждую неделю';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Каждые $count недели',
      many: 'Каждые $count недель',
      few: 'Каждые $count недели',
      one: 'Каждую $count неделю',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Каждый месяц';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Каждые $count месяца',
      many: 'Каждые $count месяцев',
      few: 'Каждые $count месяца',
      one: 'Каждый $count месяц',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Каждый год';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Каждые $count года',
      many: 'Каждые $count лет',
      few: 'Каждые $count года',
      one: 'Каждый $count год',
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
      'wed': 'первая',
      'fri': 'первая',
      'sat': 'первая',
      'sun': 'первое',
      'other': 'первый',
    });
    String _temp1 = intl.Intl.selectLogic(day, {
      'wed': 'вторая',
      'fri': 'вторая',
      'sat': 'вторая',
      'sun': 'второе',
      'other': 'второй',
    });
    String _temp2 = intl.Intl.selectLogic(day, {
      'wed': 'третья',
      'fri': 'третья',
      'sat': 'третья',
      'sun': 'третье',
      'other': 'третий',
    });
    String _temp3 = intl.Intl.selectLogic(day, {
      'wed': 'четвёртая',
      'fri': 'четвёртая',
      'sat': 'четвёртая',
      'sun': 'четвёртое',
      'other': 'четвёртый',
    });
    String _temp4 = intl.Intl.selectLogic(day, {
      'wed': 'последняя',
      'fri': 'последняя',
      'sat': 'последняя',
      'sun': 'последнее',
      'other': 'последний',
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
  String get tasksRepeatFromDone => 'после выполнения';

  @override
  String get tasksRepeatUnitDay => 'День';

  @override
  String get tasksRepeatUnitWeek => 'Неделя';

  @override
  String get tasksRepeatUnitMonth => 'Месяц';

  @override
  String get tasksRepeatUnitYear => 'Год';

  @override
  String get tasksRepeatEvery => 'Интервал';

  @override
  String get tasksRepeatWeekdays => 'По этим дням';

  @override
  String get tasksRepeatWhichDay => 'Какой день';

  @override
  String get tasksRepeatAfterDone => 'Считать от выполнения';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'Следующая дата зависит от дня выполнения, а не от запланированного.';

  @override
  String get tasksRepeatEndDate => 'До даты';

  @override
  String get tasksRepeatEndTimes => 'Определённое число раз';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раза',
      many: '$count раз',
      few: '$count раза',
      one: 'Один раз',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Не повторять';

  @override
  String get tasksComplete => 'Отметить как готовую';

  @override
  String get tasksReopen => 'Открыть снова';

  @override
  String get tasksCompletedToast => 'Готово. Отличная работа.';

  @override
  String tasksCompletedNext(String day) {
    return 'Готово. Следующая: $day';
  }

  @override
  String get tasksPostponedToast => 'Перенесено на завтра';

  @override
  String get tasksDeleteTitle => 'Удалить эту задачу?';

  @override
  String tasksSkippedToast(String day) {
    return 'Пропущено. Следующий раз: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'На сегодня всё';

  @override
  String get tasksEmptyTodayMessage =>
      'Наслаждайтесь свободным временем или запланируйте что-то небольшое.';

  @override
  String get tasksEmptyUpcomingTitle => 'Впереди свободно';

  @override
  String get tasksEmptyUpcomingMessage => 'Здесь будут ждать задачи с более поздней датой.';

  @override
  String get tasksEmptyOverdueTitle => 'Всё по плану';

  @override
  String get tasksEmptyOverdueMessage => 'Просроченных задач нет.';

  @override
  String get tasksEmptyUndatedTitle => 'У каждой задачи есть дата';

  @override
  String get tasksEmptyUndatedMessage => 'Идеи и задачи на когда-нибудь ждут здесь без даты.';

  @override
  String get tasksEmptyAllTitle => 'Начните с одной задачи';

  @override
  String get tasksEmptyAllMessage =>
      'Запишите, что у вас на уме. Подробности можно добавить позже.';

  @override
  String get tasksEmptyDoneTitle => 'Пока ничего не завершено';

  @override
  String get tasksEmptyDoneMessage => 'Здесь собираются выполненные задачи.';

  @override
  String tasksStepsProgress(String done, String total) {
    return 'Шаги: $done из $total';
  }

  @override
  String get tasksDetail => 'Задача';

  @override
  String tasksCompletedOn(String day) {
    return 'Выполнено: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Создано: $day';
  }

  @override
  String get tasksStartFocus => 'Сосредоточиться на этом';

  @override
  String get tasksFilterTitle => 'Сортировка и фильтр';

  @override
  String get tasksFilterReset => 'Сбросить фильтры';

  @override
  String filterRemove(String name) {
    return 'Убрать фильтр: $name';
  }

  @override
  String get tasksSavedFilters => 'Сохранённые фильтры';

  @override
  String get tasksFilterName => 'Сохранить фильтр как…';

  @override
  String get tasksChange => 'Изменить';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Изменено $count задачи',
      many: 'Изменено $count задач',
      few: 'Изменены $count задачи',
      one: 'Изменена $count задача',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Оценка времени';

  @override
  String get tasksNoPlanned => 'Без оценки';

  @override
  String get tasksSwipePostpone => 'Отложить';

  @override
  String get tasksSwipeMove => 'Выбрать другой день';

  @override
  String get tasksSort => 'Сортировать';

  @override
  String get tasksSortOwn => 'В своём порядке';

  @override
  String get tasksSortDue => 'Срок';

  @override
  String get tasksSortPriority => 'Приоритет';

  @override
  String get tasksSortTitle => 'Название';

  @override
  String get tasksSortNewest => 'Сначала новые';

  @override
  String get tasksSelect => 'Выбрать задачи';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Выбрано: $count');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Выбрать все';

  @override
  String get tasksMove => 'Перенести';

  @override
  String tasksMovedTo(String day) {
    return 'Новая дата: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count задачи выполнено',
      many: '$count задач выполнено',
      few: '$count задачи выполнены',
      one: '$count задача выполнена',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалить $count задачи?',
      many: 'Удалить $count задач?',
      few: 'Удалить $count задачи?',
      one: 'Удалить $count задачу?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Просрочено';

  @override
  String get habitsTitle => 'Привычки';

  @override
  String get habitsNew => 'Новая привычка';

  @override
  String get habitsEdit => 'Изменить привычку';

  @override
  String get habitsDetail => 'Привычка';

  @override
  String habitsProgressToday(String done, String total) {
    return 'Готово $done из $total';
  }

  @override
  String get habitsAllDone => 'Все привычки выполнены. Прекрасно.';

  @override
  String get habitsKeepGoing => 'По одному маленькому шагу.';

  @override
  String get habitsNoneDue => 'На этот день ничего нет.';

  @override
  String get habitsEmptyTitle => 'Вырастите первую привычку';

  @override
  String get habitsEmptyMessage =>
      'Выберите что-то настолько небольшое, чтобы получалось даже в самый трудный день.';

  @override
  String get habitsFieldName => 'Название';

  @override
  String get habitsFieldNameHint => 'Например, Прочитать 10 страниц';

  @override
  String get habitsFieldDescription => 'Почему это важно';

  @override
  String get habitsFieldDescriptionHint => 'Причина, к которой хочется вернуться';

  @override
  String get habitsFieldSchedule => 'Как часто';

  @override
  String get habitsFieldTarget => 'Раз в день';

  @override
  String get habitsFieldUnit => 'Единица';

  @override
  String get habitsFieldUnitHint => 'стаканы, минуты, страницы…';

  @override
  String get habitsReachTarget => 'Заполнить до цели';

  @override
  String get habitsFocusMinutes => 'Фокус считается в минутах';

  @override
  String get habitsFocusMinutesDetail =>
      'Сеанс фокуса добавляет свои минуты. Иначе он считается один раз.';

  @override
  String get habitsFieldStart => 'Дата начала';

  @override
  String get habitsFieldReminder => 'Ежедневное напоминание';

  @override
  String get habitsFieldColor => 'Цвет';

  @override
  String get habitsFieldIcon => 'Значок';

  @override
  String get habitsScheduleDaily => 'Каждый день';

  @override
  String get habitsScheduleWeekdays => 'Дни';

  @override
  String get habitsSchedulePerWeek => 'Неделя';

  @override
  String get habitsScheduleInterval => 'Своё';

  @override
  String get habitsScheduleTimesPerWeek => 'Раз в неделю';

  @override
  String get habitsScheduleEveryDays => 'Интервал в днях';

  @override
  String get habitsLabelDaily => 'Каждый день';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раза в неделю',
      many: '$count раз в неделю',
      few: '$count раза в неделю',
      one: '$count раз в неделю',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Каждые $count дня',
      many: 'Каждые $count дней',
      few: 'Каждые $count дня',
      one: 'Каждый $count день',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'По выходным';

  @override
  String get habitsLabelWorkdays => 'По будням';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count дней',
      few: '$count дня',
      one: '$count день',
      zero: 'Серии пока нет',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count недели',
      many: '$count недель',
      few: '$count недели',
      one: '$count неделя',
      zero: 'Серии пока нет',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Текущая серия';

  @override
  String get habitsStatBest => 'Лучшая серия';

  @override
  String get habitsStatMonth => 'Последние 30 дней';

  @override
  String get habitsStatWeek => 'Эта неделя';

  @override
  String get habitsStatTotal => 'Всего';

  @override
  String get habitsHistoryHint => 'Нажмите на прошедший день, чтобы изменить его.';

  @override
  String get habitsWeeklyChart => 'Успех по неделям';

  @override
  String get habitsWeeklyChartLabel => 'Доля успеха за каждую из последних недель';

  @override
  String habitsMark(String name) {
    return 'Отметить как выполненное: $name';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: сегодня $done из $total. Добавить ещё';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: сегодня $done из $total. Изменить количество';
  }

  @override
  String habitsUnmark(String name) {
    return 'Сбросить за этот день: $name';
  }

  @override
  String get habitsArchive => 'В архив';

  @override
  String get habitsRestore => 'Восстановить';

  @override
  String get habitsArchived => 'Привычки в архиве';

  @override
  String get habitsArchivedToast => 'Привычка в архиве';

  @override
  String get habitsRestoredToast => 'Привычка восстановлена';

  @override
  String get habitsArchivedEmpty => 'В архиве нет привычек';

  @override
  String get habitsArchivedEmptyMessage =>
      'Здесь отдыхают привычки из архива вместе со своей историей.';

  @override
  String get habitsDeleteTitle => 'Удалить эту привычку?';

  @override
  String get habitsDeleteMessage =>
      'Вся её история тоже будет удалена. Чтобы сохранить записи, отправьте привычку в архив.';

  @override
  String get habitsDone => 'Сделано';

  @override
  String get habitsNotDone => 'Не сделано';

  @override
  String habitsWeekOf(String day) {
    return 'Неделя с $day';
  }

  @override
  String get habitsReorder => 'Изменить порядок';

  @override
  String habitsPausedUntil(String day) {
    return 'На паузе до $day';
  }

  @override
  String get habitsPauseTitle => 'На сколько поставить на паузу?';

  @override
  String get habitsPauseOpen => 'Пока не возобновлю';

  @override
  String get habitsPauseDetail => 'Серия останется как есть';

  @override
  String get goalsTitle => 'Цели';

  @override
  String get goalsNew => 'Новая цель';

  @override
  String get goalsEdit => 'Изменить цель';

  @override
  String get goalsDetail => 'Цель';

  @override
  String get goalsActive => 'Активные';

  @override
  String get goalsCompleted => 'Достигнуты';

  @override
  String get goalsShortTerm => 'Краткосрочная';

  @override
  String get goalsLongTerm => 'Долгосрочная';

  @override
  String get goalsEmptyTitle => 'Назовите свою следующую вершину';

  @override
  String get goalsEmptyMessage =>
      'Поставьте цель, разделите её на этапы и следите, как она приближается.';

  @override
  String get goalsEmptyCompletedTitle => 'Ваш архив ждёт';

  @override
  String get goalsEmptyCompletedMessage => 'Здесь хранятся достигнутые цели.';

  @override
  String get goalsFieldTitle => 'Название';

  @override
  String get goalsFieldTitleHint => 'Например, Пробежать полумарафон';

  @override
  String get goalsFieldDescription => 'Описание';

  @override
  String get goalsFieldDescriptionHint => 'Что изменится, когда вы дойдёте?';

  @override
  String get goalsFieldHorizon => 'Горизонт';

  @override
  String get goalsFieldStart => 'Начало';

  @override
  String get goalsFieldEnd => 'Дата цели';

  @override
  String get goalsFieldNoEnd => 'Без срока';

  @override
  String get goalsFieldTracking => 'Чем измерять прогресс';

  @override
  String get goalsFieldTarget => 'Целевое значение';

  @override
  String get goalsFieldUnit => 'Единица';

  @override
  String get goalsFieldUnitHint => 'км, страницы, …';

  @override
  String get goalsFieldMilestones => 'Этапы';

  @override
  String get goalsTrackMilestones => 'Этапы';

  @override
  String get goalsTrackTasks => 'Задачи';

  @override
  String get goalsTrackValue => 'Число';

  @override
  String get goalsMilestoneHint => 'Добавить этап';

  @override
  String get goalsMilestoneRemove => 'Убрать этап';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return 'Этапы: $done из $total';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return 'Задачи: $done из $total';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value из $target';
  }

  @override
  String get goalsTargetInvalid => 'Введите число больше нуля';

  @override
  String get goalsEndBeforeStart => 'Дата цели раньше начала';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Осталось $days дня',
      many: 'Осталось $days дней',
      few: 'Осталось $days дня',
      one: 'Остался $days день',
      zero: 'Срок сегодня',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Просрочено на $days дня',
      many: 'Просрочено на $days дней',
      few: 'Просрочено на $days дня',
      one: 'Просрочено на $days день',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Обновить значение';

  @override
  String get goalsCurrentValue => 'Текущее значение';

  @override
  String get goalsComplete => 'Завершить цель';

  @override
  String get goalsReopen => 'Открыть цель снова';

  @override
  String goalsCompletedOn(String day) {
    return 'Достигнуто: $day';
  }

  @override
  String get goalsReadyTitle => 'У вас получилось';

  @override
  String get goalsReadyMessage => 'Всё сделано. Завершите цель, чтобы сохранить её в архиве.';

  @override
  String get goalsLinkedTasks => 'Связанные задачи';

  @override
  String get goalsAddTask => 'Добавить задачу';

  @override
  String get goalsNoTasks => 'Задач пока нет. Добавьте следующий шаг.';

  @override
  String get goalsNoMilestones => 'Этапов пока нет. Их можно добавить, изменив цель.';

  @override
  String get goalsChart => 'Прогресс со временем';

  @override
  String get goalsDeleteTitle => 'Удалить эту цель?';

  @override
  String get goalsDeleteMessage => 'Её этапы будут удалены. Связанные задачи останутся.';

  @override
  String get goalsCelebrate => 'Цель достигнута. Для этого нужен характер.';

  @override
  String get goalsLinkedHabits => 'Связанные привычки';

  @override
  String get goalsNoHabits =>
      'Свяжите привычки на экране их изменения, и каждый выполненный день будет засчитан здесь.';

  @override
  String get goalsTargetSame => 'Начало и цель не могут совпадать';

  @override
  String get goalsFieldTimes => 'Сколько дней выполнить';

  @override
  String get goalsHabitsHint =>
      'Каждый день, когда выполнена связанная привычка, засчитывается как один.';

  @override
  String get goalsFieldStartValue => 'Начальное значение';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done из $total дней';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, снизить до $target';
  }

  @override
  String get notesTitle => 'Заметки';

  @override
  String get notesNew => 'Новая заметка';

  @override
  String get notesNewChecklist => 'Новый список';

  @override
  String get notesActive => 'Заметки';

  @override
  String get notesFavorites => 'Избранное';

  @override
  String get notesArchived => 'Архив';

  @override
  String get notesSearchHint => 'Поиск заметок и меток';

  @override
  String get notesPinned => 'Закреплённые';

  @override
  String get notesOthers => 'Всё остальное';

  @override
  String get notesSortEdited => 'Недавно изменённые';

  @override
  String get notesEmptyTitle => 'Тихая страница';

  @override
  String get notesEmptyMessage =>
      'Идеи, списки и то, что стоит сохранить. Vaelo сохраняет, пока вы пишете.';

  @override
  String get notesEmptyFavorites => 'В избранном пока пусто';

  @override
  String get notesEmptyFavoritesMessage =>
      'Нажмите на звезду в заметке, чтобы держать её под рукой.';

  @override
  String get notesEmptyArchive => 'Архив пуст';

  @override
  String get notesEmptyArchiveMessage => 'Убранные заметки можно найти здесь поиском.';

  @override
  String get notesTitleHint => 'Название';

  @override
  String get notesBodyHint => 'Начните писать…';

  @override
  String get notesItemHint => 'Добавить пункт';

  @override
  String get notesItemRemove => 'Убрать пункт';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Убрать $count готового пункта',
      many: 'Убрать $count готовых пунктов',
      few: 'Убрать $count готовых пункта',
      one: 'Убрать $count готовый пункт',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Убрано $count пункта',
      many: 'Убрано $count пунктов',
      few: 'Убрано $count пункта',
      one: 'Убран $count пункт',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Переносить готовое вниз';

  @override
  String get notesToChecklist => 'Превратить в список';

  @override
  String get notesToText => 'Превратить в текст';

  @override
  String get notesNowChecklist => 'Заметка теперь список';

  @override
  String get notesNowText => 'Список теперь текст';

  @override
  String get notesMakeTask => 'Сделать задачей';

  @override
  String get notesMakeTasks => 'Сделать задачи из пунктов';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавлено $count задачи',
      many: 'Добавлено $count задач',
      few: 'Добавлены $count задачи',
      one: 'Добавлена $count задача',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Нет открытых пунктов';

  @override
  String get notesUntitled => 'Без названия';

  @override
  String notesEditedAt(String when) {
    return 'Изменено: $when';
  }

  @override
  String get notesSaving => 'Сохранение…';

  @override
  String get notesPin => 'Закрепить';

  @override
  String get notesUnpin => 'Открепить';

  @override
  String get notesFavorite => 'Добавить в избранное';

  @override
  String get notesUnfavorite => 'Убрать из избранного';

  @override
  String get notesArchive => 'В архив';

  @override
  String get notesUnarchive => 'Вернуть из архива';

  @override
  String get notesArchivedToast => 'Заметка в архиве';

  @override
  String get notesRestoredToast => 'Заметка восстановлена';

  @override
  String get notesDetails => 'Подробности';

  @override
  String get notesColor => 'Цвет';

  @override
  String get notesNoColor => 'Без цвета';

  @override
  String get notesDeleteTitle => 'Удалить эту заметку?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done из $total';
  }

  @override
  String get notesFormatBold => 'Жирный';

  @override
  String get notesFormatItalic => 'Курсив';

  @override
  String get notesFormatUnderline => 'Подчёркнутый';

  @override
  String get notesFormatStrike => 'Зачёркнутый';

  @override
  String get notesFormatHighlight => 'Выделение';

  @override
  String get notesFormatHeading => 'Заголовок';

  @override
  String get notesFormatBullets => 'Маркированный список';

  @override
  String get notesSaveAs => 'Сохранить как файл';

  @override
  String get notesPhotosAdd => 'Добавить фото';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Фото $number из $count';
  }

  @override
  String get notesPhotoRemoved => 'Фото удалено';

  @override
  String photosFull(String count) {
    return 'Сюда помещается не больше $count фото';
  }

  @override
  String get notesPhotosFailed => 'Не удалось добавить фото';

  @override
  String get notesFormatQuote => 'Цитата';

  @override
  String get financeTitle => 'Деньги';

  @override
  String get financeAdd => 'Новая запись';

  @override
  String get financeEdit => 'Изменить запись';

  @override
  String get financeNet => 'Осталось в этом месяце';

  @override
  String get financeNetPast => 'Остаток';

  @override
  String get financeIncome => 'Доход';

  @override
  String get financeExpense => 'Расход';

  @override
  String get financeExpenses => 'Расходы';

  @override
  String get financeIncomes => 'Доходы';

  @override
  String get financeOverallBudget => 'Весь месяц';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return 'Потрачено $spent из $budget';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'Осталось $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Включая $amount с прошлого месяца';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Включая $amount с прошлых месяцев';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount сверх бюджета';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name: месячный бюджет превышен на $amount.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name: бюджет почти исчерпан. Осталось $amount.';
  }

  @override
  String get financeBudgets => 'Бюджеты';

  @override
  String get financeBudgetsEdit => 'Изменить';

  @override
  String get financeBudgetsEmpty =>
      'Задайте месячный лимит, и Vaelo подскажет, когда станет тесно.';

  @override
  String get financeBudgetsSet => 'Задать бюджеты';

  @override
  String get financeBudgetsIntro =>
      'Лимиты действуют каждый месяц. Оставьте поле пустым, если лимит не нужен.';

  @override
  String get financeMonthStart => 'Начало месяца';

  @override
  String get financeMonthStartDetail =>
      'Например, в день зарплаты. От него считаются все суммы месяца.';

  @override
  String get financeCarryOver => 'Переносить остаток';

  @override
  String get financeCarryOverDetail =>
      'То, что осталось от бюджета в прошлом месяце, добавляется к этому.';

  @override
  String get financeCarryLast => 'Только с прошлого месяца';

  @override
  String get financeCarryAll => 'Копится каждый месяц';

  @override
  String financeBudgetField(String name) {
    return 'Месячный лимит: $name';
  }

  @override
  String get financeBudgetRemove => 'Убрать лимит';

  @override
  String get financeNoLimit => 'Без лимита';

  @override
  String get financeCategories => 'Куда ушли';

  @override
  String get financeOther => 'Другое';

  @override
  String get financeTrend => 'Расходы по месяцам';

  @override
  String get financeRecent => 'Последние записи';

  @override
  String get financeHistory => 'История';

  @override
  String get financeHistorySearch => 'Поиск по описаниям';

  @override
  String get financeEmptyTitle => 'Чистое начало';

  @override
  String get financeEmptyMessage => 'Добавляйте доходы и расходы. Месяц посчитает себя сам.';

  @override
  String get financeFieldAmount => 'Сумма';

  @override
  String get financeAmountInvalid => 'Введите сумму больше нуля';

  @override
  String get financeFieldDescription => 'Описание';

  @override
  String get financeFieldDescriptionHint => 'На что это было?';

  @override
  String get financeFieldDay => 'Дата';

  @override
  String get financeFieldStarred => 'Важно';

  @override
  String get financeFieldStarredDetail => 'Видно и на вашей линии жизни';

  @override
  String get financeFromSubscription => 'Записано из подписки';

  @override
  String get financeDeleteTitle => 'Удалить эту запись?';

  @override
  String get financeDeleteMessage => 'Она исчезнет из всех итогов.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Продления, которые ещё будут в этом месяце: $amount';
  }

  @override
  String get entryPartAdd => 'Отделить часть';

  @override
  String get entryPartAddDetail => 'Например, мыло среди продуктов';

  @override
  String get entryPartsTooMuch => 'Части больше общей суммы';

  @override
  String get entryReceipt => 'Чек';

  @override
  String get rulesTitle => 'Правила категорий';

  @override
  String get rulesIntro => 'Платежи из вашего банка с этими словами сами получают категорию.';

  @override
  String get rulesNew => 'Новое правило';

  @override
  String get rulesWords => 'Слова в платеже';

  @override
  String get rulesWordsHint => 'Например, название магазина';

  @override
  String get rangeAny => 'За всё время';

  @override
  String get rangeOwn => 'Выбрать дни';

  @override
  String get rangeFirst => 'Первый день';

  @override
  String get rangeLast => 'Последний день';

  @override
  String get accountsTitle => 'Счета';

  @override
  String get accountsField => 'Счёт';

  @override
  String get accountsNone => 'Без счёта';

  @override
  String get accountsNew => 'Новый счёт';

  @override
  String get accountsEdit => 'Изменить счёт';

  @override
  String get accountsTotal => 'Все счета вместе';

  @override
  String get accountsBalance => 'Баланс';

  @override
  String get accountsEmptyTitle => 'Где лежат ваши деньги';

  @override
  String get accountsEmptyMessage =>
      'Добавьте банковские счета, карты и наличные, чтобы видеть, сколько на них.';

  @override
  String get accountsNameHint => 'Например, Расчётный счёт';

  @override
  String get accountsOpening => 'Сколько было в начале';

  @override
  String get accountsOpeningDetail => 'До первой записи, которую вы добавите в Vaelo.';

  @override
  String get accountsHas => 'Деньги';

  @override
  String get accountsOwes => 'Долг';

  @override
  String get accountsGone => 'Удалённый счёт';

  @override
  String get accountsNoMoves =>
      'Здесь появится всё, что списано с этого счёта или пришло на него.';

  @override
  String get accountsDeleteTitle => 'Удалить этот счёт?';

  @override
  String get accountsDeleteMessage =>
      'Его записи останутся, но не будут относиться ни к какому счёту.';

  @override
  String get transfersTitle => 'Переводы';

  @override
  String get transferNew => 'Перевести деньги';

  @override
  String get transferEdit => 'Изменить перевод';

  @override
  String get transferFrom => 'Откуда';

  @override
  String get transferTo => 'Куда';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return 'Со счёта $name';
  }

  @override
  String transferToName(String name) {
    return 'На счёт $name';
  }

  @override
  String get transferSame => 'Выберите два разных счёта';

  @override
  String get transferNote => 'Перевод не считается ни доходом, ни расходом.';

  @override
  String get transferDeleteTitle => 'Удалить этот перевод?';

  @override
  String get statementTitle => 'Банковская выписка';

  @override
  String get statementImport => 'Импорт банковской выписки';

  @override
  String get statementImportDetail =>
      'Добавляет платежи из файла вашего банка: CSV, OFX, QIF, CAMT или MT940';

  @override
  String get statementEmpty =>
      'Платежи не найдены. Выберите файл CSV, OFX, QIF, CAMT или MT940 из вашего банка.';

  @override
  String get statementNothing => 'С этими столбцами платежей нет';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нового платежа',
      many: '$count новых платежей',
      few: '$count новых платежа',
      one: '$count новый платёж',
      zero: 'Новых платежей нет',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count платежа уже есть в Vaelo и будут пропущены.',
      many: '$count платежей уже есть в Vaelo и будут пропущены.',
      few: '$count платежа уже есть в Vaelo и будут пропущены.',
      one: '$count платёж уже есть в Vaelo и будет пропущен.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавлено $count платежа',
      many: 'Добавлено $count платежей',
      few: 'Добавлено $count платежа',
      one: 'Добавлен $count платёж',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Столбцы в файле';

  @override
  String statementColumn(String number) {
    return 'Столбец $number';
  }

  @override
  String get statementOrder => 'Порядок в дате';

  @override
  String get statementDayFirst => 'День, затем месяц';

  @override
  String get statementMonthFirst => 'Месяц, затем день';

  @override
  String get statementIncome => 'Отдельный столбец для доходов';

  @override
  String get statementPlus => 'Суммы без минуса';

  @override
  String get subsTitle => 'Подписки';

  @override
  String get subsNew => 'Новая подписка';

  @override
  String get subsEdit => 'Изменить подписку';

  @override
  String get subsPerMonth => 'В месяц';

  @override
  String get subsPerYear => 'В год';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count активной подписки',
      many: '$count активных подписок',
      few: '$count активные подписки',
      one: '$count активная подписка',
      zero: 'Нет активных подписок',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Следующая: $name, $day';
  }

  @override
  String get subsUpcoming => 'Скоро';

  @override
  String get subsPaused => 'На паузе';

  @override
  String get subsOver => 'Завершено';

  @override
  String subsInstalment(String number, String total) {
    return '$number из $total';
  }

  @override
  String get subsEmptyTitle => 'Пока ничего не продлевается';

  @override
  String get subsEmptyMessage =>
      'Добавьте то, за что платите регулярно. Каждое продление записывается как один расход в свой день.';

  @override
  String get subsFieldName => 'Название';

  @override
  String get subsFieldNameHint => 'Например, Музыкальный сервис';

  @override
  String get subsFieldCycle => 'Период оплаты';

  @override
  String get subsWeekly => 'Неделя';

  @override
  String get subsMonthly => 'Месяц';

  @override
  String get subsQuarterly => 'Квартал';

  @override
  String get subsYearly => 'Год';

  @override
  String get subsPerWeekShort => '/ неделя';

  @override
  String get subsPerMonthShort => '/ месяц';

  @override
  String get subsPerQuarterShort => '/ квартал';

  @override
  String get subsPerYearShort => '/ год';

  @override
  String get subsFieldStart => 'Первый платёж';

  @override
  String get subsFieldStartDetail => 'Продления до сегодняшнего дня не записываются';

  @override
  String get subsFieldNote => 'Заметка';

  @override
  String get subsFieldNoteHint => 'Тариф, аккаунт или как отменить';

  @override
  String get subsReminderDay => 'В тот же день';

  @override
  String get subsPause => 'На паузу';

  @override
  String get subsResume => 'Возобновить';

  @override
  String get subsPausedToast => 'На паузе. Продлений не будет, пока вы её не возобновите.';

  @override
  String get subsResumedToast => 'Возобновлено';

  @override
  String get subsDeleteTitle => 'Удалить эту подписку?';

  @override
  String get subsDeleteMessage => 'Уже записанные платежи останутся в истории.';

  @override
  String subsRenews(String day) {
    return 'Продление: $day';
  }

  @override
  String get subsBookedOnce => 'Продления добавляются в расходы сами, ровно один раз.';

  @override
  String get subsIncome => 'Постоянный доход';

  @override
  String get subsIncomeNew => 'Новый постоянный доход';

  @override
  String get subsIncomeEdit => 'Изменить постоянный доход';

  @override
  String subsIncomeNext(String day) {
    return 'Следующее поступление: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Удалить этот постоянный доход?';

  @override
  String get calendarTitle => 'Календарь';

  @override
  String get calendarMonth => 'Месяц';

  @override
  String get calendarWeek => 'Неделя';

  @override
  String get calendarDay => 'День';

  @override
  String get calendarPreviousDay => 'Предыдущий день';

  @override
  String get calendarNextDay => 'Следующий день';

  @override
  String get calendarNewEvent => 'Новое событие';

  @override
  String get calendarEditEvent => 'Изменить событие';

  @override
  String get calendarToday => 'К сегодняшнему дню';

  @override
  String get calendarEvents => 'События';

  @override
  String get calendarFilterTasks => 'Задачи';

  @override
  String get calendarFilterHabits => 'Привычки';

  @override
  String get calendarFilterGoals => 'Цели';

  @override
  String get calendarFilterMoney => 'Продления';

  @override
  String get calendarNothing => 'Планов нет';

  @override
  String get calendarNothingMessage => 'Свободный день. Наслаждайтесь им или наполните его.';

  @override
  String get calendarUpcoming => 'Предстоящие события';

  @override
  String get calendarNoUpcoming => 'В ближайшие 60 дней событий нет.';

  @override
  String get calendarFieldTitle => 'Название';

  @override
  String get calendarFieldTitleHint => 'Что будет?';

  @override
  String get calendarFieldAllDay => 'Весь день';

  @override
  String get calendarFieldStarts => 'Начало';

  @override
  String get calendarFieldEnds => 'Конец';

  @override
  String get calendarFieldLocation => 'Место';

  @override
  String get calendarFieldLocationHint => 'Где?';

  @override
  String get calendarFieldNotes => 'Заметки';

  @override
  String get calendarFieldNotesHint => 'Что важно не забыть';

  @override
  String get calendarEndInvalid => 'Конец раньше начала';

  @override
  String get calendarDeleteTitle => 'Удалить это событие?';

  @override
  String get calendarDeleteMessage => 'Событие и его напоминание будут удалены.';

  @override
  String get calendarGoalDue => 'Дата цели';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Этап цели $goal';
  }

  @override
  String get calendarHabitDone => 'Сделано';

  @override
  String get calendarRenewal => 'Продление подписки';

  @override
  String get calendarPreviousWeek => 'Предыдущая неделя';

  @override
  String get calendarNextWeek => 'Следующая неделя';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записи',
      many: '$count записей',
      few: '$count записи',
      one: '$count запись',
      zero: 'планов нет',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'до $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Только $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day и позже';
  }

  @override
  String get calendarDeleteAll => 'Все даты';

  @override
  String get calendarFieldUntil => 'Повторять до';

  @override
  String get calendarSaveTitle => 'Что изменить?';

  @override
  String get focusTitle => 'Фокус';

  @override
  String get focusToday => 'Фокус сегодня';

  @override
  String focusGoalOf(String goal) {
    return 'цель: $goal';
  }

  @override
  String get focusStart => 'Начать';

  @override
  String get focusPhaseFocus => 'Фокус';

  @override
  String get focusPhaseShortBreak => 'Короткий перерыв';

  @override
  String get focusPhaseLongBreak => 'Длинный перерыв';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Раунд $round из $rounds';
  }

  @override
  String get focusPause => 'Пауза';

  @override
  String get focusResume => 'Продолжить';

  @override
  String get focusFinish => 'Завершить сейчас';

  @override
  String get focusSkipBreak => 'Пропустить перерыв';

  @override
  String get focusFinishTitle => 'Завершить этот сеанс?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Время, которое уже прошло, сохранится: $minutes.';
  }

  @override
  String get focusFinishShortMessage => 'Прошло меньше минуты, поэтому ничего не записано.';

  @override
  String get focusPausedState => 'На паузе';

  @override
  String get focusReturn => 'Открыть сеанс';

  @override
  String focusEndsAt(String time) {
    return 'Конец в $time';
  }

  @override
  String focusSince(String time) {
    return 'С $time';
  }

  @override
  String get focusPlanTitle => 'Ритм';

  @override
  String get focusPlanEdit => 'Настроить ритм';

  @override
  String get focusFieldLength => 'Фокус';

  @override
  String get focusFieldShortBreak => 'Короткий перерыв';

  @override
  String get focusFieldLongBreak => 'Длинный перерыв';

  @override
  String get focusFieldRounds => 'Раундов до длинного перерыва';

  @override
  String get focusFieldGoal => 'Цель на день';

  @override
  String get focusOpenEnded => 'Секундомер';

  @override
  String get focusOpenEndedDetail => 'Считает время, пока вы не закончите';

  @override
  String get focusPresets => 'Ваши ритмы';

  @override
  String get focusPresetName => 'Сохранить ритм как…';

  @override
  String get focusAutoStart => 'Продолжать автоматически';

  @override
  String get focusAutoStartDetail =>
      'Перерывы и раунды сменяют друг друга без касаний, пока Vaelo открыт';

  @override
  String get focusKeepAwake => 'Не выключать экран';

  @override
  String get focusKeepAwakeDetail => 'Пока таймер работает на экране';

  @override
  String get focusTask => 'Работа над';

  @override
  String get focusTaskNone => 'Ничего конкретного';

  @override
  String get focusTaskPick => 'Над чем будете работать?';

  @override
  String get focusDoneTitle => 'Отлично';

  @override
  String focusDoneMessage(String time) {
    return 'Полное внимание: $time.';
  }

  @override
  String get focusBreakDoneTitle => 'Стало легче?';

  @override
  String get focusBreakDoneMessage => 'Перерыв окончен. Начните, когда будете готовы.';

  @override
  String get focusStartShortBreak => 'Начать короткий перерыв';

  @override
  String get focusStartLongBreak => 'Начать длинный перерыв';

  @override
  String get focusStartNext => 'Начать следующий раунд';

  @override
  String get focusLeave => 'Пока достаточно';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Эта неделя';

  @override
  String get focusGoalLine => 'Цель';

  @override
  String get focusHistory => 'История сеансов';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сеанса',
      many: '$count сеансов',
      few: '$count сеанса',
      one: '$count сеанс',
      zero: 'Нет сеансов',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Добавить сеанс';

  @override
  String get focusSessionEdit => 'Изменить сеанс';

  @override
  String get focusSessionLength => 'Время фокуса';

  @override
  String get focusSessionAhead => 'Этот сеанс закончился бы в будущем';

  @override
  String get focusAverage => 'В среднем за активный день';

  @override
  String get focusBestDay => 'Лучший день';

  @override
  String get focusSessionFull => 'Завершён';

  @override
  String get focusSessionPart => 'Завершён раньше';

  @override
  String get focusDeleteTitle => 'Удалить этот сеанс?';

  @override
  String get focusDeleteMessage => 'Его время и XP будут удалены.';

  @override
  String get focusEmptyTitle => 'Место для мыслей';

  @override
  String get focusEmptyMessage =>
      'Выберите одно дело, запустите таймер, а остальное пусть подождёт.';

  @override
  String get focusExactTitle => 'Пусть таймер звонит вовремя';

  @override
  String get focusExactMessage =>
      'Android может задержать сигнал окончания, если Vaelo нельзя ставить точные будильники.';

  @override
  String get focusExactAllow => 'Разрешить';

  @override
  String get focusMinimize => 'Свернуть';

  @override
  String get journalTitle => 'Дневник';

  @override
  String get journalToday => 'Как прошёл день?';

  @override
  String get journalWrite => 'Написать о сегодняшнем дне';

  @override
  String get journalContinue => 'Продолжить запись за сегодня';

  @override
  String get journalSearch => 'Поиск по записям';

  @override
  String get journalMoodQuestion => 'Как вы себя чувствуете?';

  @override
  String get journalMoodRough => 'Тяжело';

  @override
  String get journalMoodLow => 'Грустно';

  @override
  String get journalMoodSteady => 'Ровно';

  @override
  String get journalMoodGood => 'Хорошо';

  @override
  String get journalMoodRadiant => 'Отлично';

  @override
  String get journalHighlight => 'Лучший момент дня';

  @override
  String get journalHighlightHint => 'Мелочь тоже считается';

  @override
  String get journalRating => 'Как в целом прошёл день?';

  @override
  String journalRatingValue(String rating) {
    return '$rating из 10';
  }

  @override
  String get journalQuestions => 'Три вопроса';

  @override
  String get journalOwnQuestions => 'Ваши вопросы';

  @override
  String get journalOwnIntro => 'Дневник задаёт их каждый день.';

  @override
  String get journalQuestionNew => 'Новый вопрос';

  @override
  String get journalQuestionEdit => 'Изменить вопрос';

  @override
  String get journalQuestionHint => 'Например: Что меня рассмешило?';

  @override
  String get journalQuestionDrop => 'Больше не спрашивать';

  @override
  String get journalQuestionsAside => 'Больше не задаются';

  @override
  String get journalQuestionAgain => 'Спрашивать снова';

  @override
  String get journalVaeloQuestions => 'Вопросы от Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Три каждый день, всегда разные';

  @override
  String get journalAnswerHint => 'Ваш ответ';

  @override
  String get journalReflection => 'Есть что-то ещё на душе?';

  @override
  String get journalReflectionHint => 'Пишите свободно. Это останется на вашем устройстве.';

  @override
  String get journalPromptGrateful => 'За что вы сегодня благодарны?';

  @override
  String get journalPromptLearned => 'Что вы сегодня узнали?';

  @override
  String get journalPromptProud => 'Чем вы сегодня гордитесь?';

  @override
  String get journalPromptChallenge => 'Что было трудно и как вы с этим справились?';

  @override
  String get journalPromptEnergy => 'Что дало вам силы, а что их забрало?';

  @override
  String get journalPromptKindness => 'Кто был к вам добр или кому вы помогли?';

  @override
  String get journalPromptDifferently => 'Что бы вы сделали иначе?';

  @override
  String get journalPromptLookingForward => 'Чего вы ждёте с радостью?';

  @override
  String get journalPromptLetGo => 'Что можно отпустить сегодня вечером?';

  @override
  String get journalEmptyTitle => 'Ваша история начинается здесь';

  @override
  String get journalEmptyMessage =>
      'Несколько честных строк в день. Зашифровано и только на этом устройстве.';

  @override
  String get journalEntries => 'Записи';

  @override
  String get journalMonthEmpty => 'В этом месяце записей нет.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня подряд',
      many: '$days дней подряд',
      few: '$days дня подряд',
      one: '$days день подряд',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Удалить эту запись?';

  @override
  String get journalNoWords => 'Только настроение';

  @override
  String get journalPrivate => 'Личное. Никогда не покидает это устройство.';

  @override
  String get journalFuture => 'Этот день ещё не наступил.';

  @override
  String get reviewTitle => 'Итоги недели';

  @override
  String get reviewScore => 'Счёт недели';

  @override
  String reviewScoreUp(String points) {
    return 'На $points больше, чем неделей раньше';
  }

  @override
  String reviewScoreDown(String points) {
    return 'На $points меньше, чем неделей раньше';
  }

  @override
  String get reviewScoreSame => 'Так же, как неделей раньше';

  @override
  String get reviewScoreNone =>
      'Пока мало данных. Счёт появится, когда вы начнёте планировать, отмечать или работать в фокусе.';

  @override
  String get reviewCompleted => 'Выполнено';

  @override
  String get reviewPostponed => 'Перенесено';

  @override
  String get reviewHabitRate => 'Привычки';

  @override
  String get reviewFocusTime => 'Время фокуса';

  @override
  String get reviewCompletedTasks => 'Что удалось сделать';

  @override
  String get reviewPostponedTasks => 'Что перенесено дальше';

  @override
  String get reviewNoCompleted => 'На этой неделе нет завершённых задач.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'и ещё $count');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Привычки';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done из $expected';
  }

  @override
  String get reviewGoals => 'Цели в движении';

  @override
  String reviewGoalChange(String before, String after) {
    return 'С $before до $after';
  }

  @override
  String get reviewNoGoals => 'На этой неделе ни одна цель не сдвинулась.';

  @override
  String get reviewMoney => 'Деньги';

  @override
  String get reviewMoneyNet => 'Остаток';

  @override
  String get reviewMood => 'Среднее настроение';

  @override
  String get reviewNotes => 'Ваши заметки';

  @override
  String get reviewWins => 'Что получилось хорошо?';

  @override
  String get reviewWinsHint => 'Победы, большие и маленькие';

  @override
  String get reviewLessons => 'Что вы возьмёте с собой?';

  @override
  String get reviewLessonsHint => 'Что оставить, изменить или прекратить';

  @override
  String get reviewIntentions => 'Намерения на эту неделю';

  @override
  String get reviewNextIntentions => 'Задать на следующую неделю';

  @override
  String get reviewIntentionHint => 'Одно важное дело';

  @override
  String get reviewIntentionRemove => 'Убрать намерение';

  @override
  String get reviewIntention => 'Намерение';

  @override
  String get reviewNoIntentions => 'На эту неделю ничего не задано.';

  @override
  String get achTitle => 'Достижения';

  @override
  String achLevel(String level) {
    return 'Уровень $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP до уровня $level';
  }

  @override
  String get achBadges => 'Значки';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked из $total';
  }

  @override
  String get achGroupTasks => 'Сделанные дела';

  @override
  String get achGroupHabits => 'Привычки';

  @override
  String get achGroupFocus => 'Фокус';

  @override
  String get achGroupGoals => 'Цели';

  @override
  String get achGroupReflection => 'Размышления';

  @override
  String get achGroupConsistency => 'Постоянство';

  @override
  String achProgress(String value, String target) {
    return '$value из $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Получено: $day';
  }

  @override
  String get achLocked => 'Ещё не получено';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Миры цвета';

  @override
  String get achRewardsMessage => 'Новые уровни открывают новые цвета для всего приложения.';

  @override
  String achRewardLocked(String level) {
    return 'С уровня $level';
  }

  @override
  String get achRewardApplied => 'Выбрано';

  @override
  String get achHistory => 'История XP';

  @override
  String get achHistoryEmpty => 'XP появятся здесь, как только вы что-нибудь завершите.';

  @override
  String get achXpWeek => 'XP за последние 7 дней';

  @override
  String get achSourceTask => 'Задача выполнена';

  @override
  String get achSourceHabit => 'Привычка выполнена';

  @override
  String get achSourceFocus => 'Сеанс фокуса';

  @override
  String get achSourceGoal => 'Цель достигнута';

  @override
  String get achSourceMilestone => 'Этап достигнут';

  @override
  String get achSourceJournal => 'Запись в дневнике';

  @override
  String get achSourceReview => 'Итоги недели';

  @override
  String get achSourceAchievement => 'Значок получен';

  @override
  String get achUnlockedTitle => 'Значок получен';

  @override
  String achLevelUpTitle(String level) {
    return 'Уровень $level';
  }

  @override
  String get achLevelUpMessage => 'Ваша упорная работа заметна.';

  @override
  String achLevelUpReward(String name) {
    return '$name: теперь доступно в Мирах цвета.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Получено $count значка',
      many: 'Получено $count значков',
      few: 'Получено $count значка',
      one: 'Получен $count значок',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Вы не теряли времени. Все они в разделе Достижения.';

  @override
  String get achContinue => 'Дальше';

  @override
  String get achView => 'Показать все';

  @override
  String get auraDawn => 'Рассвет';

  @override
  String get auraTide => 'Прилив';

  @override
  String get auraPolar => 'Сияние';

  @override
  String get auraRosewood => 'Палисандр';

  @override
  String get auraMeadow => 'Луг';

  @override
  String get auraTwilight => 'Сумерки';

  @override
  String get auraSolar => 'Солнце';

  @override
  String get badgeFirstStep => 'Первый шаг';

  @override
  String get badgeFirstStepInfo => 'Выполните первую задачу';

  @override
  String get badgeSteadyHands => 'Уверенные руки';

  @override
  String get badgeSteadyHandsInfo => 'Выполните 25 задач';

  @override
  String get badgeCentury => 'Сотня';

  @override
  String get badgeCenturyInfo => 'Выполните 100 задач';

  @override
  String get badgeUnstoppable => 'Не остановить';

  @override
  String get badgeUnstoppableInfo => 'Выполните 500 задач';

  @override
  String get badgeEyeOnTheBall => 'Точно в цель';

  @override
  String get badgeEyeOnTheBallInfo => 'Выполните 20 задач с высоким приоритетом';

  @override
  String get badgeThreeInARow => 'Три подряд';

  @override
  String get badgeThreeInARowInfo => 'Выполняйте задачи 3 дня подряд';

  @override
  String get badgeWeekOfWins => 'Неделя побед';

  @override
  String get badgeWeekOfWinsInfo => 'Выполняйте задачи 7 дней подряд';

  @override
  String get badgeMonthOfWins => 'Месяц побед';

  @override
  String get badgeMonthOfWinsInfo => 'Выполняйте задачи 30 дней подряд';

  @override
  String get badgeSeedPlanted => 'Семя посажено';

  @override
  String get badgeSeedPlantedInfo => 'Отметьте привычку в первый раз';

  @override
  String get badgeWeekStreak => 'Ритм';

  @override
  String get badgeWeekStreakInfo => 'Достигните серии 7 в одной привычке';

  @override
  String get badgeTakingRoot => 'Пускает корни';

  @override
  String get badgeTakingRootInfo => 'Достигните серии 21 в одной привычке';

  @override
  String get badgeSecondNature => 'Вторая натура';

  @override
  String get badgeSecondNatureInfo => 'Достигните серии 66 в одной привычке';

  @override
  String get badgeHundredCheckIns => 'Сто раз';

  @override
  String get badgeHundredCheckInsInfo => 'Отметьте привычки 100 раз';

  @override
  String get badgeDeepBreath => 'Глубокий вдох';

  @override
  String get badgeDeepBreathInfo => 'Завершите первый сеанс фокуса';

  @override
  String get badgeInTheZone => 'В потоке';

  @override
  String get badgeInTheZoneInfo => 'Проведите в фокусе 2 часа за день';

  @override
  String get badgeTenHours => 'Десять часов глубины';

  @override
  String get badgeTenHoursInfo => 'Проведите в фокусе 10 часов в сумме';

  @override
  String get badgeFiftyHours => 'Мастер тишины';

  @override
  String get badgeFiftyHoursInfo => 'Проведите в фокусе 50 часов в сумме';

  @override
  String get badgeFirstMilestone => 'На карте';

  @override
  String get badgeFirstMilestoneInfo => 'Достигните первого этапа';

  @override
  String get badgeSummit => 'Вершина';

  @override
  String get badgeSummitInfo => 'Достигните цели';

  @override
  String get badgeMountainRange => 'Горный хребет';

  @override
  String get badgeMountainRangeInfo => 'Достигните 5 целей';

  @override
  String get badgeDearDiary => 'Дорогой дневник';

  @override
  String get badgeDearDiaryInfo => 'Сделайте первую запись в дневнике';

  @override
  String get badgeHonestWeek => 'Честная неделя';

  @override
  String get badgeHonestWeekInfo => 'Пишите в дневник 7 дней подряд';

  @override
  String get badgePenInHand => 'Перо в руке';

  @override
  String get badgePenInHandInfo => 'Напишите 25 заметок';

  @override
  String get badgeLookingBack => 'Взгляд назад';

  @override
  String get badgeLookingBackInfo => 'Подведите итоги первой недели';

  @override
  String get badgeFourSundays => 'Четыре воскресенья';

  @override
  String get badgeFourSundaysInfo => 'Подведите итоги 4 недель';

  @override
  String get badgeLevelFive => 'На подъёме';

  @override
  String get badgeLevelFiveInfo => 'Достигните уровня 5';

  @override
  String get badgeLevelTen => 'Самый полдень';

  @override
  String get badgeLevelTenInfo => 'Достигните уровня 10';

  @override
  String get badgeSaveTheDate => 'Дата записана';

  @override
  String get badgeSaveTheDateInfo => 'Добавьте первое событие в календарь';

  @override
  String get badgeWellPlanned => 'Всё по плану';

  @override
  String get badgeWellPlannedInfo => 'Добавьте 25 событий в календарь';

  @override
  String get badgeEveryCoin => 'Копейка рубль бережёт';

  @override
  String get badgeEveryCoinInfo => 'Запишите первый доход или расход';

  @override
  String get badgeClearView => 'Ясная картина';

  @override
  String get badgeClearViewInfo => 'Записывайте доходы или расходы в 30 разных дней';

  @override
  String get badgeInThePlus => 'В плюсе';

  @override
  String get badgeInThePlusInfo => 'Завершите месяц, в котором доходы больше расходов';

  @override
  String get timelineTitle => 'Линия жизни';

  @override
  String get timelineTasks => 'Задачи';

  @override
  String get timelineHabits => 'Привычки';

  @override
  String get timelineGoals => 'Цели';

  @override
  String get timelineFocus => 'Фокус';

  @override
  String get timelineJournal => 'Дневник';

  @override
  String get timelineNotes => 'Заметки';

  @override
  String get timelineMoney => 'Деньги';

  @override
  String get timelineBadges => 'Значки';

  @override
  String get timelineTaskDone => 'Выполнена задача';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Достигнута серия: $days дня',
      many: 'Достигнута серия: $days дней',
      few: 'Достигнута серия: $days дня',
      one: 'Достигнута серия: $days день',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Достигнут этап';

  @override
  String get timelineGoal => 'Достигнута цель';

  @override
  String timelineFocused(String time) {
    return 'В фокусе: $time';
  }

  @override
  String get timelineJournalWritten => 'Запись в дневнике';

  @override
  String get timelineNoteWritten => 'Написана заметка';

  @override
  String get timelineEvent => 'Событие';

  @override
  String get timelineReview => 'Взгляд на прошедшую неделю';

  @override
  String timelineMoneyIn(String amount) {
    return 'Получено $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Потрачено $amount';
  }

  @override
  String get timelineBadge => 'Получен значок';

  @override
  String get timelineEmptyTitle => 'Ваша линия начинается сегодня';

  @override
  String get timelineEmptyMessage =>
      'Здесь собираются выполненные задачи, серии, заметки и этапы.';

  @override
  String get timelineAllTime => 'Всё время';

  @override
  String get statsTitle => 'Статистика';

  @override
  String get statsDay => 'День';

  @override
  String get statsWeek => 'Неделя';

  @override
  String get statsMonth => 'Месяц';

  @override
  String get statsYear => 'Год';

  @override
  String statsYearTitle(String year) {
    return 'Ваш $year год';
  }

  @override
  String get statsYearBest => 'Лучший месяц';

  @override
  String get statsYearHabit => 'Самая стойкая привычка';

  @override
  String get statsScore => 'Продуктивность';

  @override
  String get statsScoreInfo => 'Как считается счёт';

  @override
  String get statsScoreExplain =>
      'Счёт складывается из выполненных задач (40), привычек (30), фокуса относительно вашей цели (20) и дней с дневником (10). То, чем вы не пользуетесь, не учитывается и поэтому никогда не снижает счёт.';

  @override
  String get statsNoData => 'За этот период ничего нет';

  @override
  String get statsNoDataMessage =>
      'Запланируйте задачу, отметьте привычку или поработайте в фокусе.';

  @override
  String get statsGrowth => 'Рост со временем';

  @override
  String get statsTasks => 'Задачи';

  @override
  String get statsTaskRate => 'Доля выполненных';

  @override
  String get statsTasksDone => 'Выполнено за день';

  @override
  String get statsTasksDoneMonth => 'Выполнено за месяц';

  @override
  String statsDoneOf(String done, String total) {
    return 'Готово $done из $total';
  }

  @override
  String get statsHabits => 'Привычки';

  @override
  String get statsHabitRate => 'Доля успеха';

  @override
  String statsHabitDone(String done, String expected) {
    return 'Выполнено $done из $expected';
  }

  @override
  String get statsFocus => 'Фокус';

  @override
  String get statsFocusPerDay => 'Фокус за день';

  @override
  String get statsFocusPerMonth => 'Фокус за месяц';

  @override
  String get statsGoals => 'Прогресс целей';

  @override
  String get statsMoney => 'Деньги';

  @override
  String get statsMoneyPerDay => 'Расходы за день';

  @override
  String get statsMood => 'Настроение';

  @override
  String get statsPrevious => 'Предыдущий период';

  @override
  String get statsNext => 'Следующий период';

  @override
  String statsPoints(String points) {
    return '$points б.';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points к предыдущему периоду';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points к предыдущему периоду';
  }

  @override
  String get statsVersusSame => 'Без изменений к предыдущему периоду';

  @override
  String get dashMorning => 'Доброе утро';

  @override
  String get dashAfternoon => 'Добрый день';

  @override
  String get dashEvening => 'Добрый вечер';

  @override
  String get dashNight => 'Доброй ночи';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'дня выполнено';

  @override
  String get dashNothingPlanned => 'Пока ничего не запланировано';

  @override
  String get dashClear => 'На сегодня всё сделано';

  @override
  String get dashArcLabel => 'Прогресс за сегодня';

  @override
  String get dashAgenda => 'Дальше';

  @override
  String get dashAgendaEmpty => 'Ваш день свободен. Добавьте самое важное.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count важных',
      many: '$count важных',
      few: '$count важные',
      one: '$count важная',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Скоро';

  @override
  String get dashOverdue => 'Просрочено';

  @override
  String get dashOverdueMove => 'Перенести всё на сегодня';

  @override
  String get dashOverdueMoved => 'Перенесено на сегодня';

  @override
  String get dashHabits => 'Привычки';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done из $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вчера пропущено $count привычки',
      many: 'Вчера пропущено $count привычек',
      few: 'Вчера пропущены $count привычки',
      one: 'Вчера пропущена $count привычка',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Начните с одной маленькой привычки.';

  @override
  String get dashGoals => 'Цели';

  @override
  String get dashGoalsEmpty => 'Чего вы хотите достичь?';

  @override
  String get dashFocus => 'Фокус сегодня';

  @override
  String get dashFocusStart => 'Начать';

  @override
  String get dashMoney => 'Деньги в этом месяце';

  @override
  String dashMoneySpent(String month) {
    return 'расходы $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Запишите первый расход $month.';
  }

  @override
  String get dashMood => 'Как вы?';

  @override
  String get dashReviewReady => 'Итоги недели готовы';

  @override
  String get dashReviewReadyMessage =>
      'Посмотрите, как прошла неделя, и настройтесь на следующую.';

  @override
  String get dashIntentions => 'Намерения на неделю';

  @override
  String get dashIntentionsEmpty => 'Выберите, что важно на этой неделе.';

  @override
  String get dashSpark => 'Мысль на сегодня';

  @override
  String get dashMemories => 'В этот день';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count месяца назад',
      many: '$count месяцев назад',
      few: '$count месяца назад',
      one: '1 месяц назад',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count года назад',
      many: '$count лет назад',
      few: '$count года назад',
      one: '1 год назад',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Настроить экран Сегодня';

  @override
  String get dashCustomizeMessage => 'Перетащите, чтобы изменить порядок. Выключите ненужное.';

  @override
  String get dashQuickTask => 'Задача';

  @override
  String get dashQuickHabit => 'Привычка';

  @override
  String get dashQuickGoal => 'Цель';

  @override
  String get dashQuickNote => 'Заметка';

  @override
  String get dashQuickExpense => 'Расход';

  @override
  String get dashQuickIncome => 'Доход';

  @override
  String get dashQuickEvent => 'Событие';

  @override
  String get dashQuickFocus => 'Фокус';

  @override
  String get dashQuickJournal => 'Дневник';

  @override
  String get dashCreateTitle => 'Что у вас на уме?';

  @override
  String get shareTitle => 'Что из этого сделать?';

  @override
  String get shareUnknown => 'Vaelo не может открыть этот файл.';

  @override
  String get spark1 => 'Одно законченное дело лучше пяти начатых.';

  @override
  String get spark2 => 'Маленькие шаги, если делать их каждый день, становятся расстоянием.';

  @override
  String get spark3 => 'Начните раньше, чем почувствуете готовность.';

  @override
  String get spark4 => 'Отдых — часть работы, а не перерыв в ней.';

  @override
  String get spark5 => 'Сделайте трудное, пока день молод.';

  @override
  String get spark6 => 'Мы становимся тем, что повторяем.';

  @override
  String get spark7 => 'Оставьте в дне немного места для удачи.';

  @override
  String get spark8 => 'Прогресс любит компанию. Соедините привычку с тем, что вы уже делаете.';

  @override
  String get spark9 => 'Ясный план — это вид спокойствия.';

  @override
  String get spark10 => 'Не нужно делать всё. Нужно сделать следующее.';

  @override
  String get spark11 => 'Внимание — самый редкий подарок. Отдайте его одному делу.';

  @override
  String get spark12 => 'Вчера — это урок, а не приговор.';

  @override
  String get spark13 => 'Пусть начать будет легко, а пропустить трудно.';

  @override
  String get spark14 => 'Скажите «нет» один раз, и вы скажете «да» чему-то лучшему.';

  @override
  String get spark15 => 'Медленно значит плавно, а плавно доходит до цели.';

  @override
  String get spark16 => 'Празднуйте обычные дни. На них держатся остальные.';

  @override
  String get spark17 => 'Если дело на две минуты, пусть это будут две минуты сейчас.';

  @override
  String get spark18 => 'Солнце встаёт тихо. Хорошая работа тоже.';

  @override
  String get spark19 => 'Закончите день и отпустите его.';

  @override
  String get spark20 => 'Любопытство заведёт вас дальше, чем давление.';

  @override
  String get spark21 => 'Запишите это, и голова сможет отпустить.';

  @override
  String get hubTitle => 'Разделы';

  @override
  String get hubPlan => 'Планировать';

  @override
  String get hubReflect => 'Осмыслять';

  @override
  String get hubGrow => 'Расти';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count события сегодня',
      many: '$count событий сегодня',
      few: '$count события сегодня',
      one: '$count событие сегодня',
      zero: 'Сегодня событий нет',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count активной цели',
      many: '$count активных целей',
      few: '$count активные цели',
      one: '$count активная цель',
      zero: 'Нет активных целей',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count заметки',
      many: '$count заметок',
      few: '$count заметки',
      one: '$count заметка',
      zero: 'Заметок пока нет',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return 'Потрачено за месяц: $amount';
  }

  @override
  String hubFocus(String time) {
    return 'Сегодня $time';
  }

  @override
  String get hubFocusRunning => 'Идёт сеанс';

  @override
  String get hubJournalToday => 'Сегодня записано';

  @override
  String get hubJournalOpen => 'Сегодня записей нет';

  @override
  String hubReview(String day) {
    return 'Неделя с $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Уровень $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'С $date';
  }

  @override
  String get hubStatistics => 'Отчёты и рост';

  @override
  String get hubSettings => 'Вид, напоминания, копия';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsName => 'Ваше имя';

  @override
  String get settingsNameHint => 'Как Vaelo вас приветствует';

  @override
  String get settingsNameNone => 'Не задано';

  @override
  String get settingsAppearance => 'Оформление';

  @override
  String get settingsThemeSystem => 'Системное';

  @override
  String get settingsThemeLight => 'Светлое';

  @override
  String get settingsThemeDark => 'Тёмное';

  @override
  String get settingsPureBlack => 'Чисто чёрное';

  @override
  String get settingsPureBlackDetail => 'Экономит заряд на экранах OLED';

  @override
  String get settingsReducedEffects => 'Меньше эффектов';

  @override
  String get settingsReducedEffectsDetail =>
      'Меньше размытия и движения, плавнее на старых телефонах';

  @override
  String get settingsCelebrations => 'Поздравления';

  @override
  String get settingsCelebrationsDetail =>
      'Показывает сообщение о каждом новом уровне и значке';

  @override
  String get settingsRegion => 'Язык и регион';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsLanguageName => 'Русский';

  @override
  String get settingsLanguageSystem => 'Как на устройстве';

  @override
  String get settingsCurrency => 'Валюта';

  @override
  String get settingsCurrencyDetail => 'Меняется только знак, суммы остаются прежними';

  @override
  String get settingsOrganize => 'Порядок';

  @override
  String get settingsNotifications => 'Уведомления';

  @override
  String get settingsNotificationsOn => 'Включены';

  @override
  String get settingsNotificationsOff => 'Выключены';

  @override
  String get settingsData => 'Данные и копия';

  @override
  String get settingsAbout => 'О приложении Vaelo';

  @override
  String get settingsMore => 'Ещё';

  @override
  String get settingsFirstWeekday => 'Начало недели';

  @override
  String get settingsDayHours => 'Мой день';

  @override
  String get settingsDayHoursDetail =>
      'Дуга на экране Сегодня идёт от первого времени ко второму.';

  @override
  String get settingsSwipeRight => 'Смахивание задачи вправо';

  @override
  String get settingsSwipeLeft => 'Смахивание задачи влево';

  @override
  String get settingsDayStart => 'Мой день начинается в';

  @override
  String get settingsDayEnd => 'Мой день заканчивается в';

  @override
  String get settingsLock => 'Блокировка приложения';

  @override
  String get settingsLockDetail =>
      'Открывается отпечатком пальца, лицом или PIN-кодом телефона';

  @override
  String get settingsLockMissing => 'Сначала настройте блокировку экрана на телефоне.';

  @override
  String get settingsLockAfter => 'Блокировать через';

  @override
  String get settingsHideButtons => 'Напоминания без кнопок';

  @override
  String get settingsHideButtonsDetail =>
      'Не открыв приложение, никто не сможет ничего отметить или отложить.';

  @override
  String get settingsLockAtOnce => 'Сразу';

  @override
  String get settingsHide => 'Скрывать в недавних';

  @override
  String get settingsHideDetail =>
      'Там показывается пустая карточка. В Android 12 и старше это запрещает и снимки экрана.';

  @override
  String get settingsHideTitles => 'Скрывать названия в напоминаниях и виджетах';

  @override
  String get settingsHideTitlesDetail =>
      'В них видно только, что что-то ждёт, но не что именно.';

  @override
  String get settingsPromise => 'Как защищены ваши данные';

  @override
  String get notifTitle => 'Уведомления';

  @override
  String get notifBlockedTitle => 'Уведомления выключены';

  @override
  String get notifBlockedMessage => 'Сейчас Android не разрешает Vaelo присылать уведомления.';

  @override
  String get notifAllow => 'Разрешить';

  @override
  String get notifTopics => 'Напоминать мне';

  @override
  String get notifTopicTasks => 'Задачи';

  @override
  String get notifTopicHabits => 'Привычки';

  @override
  String get notifTopicEvents => 'События';

  @override
  String get notifTopicSubscriptions => 'Продление подписок';

  @override
  String get notifTopicFocus => 'Сеансы фокуса и перерывы';

  @override
  String get notifTopicBudgets => 'Бюджеты на исходе';

  @override
  String get notifTopicGoals => 'Цели и этапы';

  @override
  String get notifSummary => 'Обзор дня';

  @override
  String get notifSummaryDetail => 'Что запланировано, каждый день в это время';

  @override
  String get notifSnooze => 'Отложить на';

  @override
  String get notifSnoozeDetail => 'Когда вы откладываете напоминание';

  @override
  String get notifAllDay => 'Время для дел на весь день';

  @override
  String get notifAllDayDetail => 'Задачи и события без времени, а также продления';

  @override
  String get notifExact => 'Точное время';

  @override
  String get notifExactOn => 'Напоминания звонят минута в минуту';

  @override
  String get notifExactOff => 'Android может задержать напоминания на несколько минут';

  @override
  String get notifLocal =>
      'Каждое напоминание создаётся на этом устройстве. Ничего не отправляется через интернет.';

  @override
  String get notifJournalDetail => 'Каждый день, если записи ещё нет';

  @override
  String get notifReviewDetail => 'В последний день недели';

  @override
  String get notifBackupDetail => 'Через 30 дней после последней';

  @override
  String get dataTitle => 'Данные и копия';

  @override
  String get dataBackup => 'Резервная копия';

  @override
  String get dataBackupCreate => 'Создать копию';

  @override
  String get dataBackupPlain => 'Без пароля файл может прочитать любой, у кого он есть.';

  @override
  String get dataBackupSaved => 'Копия сохранена';

  @override
  String get dataRestore => 'Восстановить копию';

  @override
  String get dataRestoreDetail => 'Заменяет то, что есть на этом устройстве';

  @override
  String get dataRestoreParts => 'Что вернуть?';

  @override
  String get dataRestoreTitle => 'Восстановить эту копию?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Копия от $date ($rows). Всё, что сейчас есть в Vaelo, будет заменено.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'То, что есть в копии от $date для этих разделов, заменит нынешнее содержимое: $parts. Всё остальное останется как есть.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записи',
      many: '$count записей',
      few: '$count записи',
      one: '$count запись',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Восстановить';

  @override
  String get dataRestored => 'Копия восстановлена';

  @override
  String get dataExport => 'Экспорт';

  @override
  String get dataExportDetail => 'Файлы CSV для таблиц';

  @override
  String get dataExportTasks => 'Задачи';

  @override
  String get dataExportHabits => 'Записи привычек';

  @override
  String get dataExportMoney => 'Денежные записи';

  @override
  String get dataExportFocus => 'Сеансы фокуса';

  @override
  String get dataExportSaved => 'Файл сохранён';

  @override
  String get dataExportPages => 'Файлы PDF или текстовые файлы';

  @override
  String get dataExportNotesPhotos =>
      'Без фотографий. Отдельную заметку можно сохранить вместе с её фото.';

  @override
  String get exportFormat => 'Сохранить как';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Хорошо выглядит на бумаге и на любом экране';

  @override
  String get exportText => 'Текстовый файл';

  @override
  String get exportTextDetail => 'Только слова, открывается везде';

  @override
  String get exportNothing => 'Пока нечего сохранять.';

  @override
  String get calendarFileExport => 'Экспорт календаря';

  @override
  String get calendarFileExportDetail =>
      'События и открытые задачи для других календарей (.ics)';

  @override
  String get calendarFileImport => 'Импорт календаря';

  @override
  String get calendarFileImportDetail => 'Добавляет события и задачи из файла .ics';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавить $count записи?',
      many: 'Добавить $count записей?',
      few: 'Добавить $count записи?',
      one: 'Добавить $count запись?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'То, что уже есть в Vaelo, останется как есть.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записи уже есть и будут пропущены.',
      many: '$count записей уже есть и будут пропущены.',
      few: '$count записи уже есть и будут пропущены.',
      one: '$count запись уже есть и будет пропущена.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count записи повторяются так, как Vaelo не умеет. Будут добавлены только их первые даты.',
      many:
          '$count записей повторяются так, как Vaelo не умеет. Будут добавлены только их первые даты.',
      few:
          '$count записи повторяются так, как Vaelo не умеет. Будут добавлены только их первые даты.',
      one:
          '$count запись повторяется так, как Vaelo не умеет. Будет добавлена только её первая дата.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавлено $count записи',
      many: 'Добавлено $count записей',
      few: 'Добавлены $count записи',
      one: 'Добавлена $count запись',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'В этом файле нет ничего нового.';

  @override
  String get calendarFileError => 'Этот файл не календарь.';

  @override
  String get dataReset => 'Начать заново';

  @override
  String get dataResetAction => 'Удалить все данные';

  @override
  String get dataResetDetail => 'Стирает все задачи, заметки, записи и настройки';

  @override
  String get dataResetTitle => 'Удалить всё?';

  @override
  String get dataResetMessage =>
      'Все данные Vaelo будут навсегда удалены с этого устройства. Если они могут понадобиться, сначала создайте копию.';

  @override
  String get dataResetAgainTitle => 'Вы уверены?';

  @override
  String get dataResetAgainMessage => 'Это последний шаг. Его нельзя отменить.';

  @override
  String get dataResetConfirm => 'Удалить всё';

  @override
  String get dataErrorNotJson => 'Этот файл не является копией Vaelo.';

  @override
  String get dataErrorNewer =>
      'Эта копия из более новой версии Vaelo. Сначала обновите приложение.';

  @override
  String get dataErrorCorrupted => 'Эта копия повреждена. Ваши текущие данные не изменились.';

  @override
  String get dataErrorSave => 'Не удалось сохранить файл.';

  @override
  String get dataErrorRead => 'Не удалось прочитать файл.';

  @override
  String get dataErrorPassword => 'Этот пароль не открывает копию.';

  @override
  String get dataErrorTooLarge => 'Этот файл слишком большой для Vaelo.';

  @override
  String get passwordField => 'Пароль';

  @override
  String get passwordRepeat => 'Повторите пароль';

  @override
  String get passwordShow => 'Показать пароль';

  @override
  String get passwordHide => 'Скрыть пароль';

  @override
  String passwordShort(int count) {
    return 'Не менее $count символов';
  }

  @override
  String get passwordDiffers => 'Пароли не совпадают';

  @override
  String get dataBackupWithPassword => 'Сохранить с паролем';

  @override
  String get dataBackupWithout => 'Сохранить без пароля';

  @override
  String get dataBackupPasswordNote =>
      'Копия открывается только этим паролем. Никто не сможет его восстановить, поэтому храните его в надёжном месте.';

  @override
  String get dataBackupNone => 'Копий пока нет';

  @override
  String dataBackupLast(String date) {
    return 'Последняя копия: $date';
  }

  @override
  String get autoBackup => 'Автоматическая копия';

  @override
  String get autoBackupOff => 'Каждый день сохраняет копию в выбранной папке';

  @override
  String autoBackupOn(String folder) {
    return 'Каждый день в «$folder». Хранятся копии за последние дни, недели и месяцы.';
  }

  @override
  String get autoBackupFailed => 'Не удалось сохранить последнюю копию';

  @override
  String get autoBackupNow => 'Сохранить копию сейчас';

  @override
  String get autoBackupChange => 'Изменить папку или пароль';

  @override
  String get autoBackupStop => 'Отключить';

  @override
  String get autoBackupStarted => 'Автоматическая копия включена';

  @override
  String get autoBackupFolderError =>
      'Vaelo не может ничего сохранить в этой папке. Выберите другую.';

  @override
  String get autoBackupToast => 'Не удалось сохранить автоматическую копию. Проверьте папку.';

  @override
  String get autoBackupLost => 'Автоматическое копирование остановилось. Настройте его заново.';

  @override
  String get dataPasswordTitle => 'У этой копии есть пароль';

  @override
  String get dataPasswordOpen => 'Открыть';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Это можно отменить в течение $days дней.';
  }

  @override
  String get dataUndoRestore => 'Отменить последнее восстановление';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Восстановлено: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'То, что было в Vaelo до восстановления, вернётся и заменит то, что есть сейчас.';

  @override
  String get vaultAside => 'Данные, которые не открылись';

  @override
  String vaultAsideDetail(String day) {
    return 'Отложено: $day. Нажмите, чтобы попробовать снова.';
  }

  @override
  String get vaultAsideTitle => 'Вернуть эти данные?';

  @override
  String get vaultAsideMessage => 'Они заменят всё, что сейчас есть в Vaelo.';

  @override
  String get vaultAsideFailed => 'Эти данные всё ещё не открываются.';

  @override
  String get dataSamples => 'Удалить примеры';

  @override
  String get dataSamplesDetail => 'Добавленное или изменённое вами останется';

  @override
  String get dataSamplesTitle => 'Удалить примеры?';

  @override
  String get dataSamplesMessage =>
      'Все примеры, которые вы не меняли, будут удалены навсегда вместе с XP и значками за них. Всё ваше останется.';

  @override
  String get dataSamplesDone => 'Примеры удалены';

  @override
  String get searchHint => 'Искать везде';

  @override
  String get searchIdleTitle => 'Что вы ищете?';

  @override
  String get searchIdleMessage =>
      'Задачи, привычки, цели, заметки, события, деньги и дневник в одном месте.';

  @override
  String get searchNothingMessage => 'Попробуйте другое слово или короче.';

  @override
  String get searchRecent => 'Недавние запросы';

  @override
  String get searchForget => 'Очистить';

  @override
  String get widgetAllDone => 'На сегодня всё готово';

  @override
  String get widgetFree => 'Ничего не запланировано';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дела',
      many: '$count дел',
      few: '$count дела',
      one: '1 дело',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Откройте Vaelo, чтобы увидеть свой день';

  @override
  String get lockTitle => 'Vaelo заблокировано';

  @override
  String get lockOpen => 'Разблокировать';

  @override
  String get lockReason => 'Разблокировать Vaelo';

  @override
  String get lockGone =>
      'Блокировка приложения выключена, потому что на телефоне больше нет блокировки экрана.';

  @override
  String get trashToast => 'Удалено';

  @override
  String get trashRestored => 'Возвращено';

  @override
  String get trashTitle => 'Недавно удалённые';

  @override
  String trashNote(int days) {
    return 'Это можно вернуть в течение $days дней в разделе «Данные и копия».';
  }

  @override
  String get trashDayTaken => 'За этот день уже есть запись. Сначала удалите её.';

  @override
  String get trashEventGone =>
      'События, к которому относится эта дата, больше нет. Сначала восстановите его.';

  @override
  String get trashEmptyAction => 'Очистить';

  @override
  String get trashEmptyTitle => 'Здесь пусто';

  @override
  String trashEmptyMessage(int days) {
    return 'Удалённое хранится здесь $days дней, а потом исчезает навсегда.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Удалено: $day';
  }

  @override
  String get csvDate => 'Дата';

  @override
  String get csvTitle => 'Название';

  @override
  String get csvDone => 'Готово';

  @override
  String get csvDue => 'Срок';

  @override
  String get csvPriority => 'Приоритет';

  @override
  String get csvCategory => 'Категория';

  @override
  String get csvTags => 'Метки';

  @override
  String get csvHabit => 'Привычка';

  @override
  String get csvCount => 'Количество';

  @override
  String get csvTarget => 'Цель';

  @override
  String get csvProgress => 'Прогресс в процентах';

  @override
  String get csvRating => 'Оценка';

  @override
  String get csvText => 'Текст';

  @override
  String get csvType => 'Тип';

  @override
  String get csvAmount => 'Сумма';

  @override
  String get csvCurrency => 'Валюта';

  @override
  String get csvDescription => 'Описание';

  @override
  String get csvStart => 'Начало';

  @override
  String get csvEnd => 'Конец';

  @override
  String get csvMinutes => 'Минуты';

  @override
  String get csvTask => 'Задача';

  @override
  String get csvYes => 'да';

  @override
  String get csvNo => 'нет';

  @override
  String get aboutTitle => 'О приложении';

  @override
  String get aboutTagline => 'Ваш день в правильном свете.';

  @override
  String aboutVersion(String version, String build) {
    return 'Версия $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo собирает задачи, привычки, цели, заметки, деньги и фокус в одном спокойном месте. Работает без аккаунта и без интернета.';

  @override
  String get aboutPrivacy => 'Конфиденциальность';

  @override
  String get aboutLicenses => 'Лицензии открытого кода';

  @override
  String get errorsTitle => 'Список ошибок';

  @override
  String get errorsNote =>
      'Этот список остаётся в вашем телефоне. В нём указано только место в приложении, где что-то пошло не так, и нет ничего из того, что вы написали. Если вы сообщаете о проблеме, его можно сохранить и приложить.';

  @override
  String get errorsEmptyTitle => 'Ошибок нет';

  @override
  String get errorsEmptyMessage => 'Если что-то пойдёт не так, это будет записано здесь.';

  @override
  String get errorsClear => 'Очистить список';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лицензии',
      many: '$count лицензий',
      few: '$count лицензии',
      one: '$count лицензия',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Бесплатно и с открытым кодом по лицензии MIT';

  @override
  String get creditsTitle => 'Авторы';

  @override
  String get creditsRole => 'Разработка';

  @override
  String creditsText(String name) {
    return 'Дизайн и разработка Vaelo: $name.';
  }

  @override
  String get creditsOpen => 'Открыть профиль на GitHub';

  @override
  String get creditsFailed => 'Ни одно приложение не смогло открыть ссылку.';

  @override
  String get privacyTitle => 'Конфиденциальность';

  @override
  String get privacyIntro => 'Vaelo создан так, чтобы ваша жизнь оставалась вашей.';

  @override
  String get privacyLocalTitle => 'Всё остаётся здесь';

  @override
  String get privacyLocal =>
      'Ваши данные хранятся только на этом устройстве. Нет ни аккаунта, ни сервера, ни облака.';

  @override
  String get privacyEncryptedTitle => 'Хранится в зашифрованном виде';

  @override
  String get privacyEncrypted =>
      'База данных зашифрована случайным ключом, который защищает Android Keystore.';

  @override
  String get privacyOfflineTitle => 'Без доступа в интернет';

  @override
  String get privacyOffline =>
      'Vaelo не может выйти в сеть. Никакой аналитики, рекламы и слежки.';

  @override
  String get privacyRemindersTitle => 'Локальные напоминания';

  @override
  String get privacyReminders =>
      'Уведомления создаются на вашем устройстве и скрывают содержимое на экране блокировки, если так настроен Android. Для напоминаний и виджета нужные заголовки хранятся также вне зашифрованной базы, в папке, которую другие приложения не могут прочитать.';

  @override
  String get privacyBackupTitle => 'Копиями распоряжаетесь вы';

  @override
  String get privacyBackup =>
      'Данные покидают Vaelo, только когда вы создаёте копию, выбираете папку для автоматических копий или сохраняете что-то как файл. Автоматическое облачное копирование Android для этого приложения отключено.';

  @override
  String get welcomeTitle => 'Добро пожаловать в Vaelo';

  @override
  String get welcomeMessage =>
      'Задачи, привычки, цели, заметки, деньги и фокус. Одно спокойное место, целиком в вашем телефоне.';

  @override
  String get welcomeStart => 'Начать';

  @override
  String get welcomePointOffline => 'Работает без интернета и аккаунта';

  @override
  String get welcomePointPrivate => 'Зашифровано и только на этом устройстве';

  @override
  String get welcomePointTogether => 'Всё связано в одном представлении';

  @override
  String get setupTitle => 'Настройте под себя';

  @override
  String get setupName => 'Как Vaelo к вам обращаться?';

  @override
  String get setupNameHint => 'Ваше имя (необязательно)';

  @override
  String get setupTheme => 'Какой свет вам ближе?';

  @override
  String get setupCurrency => 'Ваша валюта';

  @override
  String get setupContinue => 'Дальше';

  @override
  String get readyTitle => 'Начните, когда будете готовы';

  @override
  String get readyMessage => 'Начните с чистой страницы или сначала осмотритесь с примерами.';

  @override
  String get readyFresh => 'Начать с нуля';

  @override
  String get readySample => 'Посмотреть с примерами';

  @override
  String get readySampleNote =>
      'Примеры можно удалить в любой момент: Настройки, Данные и копия.';

  @override
  String get readyRestore => 'У меня есть копия';

  @override
  String get readyLoading => 'Готовим ваш день…';

  @override
  String get sampleHabitWalk => 'Утренняя прогулка';

  @override
  String get sampleHabitRead => 'Прочитать 20 страниц';

  @override
  String get sampleHabitWater => 'Пить воду';

  @override
  String get sampleHabitStrength => 'Силовая тренировка';

  @override
  String get sampleHabitMeditate => 'Медитация';

  @override
  String get sampleHabitPlan => 'Спланировать завтра';

  @override
  String get sampleGoalRun => 'Пробежать 10 километров';

  @override
  String get sampleGoalRunInfo =>
      'Наращивать постепенно: две лёгкие пробежки и одна длинная в неделю.';

  @override
  String get sampleGoalRunUnit => 'км';

  @override
  String get sampleGoalPortfolio => 'Запустить своё портфолио';

  @override
  String get sampleGoalPortfolioInfo => 'Небольшой сайт с пятью проектами, которые мне дороги.';

  @override
  String get sampleGoalPortfolioStep1 => 'Выбрать пять проектов';

  @override
  String get sampleGoalPortfolioStep2 => 'Описать проекты';

  @override
  String get sampleGoalPortfolioStep3 => 'Нарисовать главную страницу';

  @override
  String get sampleGoalPortfolioStep4 => 'Собрать и проверить на телефоне';

  @override
  String get sampleGoalPortfolioStep5 => 'Опубликовать и поделиться';

  @override
  String get sampleGoalTrip => 'Накопить на Японию';

  @override
  String get sampleGoalTripInfo => 'Две недели весной: Токио, Киото и побережье.';

  @override
  String get sampleGoalPhoto => 'Закончить курс фотографии';

  @override
  String get sampleGoalPhotoStep1 => 'Свет и композиция';

  @override
  String get sampleGoalPhotoStep2 => 'Уличная фотография';

  @override
  String get sampleGoalPhotoStep3 => 'Итоговый проект';

  @override
  String get sampleTaskSlides => 'Закончить квартальную презентацию';

  @override
  String get sampleTaskSlidesInfo => 'Не больше десяти слайдов. Начать с истории клиента.';

  @override
  String get sampleTaskSlidesStep1 => 'Обновить цифры';

  @override
  String get sampleTaskSlidesStep2 => 'Упростить графики';

  @override
  String get sampleTaskSlidesStep3 => 'Один раз отрепетировать вслух';

  @override
  String get sampleTaskInbox => 'Ответить на три важных письма';

  @override
  String get sampleTaskStandup => 'Короткая встреча команды';

  @override
  String get sampleTaskCase => 'Написать второе описание проекта';

  @override
  String get sampleTaskGroceries => 'Купить продукты на неделю';

  @override
  String get sampleTaskPlants => 'Полить цветы';

  @override
  String get sampleTaskCall => 'Позвонить бабушке';

  @override
  String get sampleTaskDentist => 'Записать машину на техосмотр';

  @override
  String get sampleTaskBill => 'Отправить счёт';

  @override
  String get sampleTaskHero => 'Набросать главную страницу портфолио';

  @override
  String get sampleTaskShoes => 'Купить новые беговые кроссовки';

  @override
  String get sampleTaskHotel => 'Сравнить отели в Киото';

  @override
  String get sampleTaskReport => 'Просмотреть отчёт команды';

  @override
  String get sampleTaskPassport => 'Обновить загранпаспорт';

  @override
  String get samplePast1 => 'Подготовить повестку встречи';

  @override
  String get samplePast2 => 'Навести порядок на рабочем столе';

  @override
  String get samplePast3 => 'Оплатить счёт за электричество';

  @override
  String get samplePast4 => 'Набросать план статьи';

  @override
  String get samplePast5 => 'Починить лампу на кухне';

  @override
  String get samplePast6 => 'Сделать копию фотографий';

  @override
  String get samplePast7 => 'Отправить отзыв дизайнерам';

  @override
  String get samplePast8 => 'Забрать посылку';

  @override
  String get samplePast9 => 'Спланировать поездку на выходные';

  @override
  String get samplePast10 => 'Обновить график проекта';

  @override
  String get samplePast11 => 'Убрать рабочее место';

  @override
  String get samplePast12 => 'Выучить десять новых слов';

  @override
  String get samplePast13 => 'Приготовить обед на завтра';

  @override
  String get samplePast14 => 'Написать описание выпуска';

  @override
  String get samplePast15 => 'Вернуть книги в библиотеку';

  @override
  String get samplePast16 => 'Растяжка десять минут';

  @override
  String get sampleTagDeep => 'глубокая работа';

  @override
  String get sampleTagQuick => 'быстро';

  @override
  String get sampleTagTravel => 'поездки';

  @override
  String get sampleTagKitchen => 'кухня';

  @override
  String get sampleNoteKyotoTitle => 'Киото за четыре дня';

  @override
  String get sampleNoteKyoto =>
      'Начинать рано\n• Фусими Инари до восьми\n• Чай в Удзи на второй день\n• Оставить один вечер без планов\nСамое лучшее — тихие улицы за храмами.';

  @override
  String get sampleNoteIdeasTitle => 'Идеи для портфолио';

  @override
  String get sampleNoteIdeas =>
      'Показать путь, а не только результат.\nОдна страница на проект, одно предложение о том, почему это было важно.';

  @override
  String get sampleNoteMarketTitle => 'Рынок на выходных';

  @override
  String get sampleNoteMarket1 => 'Помидоры';

  @override
  String get sampleNoteMarket2 => 'Свежий базилик';

  @override
  String get sampleNoteMarket3 => 'Хлеб на закваске';

  @override
  String get sampleNoteMarket4 => 'Оливки';

  @override
  String get sampleNotePastaTitle => 'Лимонная паста';

  @override
  String get sampleNotePasta =>
      'Сначала цедра, в конце сок. Оставить чашку воды от пасты и довести всё на сковороде.';

  @override
  String get sampleNoteBooksTitle => 'Что почитать';

  @override
  String get sampleNoteBooks1 => 'Роман у моря';

  @override
  String get sampleNoteBooks2 => 'Что-нибудь об архитектуре';

  @override
  String get sampleNoteBooks3 => 'Эссе для поезда';

  @override
  String get sampleNoteMeetingTitle => 'Командная встреча';

  @override
  String get sampleNoteMeeting =>
      'Решения\n• Сначала выпустить новое приветствие\n• До конца месяца проверить на пяти людях';

  @override
  String get sampleNoteQuoteTitle => 'Стоит запомнить';

  @override
  String get sampleNoteQuote => 'Ясность приходит от дела, а не от мыслей о деле.';

  @override
  String get sampleMoneySalary => 'Зарплата';

  @override
  String get sampleMoneyFreelance => 'Дизайн логотипа';

  @override
  String get sampleMoneyRent => 'Аренда';

  @override
  String get sampleMoneyMarket => 'Фермерский рынок';

  @override
  String get sampleMoneySupermarket => 'Супермаркет';

  @override
  String get sampleMoneyTrain => 'Билет на поезд';

  @override
  String get sampleMoneyFuel => 'Топливо';

  @override
  String get sampleMoneyCoffee => 'Кофе с другом';

  @override
  String get sampleMoneyDinner => 'Ужин в ресторане';

  @override
  String get sampleMoneyLunch => 'Обед за углом';

  @override
  String get sampleMoneyCinema => 'Кино';

  @override
  String get sampleMoneyBooks => 'Книжный магазин';

  @override
  String get sampleMoneyPharmacy => 'Аптека';

  @override
  String get sampleMoneyShoes => 'Зимняя куртка';

  @override
  String get sampleSubMusic => 'Музыкальный сервис';

  @override
  String get sampleSubCloud => 'Облачное хранилище';

  @override
  String get sampleSubGym => 'Скалодром';

  @override
  String get sampleSubMagazine => 'Журнал о дизайне';

  @override
  String get sampleAccountBank => 'Расчётный счёт';

  @override
  String get sampleAccountCash => 'Наличные';

  @override
  String get sampleAccountSavings => 'Сбережения';

  @override
  String get sampleEventDinner => 'Ужин с Майей';

  @override
  String get sampleEventDinnerPlace => 'Маленький сад';

  @override
  String get sampleEventWorkshop => 'Командная встреча';

  @override
  String get sampleEventWorkshopPlace => 'Комната 4';

  @override
  String get sampleEventDentist => 'Стоматолог';

  @override
  String get sampleEventTrip => 'Выходные в горах';

  @override
  String get sampleEventConcert => 'Концерт под открытым небом';

  @override
  String get sampleDay1 => 'Кофе на солнце, пока все ещё спят.';

  @override
  String get sampleDay2 => 'Презентация прошла лучше, чем ожидалось.';

  @override
  String get sampleDay3 => 'Долгий разговор со старым другом.';

  @override
  String get sampleDay4 => 'Нашлась ошибка, которая мучила нас целую неделю.';

  @override
  String get sampleDay5 => 'Новое блюдо, и оно удалось.';

  @override
  String get sampleDay6 => 'Самая длинная пробежка в жизни.';

  @override
  String get sampleDay7 => 'Вечер совсем без экранов.';

  @override
  String get sampleDay8 => 'Меня поблагодарили за мелочь, о которой уже и не вспомнить.';

  @override
  String get sampleDay9 => 'Первая страница очень хорошей книги.';

  @override
  String get sampleDay10 => 'Дождь за окном, и никуда не нужно идти.';

  @override
  String get sampleReflection1 =>
      'Спокойный день. Заметно, что работается лучше, когда телефон в другой комнате.';

  @override
  String get sampleReflection2 =>
      'Слишком много встреч, но дорога домой пешком всё расставила по местам.';

  @override
  String get sampleReflection3 =>
      'Хочу, чтобы утро было неспешным. Оно решает, каким будет остальное.';

  @override
  String get sampleAnswer1 => 'За то, что сегодня хватило времени.';

  @override
  String get sampleAnswer2 => 'Начать — это главная часть работы.';

  @override
  String get sampleWin1 => 'Серия прогулок сохранена, презентация закончена.';

  @override
  String get sampleWin2 => 'Три вечера настоящего фокуса на портфолио.';

  @override
  String get sampleLesson1 => 'Меньше планировать на понедельник.';

  @override
  String get sampleLesson2 => 'Утром фокус, днём встречи.';

  @override
  String get sampleIntention1 => 'Закончить второе описание проекта';

  @override
  String get sampleIntention2 => 'Две пробежки и одна долгая прогулка';

  @override
  String get sampleIntention3 => 'Один вечер без интернета';
}

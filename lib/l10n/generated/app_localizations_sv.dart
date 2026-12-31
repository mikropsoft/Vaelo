// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Stäng';

  @override
  String get commonBack => 'Tillbaka';

  @override
  String get commonCancel => 'Avbryt';

  @override
  String get commonSave => 'Spara';

  @override
  String get commonDone => 'Klar';

  @override
  String get commonDelete => 'Radera';

  @override
  String get commonEdit => 'Redigera';

  @override
  String get commonClear => 'Rensa';

  @override
  String get commonUndo => 'Ångra';

  @override
  String get commonRedo => 'Gör om';

  @override
  String get commonAdd => 'Lägg till';

  @override
  String get tasksDuplicate => 'Duplicera';

  @override
  String get commonNone => 'Ingen';

  @override
  String get commonAll => 'Alla';

  @override
  String get commonMore => 'Fler alternativ';

  @override
  String get commonSearch => 'Sök';

  @override
  String get commonFilter => 'Filtrera';

  @override
  String get commonLoading => 'Laddar';

  @override
  String get commonSeeAll => 'Visa alla';

  @override
  String get commonOff => 'Av';

  @override
  String get commonOn => 'På';

  @override
  String get commonDecrease => 'Minska';

  @override
  String get commonIncrease => 'Öka';

  @override
  String get commonRequired => 'Fältet är obligatoriskt';

  @override
  String get commonDiscardTitle => 'Kasta ändringarna?';

  @override
  String get commonDiscardMessage => 'Det du har ändrat här sparas inte.';

  @override
  String get commonDiscard => 'Kasta';

  @override
  String get commonNoResults => 'Inget hittades';

  @override
  String get commonNoResultsMessage => 'Prova ett annat ord eller färre filter.';

  @override
  String get errorTitle => 'Det gick inte';

  @override
  String get errorMessage => 'Dina data är trygga på den här enheten. Försök igen.';

  @override
  String get errorRetry => 'Försök igen';

  @override
  String get vaultTitle => 'Vaelo kan inte öppna dina data';

  @override
  String get vaultMessage =>
      'Nyckeln som skyddar dina data kunde inte läsas. Inget har raderats. Det hjälper ofta att starta om telefonen.';

  @override
  String get vaultMessageKeyGone =>
      'Nyckeln som skyddar dina data finns inte längre, så ingen kan öppna dem. Bara en säkerhetskopia kan få tillbaka dem.';

  @override
  String get vaultMessageFull =>
      'Det finns inget utrymme kvar på telefonen. Inget har raderats. Frigör lite utrymme och försök igen.';

  @override
  String get vaultMessageUpgrade =>
      'Dina data kunde inte förberedas för den här versionen av Vaelo. De finns kvar, precis som de var. Starta om telefonen och försök igen.';

  @override
  String get vaultMessageOther =>
      'Något gick fel när dina data skulle öppnas. Inget har raderats. Det hjälper ofta att starta om telefonen.';

  @override
  String get vaultRetry => 'Försök igen';

  @override
  String get saveFailed => 'Det gick inte att spara. Försök igen.';

  @override
  String get saveRetrying => 'Inte sparat än. Vaelo fortsätter att försöka.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count texter som inte hade sparats är nu anteckningar.',
      one: 'En text som inte hade sparats är nu en anteckning.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'De data som inte går att öppna raderas och ersätts av kopian från $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'De data som inte går att öppna läggs undan i $days dagar och ersätts av kopian från $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'De data som inte går att öppna raderas för gott och Vaelo börjar tomt.';

  @override
  String vaultResetAside(int days) {
    return 'De data som inte går att öppna läggs undan i $days dagar och Vaelo börjar tomt. Under Inställningar → Data och säkerhetskopia kan du försöka öppna dem igen.';
  }

  @override
  String get dayToday => 'I dag';

  @override
  String get dayTomorrow => 'I morgon';

  @override
  String get dayYesterday => 'I går';

  @override
  String get dayNextWeek => 'Nästa vecka';

  @override
  String get timeAllDay => 'Hela dagen';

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
  String get pickerDate => 'Välj ett datum';

  @override
  String get pickerTime => 'Välj en tid';

  @override
  String get pickerHour => 'Timme';

  @override
  String get pickerMinute => 'Minut';

  @override
  String pickerUseTime(String time) {
    return 'Använd $time';
  }

  @override
  String get pickerPreviousMonth => 'Föregående månad';

  @override
  String get pickerNextMonth => 'Nästa månad';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Ikon $_temp0';
  }

  @override
  String get hueDawn => 'Gryningsorange';

  @override
  String get hueTide => 'Havsgrön';

  @override
  String get hueGold => 'Guld';

  @override
  String get hueSky => 'Himmelsblå';

  @override
  String get hueLeaf => 'Lövgrön';

  @override
  String get hueRose => 'Rosa';

  @override
  String get hueIris => 'Irisviolett';

  @override
  String get hueClay => 'Lera';

  @override
  String get navToday => 'I dag';

  @override
  String get navTasks => 'Uppgifter';

  @override
  String get navHabits => 'Vanor';

  @override
  String get navSpaces => 'Platser';

  @override
  String get navCreate => 'Skapa något nytt';

  @override
  String get moduleCalendar => 'Kalender';

  @override
  String get moduleGoals => 'Mål';

  @override
  String get moduleNotes => 'Anteckningar';

  @override
  String get moduleFinance => 'Pengar';

  @override
  String get moduleFocus => 'Fokus';

  @override
  String get moduleJournal => 'Dagbok';

  @override
  String get moduleReview => 'Veckans tillbakablick';

  @override
  String get moduleAchievements => 'Prestationer';

  @override
  String get moduleTimeline => 'Livslinje';

  @override
  String get moduleStatistics => 'Statistik';

  @override
  String get moduleSettings => 'Inställningar';

  @override
  String get categoryPersonal => 'Privat';

  @override
  String get categoryWork => 'Arbete';

  @override
  String get categoryHome => 'Hem';

  @override
  String get categoryErrands => 'Ärenden';

  @override
  String get categoryStudy => 'Studier';

  @override
  String get categoryHealth => 'Hälsa';

  @override
  String get categoryMind => 'Sinne';

  @override
  String get categoryMovement => 'Rörelse';

  @override
  String get categoryGrowth => 'Utveckling';

  @override
  String get categoryCareer => 'Karriär';

  @override
  String get categoryWellbeing => 'Välmående';

  @override
  String get categoryLearning => 'Lärande';

  @override
  String get categoryFinances => 'Ekonomi';

  @override
  String get categoryRelationships => 'Relationer';

  @override
  String get categoryIdeas => 'Idéer';

  @override
  String get categoryReference => 'Referens';

  @override
  String get categoryGroceries => 'Matvaror';

  @override
  String get categoryHousing => 'Boende';

  @override
  String get categoryTransport => 'Transport';

  @override
  String get categoryDining => 'Äta ute';

  @override
  String get categoryLeisure => 'Fritid';

  @override
  String get categoryShopping => 'Shopping';

  @override
  String get categorySubscriptions => 'Abonnemang';

  @override
  String get categorySalary => 'Lön';

  @override
  String get categoryFreelance => 'Frilans';

  @override
  String get categoryGifts => 'Presenter';

  @override
  String get categoryOtherIncome => 'Övriga inkomster';

  @override
  String get categoryNone => 'Ingen kategori';

  @override
  String get categoryField => 'Kategori';

  @override
  String get categoryNew => 'Ny kategori';

  @override
  String get categoryEdit => 'Redigera kategori';

  @override
  String get categoryName => 'Namn';

  @override
  String get categoryNameHint => 'Till exempel Trädgård';

  @override
  String get categoryColor => 'Färg';

  @override
  String get categoryIcon => 'Ikon';

  @override
  String get categoryDeleteTitle => 'Radera den här kategorin?';

  @override
  String get categoryDeleteMessage =>
      'Det som finns i den blir kvar och förlorar bara sin kategori. En budget för den tas bort.';

  @override
  String get categoriesTitle => 'Kategorier';

  @override
  String get categoriesTasks => 'Uppgifter';

  @override
  String get categoriesHabits => 'Vanor';

  @override
  String get categoriesGoals => 'Mål';

  @override
  String get categoriesNotes => 'Anteckningar';

  @override
  String get reminderField => 'Påminnelse';

  @override
  String get reminderAdd => 'Lägg till en tid';

  @override
  String get reminderNone => 'Ingen påminnelse';

  @override
  String get reminderAtTime => 'Vid tiden';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuter före',
      one: '$minutes minut före',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours timmar före',
      one: '$hours timme före',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagar före',
      one: '$days dag före',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Tillåta aviseringar?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo behöver din tillåtelse för att påminna dig. Påminnelser skapas bara på den här enheten.';

  @override
  String get reminderPermissionAllow => 'Tillåt';

  @override
  String get reminderBlocked =>
      'Aviseringar från Vaelo är blockerade i Androids inställningar.';

  @override
  String get reminderOpenSettings => 'Öppna inställningar';

  @override
  String get tagsField => 'Taggar';

  @override
  String get tagsHint => 'Lägg till en tagg';

  @override
  String tagsRemove(String name) {
    return 'Ta bort taggen $name';
  }

  @override
  String get tagsEmptyTitle => 'Inga taggar än';

  @override
  String get tagsEmptyMessage => 'Taggar du ger uppgifter och anteckningar samlas här.';

  @override
  String get tagsPageDetail => 'Byt namn, slå ihop eller ta bort dem';

  @override
  String get tagsEdit => 'Redigera tagg';

  @override
  String tagsMerge(String name) {
    return 'Slå ihop med #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Allt med #$tag får #$name i stället.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Ta bort #$name överallt?';
  }

  @override
  String get tagsRemoveMessage => 'Själva uppgifterna och anteckningarna blir kvar.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uppgifter',
      one: '$count uppgift',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Det här finns inte längre';

  @override
  String get commonMissingMessage => 'Det kan ha raderats. Gå tillbaka för att se allt annat.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Ska vara klar: $when';
  }

  @override
  String get notifyHabitBody => 'Ett litet steg räknas också. Börja när du vill.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Din svit på $days dagar väntar på i dag.',
      one: 'Din svit på $days dag väntar på i dag.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name förnyas snart';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Budgeten är nådd';

  @override
  String get notifyBudgetCloseTitle => 'Budgeten är nästan slut';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: $spent av $budget använt den här månaden.';
  }

  @override
  String get notifyFocusDoneTitle => 'Fokuspasset är klart';

  @override
  String get notifyFocusDoneBody => 'Bra jobbat. Dags för en paus.';

  @override
  String get notifyBreakDoneTitle => 'Pausen är slut';

  @override
  String get notifyBreakDoneBody => 'Redo för nästa omgång?';

  @override
  String get notifyFocusRunning => 'Fokuserar';

  @override
  String get notifyBreakRunning => 'På paus';

  @override
  String get notifyFocusLiveBody => 'Tryck för att gå tillbaka till Vaelo.';

  @override
  String get channelTasks => 'Påminnelser om uppgifter';

  @override
  String get channelHabits => 'Påminnelser om vanor';

  @override
  String get channelEvents => 'Påminnelser om händelser';

  @override
  String get channelSubscriptions => 'Förnyelser av abonnemang';

  @override
  String get channelFocus => 'Fokus och pauser';

  @override
  String get channelFocusLive => 'Pågående timer';

  @override
  String get channelBudgets => 'Budgetvarningar';

  @override
  String get channelJournal => 'Påminnelse om dagboken';

  @override
  String get channelReview => 'Påminnelse om veckans tillbakablick';

  @override
  String get channelBackup => 'Påminnelse om säkerhetskopia';

  @override
  String get channelGoals => 'Påminnelser om mål';

  @override
  String get channelSummary => 'Dagens översikt';

  @override
  String get notifyActionDone => 'Klar';

  @override
  String notifyActionSnooze(String time) {
    return 'Om $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name kommer snart';
  }

  @override
  String get notifyJournalTitle => 'Hur var din dag?';

  @override
  String get notifyJournalBody => 'Några få ord i dagboken räcker.';

  @override
  String get notifyReviewTitle => 'Dags att blicka tillbaka';

  @override
  String get notifyReviewBody => 'Din vecka är redo för sin tillbakablick.';

  @override
  String get notifyBackupTitle => 'Dags för en säkerhetskopia';

  @override
  String get notifyBackupNever => 'Du har ingen säkerhetskopia än.';

  @override
  String notifyBackupLast(String date) {
    return 'Din senaste säkerhetskopia är från $date.';
  }

  @override
  String get notifySummaryTitle => 'Din dag';

  @override
  String get notifyHidden => 'Öppna Vaelo för att se det.';

  @override
  String get tasksTitle => 'Uppgifter';

  @override
  String get tasksViewToday => 'I dag';

  @override
  String get tasksViewUpcoming => 'Kommande';

  @override
  String get tasksViewOverdue => 'Försenade';

  @override
  String get tasksViewAll => 'Öppna';

  @override
  String get tasksViewDone => 'Klara';

  @override
  String get tasksSearchHint => 'Sök uppgifter, taggar och steg';

  @override
  String get tasksQuickAdd => 'Lägg till en uppgift för i dag';

  @override
  String get tasksQuickAddAny => 'Lägg till en uppgift';

  @override
  String tasksQuickHelp(String time) {
    return 'Skriv en dag som ”imorgon”, en rytm som ”varje måndag”, en tid som $time, #ord för en tagg eller !, !! och !!! för prioriteten';
  }

  @override
  String get tasksQuickDays =>
      'varje, förra, nästa, god |  | idag, i dag | imorgon, i morgon | i övermorgon, övermorgon | måndag, på måndag | tisdag, på tisdag | onsdag, på onsdag | torsdag, på torsdag | fredag, på fredag | lördag, på lördag | söndag, på söndag';

  @override
  String get tasksQuickRepeats =>
      'varje dag, dagligen | varje vecka, veckovis | varje månad, månadsvis | varje år, årligen | varje vardag, alla vardagar | varje måndag | varje tisdag | varje onsdag | varje torsdag | varje fredag | varje lördag | varje söndag | var # dag, var # dagar | var # vecka, var # veckor | var # månad, var # månader';

  @override
  String tasksQuickAdded(String day) {
    return 'Uppgift tillagd: $day';
  }

  @override
  String get tasksNew => 'Ny uppgift';

  @override
  String get tasksEdit => 'Redigera uppgift';

  @override
  String get tasksFieldTitle => 'Titel';

  @override
  String get tasksFieldTitleHint => 'Vad behöver göras?';

  @override
  String get tasksFieldDescription => 'Beskrivning';

  @override
  String get tasksFieldDescriptionHint => 'Detaljer, länkar, sammanhang';

  @override
  String get tasksFieldPriority => 'Prioritet';

  @override
  String get tasksFieldDue => 'Slutdatum';

  @override
  String get tasksFieldTime => 'Tid';

  @override
  String get tasksFieldRepeat => 'Upprepa';

  @override
  String get tasksFieldGoal => 'Mål';

  @override
  String get tasksFieldSteps => 'Steg';

  @override
  String get tasksNoGoal => 'Inte kopplad till något mål';

  @override
  String get tasksNoDate => 'Inget datum';

  @override
  String get tasksNoTime => 'När som helst';

  @override
  String get tasksStepHint => 'Lägg till ett steg';

  @override
  String get tasksStepRemove => 'Ta bort steg';

  @override
  String get tasksPriorityNone => 'Ingen';

  @override
  String get tasksPriorityLow => 'Låg';

  @override
  String get tasksPriorityMedium => 'Medel';

  @override
  String get tasksPriorityHigh => 'Hög';

  @override
  String tasksPriorityLabel(String level) {
    return 'Prioritet: $level';
  }

  @override
  String get tasksRepeatNever => 'Upprepas inte';

  @override
  String get tasksRepeatDaily => 'Varje dag';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Var $count:e dag');
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Varje vecka';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Var $count:e vecka',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Varje månad';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Var $count:e månad',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Varje år';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Vart $count:e år');
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule: $days';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(nth, {
      'first': 'första ${name}en',
      'second': 'andra ${name}en',
      'third': 'tredje ${name}en',
      'fourth': 'fjärde ${name}en',
      'other': 'sista ${name}en',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return 'Dag $day';
  }

  @override
  String get tasksRepeatFromDone => 'efter att den är klar';

  @override
  String get tasksRepeatUnitDay => 'Dag';

  @override
  String get tasksRepeatUnitWeek => 'Vecka';

  @override
  String get tasksRepeatUnitMonth => 'Månad';

  @override
  String get tasksRepeatUnitYear => 'År';

  @override
  String get tasksRepeatEvery => 'Intervall';

  @override
  String get tasksRepeatWeekdays => 'På de här dagarna';

  @override
  String get tasksRepeatWhichDay => 'Vilken dag';

  @override
  String get tasksRepeatAfterDone => 'Räkna från när den är klar';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'Nästa datum följer dagen du blir klar, inte den planerade.';

  @override
  String get tasksRepeatEndDate => 'Till ett datum';

  @override
  String get tasksRepeatEndTimes => 'Ett antal gånger';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gånger',
      one: 'En gång',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Upprepa inte';

  @override
  String get tasksComplete => 'Markera som klar';

  @override
  String get tasksReopen => 'Öppna igen';

  @override
  String get tasksCompletedToast => 'Klart. Bra jobbat.';

  @override
  String tasksCompletedNext(String day) {
    return 'Klart. Nästa gång: $day';
  }

  @override
  String get tasksPostponedToast => 'Flyttad till i morgon';

  @override
  String get tasksDeleteTitle => 'Radera den här uppgiften?';

  @override
  String tasksSkippedToast(String day) {
    return 'Hoppades över. Nästa gång: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Inget kvar för i dag';

  @override
  String get tasksEmptyTodayMessage => 'Njut av utrymmet, eller planera något litet.';

  @override
  String get tasksEmptyUpcomingTitle => 'Vägen ligger öppen';

  @override
  String get tasksEmptyUpcomingMessage => 'Uppgifter med senare datum väntar här.';

  @override
  String get tasksEmptyOverdueTitle => 'Allt är i fas';

  @override
  String get tasksEmptyOverdueMessage => 'Ingen uppgift har passerat sitt datum.';

  @override
  String get tasksEmptyUndatedTitle => 'Alla uppgifter har ett datum';

  @override
  String get tasksEmptyUndatedMessage =>
      'Idéer och uppgifter för någon gång väntar här, utan datum.';

  @override
  String get tasksEmptyAllTitle => 'Börja med en enda uppgift';

  @override
  String get tasksEmptyAllMessage => 'Skriv ner det du tänker på. Detaljerna kan komma senare.';

  @override
  String get tasksEmptyDoneTitle => 'Inget avslutat ännu';

  @override
  String get tasksEmptyDoneMessage => 'Klara uppgifter samlas här.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done av $total steg';
  }

  @override
  String get tasksDetail => 'Uppgift';

  @override
  String tasksCompletedOn(String day) {
    return 'Klar: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Skapad: $day';
  }

  @override
  String get tasksStartFocus => 'Fokusera på det här';

  @override
  String get tasksFilterTitle => 'Sortera och filtrera';

  @override
  String get tasksFilterReset => 'Återställ filter';

  @override
  String filterRemove(String name) {
    return 'Ta bort filter: $name';
  }

  @override
  String get tasksSavedFilters => 'Sparade filter';

  @override
  String get tasksFilterName => 'Spara filtret som…';

  @override
  String get tasksChange => 'Ändra';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uppgifter ändrade',
      one: '$count uppgift ändrad',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Beräknad tid';

  @override
  String get tasksNoPlanned => 'Ingen uppskattning';

  @override
  String get tasksSwipePostpone => 'Skjut upp';

  @override
  String get tasksSwipeMove => 'Välj en annan dag';

  @override
  String get tasksSort => 'Sortera efter';

  @override
  String get tasksSortOwn => 'Min egen ordning';

  @override
  String get tasksSortDue => 'Slutdatum';

  @override
  String get tasksSortPriority => 'Prioritet';

  @override
  String get tasksSortTitle => 'Titel';

  @override
  String get tasksSortNewest => 'Nyaste först';

  @override
  String get tasksSelect => 'Välj uppgifter';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count valda',
      one: '$count vald',
    );
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Välj alla';

  @override
  String get tasksMove => 'Flytta';

  @override
  String tasksMovedTo(String day) {
    return 'Nytt datum: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uppgifter klara',
      one: '$count uppgift klar',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Radera $count uppgifter?',
      one: 'Radera $count uppgift?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Försenad';

  @override
  String get habitsTitle => 'Vanor';

  @override
  String get habitsNew => 'Ny vana';

  @override
  String get habitsEdit => 'Redigera vana';

  @override
  String get habitsDetail => 'Vana';

  @override
  String habitsProgressToday(String done, String total) {
    return '$done av $total klara';
  }

  @override
  String get habitsAllDone => 'Alla vanor klara. Vackert.';

  @override
  String get habitsKeepGoing => 'Ett litet steg i taget.';

  @override
  String get habitsNoneDue => 'Inget planerat för den här dagen.';

  @override
  String get habitsEmptyTitle => 'Låt din första vana växa';

  @override
  String get habitsEmptyMessage =>
      'Välj något så litet att du klarar det även på din sämsta dag.';

  @override
  String get habitsFieldName => 'Namn';

  @override
  String get habitsFieldNameHint => 'Till exempel Läs 10 sidor';

  @override
  String get habitsFieldDescription => 'Varför det är viktigt';

  @override
  String get habitsFieldDescriptionHint => 'Ett skäl att komma tillbaka till';

  @override
  String get habitsFieldSchedule => 'Hur ofta';

  @override
  String get habitsFieldTarget => 'Gånger per dag';

  @override
  String get habitsFieldUnit => 'Enhet';

  @override
  String get habitsFieldUnitHint => 'glas, minuter, sidor …';

  @override
  String get habitsReachTarget => 'Fyll på till målet';

  @override
  String get habitsFocusMinutes => 'Fokus räknas i minuter';

  @override
  String get habitsFocusMinutesDetail =>
      'Ett fokuspass räknas med sina minuter. Annars räknas det en gång.';

  @override
  String get habitsFieldStart => 'Startdatum';

  @override
  String get habitsFieldReminder => 'Daglig påminnelse';

  @override
  String get habitsFieldColor => 'Färg';

  @override
  String get habitsFieldIcon => 'Ikon';

  @override
  String get habitsScheduleDaily => 'Dagligen';

  @override
  String get habitsScheduleWeekdays => 'Dagar';

  @override
  String get habitsSchedulePerWeek => 'Per vecka';

  @override
  String get habitsScheduleInterval => 'Eget';

  @override
  String get habitsScheduleTimesPerWeek => 'Gånger per vecka';

  @override
  String get habitsScheduleEveryDays => 'Dagar emellan';

  @override
  String get habitsLabelDaily => 'Varje dag';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gånger i veckan',
      one: 'En gång i veckan',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Var $count:e dag');
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'Helger';

  @override
  String get habitsLabelWorkdays => 'Vardagar';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagar',
      one: '$count dag',
      zero: 'Ingen svit ännu',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veckor',
      one: '$count vecka',
      zero: 'Ingen svit ännu',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Nuvarande svit';

  @override
  String get habitsStatBest => 'Bästa svit';

  @override
  String get habitsStatMonth => 'Senaste 30 dagarna';

  @override
  String get habitsStatWeek => 'Den här veckan';

  @override
  String get habitsStatTotal => 'Totalt';

  @override
  String get habitsHistoryHint => 'Tryck på en tidigare dag för att ändra den.';

  @override
  String get habitsWeeklyChart => 'Resultat per vecka';

  @override
  String get habitsWeeklyChartLabel => 'Andel klarade för var och en av de senaste veckorna';

  @override
  String habitsMark(String name) {
    return 'Markera $name som klar';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: $done av $total i dag. Lägg till en';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: $done av $total i dag. Ändra antalet';
  }

  @override
  String habitsUnmark(String name) {
    return 'Rensa $name för den här dagen';
  }

  @override
  String get habitsArchive => 'Arkivera';

  @override
  String get habitsRestore => 'Återställ';

  @override
  String get habitsArchived => 'Arkiverade vanor';

  @override
  String get habitsArchivedToast => 'Vanan arkiverad';

  @override
  String get habitsRestoredToast => 'Vanan återställd';

  @override
  String get habitsArchivedEmpty => 'Inga arkiverade vanor';

  @override
  String get habitsArchivedEmptyMessage => 'Vanor du arkiverar vilar här med sin historik.';

  @override
  String get habitsDeleteTitle => 'Radera den här vanan?';

  @override
  String get habitsDeleteMessage =>
      'Hela historiken raderas också. Arkivera den i stället för att behålla den.';

  @override
  String get habitsDone => 'Klart';

  @override
  String get habitsNotDone => 'Inte klart';

  @override
  String habitsWeekOf(String day) {
    return 'Veckan från $day';
  }

  @override
  String get habitsReorder => 'Ändra ordning';

  @override
  String habitsPausedUntil(String day) {
    return 'Pausad till och med $day';
  }

  @override
  String get habitsPauseTitle => 'Hur länge vill du pausa?';

  @override
  String get habitsPauseOpen => 'Tills jag återupptar den';

  @override
  String get habitsPauseDetail => 'Din svit förblir som den är';

  @override
  String get goalsTitle => 'Mål';

  @override
  String get goalsNew => 'Nytt mål';

  @override
  String get goalsEdit => 'Redigera mål';

  @override
  String get goalsDetail => 'Mål';

  @override
  String get goalsActive => 'Aktiva';

  @override
  String get goalsCompleted => 'Uppnådda';

  @override
  String get goalsShortTerm => 'Kort sikt';

  @override
  String get goalsLongTerm => 'Lång sikt';

  @override
  String get goalsEmptyTitle => 'Sätt namn på nästa topp';

  @override
  String get goalsEmptyMessage => 'Sätt ett mål, dela upp det i delmål och se det röra sig.';

  @override
  String get goalsEmptyCompletedTitle => 'Ditt arkiv väntar';

  @override
  String get goalsEmptyCompletedMessage => 'Mål du uppnår sparas här.';

  @override
  String get goalsFieldTitle => 'Titel';

  @override
  String get goalsFieldTitleHint => 'Till exempel Springa ett halvmaraton';

  @override
  String get goalsFieldDescription => 'Beskrivning';

  @override
  String get goalsFieldDescriptionHint => 'Vad är annorlunda när du är framme?';

  @override
  String get goalsFieldHorizon => 'Tidshorisont';

  @override
  String get goalsFieldStart => 'Start';

  @override
  String get goalsFieldEnd => 'Måldatum';

  @override
  String get goalsFieldNoEnd => 'Utan slut';

  @override
  String get goalsFieldTracking => 'Mät framsteg med';

  @override
  String get goalsFieldTarget => 'Målvärde';

  @override
  String get goalsFieldUnit => 'Enhet';

  @override
  String get goalsFieldUnitHint => 'km, sidor, …';

  @override
  String get goalsFieldMilestones => 'Delmål';

  @override
  String get goalsTrackMilestones => 'Delmål';

  @override
  String get goalsTrackTasks => 'Uppgifter';

  @override
  String get goalsTrackValue => 'Ett tal';

  @override
  String get goalsMilestoneHint => 'Lägg till ett delmål';

  @override
  String get goalsMilestoneRemove => 'Ta bort delmål';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done av $total delmål';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done av $total uppgifter';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value av $target';
  }

  @override
  String get goalsTargetInvalid => 'Ange ett tal större än noll';

  @override
  String get goalsEndBeforeStart => 'Måldatumet ligger före starten';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagar kvar',
      one: '$days dag kvar',
      zero: 'Sista dagen i dag',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagar över tiden',
      one: '$days dag över tiden',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Uppdatera värde';

  @override
  String get goalsCurrentValue => 'Nuvarande värde';

  @override
  String get goalsComplete => 'Slutför mål';

  @override
  String get goalsReopen => 'Öppna målet igen';

  @override
  String goalsCompletedOn(String day) {
    return 'Uppnått: $day';
  }

  @override
  String get goalsReadyTitle => 'Du klarade det';

  @override
  String get goalsReadyMessage => 'Allt är klart. Slutför målet för att behålla det i arkivet.';

  @override
  String get goalsLinkedTasks => 'Kopplade uppgifter';

  @override
  String get goalsAddTask => 'Lägg till uppgift';

  @override
  String get goalsNoTasks => 'Inga uppgifter ännu. Lägg till nästa steg.';

  @override
  String get goalsNoMilestones => 'Inga delmål ännu. Redigera målet för att lägga till några.';

  @override
  String get goalsChart => 'Framsteg över tid';

  @override
  String get goalsDeleteTitle => 'Radera det här målet?';

  @override
  String get goalsDeleteMessage => 'Dess delmål raderas. Kopplade uppgifter blir kvar.';

  @override
  String get goalsCelebrate => 'Målet är nått. Det krävde karaktär.';

  @override
  String get goalsLinkedHabits => 'Kopplade vanor';

  @override
  String get goalsNoHabits =>
      'Koppla vanor när du redigerar dem, så räknas varje klar dag här.';

  @override
  String get goalsTargetSame => 'Start och mål kan inte vara samma';

  @override
  String get goalsFieldTimes => 'Klara dagar att nå';

  @override
  String get goalsHabitsHint => 'Varje dag du klarar en kopplad vana räknas som en.';

  @override
  String get goalsFieldStartValue => 'Startvärde';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done av $total dagar';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, ner till $target';
  }

  @override
  String get notesTitle => 'Anteckningar';

  @override
  String get notesNew => 'Ny anteckning';

  @override
  String get notesNewChecklist => 'Ny checklista';

  @override
  String get notesActive => 'Alla';

  @override
  String get notesFavorites => 'Favoriter';

  @override
  String get notesArchived => 'Arkiv';

  @override
  String get notesSearchHint => 'Sök anteckningar och taggar';

  @override
  String get notesPinned => 'Fästa';

  @override
  String get notesOthers => 'Allt annat';

  @override
  String get notesSortEdited => 'Senast redigerad';

  @override
  String get notesEmptyTitle => 'En stilla sida';

  @override
  String get notesEmptyMessage =>
      'Idéer, listor och sådant som är värt att spara. Vaelo sparar medan du skriver.';

  @override
  String get notesEmptyFavorites => 'Inga favoriter ännu';

  @override
  String get notesEmptyFavoritesMessage =>
      'Tryck på stjärnan i en anteckning för att ha den nära.';

  @override
  String get notesEmptyArchive => 'Arkivet är tomt';

  @override
  String get notesEmptyArchiveMessage => 'Anteckningar du lägger undan går att söka här.';

  @override
  String get notesTitleHint => 'Titel';

  @override
  String get notesBodyHint => 'Börja skriva…';

  @override
  String get notesItemHint => 'Lägg till en punkt';

  @override
  String get notesItemRemove => 'Ta bort punkt';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ta bort $count klara punkter',
      one: 'Ta bort $count klar punkt',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punkter borttagna',
      one: '$count punkt borttagen',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Flytta ner det som är klart';

  @override
  String get notesToChecklist => 'Gör om till checklista';

  @override
  String get notesToText => 'Gör om till text';

  @override
  String get notesNowChecklist => 'Anteckningen är nu en checklista';

  @override
  String get notesNowText => 'Checklistan är nu en text';

  @override
  String get notesMakeTask => 'Gör den till en uppgift';

  @override
  String get notesMakeTasks => 'Gör punkter till uppgifter';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uppgifter tillagda',
      one: '$count uppgift tillagd',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Det finns ingen öppen punkt';

  @override
  String get notesUntitled => 'Namnlös';

  @override
  String notesEditedAt(String when) {
    return 'Redigerad: $when';
  }

  @override
  String get notesSaving => 'Sparar…';

  @override
  String get notesPin => 'Fäst';

  @override
  String get notesUnpin => 'Lossa';

  @override
  String get notesFavorite => 'Lägg till i favoriter';

  @override
  String get notesUnfavorite => 'Ta bort från favoriter';

  @override
  String get notesArchive => 'Arkivera';

  @override
  String get notesUnarchive => 'Hämta ur arkivet';

  @override
  String get notesArchivedToast => 'Anteckningen arkiverad';

  @override
  String get notesRestoredToast => 'Anteckningen återställd';

  @override
  String get notesDetails => 'Detaljer';

  @override
  String get notesColor => 'Färg';

  @override
  String get notesNoColor => 'Ingen färg';

  @override
  String get notesDeleteTitle => 'Radera den här anteckningen?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done av $total';
  }

  @override
  String get notesFormatBold => 'Fet';

  @override
  String get notesFormatItalic => 'Kursiv';

  @override
  String get notesFormatUnderline => 'Understruken';

  @override
  String get notesFormatStrike => 'Genomstruken';

  @override
  String get notesFormatHighlight => 'Markera';

  @override
  String get notesFormatHeading => 'Rubrik';

  @override
  String get notesFormatBullets => 'Punktlista';

  @override
  String get notesSaveAs => 'Spara som fil';

  @override
  String get notesPhotosAdd => 'Lägg till bilder';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Bild $number av $count';
  }

  @override
  String get notesPhotoRemoved => 'Bilden är raderad';

  @override
  String photosFull(String count) {
    return 'Här ryms högst $count bilder';
  }

  @override
  String get notesPhotosFailed => 'Bilderna kunde inte läggas till';

  @override
  String get notesFormatQuote => 'Citat';

  @override
  String get financeTitle => 'Pengar';

  @override
  String get financeAdd => 'Ny post';

  @override
  String get financeEdit => 'Redigera post';

  @override
  String get financeNet => 'Kvar den här månaden';

  @override
  String get financeNetPast => 'Kvar';

  @override
  String get financeIncome => 'Inkomst';

  @override
  String get financeExpense => 'Utgift';

  @override
  String get financeExpenses => 'Utgifter';

  @override
  String get financeIncomes => 'Inkomster';

  @override
  String get financeOverallBudget => 'Hela månaden';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$spent av $budget använt';
  }

  @override
  String financeBudgetLeft(String amount) {
    return '$amount kvar';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Inklusive $amount kvar från förra månaden';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Inklusive $amount kvar från tidigare månader';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount över budget';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name ligger $amount över månadsbudgeten.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name är nästan slut. $amount kvar.';
  }

  @override
  String get financeBudgets => 'Budgetar';

  @override
  String get financeBudgetsEdit => 'Redigera';

  @override
  String get financeBudgetsEmpty =>
      'Sätt en månadsgräns så säger Vaelo till när det blir trångt.';

  @override
  String get financeBudgetsSet => 'Sätt budgetar';

  @override
  String get financeBudgetsIntro =>
      'Gränserna gäller varje månad. Lämna ett fält tomt om du inte vill ha någon gräns.';

  @override
  String get financeMonthStart => 'Månaden börjar';

  @override
  String get financeMonthStartDetail =>
      'Till exempel på lönedagen. Alla månadens belopp följer den.';

  @override
  String get financeCarryOver => 'För över det som är kvar';

  @override
  String get financeCarryOverDetail =>
      'Det som var kvar av en budget förra månaden läggs till den här månaden.';

  @override
  String get financeCarryLast => 'Bara från förra månaden';

  @override
  String get financeCarryAll => 'Läggs ihop varje månad';

  @override
  String financeBudgetField(String name) {
    return 'Månadsgräns för $name';
  }

  @override
  String get financeBudgetRemove => 'Ta bort gräns';

  @override
  String get financeNoLimit => 'Ingen gräns';

  @override
  String get financeCategories => 'Vart de tog vägen';

  @override
  String get financeOther => 'Övrigt';

  @override
  String get financeTrend => 'Utgifter per månad';

  @override
  String get financeRecent => 'Senaste poster';

  @override
  String get financeHistory => 'Historik';

  @override
  String get financeHistorySearch => 'Sök i beskrivningar';

  @override
  String get financeEmptyTitle => 'En ren start';

  @override
  String get financeEmptyMessage =>
      'Lägg till det som kommer in och går ut. Månaden räknar ihop sig själv.';

  @override
  String get financeFieldAmount => 'Belopp';

  @override
  String get financeAmountInvalid => 'Ange ett belopp större än noll';

  @override
  String get financeFieldDescription => 'Beskrivning';

  @override
  String get financeFieldDescriptionHint => 'Vad var det för?';

  @override
  String get financeFieldDay => 'Datum';

  @override
  String get financeFieldStarred => 'Viktigt';

  @override
  String get financeFieldStarredDetail => 'Visas också på din livslinje';

  @override
  String get financeFromSubscription => 'Bokfört från ett abonnemang';

  @override
  String get financeDeleteTitle => 'Radera den här posten?';

  @override
  String get financeDeleteMessage => 'Den försvinner ur alla summor.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Förnyelser som återstår den här månaden: $amount';
  }

  @override
  String get entryPartAdd => 'Dela av en del';

  @override
  String get entryPartAddDetail => 'Till exempel tvålen bland matvarorna';

  @override
  String get entryPartsTooMuch => 'Delarna är mer än beloppet';

  @override
  String get entryReceipt => 'Kvitto';

  @override
  String get rulesTitle => 'Regler för kategorier';

  @override
  String get rulesIntro =>
      'Betalningar från din bank med de här orden får sin kategori av sig själva.';

  @override
  String get rulesNew => 'Ny regel';

  @override
  String get rulesWords => 'Ord i betalningen';

  @override
  String get rulesWordsHint => 'Till exempel namnet på en butik';

  @override
  String get rangeAny => 'När som helst';

  @override
  String get rangeOwn => 'Välj dagar';

  @override
  String get rangeFirst => 'Första dagen';

  @override
  String get rangeLast => 'Sista dagen';

  @override
  String get accountsTitle => 'Konton';

  @override
  String get accountsField => 'Konto';

  @override
  String get accountsNone => 'Inget konto';

  @override
  String get accountsNew => 'Nytt konto';

  @override
  String get accountsEdit => 'Redigera konto';

  @override
  String get accountsTotal => 'Alla konton tillsammans';

  @override
  String get accountsBalance => 'Saldo';

  @override
  String get accountsEmptyTitle => 'Här finns dina pengar';

  @override
  String get accountsEmptyMessage =>
      'Lägg till bankkonton, kort och kontanter för att se vad som finns på dem.';

  @override
  String get accountsNameHint => 'Till exempel Lönekonto';

  @override
  String get accountsOpening => 'Det som fanns från början';

  @override
  String get accountsOpeningDetail => 'Före den första posten du lägger till i Vaelo.';

  @override
  String get accountsHas => 'Pengar';

  @override
  String get accountsOwes => 'Skuld';

  @override
  String get accountsGone => 'Raderat konto';

  @override
  String get accountsNoMoves => 'Det som dras från kontot eller sätts in på det visas här.';

  @override
  String get accountsDeleteTitle => 'Radera det här kontot?';

  @override
  String get accountsDeleteMessage =>
      'Posterna finns kvar men hör inte längre till något konto.';

  @override
  String get transfersTitle => 'Överföringar';

  @override
  String get transferNew => 'Överför pengar';

  @override
  String get transferEdit => 'Redigera överföring';

  @override
  String get transferFrom => 'Från';

  @override
  String get transferTo => 'Till';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return 'Från $name';
  }

  @override
  String transferToName(String name) {
    return 'Till $name';
  }

  @override
  String get transferSame => 'Välj två olika konton';

  @override
  String get transferNote => 'En överföring räknas varken som inkomst eller utgift.';

  @override
  String get transferDeleteTitle => 'Radera den här överföringen?';

  @override
  String get statementTitle => 'Kontoutdrag';

  @override
  String get statementImport => 'Importera kontoutdrag';

  @override
  String get statementImportDetail =>
      'Lägger till betalningarna från en fil från din bank: CSV, OFX, QIF, CAMT eller MT940';

  @override
  String get statementEmpty =>
      'Inga betalningar hittades. Välj en CSV-, OFX-, QIF-, CAMT- eller MT940-fil från din bank.';

  @override
  String get statementNothing => 'Inga betalningar med de här kolumnerna';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nya betalningar',
      one: '$count ny betalning',
      zero: 'Inga nya betalningar',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count betalningar finns redan i Vaelo och hoppas över.',
      one: '$count betalning finns redan i Vaelo och hoppas över.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count betalningar tillagda',
      one: '$count betalning tillagd',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Kolumner i filen';

  @override
  String statementColumn(String number) {
    return 'Kolumn $number';
  }

  @override
  String get statementOrder => 'Ordning i datumet';

  @override
  String get statementDayFirst => 'Dag, sedan månad';

  @override
  String get statementMonthFirst => 'Månad, sedan dag';

  @override
  String get statementIncome => 'Egen kolumn för inkomster';

  @override
  String get statementPlus => 'Belopp utan minus';

  @override
  String get subsTitle => 'Abonnemang';

  @override
  String get subsNew => 'Nytt abonnemang';

  @override
  String get subsEdit => 'Redigera abonnemang';

  @override
  String get subsPerMonth => 'Per månad';

  @override
  String get subsPerYear => 'Per år';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktiva abonnemang',
      one: '$count aktivt abonnemang',
      zero: 'Inga aktiva abonnemang',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Nästa: $name, $day';
  }

  @override
  String get subsUpcoming => 'På gång';

  @override
  String get subsPaused => 'Pausade';

  @override
  String get subsOver => 'Avslutad';

  @override
  String subsInstalment(String number, String total) {
    return '$number av $total';
  }

  @override
  String get subsEmptyTitle => 'Inget förnyas ännu';

  @override
  String get subsEmptyMessage =>
      'Lägg till det du betalar för regelbundet. Varje förnyelse bokförs som en utgift på sin dag.';

  @override
  String get subsFieldName => 'Namn';

  @override
  String get subsFieldNameHint => 'Till exempel Musikstreaming';

  @override
  String get subsFieldCycle => 'Betalningsperiod';

  @override
  String get subsWeekly => 'Varje vecka';

  @override
  String get subsMonthly => 'Varje månad';

  @override
  String get subsQuarterly => 'Varje kvartal';

  @override
  String get subsYearly => 'Varje år';

  @override
  String get subsPerWeekShort => '/ vecka';

  @override
  String get subsPerMonthShort => '/ månad';

  @override
  String get subsPerQuarterShort => '/ kvartal';

  @override
  String get subsPerYearShort => '/ år';

  @override
  String get subsFieldStart => 'Första betalning';

  @override
  String get subsFieldStartDetail => 'Förnyelser före i dag bokförs inte';

  @override
  String get subsFieldNote => 'Anteckning';

  @override
  String get subsFieldNoteHint => 'Plan, konto eller hur du säger upp';

  @override
  String get subsReminderDay => 'Samma dag';

  @override
  String get subsPause => 'Pausa';

  @override
  String get subsResume => 'Återuppta';

  @override
  String get subsPausedToast => 'Pausat. Inga förnyelser förrän du återupptar det.';

  @override
  String get subsResumedToast => 'Återupptaget';

  @override
  String get subsDeleteTitle => 'Radera det här abonnemanget?';

  @override
  String get subsDeleteMessage => 'Betalningar som redan är bokförda finns kvar i historiken.';

  @override
  String subsRenews(String day) {
    return 'Förnyas: $day';
  }

  @override
  String get subsBookedOnce =>
      'Förnyelser läggs till bland dina utgifter automatiskt, exakt en gång.';

  @override
  String get subsIncome => 'Fast inkomst';

  @override
  String get subsIncomeNew => 'Ny fast inkomst';

  @override
  String get subsIncomeEdit => 'Redigera fast inkomst';

  @override
  String subsIncomeNext(String day) {
    return 'Nästa betalning: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Radera den här fasta inkomsten?';

  @override
  String get calendarTitle => 'Kalender';

  @override
  String get calendarMonth => 'Månad';

  @override
  String get calendarWeek => 'Vecka';

  @override
  String get calendarDay => 'Dag';

  @override
  String get calendarPreviousDay => 'Föregående dag';

  @override
  String get calendarNextDay => 'Nästa dag';

  @override
  String get calendarNewEvent => 'Ny händelse';

  @override
  String get calendarEditEvent => 'Redigera händelse';

  @override
  String get calendarToday => 'Gå till i dag';

  @override
  String get calendarEvents => 'Händelser';

  @override
  String get calendarFilterTasks => 'Uppgifter';

  @override
  String get calendarFilterHabits => 'Vanor';

  @override
  String get calendarFilterGoals => 'Mål';

  @override
  String get calendarFilterMoney => 'Förnyelser';

  @override
  String get calendarNothing => 'Inget planerat';

  @override
  String get calendarNothingMessage => 'En ledig dag. Njut av den eller fyll den.';

  @override
  String get calendarUpcoming => 'Kommande händelser';

  @override
  String get calendarNoUpcoming => 'Inga händelser de närmaste 60 dagarna.';

  @override
  String get calendarFieldTitle => 'Titel';

  @override
  String get calendarFieldTitleHint => 'Vad händer?';

  @override
  String get calendarFieldAllDay => 'Hela dagen';

  @override
  String get calendarFieldStarts => 'Börjar';

  @override
  String get calendarFieldEnds => 'Slutar';

  @override
  String get calendarFieldLocation => 'Plats';

  @override
  String get calendarFieldLocationHint => 'Var?';

  @override
  String get calendarFieldNotes => 'Anteckningar';

  @override
  String get calendarFieldNotesHint => 'Något att komma ihåg';

  @override
  String get calendarEndInvalid => 'Slutet ligger före starten';

  @override
  String get calendarDeleteTitle => 'Radera den här händelsen?';

  @override
  String get calendarDeleteMessage => 'Händelsen och dess påminnelse tas bort.';

  @override
  String get calendarGoalDue => 'Måldatum';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Delmål i $goal';
  }

  @override
  String get calendarHabitDone => 'Klart';

  @override
  String get calendarRenewal => 'Förnyelse av abonnemang';

  @override
  String get calendarPreviousWeek => 'Föregående vecka';

  @override
  String get calendarNextWeek => 'Nästa vecka';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poster',
      one: '$count post',
      zero: 'inget planerat',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'till $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Bara $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day och senare';
  }

  @override
  String get calendarDeleteAll => 'Alla datum';

  @override
  String get calendarFieldUntil => 'Upprepa till och med';

  @override
  String get calendarSaveTitle => 'Vad ska ändras?';

  @override
  String get focusTitle => 'Fokus';

  @override
  String get focusToday => 'Fokuserat i dag';

  @override
  String focusGoalOf(String goal) {
    return 'mål: $goal';
  }

  @override
  String get focusStart => 'Börja fokusera';

  @override
  String get focusPhaseFocus => 'Fokus';

  @override
  String get focusPhaseShortBreak => 'Kort paus';

  @override
  String get focusPhaseLongBreak => 'Lång paus';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Omgång $round av $rounds';
  }

  @override
  String get focusPause => 'Pausa';

  @override
  String get focusResume => 'Fortsätt';

  @override
  String get focusFinish => 'Avsluta nu';

  @override
  String get focusSkipBreak => 'Hoppa över pausen';

  @override
  String get focusFinishTitle => 'Avsluta det här passet?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Tiden du har fokuserat hittills sparas: $minutes.';
  }

  @override
  String get focusFinishShortMessage =>
      'Det har gått mindre än en minut, så inget registreras.';

  @override
  String get focusPausedState => 'Pausat';

  @override
  String get focusReturn => 'Öppna passet';

  @override
  String focusEndsAt(String time) {
    return 'Slutar $time';
  }

  @override
  String focusSince(String time) {
    return 'Sedan $time';
  }

  @override
  String get focusPlanTitle => 'Rytm';

  @override
  String get focusPlanEdit => 'Justera rytmen';

  @override
  String get focusFieldLength => 'Fokus';

  @override
  String get focusFieldShortBreak => 'Kort paus';

  @override
  String get focusFieldLongBreak => 'Lång paus';

  @override
  String get focusFieldRounds => 'Omgångar före lång paus';

  @override
  String get focusFieldGoal => 'Dagligt mål';

  @override
  String get focusOpenEnded => 'Stoppur';

  @override
  String get focusOpenEndedDetail => 'Räknar uppåt tills du är klar';

  @override
  String get focusPresets => 'Dina rytmer';

  @override
  String get focusPresetName => 'Spara rytmen som…';

  @override
  String get focusAutoStart => 'Fortsätt av sig själv';

  @override
  String get focusAutoStartDetail =>
      'Pauser och omgångar följer på varandra utan tryck så länge Vaelo är öppet';

  @override
  String get focusKeepAwake => 'Håll skärmen tänd';

  @override
  String get focusKeepAwakeDetail => 'Medan timern syns på skärmen';

  @override
  String get focusTask => 'Arbetar med';

  @override
  String get focusTaskNone => 'Inget särskilt';

  @override
  String get focusTaskPick => 'Vad ska du arbeta med?';

  @override
  String get focusDoneTitle => 'Bra jobbat';

  @override
  String focusDoneMessage(String time) {
    return '$time av odelad uppmärksamhet.';
  }

  @override
  String get focusBreakDoneTitle => 'Utvilad?';

  @override
  String get focusBreakDoneMessage => 'Pausen är slut. Börja när du vill.';

  @override
  String get focusStartShortBreak => 'Starta kort paus';

  @override
  String get focusStartLongBreak => 'Starta lång paus';

  @override
  String get focusStartNext => 'Starta nästa omgång';

  @override
  String get focusLeave => 'Klar för nu';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Den här veckan';

  @override
  String get focusGoalLine => 'Mål';

  @override
  String get focusHistory => 'Tidigare pass';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pass',
      one: '$count pass',
      zero: 'Inga pass',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Lägg till ett pass';

  @override
  String get focusSessionEdit => 'Redigera pass';

  @override
  String get focusSessionLength => 'Fokuserad i';

  @override
  String get focusSessionAhead => 'Det här passet skulle sluta i framtiden';

  @override
  String get focusAverage => 'Snitt per aktiv dag';

  @override
  String get focusBestDay => 'Bästa dag';

  @override
  String get focusSessionFull => 'Slutfört';

  @override
  String get focusSessionPart => 'Avslutat i förtid';

  @override
  String get focusDeleteTitle => 'Radera det här passet?';

  @override
  String get focusDeleteMessage => 'Dess tid och XP tas bort.';

  @override
  String get focusEmptyTitle => 'Plats att tänka';

  @override
  String get focusEmptyMessage => 'Välj en sak, starta timern och låt resten vänta.';

  @override
  String get focusExactTitle => 'Låt timern ringa i tid';

  @override
  String get focusExactMessage =>
      'Android kan fördröja slutsignalen om Vaelo inte får ställa exakta alarm.';

  @override
  String get focusExactAllow => 'Tillåt';

  @override
  String get focusMinimize => 'Minimera';

  @override
  String get journalTitle => 'Dagbok';

  @override
  String get journalToday => 'Hur var det i dag?';

  @override
  String get journalWrite => 'Skriv om i dag';

  @override
  String get journalContinue => 'Fortsätt skriva om i dag';

  @override
  String get journalSearch => 'Sök i din dagbok';

  @override
  String get journalMoodQuestion => 'Hur mår du?';

  @override
  String get journalMoodRough => 'Tungt';

  @override
  String get journalMoodLow => 'Låg';

  @override
  String get journalMoodSteady => 'Stabil';

  @override
  String get journalMoodGood => 'Bra';

  @override
  String get journalMoodRadiant => 'Strålande';

  @override
  String get journalHighlight => 'Dagens bästa stund';

  @override
  String get journalHighlightHint => 'Något litet räknas också';

  @override
  String get journalRating => 'Hur var dagen som helhet?';

  @override
  String journalRatingValue(String rating) {
    return '$rating av 10';
  }

  @override
  String get journalQuestions => 'Tre frågor';

  @override
  String get journalOwnQuestions => 'Dina egna frågor';

  @override
  String get journalOwnIntro => 'Dagboken ställer dem varje dag.';

  @override
  String get journalQuestionNew => 'Ny fråga';

  @override
  String get journalQuestionEdit => 'Redigera fråga';

  @override
  String get journalQuestionHint => 'Till exempel: Vad fick mig att skratta?';

  @override
  String get journalQuestionDrop => 'Sluta fråga';

  @override
  String get journalQuestionsAside => 'Ställs inte längre';

  @override
  String get journalQuestionAgain => 'Fråga igen';

  @override
  String get journalVaeloQuestions => 'Frågor från Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Tre varje dag, alltid olika';

  @override
  String get journalAnswerHint => 'Ditt svar';

  @override
  String get journalReflection => 'Något annat du tänker på?';

  @override
  String get journalReflectionHint => 'Skriv fritt. Det här stannar på din enhet.';

  @override
  String get journalPromptGrateful => 'Vad är du tacksam för i dag?';

  @override
  String get journalPromptLearned => 'Vad lärde du dig i dag?';

  @override
  String get journalPromptProud => 'Vad är du stolt över i dag?';

  @override
  String get journalPromptChallenge => 'Vad var svårt, och hur hanterade du det?';

  @override
  String get journalPromptEnergy => 'Vad gav dig energi, och vad tog den?';

  @override
  String get journalPromptKindness => 'Vem var snäll mot dig, eller vem hjälpte du?';

  @override
  String get journalPromptDifferently => 'Vad skulle du göra annorlunda?';

  @override
  String get journalPromptLookingForward => 'Vad ser du fram emot?';

  @override
  String get journalPromptLetGo => 'Vad kan du släppa i kväll?';

  @override
  String get journalEmptyTitle => 'Din berättelse börjar här';

  @override
  String get journalEmptyMessage =>
      'Några ärliga rader om dagen. Krypterade, och bara på den här enheten.';

  @override
  String get journalEntries => 'Dagar';

  @override
  String get journalMonthEmpty => 'Inget skrivet den här månaden.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagar i rad',
      one: '$days dag i rad',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Radera den här dagen ur dagboken?';

  @override
  String get journalNoWords => 'Bara humör';

  @override
  String get journalPrivate => 'Privat. Lämnar aldrig den här enheten.';

  @override
  String get journalFuture => 'Den här dagen har inte kommit ännu.';

  @override
  String get reviewTitle => 'Veckans tillbakablick';

  @override
  String get reviewScore => 'Veckans poäng';

  @override
  String reviewScoreUp(String points) {
    return '$points poäng upp från veckan före';
  }

  @override
  String reviewScoreDown(String points) {
    return '$points poäng ner från veckan före';
  }

  @override
  String get reviewScoreSame => 'Samma som veckan före';

  @override
  String get reviewScoreNone =>
      'Inte tillräckligt med data ännu. Poängen visas när du planerar, bockar av eller fokuserar.';

  @override
  String get reviewCompleted => 'Klara';

  @override
  String get reviewPostponed => 'Uppskjutna';

  @override
  String get reviewHabitRate => 'Vanor hållna';

  @override
  String get reviewFocusTime => 'Fokustid';

  @override
  String get reviewCompletedTasks => 'Det här fick du gjort';

  @override
  String get reviewPostponedTasks => 'Det här sköts upp';

  @override
  String get reviewNoCompleted => 'Inga uppgifter avslutade den här veckan.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'och $count till');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Vanor';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done av $expected';
  }

  @override
  String get reviewGoals => 'Mål i rörelse';

  @override
  String reviewGoalChange(String before, String after) {
    return 'Från $before till $after';
  }

  @override
  String get reviewNoGoals => 'Inget mål rörde sig den här veckan.';

  @override
  String get reviewMoney => 'Pengar';

  @override
  String get reviewMoneyNet => 'Kvar';

  @override
  String get reviewMood => 'Snitthumör';

  @override
  String get reviewNotes => 'Dina anteckningar';

  @override
  String get reviewWins => 'Vad gick bra?';

  @override
  String get reviewWinsHint => 'Framgångar, stora och små';

  @override
  String get reviewLessons => 'Vad tar du med dig?';

  @override
  String get reviewLessonsHint => 'Något att behålla, ändra eller sluta med';

  @override
  String get reviewIntentions => 'Avsikter för veckan';

  @override
  String get reviewNextIntentions => 'Bestäm för nästa vecka';

  @override
  String get reviewIntentionHint => 'En sak som betyder något';

  @override
  String get reviewIntentionRemove => 'Ta bort avsikt';

  @override
  String get reviewIntention => 'Avsikt';

  @override
  String get reviewNoIntentions => 'Inget bestämt för den här veckan.';

  @override
  String get achTitle => 'Prestationer';

  @override
  String achLevel(String level) {
    return 'Nivå $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP till nivå $level';
  }

  @override
  String get achBadges => 'Märken';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked av $total';
  }

  @override
  String get achGroupTasks => 'Saker gjorda';

  @override
  String get achGroupHabits => 'Vanor';

  @override
  String get achGroupFocus => 'Fokus';

  @override
  String get achGroupGoals => 'Mål';

  @override
  String get achGroupReflection => 'Eftertanke';

  @override
  String get achGroupConsistency => 'Uthållighet';

  @override
  String achProgress(String value, String target) {
    return '$value av $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Förtjänat: $day';
  }

  @override
  String get achLocked => 'Inte förtjänat ännu';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Färgvärldar';

  @override
  String get achRewardsMessage => 'Nya nivåer låser upp nya färger för hela appen.';

  @override
  String achRewardLocked(String level) {
    return 'Öppnas på nivå $level';
  }

  @override
  String get achRewardApplied => 'Används';

  @override
  String get achHistory => 'XP-historik';

  @override
  String get achHistoryEmpty => 'XP visas här så snart du avslutar något.';

  @override
  String get achXpWeek => 'XP de senaste 7 dagarna';

  @override
  String get achSourceTask => 'Uppgift klar';

  @override
  String get achSourceHabit => 'Vana hållen';

  @override
  String get achSourceFocus => 'Fokuspass';

  @override
  String get achSourceGoal => 'Mål uppnått';

  @override
  String get achSourceMilestone => 'Delmål uppnått';

  @override
  String get achSourceJournal => 'Dagbok skriven';

  @override
  String get achSourceReview => 'Veckans tillbakablick';

  @override
  String get achSourceAchievement => 'Märke förtjänat';

  @override
  String get achUnlockedTitle => 'Märke förtjänat';

  @override
  String achLevelUpTitle(String level) {
    return 'Nivå $level';
  }

  @override
  String get achLevelUpMessage => 'Ditt stadiga arbete syns.';

  @override
  String achLevelUpReward(String name) {
    return '$name finns nu i Färgvärldar.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count märken förtjänade',
      one: '$count märke förtjänat',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Du har varit flitig. Hitta alla under Prestationer.';

  @override
  String get achContinue => 'Fortsätt';

  @override
  String get achView => 'Visa alla';

  @override
  String get auraDawn => 'Gryning';

  @override
  String get auraTide => 'Tidvatten';

  @override
  String get auraPolar => 'Polarsken';

  @override
  String get auraRosewood => 'Rosenträ';

  @override
  String get auraMeadow => 'Äng';

  @override
  String get auraTwilight => 'Skymning';

  @override
  String get auraSolar => 'Sol';

  @override
  String get badgeFirstStep => 'Första steget';

  @override
  String get badgeFirstStepInfo => 'Slutför din första uppgift';

  @override
  String get badgeSteadyHands => 'Stadiga händer';

  @override
  String get badgeSteadyHandsInfo => 'Slutför 25 uppgifter';

  @override
  String get badgeCentury => 'Hundratal';

  @override
  String get badgeCenturyInfo => 'Slutför 100 uppgifter';

  @override
  String get badgeUnstoppable => 'Ostoppbar';

  @override
  String get badgeUnstoppableInfo => 'Slutför 500 uppgifter';

  @override
  String get badgeEyeOnTheBall => 'Blicken på målet';

  @override
  String get badgeEyeOnTheBallInfo => 'Slutför 20 uppgifter med hög prioritet';

  @override
  String get badgeThreeInARow => 'Tre i rad';

  @override
  String get badgeThreeInARowInfo => 'Slutför en uppgift 3 dagar i rad';

  @override
  String get badgeWeekOfWins => 'En vecka av segrar';

  @override
  String get badgeWeekOfWinsInfo => 'Slutför en uppgift 7 dagar i rad';

  @override
  String get badgeMonthOfWins => 'En månad av segrar';

  @override
  String get badgeMonthOfWinsInfo => 'Slutför en uppgift 30 dagar i rad';

  @override
  String get badgeSeedPlanted => 'Fröet är sått';

  @override
  String get badgeSeedPlantedInfo => 'Bocka av en vana för första gången';

  @override
  String get badgeWeekStreak => 'Rytm';

  @override
  String get badgeWeekStreakInfo => 'Nå en svit på 7 med en vana';

  @override
  String get badgeTakingRoot => 'Slår rot';

  @override
  String get badgeTakingRootInfo => 'Nå en svit på 21 med en vana';

  @override
  String get badgeSecondNature => 'En andra natur';

  @override
  String get badgeSecondNatureInfo => 'Nå en svit på 66 med en vana';

  @override
  String get badgeHundredCheckIns => 'Hundra gånger';

  @override
  String get badgeHundredCheckInsInfo => 'Bocka av vanor 100 gånger';

  @override
  String get badgeDeepBreath => 'Djupt andetag';

  @override
  String get badgeDeepBreathInfo => 'Avsluta ditt första fokuspass';

  @override
  String get badgeInTheZone => 'I flödet';

  @override
  String get badgeInTheZoneInfo => 'Fokusera 2 timmar på en dag';

  @override
  String get badgeTenHours => 'Tio timmar djupt';

  @override
  String get badgeTenHoursInfo => 'Fokusera 10 timmar totalt';

  @override
  String get badgeFiftyHours => 'Tystnadens mästare';

  @override
  String get badgeFiftyHoursInfo => 'Fokusera 50 timmar totalt';

  @override
  String get badgeFirstMilestone => 'På kartan';

  @override
  String get badgeFirstMilestoneInfo => 'Nå ditt första delmål';

  @override
  String get badgeSummit => 'Toppen';

  @override
  String get badgeSummitInfo => 'Slutför ett mål';

  @override
  String get badgeMountainRange => 'Bergskedja';

  @override
  String get badgeMountainRangeInfo => 'Slutför 5 mål';

  @override
  String get badgeDearDiary => 'Kära dagbok';

  @override
  String get badgeDearDiaryInfo => 'Skriv i dagboken för första gången';

  @override
  String get badgeHonestWeek => 'Ärlig vecka';

  @override
  String get badgeHonestWeekInfo => 'Skriv i dagboken 7 dagar i rad';

  @override
  String get badgePenInHand => 'Penna i hand';

  @override
  String get badgePenInHandInfo => 'Skriv 25 anteckningar';

  @override
  String get badgeLookingBack => 'Blick bakåt';

  @override
  String get badgeLookingBackInfo => 'Skriv din första tillbakablick';

  @override
  String get badgeFourSundays => 'Fyra söndagar';

  @override
  String get badgeFourSundaysInfo => 'Skriv 4 tillbakablickar';

  @override
  String get badgeLevelFive => 'På väg upp';

  @override
  String get badgeLevelFiveInfo => 'Nå nivå 5';

  @override
  String get badgeLevelTen => 'Mitt på dagen';

  @override
  String get badgeLevelTenInfo => 'Nå nivå 10';

  @override
  String get badgeSaveTheDate => 'Boka dagen';

  @override
  String get badgeSaveTheDateInfo => 'Lägg till din första händelse i kalendern';

  @override
  String get badgeWellPlanned => 'Välplanerat';

  @override
  String get badgeWellPlannedInfo => 'Lägg till 25 händelser i kalendern';

  @override
  String get badgeEveryCoin => 'Varje krona räknas';

  @override
  String get badgeEveryCoinInfo => 'Anteckna din första inkomst eller utgift';

  @override
  String get badgeClearView => 'Klar överblick';

  @override
  String get badgeClearViewInfo => 'Anteckna inkomster eller utgifter på 30 olika dagar';

  @override
  String get badgeInThePlus => 'På plus';

  @override
  String get badgeInThePlusInfo => 'Avsluta en månad med mer inkomster än utgifter';

  @override
  String get timelineTitle => 'Livslinje';

  @override
  String get timelineTasks => 'Uppgifter';

  @override
  String get timelineHabits => 'Vanor';

  @override
  String get timelineGoals => 'Mål';

  @override
  String get timelineFocus => 'Fokus';

  @override
  String get timelineJournal => 'Dagbok';

  @override
  String get timelineNotes => 'Anteckningar';

  @override
  String get timelineMoney => 'Pengar';

  @override
  String get timelineBadges => 'Märken';

  @override
  String get timelineTaskDone => 'Uppgift klar';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Nådde en svit på $days dagar',
      one: 'Nådde en svit på $days dag',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Delmål uppnått';

  @override
  String get timelineGoal => 'Mål uppnått';

  @override
  String timelineFocused(String time) {
    return 'Fokuserade i $time';
  }

  @override
  String get timelineJournalWritten => 'Skrev i dagboken';

  @override
  String get timelineNoteWritten => 'Skrev en anteckning';

  @override
  String get timelineEvent => 'Händelse';

  @override
  String get timelineReview => 'Såg tillbaka på en vecka';

  @override
  String timelineMoneyIn(String amount) {
    return 'Fick $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Använde $amount';
  }

  @override
  String get timelineBadge => 'Märke förtjänat';

  @override
  String get timelineEmptyTitle => 'Din linje börjar i dag';

  @override
  String get timelineEmptyMessage =>
      'Klara uppgifter, sviter, anteckningar och delmål samlas här.';

  @override
  String get timelineAllTime => 'All tid';

  @override
  String get statsTitle => 'Statistik';

  @override
  String get statsDay => 'Dag';

  @override
  String get statsWeek => 'Vecka';

  @override
  String get statsMonth => 'Månad';

  @override
  String get statsYear => 'År';

  @override
  String statsYearTitle(String year) {
    return 'Ditt $year';
  }

  @override
  String get statsYearBest => 'Starkaste månaden';

  @override
  String get statsYearHabit => 'Mest hållna vanan';

  @override
  String get statsScore => 'Produktivitet';

  @override
  String get statsScoreInfo => 'Så fungerar poängen';

  @override
  String get statsScoreExplain =>
      'Poängen väger klara uppgifter (40), hållna vanor (30), fokus mot ditt mål (20) och dagboksdagar (10). Det du inte använder räknas inte, så det drar aldrig ner poängen.';

  @override
  String get statsNoData => 'Inget registrerat under perioden';

  @override
  String get statsNoDataMessage =>
      'Planera en uppgift, bocka av en vana eller fokusera en stund.';

  @override
  String get statsGrowth => 'Utveckling över tid';

  @override
  String get statsTasks => 'Uppgifter';

  @override
  String get statsTaskRate => 'Andel klara';

  @override
  String get statsTasksDone => 'Klara per dag';

  @override
  String get statsTasksDoneMonth => 'Klara per månad';

  @override
  String statsDoneOf(String done, String total) {
    return '$done av $total klara';
  }

  @override
  String get statsHabits => 'Vanor';

  @override
  String get statsHabitRate => 'Andel hållna';

  @override
  String statsHabitDone(String done, String expected) {
    return '$done av $expected hållna';
  }

  @override
  String get statsFocus => 'Fokus';

  @override
  String get statsFocusPerDay => 'Fokus per dag';

  @override
  String get statsFocusPerMonth => 'Fokus per månad';

  @override
  String get statsGoals => 'Framsteg mot mål';

  @override
  String get statsMoney => 'Pengar';

  @override
  String get statsMoneyPerDay => 'Utgifter per dag';

  @override
  String get statsMood => 'Humör';

  @override
  String get statsPrevious => 'Föregående period';

  @override
  String get statsNext => 'Nästa period';

  @override
  String statsPoints(String points) {
    return '$points p';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points jämfört med perioden före';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points jämfört med perioden före';
  }

  @override
  String get statsVersusSame => 'Ingen förändring från perioden före';

  @override
  String get dashMorning => 'God morgon';

  @override
  String get dashAfternoon => 'God eftermiddag';

  @override
  String get dashEvening => 'God kväll';

  @override
  String get dashNight => 'God natt';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'av dagen klart';

  @override
  String get dashNothingPlanned => 'Inget planerat ännu';

  @override
  String get dashClear => 'Allt klart för i dag';

  @override
  String get dashArcLabel => 'Dagens framsteg';

  @override
  String get dashAgenda => 'Härnäst';

  @override
  String get dashAgendaEmpty => 'Din dag är öppen. Lägg till det viktigaste.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prioriteter',
      one: '$count prioritet',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'På gång';

  @override
  String get dashOverdue => 'Försenade';

  @override
  String get dashOverdueMove => 'Flytta alla till i dag';

  @override
  String get dashOverdueMoved => 'Flyttat till i dag';

  @override
  String get dashHabits => 'Vanor';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done av $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vanor missades i går',
      one: '$count vana missades i går',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Börja med en liten vana.';

  @override
  String get dashGoals => 'Mål';

  @override
  String get dashGoalsEmpty => 'Vad vill du uppnå?';

  @override
  String get dashFocus => 'Dagens fokus';

  @override
  String get dashFocusStart => 'Starta';

  @override
  String get dashMoney => 'Pengar den här månaden';

  @override
  String dashMoneySpent(String month) {
    return 'använt i $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Notera den första utgiften i $month.';
  }

  @override
  String get dashMood => 'Hur är det?';

  @override
  String get dashReviewReady => 'Veckans tillbakablick är klar';

  @override
  String get dashReviewReadyMessage => 'Se hur veckan gick och förbered nästa.';

  @override
  String get dashIntentions => 'Veckans avsikter';

  @override
  String get dashIntentionsEmpty => 'Välj vad som är viktigt den här veckan.';

  @override
  String get dashSpark => 'En tanke för dagen';

  @override
  String get dashMemories => 'Den här dagen';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'För $count månader sedan',
      one: 'För 1 månad sedan',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'För $count år sedan',
      one: 'För 1 år sedan',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Anpassa I dag';

  @override
  String get dashCustomizeMessage => 'Dra för att ändra ordning. Stäng av det du inte behöver.';

  @override
  String get dashQuickTask => 'Uppgift';

  @override
  String get dashQuickHabit => 'Vana';

  @override
  String get dashQuickGoal => 'Mål';

  @override
  String get dashQuickNote => 'Anteckning';

  @override
  String get dashQuickExpense => 'Utgift';

  @override
  String get dashQuickIncome => 'Inkomst';

  @override
  String get dashQuickEvent => 'Händelse';

  @override
  String get dashQuickFocus => 'Fokus';

  @override
  String get dashQuickJournal => 'Dagbok';

  @override
  String get dashCreateTitle => 'Vad har du i tankarna?';

  @override
  String get shareTitle => 'Vad ska det bli?';

  @override
  String get shareUnknown => 'Vaelo kan inte öppna den här filen.';

  @override
  String get spark1 => 'En avslutad sak slår fem påbörjade.';

  @override
  String get spark2 => 'Små steg, tagna varje dag, blir till en sträcka.';

  @override
  String get spark3 => 'Börja innan du känner dig redo.';

  @override
  String get spark4 => 'Vila är en del av arbetet, inte ett avbrott från det.';

  @override
  String get spark5 => 'Gör det svåra medan dagen är ung.';

  @override
  String get spark6 => 'Det du upprepar är det du blir.';

  @override
  String get spark7 => 'Lämna lite plats i dagen för turen.';

  @override
  String get spark8 => 'Framsteg gillar sällskap. Para ihop en vana med något du redan gör.';

  @override
  String get spark9 => 'En tydlig plan är ett slags lugn.';

  @override
  String get spark10 => 'Du behöver inte göra allt. Bara nästa sak.';

  @override
  String get spark11 => 'Uppmärksamhet är den ovanligaste gåvan. Ge den till en sak.';

  @override
  String get spark12 => 'Gårdagen är en läxa, inte en dom.';

  @override
  String get spark13 => 'Gör det lätt att börja och svårt att hoppa över.';

  @override
  String get spark14 => 'Säg nej en gång, så säger du ja till något bättre.';

  @override
  String get spark15 => 'Långsamt är mjukt, och mjukt kommer fram.';

  @override
  String get spark16 => 'Fira de vanliga dagarna. De bär resten.';

  @override
  String get spark17 => 'Om det tar två minuter, låt det ta två minuter nu.';

  @override
  String get spark18 => 'Solen går upp i tysthet. Bra arbete också.';

  @override
  String get spark19 => 'Avsluta dagen och låt den vara.';

  @override
  String get spark20 => 'Nyfikenhet tar dig längre än press.';

  @override
  String get spark21 => 'Skriv ner det, så kan tankarna släppa det.';

  @override
  String get hubTitle => 'Platser';

  @override
  String get hubPlan => 'Planera';

  @override
  String get hubReflect => 'Reflektera';

  @override
  String get hubGrow => 'Väx';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count händelser i dag',
      one: '$count händelse i dag',
      zero: 'Inga händelser i dag',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktiva mål',
      one: '$count aktivt mål',
      zero: 'Inga aktiva mål',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anteckningar',
      one: '$count anteckning',
      zero: 'Inga anteckningar ännu',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '$amount använt den här månaden';
  }

  @override
  String hubFocus(String time) {
    return '$time i dag';
  }

  @override
  String get hubFocusRunning => 'Pass pågår';

  @override
  String get hubJournalToday => 'Skrivet i dag';

  @override
  String get hubJournalOpen => 'Inget skrivet i dag';

  @override
  String hubReview(String day) {
    return 'Veckan från $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Nivå $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Sedan $date';
  }

  @override
  String get hubStatistics => 'Rapporter och utveckling';

  @override
  String get hubSettings => 'Utseende, påminnelser, backup';

  @override
  String get settingsTitle => 'Inställningar';

  @override
  String get settingsName => 'Ditt namn';

  @override
  String get settingsNameHint => 'Så hälsar Vaelo på dig';

  @override
  String get settingsNameNone => 'Inte angivet';

  @override
  String get settingsAppearance => 'Utseende';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Ljust';

  @override
  String get settingsThemeDark => 'Mörkt';

  @override
  String get settingsPureBlack => 'Helt svart';

  @override
  String get settingsPureBlackDetail => 'Sparar ström på OLED-skärmar';

  @override
  String get settingsReducedEffects => 'Minska effekter';

  @override
  String get settingsReducedEffectsDetail =>
      'Mindre oskärpa och rörelse, mjukare på äldre telefoner';

  @override
  String get settingsCelebrations => 'Firande';

  @override
  String get settingsCelebrationsDetail =>
      'Visar ett meddelande för varje ny nivå och varje nytt märke';

  @override
  String get settingsRegion => 'Språk och region';

  @override
  String get settingsLanguage => 'Språk';

  @override
  String get settingsLanguageName => 'Svenska';

  @override
  String get settingsLanguageSystem => 'Samma som enheten';

  @override
  String get settingsCurrency => 'Valuta';

  @override
  String get settingsCurrencyDetail => 'Ändrar symbolen, beloppen förblir desamma';

  @override
  String get settingsOrganize => 'Ordna';

  @override
  String get settingsNotifications => 'Aviseringar';

  @override
  String get settingsNotificationsOn => 'På';

  @override
  String get settingsNotificationsOff => 'Av';

  @override
  String get settingsData => 'Data och säkerhetskopia';

  @override
  String get settingsAbout => 'Om Vaelo';

  @override
  String get settingsMore => 'Mer';

  @override
  String get settingsFirstWeekday => 'Veckan börjar på';

  @override
  String get settingsDayHours => 'Min dag';

  @override
  String get settingsDayHoursDetail =>
      'Bågen på I dag går från den första till den andra tiden.';

  @override
  String get settingsSwipeRight => 'Svep uppgifter åt höger';

  @override
  String get settingsSwipeLeft => 'Svep uppgifter åt vänster';

  @override
  String get settingsDayStart => 'Min dag börjar kl.';

  @override
  String get settingsDayEnd => 'Min dag slutar kl.';

  @override
  String get settingsLock => 'Applås';

  @override
  String get settingsLockDetail =>
      'Öppnas med ditt fingeravtryck, ditt ansikte eller telefonens PIN-kod';

  @override
  String get settingsLockMissing => 'Ställ först in ett skärmlås på din telefon.';

  @override
  String get settingsLockAfter => 'Lås efter';

  @override
  String get settingsHideButtons => 'Påminnelser utan knappar';

  @override
  String get settingsHideButtonsDetail =>
      'Den som inte öppnar appen kan inte bocka av eller skjuta upp något.';

  @override
  String get settingsLockAtOnce => 'Direkt';

  @override
  String get settingsHide => 'Dölj bland senaste appar';

  @override
  String get settingsHideDetail =>
      'Visar ett tomt kort där. På Android 12 och äldre blockeras även skärmbilder.';

  @override
  String get settingsHideTitles => 'Dölj titlar i påminnelser och widgetar';

  @override
  String get settingsHideTitlesDetail => 'De säger bara att något är på gång, inte vad.';

  @override
  String get settingsPromise => 'Så skyddas dina data';

  @override
  String get notifTitle => 'Aviseringar';

  @override
  String get notifBlockedTitle => 'Aviseringar är avstängda';

  @override
  String get notifBlockedMessage => 'Android låter just nu inte Vaelo skicka aviseringar.';

  @override
  String get notifAllow => 'Tillåt';

  @override
  String get notifTopics => 'Påminn mig om';

  @override
  String get notifTopicTasks => 'Uppgifter';

  @override
  String get notifTopicHabits => 'Vanor';

  @override
  String get notifTopicEvents => 'Händelser';

  @override
  String get notifTopicSubscriptions => 'Förnyelser av abonnemang';

  @override
  String get notifTopicFocus => 'Fokuspass och pauser';

  @override
  String get notifTopicBudgets => 'Budgetar som börjar ta slut';

  @override
  String get notifTopicGoals => 'Mål och delmål';

  @override
  String get notifSummary => 'Dagens översikt';

  @override
  String get notifSummaryDetail => 'Det som är planerat, varje dag vid den här tiden';

  @override
  String get notifSnooze => 'Snooza i';

  @override
  String get notifSnoozeDetail => 'När du skjuter upp en påminnelse';

  @override
  String get notifAllDay => 'Tid för heldagsposter';

  @override
  String get notifAllDayDetail => 'Uppgifter och händelser utan tid, samt förnyelser';

  @override
  String get notifExact => 'Exakt tid';

  @override
  String get notifExactOn => 'Påminnelser ringer på minuten';

  @override
  String get notifExactOff => 'Android kan fördröja påminnelser några minuter';

  @override
  String get notifLocal =>
      'Varje påminnelse skapas på den här enheten. Inget skickas över internet.';

  @override
  String get notifJournalDetail => 'Varje dag, om du inte redan har skrivit';

  @override
  String get notifReviewDetail => 'På veckans sista dag';

  @override
  String get notifBackupDetail => '30 dagar efter den senaste';

  @override
  String get dataTitle => 'Data och säkerhetskopia';

  @override
  String get dataBackup => 'Säkerhetskopia';

  @override
  String get dataBackupCreate => 'Skapa säkerhetskopia';

  @override
  String get dataBackupPlain => 'Utan lösenord kan alla som har filen läsa den.';

  @override
  String get dataBackupSaved => 'Säkerhetskopian sparad';

  @override
  String get dataRestore => 'Återställ säkerhetskopia';

  @override
  String get dataRestoreDetail => 'Ersätter det som finns på enheten';

  @override
  String get dataRestoreParts => 'Vad ska komma tillbaka?';

  @override
  String get dataRestoreTitle => 'Återställa den här kopian?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Kopia från $date ($rows). Allt som finns i Vaelo nu ersätts.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Det som kopian från $date har för de här delarna ersätter det som finns där nu: $parts. Allt annat blir kvar som det är.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poster',
      one: '$count post',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Återställ';

  @override
  String get dataRestored => 'Säkerhetskopian återställd';

  @override
  String get dataExport => 'Exportera';

  @override
  String get dataExportDetail => 'CSV-filer för kalkylark';

  @override
  String get dataExportTasks => 'Uppgifter';

  @override
  String get dataExportHabits => 'Historik för vanor';

  @override
  String get dataExportMoney => 'Pengaposter';

  @override
  String get dataExportFocus => 'Fokuspass';

  @override
  String get dataExportSaved => 'Filen sparad';

  @override
  String get dataExportPages => 'PDF- eller textfiler';

  @override
  String get dataExportNotesPhotos =>
      'Utan bilder. En enskild anteckning kan sparas med sina bilder.';

  @override
  String get exportFormat => 'Spara som';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Ser bra ut på papper och på alla skärmar';

  @override
  String get exportText => 'Textfil';

  @override
  String get exportTextDetail => 'Bara orden, går att öppna överallt';

  @override
  String get exportNothing => 'Det finns inget att spara än.';

  @override
  String get calendarFileExport => 'Exportera kalender';

  @override
  String get calendarFileExportDetail =>
      'Händelser och öppna uppgifter för andra kalenderappar (.ics)';

  @override
  String get calendarFileImport => 'Importera kalender';

  @override
  String get calendarFileImportDetail =>
      'Lägger till händelserna och uppgifterna i en .ics-fil';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lägga till $count poster?',
      one: 'Lägga till $count post?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Det som redan finns i Vaelo blir kvar som det är.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poster finns redan och hoppas över.',
      one: '$count post finns redan och hoppas över.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count poster upprepas på ett sätt som Vaelo inte känner till. Bara deras första datum läggs till.',
      one:
          '$count post upprepas på ett sätt som Vaelo inte känner till. Bara det första datumet läggs till.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poster tillagda',
      one: '$count post tillagd',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'Det finns inget nytt i den här filen.';

  @override
  String get calendarFileError => 'Filen är ingen kalender.';

  @override
  String get dataReset => 'Börja om';

  @override
  String get dataResetAction => 'Radera alla data';

  @override
  String get dataResetDetail => 'Tömmer varje uppgift, anteckning, post och inställning';

  @override
  String get dataResetTitle => 'Radera allt?';

  @override
  String get dataResetMessage =>
      'Alla data i Vaelo tas bort från den här enheten för gott. Skapa en säkerhetskopia först om du kan behöva dem.';

  @override
  String get dataResetAgainTitle => 'Är du säker?';

  @override
  String get dataResetAgainMessage => 'Det här är sista steget. Det går inte att ångra.';

  @override
  String get dataResetConfirm => 'Radera allt';

  @override
  String get dataErrorNotJson => 'Den här filen är ingen säkerhetskopia från Vaelo.';

  @override
  String get dataErrorNewer =>
      'Kopian kommer från en nyare version av Vaelo. Uppdatera appen först.';

  @override
  String get dataErrorCorrupted => 'Kopian är skadad. Dina nuvarande data har inte ändrats.';

  @override
  String get dataErrorSave => 'Filen kunde inte sparas.';

  @override
  String get dataErrorRead => 'Filen kunde inte läsas.';

  @override
  String get dataErrorPassword => 'Det lösenordet öppnar inte den här kopian.';

  @override
  String get dataErrorTooLarge => 'Den här filen är för stor för Vaelo.';

  @override
  String get passwordField => 'Lösenord';

  @override
  String get passwordRepeat => 'Upprepa lösenordet';

  @override
  String get passwordShow => 'Visa lösenord';

  @override
  String get passwordHide => 'Dölj lösenord';

  @override
  String passwordShort(int count) {
    return 'Använd minst $count tecken';
  }

  @override
  String get passwordDiffers => 'De två lösenorden är olika';

  @override
  String get dataBackupWithPassword => 'Spara med lösenord';

  @override
  String get dataBackupWithout => 'Spara utan lösenord';

  @override
  String get dataBackupPasswordNote =>
      'Kopian öppnas bara med det här lösenordet. Ingen kan återskapa det, så förvara det säkert.';

  @override
  String get dataBackupNone => 'Ingen säkerhetskopia än';

  @override
  String dataBackupLast(String date) {
    return 'Senaste säkerhetskopian: $date';
  }

  @override
  String get autoBackup => 'Automatisk säkerhetskopia';

  @override
  String get autoBackupOff => 'Sparar en kopia varje dag i en mapp som du väljer';

  @override
  String autoBackupOn(String folder) {
    return 'Varje dag i ”$folder”. Kopior från de senaste dagarna, veckorna och månaderna sparas.';
  }

  @override
  String get autoBackupFailed => 'Den senaste kopian kunde inte sparas';

  @override
  String get autoBackupNow => 'Spara en kopia nu';

  @override
  String get autoBackupChange => 'Byt mapp eller lösenord';

  @override
  String get autoBackupStop => 'Stäng av';

  @override
  String get autoBackupStarted => 'Automatisk säkerhetskopia är på';

  @override
  String get autoBackupFolderError =>
      'Vaelo kan inte spara något i den här mappen. Välj en annan.';

  @override
  String get autoBackupToast =>
      'Den automatiska säkerhetskopian kunde inte sparas. Kontrollera mappen.';

  @override
  String get autoBackupLost =>
      'Den automatiska säkerhetskopieringen har stannat. Ställ in den igen.';

  @override
  String get dataPasswordTitle => 'Den här kopian har ett lösenord';

  @override
  String get dataPasswordOpen => 'Öppna';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Du kan ångra det här i $days dagar.';
  }

  @override
  String get dataUndoRestore => 'Ångra den senaste återställningen';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Återställd: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Det som fanns i Vaelo före återställningen kommer tillbaka och ersätter det som finns där nu.';

  @override
  String get vaultAside => 'Data som inte gick att öppna';

  @override
  String vaultAsideDetail(String day) {
    return 'Undanlagt: $day. Tryck för att försöka igen.';
  }

  @override
  String get vaultAsideTitle => 'Hämta tillbaka dessa data?';

  @override
  String get vaultAsideMessage => 'De ersätter allt som finns i Vaelo just nu.';

  @override
  String get vaultAsideFailed => 'Dessa data går fortfarande inte att öppna.';

  @override
  String get dataSamples => 'Radera exemplen';

  @override
  String get dataSamplesDetail => 'Det du själv har lagt till eller ändrat blir kvar';

  @override
  String get dataSamplesTitle => 'Radera exemplen?';

  @override
  String get dataSamplesMessage =>
      'Alla exempel du inte har ändrat raderas för gott, med de XP och märken de gav. Dina egna saker blir kvar.';

  @override
  String get dataSamplesDone => 'Exemplen raderade';

  @override
  String get searchHint => 'Sök överallt';

  @override
  String get searchIdleTitle => 'Vad letar du efter?';

  @override
  String get searchIdleMessage =>
      'Uppgifter, vanor, mål, anteckningar, händelser, pengar och dagbok på ett ställe.';

  @override
  String get searchNothingMessage => 'Prova ett annat eller kortare ord.';

  @override
  String get searchRecent => 'Senaste sökningar';

  @override
  String get searchForget => 'Rensa';

  @override
  String get widgetAllDone => 'Allt klart för i dag';

  @override
  String get widgetFree => 'Inget planerat';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saker att göra',
      one: '1 sak att göra',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Öppna Vaelo för att se din dag';

  @override
  String get lockTitle => 'Vaelo är låst';

  @override
  String get lockOpen => 'Lås upp';

  @override
  String get lockReason => 'Lås upp Vaelo';

  @override
  String get lockGone => 'Applåset är av eftersom telefonen inte längre har något skärmlås.';

  @override
  String get trashToast => 'Raderat';

  @override
  String get trashRestored => 'Tillbakahämtat';

  @override
  String get trashTitle => 'Nyligen raderat';

  @override
  String trashNote(int days) {
    return 'Du kan hämta tillbaka det i $days dagar under Data och säkerhetskopia.';
  }

  @override
  String get trashDayTaken => 'Det finns redan en sida för den här dagen. Radera den först.';

  @override
  String get trashEventGone =>
      'Händelsen som datumet hör till finns inte längre. Återställ den först.';

  @override
  String get trashEmptyAction => 'Töm';

  @override
  String get trashEmptyTitle => 'Här finns inget';

  @override
  String trashEmptyMessage(int days) {
    return 'Det du raderar finns kvar här i $days dagar innan det är borta för gott.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Raderat: $day';
  }

  @override
  String get csvDate => 'Datum';

  @override
  String get csvTitle => 'Titel';

  @override
  String get csvDone => 'Klar';

  @override
  String get csvDue => 'Slutdatum';

  @override
  String get csvPriority => 'Prioritet';

  @override
  String get csvCategory => 'Kategori';

  @override
  String get csvTags => 'Taggar';

  @override
  String get csvHabit => 'Vana';

  @override
  String get csvCount => 'Antal';

  @override
  String get csvTarget => 'Mål';

  @override
  String get csvProgress => 'Framsteg i procent';

  @override
  String get csvRating => 'Betyg';

  @override
  String get csvText => 'Text';

  @override
  String get csvType => 'Typ';

  @override
  String get csvAmount => 'Belopp';

  @override
  String get csvCurrency => 'Valuta';

  @override
  String get csvDescription => 'Beskrivning';

  @override
  String get csvStart => 'Start';

  @override
  String get csvEnd => 'Slut';

  @override
  String get csvMinutes => 'Minuter';

  @override
  String get csvTask => 'Uppgift';

  @override
  String get csvYes => 'ja';

  @override
  String get csvNo => 'nej';

  @override
  String get aboutTitle => 'Om';

  @override
  String get aboutTagline => 'Din dag, i rätt ljus.';

  @override
  String aboutVersion(String version, String build) {
    return 'Version $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo samlar uppgifter, vanor, mål, anteckningar, pengar och fokus på en lugn plats. Det fungerar utan konto och utan internet.';

  @override
  String get aboutPrivacy => 'Integritet';

  @override
  String get aboutLicenses => 'Licenser för öppen källkod';

  @override
  String get errorsTitle => 'Fellista';

  @override
  String get errorsNote =>
      'Den här listan stannar i din telefon. Den nämner bara stället i appen där något gick fel och innehåller inget som du har skrivit. Om du anmäler ett problem kan du spara den och skicka med den.';

  @override
  String get errorsEmptyTitle => 'Inga fel';

  @override
  String get errorsEmptyMessage => 'Om något går fel skrivs det ner här.';

  @override
  String get errorsClear => 'Rensa listan';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licenser',
      one: '$count licens',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Gratis och öppen källkod under MIT-licensen';

  @override
  String get creditsTitle => 'Medverkande';

  @override
  String get creditsRole => 'Utveckling';

  @override
  String creditsText(String name) {
    return 'Vaelo är designad och utvecklad av $name.';
  }

  @override
  String get creditsOpen => 'Öppna GitHub-profil';

  @override
  String get creditsFailed => 'Ingen app kunde öppna länken.';

  @override
  String get privacyTitle => 'Integritet';

  @override
  String get privacyIntro => 'Vaelo är byggd så att ditt liv förblir ditt.';

  @override
  String get privacyLocalTitle => 'Allt stannar här';

  @override
  String get privacyLocal =>
      'Dina data lagras bara på den här enheten. Inget konto, ingen server, inget moln.';

  @override
  String get privacyEncryptedTitle => 'Krypterad lagring';

  @override
  String get privacyEncrypted =>
      'Databasen är krypterad med en slumpmässig nyckel som Android Keystore skyddar.';

  @override
  String get privacyOfflineTitle => 'Ingen tillgång till internet';

  @override
  String get privacyOffline =>
      'Vaelo kan inte gå online. Ingen analys, inga annonser, ingen spårning.';

  @override
  String get privacyRemindersTitle => 'Lokala påminnelser';

  @override
  String get privacyReminders =>
      'Aviseringar skapas på din enhet och döljer sitt innehåll på låsskärmen om du har ställt in Android så. För påminnelser och widgeten sparas titlarna som visas även utanför den krypterade databasen, i en mapp som andra appar inte kan läsa.';

  @override
  String get privacyBackupTitle => 'Du bestämmer över kopior';

  @override
  String get privacyBackup =>
      'Data lämnar Vaelo bara när du skapar en säkerhetskopia, väljer en mapp för automatiska kopior eller sparar något som fil. Androids automatiska molnkopiering är avstängd för den här appen.';

  @override
  String get welcomeTitle => 'Välkommen till Vaelo';

  @override
  String get welcomeMessage =>
      'Uppgifter, vanor, mål, anteckningar, pengar och fokus. En lugn plats, helt på din telefon.';

  @override
  String get welcomeStart => 'Kom i gång';

  @override
  String get welcomePointOffline => 'Fungerar utan internet och konto';

  @override
  String get welcomePointPrivate => 'Krypterad och bara på den här enheten';

  @override
  String get welcomePointTogether => 'Allt hänger ihop i en vy';

  @override
  String get setupTitle => 'Gör den till din';

  @override
  String get setupName => 'Vad ska Vaelo kalla dig?';

  @override
  String get setupNameHint => 'Ditt namn (valfritt)';

  @override
  String get setupTheme => 'Vilket ljus föredrar du?';

  @override
  String get setupCurrency => 'Din valuta';

  @override
  String get setupContinue => 'Fortsätt';

  @override
  String get readyTitle => 'Börja när du vill';

  @override
  String get readyMessage =>
      'Börja med en tom sida, eller se dig omkring med exempeldata först.';

  @override
  String get readyFresh => 'Börja från noll';

  @override
  String get readySample => 'Utforska med exempel';

  @override
  String get readySampleNote =>
      'Du kan radera exemplen när som helst under Inställningar, Data och säkerhetskopia.';

  @override
  String get readyRestore => 'Jag har en säkerhetskopia';

  @override
  String get readyLoading => 'Förbereder din dag…';

  @override
  String get sampleHabitWalk => 'Morgonpromenad';

  @override
  String get sampleHabitRead => 'Läs 20 sidor';

  @override
  String get sampleHabitWater => 'Drick vatten';

  @override
  String get sampleHabitStrength => 'Styrketräning';

  @override
  String get sampleHabitMeditate => 'Meditera';

  @override
  String get sampleHabitPlan => 'Planera morgondagen';

  @override
  String get sampleGoalRun => 'Spring 10 kilometer';

  @override
  String get sampleGoalRunInfo => 'Bygg upp långsamt: två lätta rundor och en lång i veckan.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Lansera min portfolio';

  @override
  String get sampleGoalPortfolioInfo => 'En liten sajt med fem projekt jag är stolt över.';

  @override
  String get sampleGoalPortfolioStep1 => 'Välja fem projekt';

  @override
  String get sampleGoalPortfolioStep2 => 'Skriva fallstudierna';

  @override
  String get sampleGoalPortfolioStep3 => 'Designa startsidan';

  @override
  String get sampleGoalPortfolioStep4 => 'Bygga och testa i mobilen';

  @override
  String get sampleGoalPortfolioStep5 => 'Publicera och dela';

  @override
  String get sampleGoalTrip => 'Spara till Japan';

  @override
  String get sampleGoalTripInfo => 'Två veckor på våren: Tokyo, Kyoto och kusten.';

  @override
  String get sampleGoalPhoto => 'Gör klart fotokursen';

  @override
  String get sampleGoalPhotoStep1 => 'Ljus och komposition';

  @override
  String get sampleGoalPhotoStep2 => 'Gatufotografi';

  @override
  String get sampleGoalPhotoStep3 => 'Slutprojekt';

  @override
  String get sampleTaskSlides => 'Gör klart kvartalspresentationen';

  @override
  String get sampleTaskSlidesInfo => 'Högst tio bilder. Börja med kundens berättelse.';

  @override
  String get sampleTaskSlidesStep1 => 'Uppdatera siffrorna';

  @override
  String get sampleTaskSlidesStep2 => 'Förenkla diagrammen';

  @override
  String get sampleTaskSlidesStep3 => 'Repetera högt en gång';

  @override
  String get sampleTaskInbox => 'Svara på tre viktiga mejl';

  @override
  String get sampleTaskStandup => 'Avstämning med teamet';

  @override
  String get sampleTaskCase => 'Skriv den andra fallstudien';

  @override
  String get sampleTaskGroceries => 'Veckohandla';

  @override
  String get sampleTaskPlants => 'Vattna växterna';

  @override
  String get sampleTaskCall => 'Ring mormor';

  @override
  String get sampleTaskDentist => 'Boka bilbesiktningen';

  @override
  String get sampleTaskBill => 'Skicka fakturan';

  @override
  String get sampleTaskHero => 'Skissa portfolions startsida';

  @override
  String get sampleTaskShoes => 'Köp nya löparskor';

  @override
  String get sampleTaskHotel => 'Jämför hotell i Kyoto';

  @override
  String get sampleTaskReport => 'Läs igenom teamets rapport';

  @override
  String get sampleTaskPassport => 'Förnya passet';

  @override
  String get samplePast1 => 'Förbered mötesagendan';

  @override
  String get samplePast2 => 'Städa skrivbordet på datorn';

  @override
  String get samplePast3 => 'Betala elräkningen';

  @override
  String get samplePast4 => 'Disponera blogginlägget';

  @override
  String get samplePast5 => 'Laga kökslampan';

  @override
  String get samplePast6 => 'Säkerhetskopiera bilderna';

  @override
  String get samplePast7 => 'Skicka feedback till designteamet';

  @override
  String get samplePast8 => 'Hämta paketet';

  @override
  String get samplePast9 => 'Planera helgutflykten';

  @override
  String get samplePast10 => 'Uppdatera projektets tidsplan';

  @override
  String get samplePast11 => 'Städa arbetsplatsen';

  @override
  String get samplePast12 => 'Lär dig tio nya ord';

  @override
  String get samplePast13 => 'Gör lunch till i morgon';

  @override
  String get samplePast14 => 'Skriv versionsinformationen';

  @override
  String get samplePast15 => 'Lämna tillbaka biblioteksböckerna';

  @override
  String get samplePast16 => 'Stretcha i tio minuter';

  @override
  String get sampleTagDeep => 'djupt arbete';

  @override
  String get sampleTagQuick => 'snabbt';

  @override
  String get sampleTagTravel => 'resa';

  @override
  String get sampleTagKitchen => 'kök';

  @override
  String get sampleNoteKyotoTitle => 'Kyoto på fyra dagar';

  @override
  String get sampleNoteKyoto =>
      'Börja tidigt\n• Fushimi Inari före åtta\n• Te i Uji på dag två\n• Lämna en eftermiddag utan plan\nDe tysta gatorna bakom templen är det bästa.';

  @override
  String get sampleNoteIdeasTitle => 'Idéer till portfolion';

  @override
  String get sampleNoteIdeas =>
      'Visa processen, inte bara resultatet.\nEn sida per projekt, en mening som förklarar varför det var viktigt.';

  @override
  String get sampleNoteMarketTitle => 'Helgmarknad';

  @override
  String get sampleNoteMarket1 => 'Tomater';

  @override
  String get sampleNoteMarket2 => 'Färsk basilika';

  @override
  String get sampleNoteMarket3 => 'Surdegsbröd';

  @override
  String get sampleNoteMarket4 => 'Oliver';

  @override
  String get sampleNotePastaTitle => 'Citronpasta';

  @override
  String get sampleNotePasta =>
      'Skalet först, saften sist. Spara en kopp av pastavattnet och gör klart allt i pannan.';

  @override
  String get sampleNoteBooksTitle => 'Böcker att läsa';

  @override
  String get sampleNoteBooks1 => 'En roman vid havet';

  @override
  String get sampleNoteBooks2 => 'Något om arkitektur';

  @override
  String get sampleNoteBooks3 => 'Essäer till tåget';

  @override
  String get sampleNoteMeetingTitle => 'Workshop med teamet';

  @override
  String get sampleNoteMeeting =>
      'Beslut\n• Släpp den nya introduktionen först\n• Testa med fem personer före månadens slut';

  @override
  String get sampleNoteQuoteTitle => 'Värt att minnas';

  @override
  String get sampleNoteQuote => 'Klarhet kommer av att göra, inte av att tänka på att göra.';

  @override
  String get sampleMoneySalary => 'Lön';

  @override
  String get sampleMoneyFreelance => 'Logotypdesign';

  @override
  String get sampleMoneyRent => 'Hyra';

  @override
  String get sampleMoneyMarket => 'Bondens marknad';

  @override
  String get sampleMoneySupermarket => 'Mataffär';

  @override
  String get sampleMoneyTrain => 'Tågbiljett';

  @override
  String get sampleMoneyFuel => 'Bränsle';

  @override
  String get sampleMoneyCoffee => 'Fika med en vän';

  @override
  String get sampleMoneyDinner => 'Middag ute';

  @override
  String get sampleMoneyLunch => 'Lunch på hörnet';

  @override
  String get sampleMoneyCinema => 'Bio';

  @override
  String get sampleMoneyBooks => 'Bokhandel';

  @override
  String get sampleMoneyPharmacy => 'Apotek';

  @override
  String get sampleMoneyShoes => 'Vinterjacka';

  @override
  String get sampleSubMusic => 'Musikstreaming';

  @override
  String get sampleSubCloud => 'Molnlagring';

  @override
  String get sampleSubGym => 'Klättergym';

  @override
  String get sampleSubMagazine => 'Designtidning';

  @override
  String get sampleAccountBank => 'Lönekonto';

  @override
  String get sampleAccountCash => 'Kontanter';

  @override
  String get sampleAccountSavings => 'Sparpengar';

  @override
  String get sampleEventDinner => 'Middag med Maya';

  @override
  String get sampleEventDinnerPlace => 'Lilla Trädgården';

  @override
  String get sampleEventWorkshop => 'Workshop med teamet';

  @override
  String get sampleEventWorkshopPlace => 'Rum 4';

  @override
  String get sampleEventDentist => 'Tandläkare';

  @override
  String get sampleEventTrip => 'Helg i fjällen';

  @override
  String get sampleEventConcert => 'Utomhuskonsert';

  @override
  String get sampleDay1 => 'Kaffe i solen innan någon annan var vaken.';

  @override
  String get sampleDay2 => 'Presentationen gick bättre än väntat.';

  @override
  String get sampleDay3 => 'Ett långt samtal med en gammal vän.';

  @override
  String get sampleDay4 => 'Hittade felet som stört oss i en vecka.';

  @override
  String get sampleDay5 => 'Lagade något nytt, och det blev bra.';

  @override
  String get sampleDay6 => 'Sprang längre än någonsin.';

  @override
  String get sampleDay7 => 'En kväll helt utan skärmar.';

  @override
  String get sampleDay8 => 'Någon tackade mig för en liten sak jag hade glömt.';

  @override
  String get sampleDay9 => 'Första sidan i en riktigt bra bok.';

  @override
  String get sampleDay10 => 'Regn mot fönstret och ingenstans att vara.';

  @override
  String get sampleReflection1 =>
      'Lugn dag. Jag märkte att jag arbetar bättre när telefonen ligger i ett annat rum.';

  @override
  String get sampleReflection2 =>
      'För många möten, men promenaden hem satte allt på plats igen.';

  @override
  String get sampleReflection3 =>
      'Jag vill hålla morgnarna långsamma. De avgör hur resten blir.';

  @override
  String get sampleAnswer1 => 'Att det fanns tillräckligt med tid i dag.';

  @override
  String get sampleAnswer2 => 'Att börja är det mesta av jobbet.';

  @override
  String get sampleWin1 => 'Höll promenadsviten och blev klar med presentationen.';

  @override
  String get sampleWin2 => 'Tre kvällar av riktigt fokus på portfolion.';

  @override
  String get sampleLesson1 => 'Planera färre saker på måndagar.';

  @override
  String get sampleLesson2 => 'Fokus på morgonen, möten på eftermiddagen.';

  @override
  String get sampleIntention1 => 'Gör klart den andra fallstudien';

  @override
  String get sampleIntention2 => 'Två löprundor och en lång promenad';

  @override
  String get sampleIntention3 => 'En kväll offline';
}

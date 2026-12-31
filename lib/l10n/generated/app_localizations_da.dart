// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Luk';

  @override
  String get commonBack => 'Tilbage';

  @override
  String get commonCancel => 'Annuller';

  @override
  String get commonSave => 'Gem';

  @override
  String get commonDone => 'Færdig';

  @override
  String get commonDelete => 'Slet';

  @override
  String get commonEdit => 'Rediger';

  @override
  String get commonClear => 'Ryd';

  @override
  String get commonUndo => 'Fortryd';

  @override
  String get commonRedo => 'Gentag';

  @override
  String get commonAdd => 'Tilføj';

  @override
  String get tasksDuplicate => 'Dupliker';

  @override
  String get commonNone => 'Ingen';

  @override
  String get commonAll => 'Alle';

  @override
  String get commonMore => 'Flere muligheder';

  @override
  String get commonSearch => 'Søg';

  @override
  String get commonFilter => 'Filtrer';

  @override
  String get commonLoading => 'Indlæser';

  @override
  String get commonSeeAll => 'Vis alle';

  @override
  String get commonOff => 'Fra';

  @override
  String get commonOn => 'Til';

  @override
  String get commonDecrease => 'Mindre';

  @override
  String get commonIncrease => 'Mere';

  @override
  String get commonRequired => 'Feltet skal udfyldes';

  @override
  String get commonDiscardTitle => 'Kassér ændringerne?';

  @override
  String get commonDiscardMessage => 'Det, du har ændret her, bliver ikke gemt.';

  @override
  String get commonDiscard => 'Kassér';

  @override
  String get commonNoResults => 'Intet fundet';

  @override
  String get commonNoResultsMessage => 'Prøv et andet ord eller færre filtre.';

  @override
  String get errorTitle => 'Det lykkedes ikke';

  @override
  String get errorMessage => 'Dine data er i sikkerhed på denne enhed. Prøv igen.';

  @override
  String get errorRetry => 'Prøv igen';

  @override
  String get vaultTitle => 'Vaelo kan ikke åbne dine data';

  @override
  String get vaultMessage =>
      'Nøglen, der beskytter dine data, kunne ikke læses. Intet er slettet. Det hjælper ofte at genstarte telefonen.';

  @override
  String get vaultMessageKeyGone =>
      'Nøglen, der beskytter dine data, findes ikke længere, så ingen kan åbne disse data. Kun en sikkerhedskopi kan bringe dem tilbage.';

  @override
  String get vaultMessageFull =>
      'Der er ikke mere plads på telefonen. Intet er slettet. Frigør lidt plads, og prøv igen.';

  @override
  String get vaultMessageUpgrade =>
      'Dine data kunne ikke gøres klar til denne version af Vaelo. De er der stadig, præcis som de var. Genstart telefonen, og prøv igen.';

  @override
  String get vaultMessageOther =>
      'Noget gik galt, da dine data skulle åbnes. Intet er slettet. Det hjælper ofte at genstarte telefonen.';

  @override
  String get vaultRetry => 'Prøv igen';

  @override
  String get saveFailed => 'Det kunne ikke gemmes. Prøv igen.';

  @override
  String get saveRetrying => 'Ikke gemt endnu. Vaelo bliver ved med at prøve.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tekster, der ikke var gemt, er nu noter.',
      one: 'En tekst, der ikke var gemt, er nu en note.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'De data, der ikke kan åbnes, slettes og erstattes af kopien fra $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'De data, der ikke kan åbnes, lægges til side i $days dage og erstattes af kopien fra $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'De data, der ikke kan åbnes, slettes for altid, og Vaelo starter tomt.';

  @override
  String vaultResetAside(int days) {
    return 'De data, der ikke kan åbnes, lægges til side i $days dage, og Vaelo starter tomt. Under Indstillinger → Data og sikkerhedskopi kan du prøve at åbne dem igen.';
  }

  @override
  String get dayToday => 'I dag';

  @override
  String get dayTomorrow => 'I morgen';

  @override
  String get dayYesterday => 'I går';

  @override
  String get dayNextWeek => 'Næste uge';

  @override
  String get timeAllDay => 'Hele dagen';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes min.');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds sek.');
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours t.');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours t.');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes min.');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => 'Vælg en dato';

  @override
  String get pickerTime => 'Vælg et tidspunkt';

  @override
  String get pickerHour => 'Time';

  @override
  String get pickerMinute => 'Minut';

  @override
  String pickerUseTime(String time) {
    return 'Brug $time';
  }

  @override
  String get pickerPreviousMonth => 'Forrige måned';

  @override
  String get pickerNextMonth => 'Næste måned';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Ikon $_temp0';
  }

  @override
  String get hueDawn => 'Morgenorange';

  @override
  String get hueTide => 'Havgrøn';

  @override
  String get hueGold => 'Guld';

  @override
  String get hueSky => 'Himmelblå';

  @override
  String get hueLeaf => 'Løvgrøn';

  @override
  String get hueRose => 'Rosa';

  @override
  String get hueIris => 'Irisviolet';

  @override
  String get hueClay => 'Ler';

  @override
  String get navToday => 'I dag';

  @override
  String get navTasks => 'Opgaver';

  @override
  String get navHabits => 'Vaner';

  @override
  String get navSpaces => 'Områder';

  @override
  String get navCreate => 'Opret noget nyt';

  @override
  String get moduleCalendar => 'Kalender';

  @override
  String get moduleGoals => 'Mål';

  @override
  String get moduleNotes => 'Noter';

  @override
  String get moduleFinance => 'Penge';

  @override
  String get moduleFocus => 'Fokus';

  @override
  String get moduleJournal => 'Dagbog';

  @override
  String get moduleReview => 'Ugens tilbageblik';

  @override
  String get moduleAchievements => 'Bedrifter';

  @override
  String get moduleTimeline => 'Livslinje';

  @override
  String get moduleStatistics => 'Statistik';

  @override
  String get moduleSettings => 'Indstillinger';

  @override
  String get categoryPersonal => 'Privat';

  @override
  String get categoryWork => 'Arbejde';

  @override
  String get categoryHome => 'Hjem';

  @override
  String get categoryErrands => 'Ærinder';

  @override
  String get categoryStudy => 'Studie';

  @override
  String get categoryHealth => 'Helbred';

  @override
  String get categoryMind => 'Sind';

  @override
  String get categoryMovement => 'Bevægelse';

  @override
  String get categoryGrowth => 'Udvikling';

  @override
  String get categoryCareer => 'Karriere';

  @override
  String get categoryWellbeing => 'Velvære';

  @override
  String get categoryLearning => 'Læring';

  @override
  String get categoryFinances => 'Økonomi';

  @override
  String get categoryRelationships => 'Relationer';

  @override
  String get categoryIdeas => 'Idéer';

  @override
  String get categoryReference => 'Opslag';

  @override
  String get categoryGroceries => 'Dagligvarer';

  @override
  String get categoryHousing => 'Bolig';

  @override
  String get categoryTransport => 'Transport';

  @override
  String get categoryDining => 'Spise ude';

  @override
  String get categoryLeisure => 'Fritid';

  @override
  String get categoryShopping => 'Shopping';

  @override
  String get categorySubscriptions => 'Abonnementer';

  @override
  String get categorySalary => 'Løn';

  @override
  String get categoryFreelance => 'Freelance';

  @override
  String get categoryGifts => 'Gaver';

  @override
  String get categoryOtherIncome => 'Anden indtægt';

  @override
  String get categoryNone => 'Ingen kategori';

  @override
  String get categoryField => 'Kategori';

  @override
  String get categoryNew => 'Ny kategori';

  @override
  String get categoryEdit => 'Rediger kategori';

  @override
  String get categoryName => 'Navn';

  @override
  String get categoryNameHint => 'For eksempel Have';

  @override
  String get categoryColor => 'Farve';

  @override
  String get categoryIcon => 'Ikon';

  @override
  String get categoryDeleteTitle => 'Slet denne kategori?';

  @override
  String get categoryDeleteMessage =>
      'Det, der ligger i den, bliver og mister bare kategorien. Et budget for den fjernes.';

  @override
  String get categoriesTitle => 'Kategorier';

  @override
  String get categoriesTasks => 'Opgaver';

  @override
  String get categoriesHabits => 'Vaner';

  @override
  String get categoriesGoals => 'Mål';

  @override
  String get categoriesNotes => 'Noter';

  @override
  String get reminderField => 'Påmindelse';

  @override
  String get reminderAdd => 'Tilføj et tidspunkt';

  @override
  String get reminderNone => 'Ingen påmindelse';

  @override
  String get reminderAtTime => 'På tidspunktet';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutter før',
      one: '$minutes minut før',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours timer før',
      one: '$hours time før',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dage før',
      one: '$days dag før',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Tillad notifikationer?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo skal bruge din tilladelse for at minde dig om ting. Påmindelser laves kun på denne enhed.';

  @override
  String get reminderPermissionAllow => 'Tillad';

  @override
  String get reminderBlocked =>
      'Notifikationer fra Vaelo er blokeret i Androids indstillinger.';

  @override
  String get reminderOpenSettings => 'Åbn indstillinger';

  @override
  String get tagsField => 'Tags';

  @override
  String get tagsHint => 'Tilføj et tag';

  @override
  String tagsRemove(String name) {
    return 'Fjern tagget $name';
  }

  @override
  String get tagsEmptyTitle => 'Ingen tags endnu';

  @override
  String get tagsEmptyMessage => 'Tags, som du giver opgaver og noter, samles her.';

  @override
  String get tagsPageDetail => 'Omdøb, saml eller fjern dem';

  @override
  String get tagsEdit => 'Rediger tag';

  @override
  String tagsMerge(String name) {
    return 'Saml med #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Alt med #$tag får #$name i stedet.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Fjern #$name overalt?';
  }

  @override
  String get tagsRemoveMessage => 'Selve opgaverne og noterne bliver.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opgaver',
      one: '$count opgave',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Det er her ikke længere';

  @override
  String get commonMissingMessage =>
      'Det er måske blevet slettet. Gå tilbage for at se alt det andet.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Frist: $when';
  }

  @override
  String get notifyHabitBody => 'Et lille skridt tæller også. Begynd, når du har lyst.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Din stime på $days dage venter på i dag.',
      one: 'Din stime på $days dag venter på i dag.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name fornyes snart';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Budgettet er nået';

  @override
  String get notifyBudgetCloseTitle => 'Budgettet er næsten brugt op';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: $spent af $budget brugt denne måned.';
  }

  @override
  String get notifyFocusDoneTitle => 'Fokusrunden er slut';

  @override
  String get notifyFocusDoneBody => 'Godt gået. Tid til en pause.';

  @override
  String get notifyBreakDoneTitle => 'Pausen er slut';

  @override
  String get notifyBreakDoneBody => 'Klar til næste runde?';

  @override
  String get notifyFocusRunning => 'Fokuserer';

  @override
  String get notifyBreakRunning => 'Pause i gang';

  @override
  String get notifyFocusLiveBody => 'Tryk for at vende tilbage til Vaelo.';

  @override
  String get channelTasks => 'Påmindelser om opgaver';

  @override
  String get channelHabits => 'Påmindelser om vaner';

  @override
  String get channelEvents => 'Påmindelser om begivenheder';

  @override
  String get channelSubscriptions => 'Fornyelse af abonnementer';

  @override
  String get channelFocus => 'Fokus og pauser';

  @override
  String get channelFocusLive => 'Timer i gang';

  @override
  String get channelBudgets => 'Budgetadvarsler';

  @override
  String get channelJournal => 'Påmindelse om dagbogen';

  @override
  String get channelReview => 'Påmindelse om ugens tilbageblik';

  @override
  String get channelBackup => 'Påmindelse om sikkerhedskopi';

  @override
  String get channelGoals => 'Påmindelser om mål';

  @override
  String get channelSummary => 'Dagens overblik';

  @override
  String get notifyActionDone => 'Færdig';

  @override
  String notifyActionSnooze(String time) {
    return 'Om $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name kommer snart';
  }

  @override
  String get notifyJournalTitle => 'Hvordan var din dag?';

  @override
  String get notifyJournalBody => 'Et par ord i dagbogen er nok.';

  @override
  String get notifyReviewTitle => 'Tid til at se tilbage';

  @override
  String get notifyReviewBody => 'Din uge er klar til sit tilbageblik.';

  @override
  String get notifyBackupTitle => 'Tid til en sikkerhedskopi';

  @override
  String get notifyBackupNever => 'Du har ingen sikkerhedskopi endnu.';

  @override
  String notifyBackupLast(String date) {
    return 'Din seneste sikkerhedskopi er fra $date.';
  }

  @override
  String get notifySummaryTitle => 'Din dag';

  @override
  String get notifyHidden => 'Åbn Vaelo for at se det.';

  @override
  String get tasksTitle => 'Opgaver';

  @override
  String get tasksViewToday => 'I dag';

  @override
  String get tasksViewUpcoming => 'Kommende';

  @override
  String get tasksViewOverdue => 'Forsinkede';

  @override
  String get tasksViewAll => 'Åbne';

  @override
  String get tasksViewDone => 'Færdige';

  @override
  String get tasksSearchHint => 'Søg i opgaver, tags og trin';

  @override
  String get tasksQuickAdd => 'Tilføj en opgave til i dag';

  @override
  String get tasksQuickAddAny => 'Tilføj en opgave';

  @override
  String tasksQuickHelp(String time) {
    return 'Skriv en dag som “i morgen”, en rytme som “hver mandag”, et tidspunkt som $time, #ord for et tag eller !, !! og !!! for prioriteten';
  }

  @override
  String get tasksQuickDays =>
      'hver, sidste, næste, forrige, god |  | i dag, idag | i morgen, imorgen | i overmorgen, overmorgen | mandag, på mandag | tirsdag, på tirsdag | onsdag, på onsdag | torsdag, på torsdag | fredag, på fredag | lørdag, på lørdag | søndag, på søndag';

  @override
  String get tasksQuickRepeats =>
      'hver dag, dagligt | hver uge, ugentligt | hver måned, månedligt | hvert år, årligt | hver hverdag, alle hverdage | hver mandag | hver tirsdag | hver onsdag | hver torsdag | hver fredag | hver lørdag | hver søndag | hver # dage, hver # dag | hver # uger, hver # uge | hver # måneder, hver # måned';

  @override
  String tasksQuickAdded(String day) {
    return 'Opgave tilføjet: $day';
  }

  @override
  String get tasksNew => 'Ny opgave';

  @override
  String get tasksEdit => 'Rediger opgave';

  @override
  String get tasksFieldTitle => 'Titel';

  @override
  String get tasksFieldTitleHint => 'Hvad skal gøres?';

  @override
  String get tasksFieldDescription => 'Beskrivelse';

  @override
  String get tasksFieldDescriptionHint => 'Detaljer, links, sammenhæng';

  @override
  String get tasksFieldPriority => 'Prioritet';

  @override
  String get tasksFieldDue => 'Frist';

  @override
  String get tasksFieldTime => 'Tidspunkt';

  @override
  String get tasksFieldRepeat => 'Gentag';

  @override
  String get tasksFieldGoal => 'Mål';

  @override
  String get tasksFieldSteps => 'Trin';

  @override
  String get tasksNoGoal => 'Ikke knyttet til et mål';

  @override
  String get tasksNoDate => 'Ingen dato';

  @override
  String get tasksNoTime => 'Når som helst';

  @override
  String get tasksStepHint => 'Tilføj et trin';

  @override
  String get tasksStepRemove => 'Fjern trin';

  @override
  String get tasksPriorityNone => 'Ingen';

  @override
  String get tasksPriorityLow => 'Lav';

  @override
  String get tasksPriorityMedium => 'Mellem';

  @override
  String get tasksPriorityHigh => 'Høj';

  @override
  String tasksPriorityLabel(String level) {
    return 'Prioritet: $level';
  }

  @override
  String get tasksRepeatNever => 'Gentages ikke';

  @override
  String get tasksRepeatDaily => 'Hver dag';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Hver $count. dag');
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Hver uge';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Hver $count. uge');
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Hver måned';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hver $count. måned',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Hvert år';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Hvert $count. år');
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule: $days';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(nth, {
      'first': 'første $name',
      'second': 'anden $name',
      'third': 'tredje $name',
      'fourth': 'fjerde $name',
      'other': 'sidste $name',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return 'Den $day.';
  }

  @override
  String get tasksRepeatFromDone => 'efter fuldførelse';

  @override
  String get tasksRepeatUnitDay => 'Dag';

  @override
  String get tasksRepeatUnitWeek => 'Uge';

  @override
  String get tasksRepeatUnitMonth => 'Måned';

  @override
  String get tasksRepeatUnitYear => 'År';

  @override
  String get tasksRepeatEvery => 'Interval';

  @override
  String get tasksRepeatWeekdays => 'På disse dage';

  @override
  String get tasksRepeatWhichDay => 'Hvilken dag';

  @override
  String get tasksRepeatAfterDone => 'Tæl fra fuldførelsen';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'Den næste dato følger den dag, du bliver færdig, ikke den planlagte.';

  @override
  String get tasksRepeatEndDate => 'Indtil en dato';

  @override
  String get tasksRepeatEndTimes => 'Et antal gange';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gange',
      one: 'Én gang',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Gentag ikke';

  @override
  String get tasksComplete => 'Markér som færdig';

  @override
  String get tasksReopen => 'Åbn igen';

  @override
  String get tasksCompletedToast => 'Færdig. Godt gået.';

  @override
  String tasksCompletedNext(String day) {
    return 'Færdig. Næste gang: $day';
  }

  @override
  String get tasksPostponedToast => 'Flyttet til i morgen';

  @override
  String get tasksDeleteTitle => 'Slet denne opgave?';

  @override
  String tasksSkippedToast(String day) {
    return 'Sprunget over. Næste gang: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Ikke mere for i dag';

  @override
  String get tasksEmptyTodayMessage => 'Nyd pladsen, eller planlæg noget småt.';

  @override
  String get tasksEmptyUpcomingTitle => 'Vejen ligger åben';

  @override
  String get tasksEmptyUpcomingMessage => 'Opgaver med en senere dato venter her.';

  @override
  String get tasksEmptyOverdueTitle => 'Alt er på plads';

  @override
  String get tasksEmptyOverdueMessage => 'Ingen opgaver har overskredet fristen.';

  @override
  String get tasksEmptyUndatedTitle => 'Alle opgaver har en dato';

  @override
  String get tasksEmptyUndatedMessage =>
      'Ideer og opgaver til en dag engang venter her uden dato.';

  @override
  String get tasksEmptyAllTitle => 'Begynd med én opgave';

  @override
  String get tasksEmptyAllMessage =>
      'Skriv det ned, du tænker på. Detaljerne kan komme senere.';

  @override
  String get tasksEmptyDoneTitle => 'Intet afsluttet endnu';

  @override
  String get tasksEmptyDoneMessage => 'Færdige opgaver samles her.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done af $total trin';
  }

  @override
  String get tasksDetail => 'Opgave';

  @override
  String tasksCompletedOn(String day) {
    return 'Færdig: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Oprettet: $day';
  }

  @override
  String get tasksStartFocus => 'Fokusér på dette';

  @override
  String get tasksFilterTitle => 'Sortér og filtrer';

  @override
  String get tasksFilterReset => 'Nulstil filtre';

  @override
  String filterRemove(String name) {
    return 'Fjern filter: $name';
  }

  @override
  String get tasksSavedFilters => 'Gemte filtre';

  @override
  String get tasksFilterName => 'Gem dette filter som…';

  @override
  String get tasksChange => 'Skift';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opgaver ændret',
      one: '$count opgave ændret',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Anslået tid';

  @override
  String get tasksNoPlanned => 'Intet skøn';

  @override
  String get tasksSwipePostpone => 'Udskyd';

  @override
  String get tasksSwipeMove => 'Vælg en anden dag';

  @override
  String get tasksSort => 'Sortér efter';

  @override
  String get tasksSortOwn => 'Min egen rækkefølge';

  @override
  String get tasksSortDue => 'Frist';

  @override
  String get tasksSortPriority => 'Prioritet';

  @override
  String get tasksSortTitle => 'Titel';

  @override
  String get tasksSortNewest => 'Nyeste først';

  @override
  String get tasksSelect => 'Vælg opgaver';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count valgt');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Vælg alle';

  @override
  String get tasksMove => 'Flyt';

  @override
  String tasksMovedTo(String day) {
    return 'Ny dato: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opgaver klaret',
      one: '$count opgave klaret',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slet $count opgaver?',
      one: 'Slet $count opgave?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Forsinket';

  @override
  String get habitsTitle => 'Vaner';

  @override
  String get habitsNew => 'Ny vane';

  @override
  String get habitsEdit => 'Rediger vane';

  @override
  String get habitsDetail => 'Vane';

  @override
  String habitsProgressToday(String done, String total) {
    return '$done af $total gjort';
  }

  @override
  String get habitsAllDone => 'Alle vaner er klaret. Smukt.';

  @override
  String get habitsKeepGoing => 'Ét lille skridt ad gangen.';

  @override
  String get habitsNoneDue => 'Intet planlagt for denne dag.';

  @override
  String get habitsEmptyTitle => 'Lad din første vane gro';

  @override
  String get habitsEmptyMessage =>
      'Vælg noget så småt, at du kan gøre det selv på din værste dag.';

  @override
  String get habitsFieldName => 'Navn';

  @override
  String get habitsFieldNameHint => 'For eksempel Læs 10 sider';

  @override
  String get habitsFieldDescription => 'Hvorfor det betyder noget';

  @override
  String get habitsFieldDescriptionHint => 'En grund til at vende tilbage';

  @override
  String get habitsFieldSchedule => 'Hvor ofte';

  @override
  String get habitsFieldTarget => 'Gange om dagen';

  @override
  String get habitsFieldUnit => 'Enhed';

  @override
  String get habitsFieldUnitHint => 'glas, minutter, sider …';

  @override
  String get habitsReachTarget => 'Fyld op til målet';

  @override
  String get habitsFocusMinutes => 'Fokus tæller i minutter';

  @override
  String get habitsFocusMinutesDetail =>
      'En fokusrunde tæller med sine minutter. Ellers tæller den én gang.';

  @override
  String get habitsFieldStart => 'Startdato';

  @override
  String get habitsFieldReminder => 'Daglig påmindelse';

  @override
  String get habitsFieldColor => 'Farve';

  @override
  String get habitsFieldIcon => 'Ikon';

  @override
  String get habitsScheduleDaily => 'Dagligt';

  @override
  String get habitsScheduleWeekdays => 'Dage';

  @override
  String get habitsSchedulePerWeek => 'Ugentligt';

  @override
  String get habitsScheduleInterval => 'Andet';

  @override
  String get habitsScheduleTimesPerWeek => 'Gange om ugen';

  @override
  String get habitsScheduleEveryDays => 'Dage imellem';

  @override
  String get habitsLabelDaily => 'Hver dag';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gange om ugen',
      one: 'Én gang om ugen',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Hver $count. dag');
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'I weekenden';

  @override
  String get habitsLabelWorkdays => 'På hverdage';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dage',
      one: '$count dag',
      zero: 'Ingen stime endnu',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uger',
      one: '$count uge',
      zero: 'Ingen stime endnu',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Nuværende stime';

  @override
  String get habitsStatBest => 'Bedste stime';

  @override
  String get habitsStatMonth => 'Seneste 30 dage';

  @override
  String get habitsStatWeek => 'Denne uge';

  @override
  String get habitsStatTotal => 'I alt';

  @override
  String get habitsHistoryHint => 'Tryk på en tidligere dag for at ændre den.';

  @override
  String get habitsWeeklyChart => 'Resultat pr. uge';

  @override
  String get habitsWeeklyChartLabel => 'Andel gennemført for hver af de seneste uger';

  @override
  String habitsMark(String name) {
    return 'Markér $name som gjort';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: $done af $total i dag. Tilføj én';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: $done af $total i dag. Skift antallet';
  }

  @override
  String habitsUnmark(String name) {
    return 'Ryd $name for denne dag';
  }

  @override
  String get habitsArchive => 'Arkivér';

  @override
  String get habitsRestore => 'Gendan';

  @override
  String get habitsArchived => 'Arkiverede vaner';

  @override
  String get habitsArchivedToast => 'Vanen er arkiveret';

  @override
  String get habitsRestoredToast => 'Vanen er gendannet';

  @override
  String get habitsArchivedEmpty => 'Ingen arkiverede vaner';

  @override
  String get habitsArchivedEmptyMessage =>
      'Vaner, du arkiverer, hviler her med deres historik.';

  @override
  String get habitsDeleteTitle => 'Slet denne vane?';

  @override
  String get habitsDeleteMessage =>
      'Hele historikken slettes også. Arkivér den i stedet for at beholde den.';

  @override
  String get habitsDone => 'Gjort';

  @override
  String get habitsNotDone => 'Ikke gjort';

  @override
  String habitsWeekOf(String day) {
    return 'Ugen fra $day';
  }

  @override
  String get habitsReorder => 'Skift rækkefølge';

  @override
  String habitsPausedUntil(String day) {
    return 'På pause til og med $day';
  }

  @override
  String get habitsPauseTitle => 'Hvor længe vil du holde pause?';

  @override
  String get habitsPauseOpen => 'Indtil jeg genoptager den';

  @override
  String get habitsPauseDetail => 'Din stime bliver, som den er';

  @override
  String get goalsTitle => 'Mål';

  @override
  String get goalsNew => 'Nyt mål';

  @override
  String get goalsEdit => 'Rediger mål';

  @override
  String get goalsDetail => 'Mål';

  @override
  String get goalsActive => 'Aktive';

  @override
  String get goalsCompleted => 'Nået';

  @override
  String get goalsShortTerm => 'Kort sigt';

  @override
  String get goalsLongTerm => 'Lang sigt';

  @override
  String get goalsEmptyTitle => 'Sæt navn på din næste top';

  @override
  String get goalsEmptyMessage => 'Sæt et mål, del det op i milepæle, og se det rykke.';

  @override
  String get goalsEmptyCompletedTitle => 'Dit arkiv venter';

  @override
  String get goalsEmptyCompletedMessage => 'Mål, du når, bliver gemt her.';

  @override
  String get goalsFieldTitle => 'Titel';

  @override
  String get goalsFieldTitleHint => 'For eksempel Løbe et halvmaraton';

  @override
  String get goalsFieldDescription => 'Beskrivelse';

  @override
  String get goalsFieldDescriptionHint => 'Hvad er anderledes, når du er fremme?';

  @override
  String get goalsFieldHorizon => 'Tidshorisont';

  @override
  String get goalsFieldStart => 'Start';

  @override
  String get goalsFieldEnd => 'Måldato';

  @override
  String get goalsFieldNoEnd => 'Uden slutdato';

  @override
  String get goalsFieldTracking => 'Mål fremgang med';

  @override
  String get goalsFieldTarget => 'Målværdi';

  @override
  String get goalsFieldUnit => 'Enhed';

  @override
  String get goalsFieldUnitHint => 'km, sider, …';

  @override
  String get goalsFieldMilestones => 'Milepæle';

  @override
  String get goalsTrackMilestones => 'Milepæle';

  @override
  String get goalsTrackTasks => 'Opgaver';

  @override
  String get goalsTrackValue => 'Et tal';

  @override
  String get goalsMilestoneHint => 'Tilføj en milepæl';

  @override
  String get goalsMilestoneRemove => 'Fjern milepæl';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done af $total milepæle';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done af $total opgaver';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value af $target';
  }

  @override
  String get goalsTargetInvalid => 'Skriv et tal over nul';

  @override
  String get goalsEndBeforeStart => 'Måldatoen ligger før starten';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dage tilbage',
      one: '$days dag tilbage',
      zero: 'Sidste dag i dag',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dage over tiden',
      one: '$days dag over tiden',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Opdater værdi';

  @override
  String get goalsCurrentValue => 'Nuværende værdi';

  @override
  String get goalsComplete => 'Fuldfør mål';

  @override
  String get goalsReopen => 'Åbn målet igen';

  @override
  String goalsCompletedOn(String day) {
    return 'Nået: $day';
  }

  @override
  String get goalsReadyTitle => 'Du klarede det';

  @override
  String get goalsReadyMessage => 'Alt er gjort. Fuldfør målet for at beholde det i arkivet.';

  @override
  String get goalsLinkedTasks => 'Tilknyttede opgaver';

  @override
  String get goalsAddTask => 'Tilføj opgave';

  @override
  String get goalsNoTasks => 'Ingen opgaver endnu. Tilføj næste skridt.';

  @override
  String get goalsNoMilestones => 'Ingen milepæle endnu. Rediger målet for at tilføje nogle.';

  @override
  String get goalsChart => 'Fremgang over tid';

  @override
  String get goalsDeleteTitle => 'Slet dette mål?';

  @override
  String get goalsDeleteMessage => 'Dets milepæle slettes. Tilknyttede opgaver bliver.';

  @override
  String get goalsCelebrate => 'Målet er nået. Det krævede karakter.';

  @override
  String get goalsLinkedHabits => 'Tilknyttede vaner';

  @override
  String get goalsNoHabits =>
      'Tilknyt vaner, når du redigerer dem, så tæller hver fuldført dag her.';

  @override
  String get goalsTargetSame => 'Start og mål kan ikke være ens';

  @override
  String get goalsFieldTimes => 'Fuldførte dage at nå';

  @override
  String get goalsHabitsHint => 'Hver dag, du fuldfører en tilknyttet vane, tæller som én.';

  @override
  String get goalsFieldStartValue => 'Startværdi';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done af $total dage';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, ned til $target';
  }

  @override
  String get notesTitle => 'Noter';

  @override
  String get notesNew => 'Ny note';

  @override
  String get notesNewChecklist => 'Ny tjekliste';

  @override
  String get notesActive => 'Noter';

  @override
  String get notesFavorites => 'Favoritter';

  @override
  String get notesArchived => 'Arkiv';

  @override
  String get notesSearchHint => 'Søg i noter og tags';

  @override
  String get notesPinned => 'Fastgjort';

  @override
  String get notesOthers => 'Alt andet';

  @override
  String get notesSortEdited => 'Sidst redigeret';

  @override
  String get notesEmptyTitle => 'En stille side';

  @override
  String get notesEmptyMessage =>
      'Idéer, lister og ting, der er værd at gemme. Vaelo gemmer, mens du skriver.';

  @override
  String get notesEmptyFavorites => 'Ingen favoritter endnu';

  @override
  String get notesEmptyFavoritesMessage => 'Tryk på stjernen i en note for at have den tæt på.';

  @override
  String get notesEmptyArchive => 'Arkivet er tomt';

  @override
  String get notesEmptyArchiveMessage => 'Noter, du lægger væk, kan stadig findes her.';

  @override
  String get notesTitleHint => 'Titel';

  @override
  String get notesBodyHint => 'Begynd at skrive…';

  @override
  String get notesItemHint => 'Tilføj et punkt';

  @override
  String get notesItemRemove => 'Fjern punkt';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fjern $count færdige punkter',
      one: 'Fjern $count færdigt punkt',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punkter fjernet',
      one: '$count punkt fjernet',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Flyt færdige punkter ned';

  @override
  String get notesToChecklist => 'Lav om til tjekliste';

  @override
  String get notesToText => 'Lav om til tekst';

  @override
  String get notesNowChecklist => 'Noten er nu en tjekliste';

  @override
  String get notesNowText => 'Tjeklisten er nu en tekst';

  @override
  String get notesMakeTask => 'Lav den til en opgave';

  @override
  String get notesMakeTasks => 'Lav punkter til opgaver';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opgaver tilføjet',
      one: '$count opgave tilføjet',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Der er ingen åbne punkter';

  @override
  String get notesUntitled => 'Uden titel';

  @override
  String notesEditedAt(String when) {
    return 'Redigeret: $when';
  }

  @override
  String get notesSaving => 'Gemmer…';

  @override
  String get notesPin => 'Fastgør';

  @override
  String get notesUnpin => 'Frigør';

  @override
  String get notesFavorite => 'Føj til favoritter';

  @override
  String get notesUnfavorite => 'Fjern fra favoritter';

  @override
  String get notesArchive => 'Arkivér';

  @override
  String get notesUnarchive => 'Hent fra arkivet';

  @override
  String get notesArchivedToast => 'Noten er arkiveret';

  @override
  String get notesRestoredToast => 'Noten er gendannet';

  @override
  String get notesDetails => 'Detaljer';

  @override
  String get notesColor => 'Farve';

  @override
  String get notesNoColor => 'Ingen farve';

  @override
  String get notesDeleteTitle => 'Slet denne note?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done af $total';
  }

  @override
  String get notesFormatBold => 'Fed';

  @override
  String get notesFormatItalic => 'Kursiv';

  @override
  String get notesFormatUnderline => 'Understreget';

  @override
  String get notesFormatStrike => 'Gennemstreget';

  @override
  String get notesFormatHighlight => 'Fremhævet';

  @override
  String get notesFormatHeading => 'Overskrift';

  @override
  String get notesFormatBullets => 'Punktopstilling';

  @override
  String get notesSaveAs => 'Gem som fil';

  @override
  String get notesPhotosAdd => 'Tilføj billeder';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Billede $number af $count';
  }

  @override
  String get notesPhotoRemoved => 'Billede slettet';

  @override
  String photosFull(String count) {
    return 'Her er kun plads til $count billeder';
  }

  @override
  String get notesPhotosFailed => 'Billederne kunne ikke tilføjes';

  @override
  String get notesFormatQuote => 'Citat';

  @override
  String get financeTitle => 'Penge';

  @override
  String get financeAdd => 'Ny post';

  @override
  String get financeEdit => 'Rediger post';

  @override
  String get financeNet => 'Tilbage denne måned';

  @override
  String get financeNetPast => 'Tilbage';

  @override
  String get financeIncome => 'Indtægt';

  @override
  String get financeExpense => 'Udgift';

  @override
  String get financeExpenses => 'Udgifter';

  @override
  String get financeIncomes => 'Indtægter';

  @override
  String get financeOverallBudget => 'Hele måneden';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$spent af $budget brugt';
  }

  @override
  String financeBudgetLeft(String amount) {
    return '$amount tilbage';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Heraf $amount tilbage fra sidste måned';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Heraf $amount tilbage fra tidligere måneder';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount over budget';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name er $amount over månedsbudgettet.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name er næsten brugt op. $amount tilbage.';
  }

  @override
  String get financeBudgets => 'Budgetter';

  @override
  String get financeBudgetsEdit => 'Rediger';

  @override
  String get financeBudgetsEmpty =>
      'Sæt en månedlig grænse, så siger Vaelo til, når det bliver stramt.';

  @override
  String get financeBudgetsSet => 'Sæt budgetter';

  @override
  String get financeBudgetsIntro =>
      'Grænserne gælder hver måned. Lad et felt stå tomt, hvis du ikke vil have en grænse.';

  @override
  String get financeMonthStart => 'Måneden begynder';

  @override
  String get financeMonthStartDetail =>
      'For eksempel på lønningsdagen. Alle månedens beløb følger den.';

  @override
  String get financeCarryOver => 'Overfør resten';

  @override
  String get financeCarryOverDetail =>
      'Det, der var tilbage af et budget sidste måned, lægges til denne måned.';

  @override
  String get financeCarryLast => 'Kun fra sidste måned';

  @override
  String get financeCarryAll => 'Lægges sammen hver måned';

  @override
  String financeBudgetField(String name) {
    return 'Månedlig grænse for $name';
  }

  @override
  String get financeBudgetRemove => 'Fjern grænse';

  @override
  String get financeNoLimit => 'Ingen grænse';

  @override
  String get financeCategories => 'Hvor pengene blev af';

  @override
  String get financeOther => 'Andet';

  @override
  String get financeTrend => 'Forbrug pr. måned';

  @override
  String get financeRecent => 'Seneste poster';

  @override
  String get financeHistory => 'Historik';

  @override
  String get financeHistorySearch => 'Søg i beskrivelser';

  @override
  String get financeEmptyTitle => 'En ren start';

  @override
  String get financeEmptyMessage =>
      'Tilføj det, der kommer ind og går ud. Måneden lægger sig selv sammen.';

  @override
  String get financeFieldAmount => 'Beløb';

  @override
  String get financeAmountInvalid => 'Skriv et beløb over nul';

  @override
  String get financeFieldDescription => 'Beskrivelse';

  @override
  String get financeFieldDescriptionHint => 'Hvad var det til?';

  @override
  String get financeFieldDay => 'Dato';

  @override
  String get financeFieldStarred => 'Vigtigt';

  @override
  String get financeFieldStarredDetail => 'Vises også på din livslinje';

  @override
  String get financeFromSubscription => 'Bogført fra et abonnement';

  @override
  String get financeDeleteTitle => 'Slet denne post?';

  @override
  String get financeDeleteMessage => 'Den forsvinder fra alle summer.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Fornyelser, der mangler denne måned: $amount';
  }

  @override
  String get entryPartAdd => 'Skil en del fra';

  @override
  String get entryPartAddDetail => 'For eksempel sæben blandt dagligvarerne';

  @override
  String get entryPartsTooMuch => 'Delene er mere end beløbet';

  @override
  String get entryReceipt => 'Kvittering';

  @override
  String get rulesTitle => 'Regler for kategorier';

  @override
  String get rulesIntro => 'Betalinger fra din bank med disse ord får selv deres kategori.';

  @override
  String get rulesNew => 'Ny regel';

  @override
  String get rulesWords => 'Ord i betalingen';

  @override
  String get rulesWordsHint => 'For eksempel navnet på en butik';

  @override
  String get rangeAny => 'Når som helst';

  @override
  String get rangeOwn => 'Vælg dage';

  @override
  String get rangeFirst => 'Første dag';

  @override
  String get rangeLast => 'Sidste dag';

  @override
  String get accountsTitle => 'Konti';

  @override
  String get accountsField => 'Konto';

  @override
  String get accountsNone => 'Ingen konto';

  @override
  String get accountsNew => 'Ny konto';

  @override
  String get accountsEdit => 'Rediger konto';

  @override
  String get accountsTotal => 'Alle konti tilsammen';

  @override
  String get accountsBalance => 'Saldo';

  @override
  String get accountsEmptyTitle => 'Her ligger dine penge';

  @override
  String get accountsEmptyMessage =>
      'Tilføj dine bankkonti, kort og kontanter for at se, hvad der står på dem.';

  @override
  String get accountsNameHint => 'For eksempel Lønkonto';

  @override
  String get accountsOpening => 'Det, der stod fra starten';

  @override
  String get accountsOpeningDetail => 'Før den første post, du tilføjer i Vaelo.';

  @override
  String get accountsHas => 'Penge';

  @override
  String get accountsOwes => 'Gæld';

  @override
  String get accountsGone => 'Slettet konto';

  @override
  String get accountsNoMoves => 'Det, der går ud af kontoen eller ind på den, vises her.';

  @override
  String get accountsDeleteTitle => 'Slet denne konto?';

  @override
  String get accountsDeleteMessage => 'Posterne bliver, men hører ikke længere til en konto.';

  @override
  String get transfersTitle => 'Overførsler';

  @override
  String get transferNew => 'Overfør penge';

  @override
  String get transferEdit => 'Rediger overførsel';

  @override
  String get transferFrom => 'Fra';

  @override
  String get transferTo => 'Til';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return 'Fra $name';
  }

  @override
  String transferToName(String name) {
    return 'Til $name';
  }

  @override
  String get transferSame => 'Vælg to forskellige konti';

  @override
  String get transferNote => 'En overførsel tæller hverken som indtægt eller udgift.';

  @override
  String get transferDeleteTitle => 'Slet denne overførsel?';

  @override
  String get statementTitle => 'Kontoudtog';

  @override
  String get statementImport => 'Importér kontoudtog';

  @override
  String get statementImportDetail =>
      'Tilføjer betalingerne fra en fil fra din bank: CSV, OFX, QIF, CAMT eller MT940';

  @override
  String get statementEmpty =>
      'Ingen betalinger fundet. Vælg en CSV-, OFX-, QIF-, CAMT- eller MT940-fil fra din bank.';

  @override
  String get statementNothing => 'Ingen betalinger med disse kolonner';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nye betalinger',
      one: '$count ny betaling',
      zero: 'Ingen nye betalinger',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count betalinger er allerede i Vaelo og springes over.',
      one: '$count betaling er allerede i Vaelo og springes over.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count betalinger tilføjet',
      one: '$count betaling tilføjet',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Kolonner i filen';

  @override
  String statementColumn(String number) {
    return 'Kolonne $number';
  }

  @override
  String get statementOrder => 'Rækkefølge i datoen';

  @override
  String get statementDayFirst => 'Dag, så måned';

  @override
  String get statementMonthFirst => 'Måned, så dag';

  @override
  String get statementIncome => 'Egen kolonne til indtægter';

  @override
  String get statementPlus => 'Beløb uden minus';

  @override
  String get subsTitle => 'Abonnementer';

  @override
  String get subsNew => 'Nyt abonnement';

  @override
  String get subsEdit => 'Rediger abonnement';

  @override
  String get subsPerMonth => 'Pr. måned';

  @override
  String get subsPerYear => 'Pr. år';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktive abonnementer',
      one: '$count aktivt abonnement',
      zero: 'Ingen aktive abonnementer',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Næste: $name, $day';
  }

  @override
  String get subsUpcoming => 'På vej';

  @override
  String get subsPaused => 'På pause';

  @override
  String get subsOver => 'Afsluttet';

  @override
  String subsInstalment(String number, String total) {
    return '$number af $total';
  }

  @override
  String get subsEmptyTitle => 'Intet fornyes endnu';

  @override
  String get subsEmptyMessage =>
      'Tilføj det, du betaler for jævnligt. Hver fornyelse bogføres som én udgift på dagen.';

  @override
  String get subsFieldName => 'Navn';

  @override
  String get subsFieldNameHint => 'For eksempel Musikstreaming';

  @override
  String get subsFieldCycle => 'Betalingsperiode';

  @override
  String get subsWeekly => 'Ugentligt';

  @override
  String get subsMonthly => 'Månedligt';

  @override
  String get subsQuarterly => 'Kvartalsvis';

  @override
  String get subsYearly => 'Årligt';

  @override
  String get subsPerWeekShort => '/ uge';

  @override
  String get subsPerMonthShort => '/ måned';

  @override
  String get subsPerQuarterShort => '/ kvartal';

  @override
  String get subsPerYearShort => '/ år';

  @override
  String get subsFieldStart => 'Første betaling';

  @override
  String get subsFieldStartDetail => 'Fornyelser før i dag bogføres ikke';

  @override
  String get subsFieldNote => 'Note';

  @override
  String get subsFieldNoteHint => 'Plan, konto eller hvordan du opsiger';

  @override
  String get subsReminderDay => 'Samme dag';

  @override
  String get subsPause => 'Sæt på pause';

  @override
  String get subsResume => 'Genoptag';

  @override
  String get subsPausedToast => 'Sat på pause. Ingen fornyelser, før du genoptager det.';

  @override
  String get subsResumedToast => 'Genoptaget';

  @override
  String get subsDeleteTitle => 'Slet dette abonnement?';

  @override
  String get subsDeleteMessage => 'Betalinger, der er bogført, bliver i historikken.';

  @override
  String subsRenews(String day) {
    return 'Fornyes: $day';
  }

  @override
  String get subsBookedOnce => 'Fornyelser føjes automatisk til dine udgifter, præcis én gang.';

  @override
  String get subsIncome => 'Fast indtægt';

  @override
  String get subsIncomeNew => 'Ny fast indtægt';

  @override
  String get subsIncomeEdit => 'Rediger fast indtægt';

  @override
  String subsIncomeNext(String day) {
    return 'Næste betaling: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Slet denne faste indtægt?';

  @override
  String get calendarTitle => 'Kalender';

  @override
  String get calendarMonth => 'Måned';

  @override
  String get calendarWeek => 'Uge';

  @override
  String get calendarDay => 'Dag';

  @override
  String get calendarPreviousDay => 'Forrige dag';

  @override
  String get calendarNextDay => 'Næste dag';

  @override
  String get calendarNewEvent => 'Ny begivenhed';

  @override
  String get calendarEditEvent => 'Rediger begivenhed';

  @override
  String get calendarToday => 'Gå til i dag';

  @override
  String get calendarEvents => 'Begivenheder';

  @override
  String get calendarFilterTasks => 'Opgaver';

  @override
  String get calendarFilterHabits => 'Vaner';

  @override
  String get calendarFilterGoals => 'Mål';

  @override
  String get calendarFilterMoney => 'Fornyelser';

  @override
  String get calendarNothing => 'Intet planlagt';

  @override
  String get calendarNothingMessage => 'En fri dag. Nyd den, eller fyld den.';

  @override
  String get calendarUpcoming => 'Kommende begivenheder';

  @override
  String get calendarNoUpcoming => 'Ingen begivenheder de næste 60 dage.';

  @override
  String get calendarFieldTitle => 'Titel';

  @override
  String get calendarFieldTitleHint => 'Hvad sker der?';

  @override
  String get calendarFieldAllDay => 'Hele dagen';

  @override
  String get calendarFieldStarts => 'Starter';

  @override
  String get calendarFieldEnds => 'Slutter';

  @override
  String get calendarFieldLocation => 'Sted';

  @override
  String get calendarFieldLocationHint => 'Hvor?';

  @override
  String get calendarFieldNotes => 'Noter';

  @override
  String get calendarFieldNotesHint => 'Noget at huske';

  @override
  String get calendarEndInvalid => 'Slutningen ligger før starten';

  @override
  String get calendarDeleteTitle => 'Slet denne begivenhed?';

  @override
  String get calendarDeleteMessage => 'Begivenheden og dens påmindelse fjernes.';

  @override
  String get calendarGoalDue => 'Måldato';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Milepæl i $goal';
  }

  @override
  String get calendarHabitDone => 'Gjort';

  @override
  String get calendarRenewal => 'Fornyelse af abonnement';

  @override
  String get calendarPreviousWeek => 'Forrige uge';

  @override
  String get calendarNextWeek => 'Næste uge';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punkter',
      one: '$count punkt',
      zero: 'intet planlagt',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'til $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Kun $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day og senere';
  }

  @override
  String get calendarDeleteAll => 'Alle datoer';

  @override
  String get calendarFieldUntil => 'Gentag til og med';

  @override
  String get calendarSaveTitle => 'Hvad skal ændres?';

  @override
  String get focusTitle => 'Fokus';

  @override
  String get focusToday => 'Fokuseret i dag';

  @override
  String focusGoalOf(String goal) {
    return 'mål: $goal';
  }

  @override
  String get focusStart => 'Begynd at fokusere';

  @override
  String get focusPhaseFocus => 'Fokus';

  @override
  String get focusPhaseShortBreak => 'Kort pause';

  @override
  String get focusPhaseLongBreak => 'Lang pause';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Runde $round af $rounds';
  }

  @override
  String get focusPause => 'Pause';

  @override
  String get focusResume => 'Fortsæt';

  @override
  String get focusFinish => 'Afslut nu';

  @override
  String get focusSkipBreak => 'Spring pausen over';

  @override
  String get focusFinishTitle => 'Afslut denne runde?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Den tid, du har fokuseret indtil nu, bliver gemt: $minutes.';
  }

  @override
  String get focusFinishShortMessage =>
      'Der er gået under et minut, så intet bliver registreret.';

  @override
  String get focusPausedState => 'På pause';

  @override
  String get focusReturn => 'Åbn runden';

  @override
  String focusEndsAt(String time) {
    return 'Slutter $time';
  }

  @override
  String focusSince(String time) {
    return 'Siden $time';
  }

  @override
  String get focusPlanTitle => 'Rytme';

  @override
  String get focusPlanEdit => 'Justér rytmen';

  @override
  String get focusFieldLength => 'Fokus';

  @override
  String get focusFieldShortBreak => 'Kort pause';

  @override
  String get focusFieldLongBreak => 'Lang pause';

  @override
  String get focusFieldRounds => 'Runder før en lang pause';

  @override
  String get focusFieldGoal => 'Dagligt mål';

  @override
  String get focusOpenEnded => 'Stopur';

  @override
  String get focusOpenEndedDetail => 'Tæller op, til du er færdig';

  @override
  String get focusPresets => 'Dine rytmer';

  @override
  String get focusPresetName => 'Gem denne rytme som…';

  @override
  String get focusAutoStart => 'Fortsæt af sig selv';

  @override
  String get focusAutoStartDetail =>
      'Pauser og runder følger efter hinanden uden tryk, så længe Vaelo er åben';

  @override
  String get focusKeepAwake => 'Hold skærmen tændt';

  @override
  String get focusKeepAwakeDetail => 'Mens timeren er på skærmen';

  @override
  String get focusTask => 'Arbejder på';

  @override
  String get focusTaskNone => 'Intet bestemt';

  @override
  String get focusTaskPick => 'Hvad vil du arbejde på?';

  @override
  String get focusDoneTitle => 'Godt gået';

  @override
  String focusDoneMessage(String time) {
    return '$time med udelt opmærksomhed.';
  }

  @override
  String get focusBreakDoneTitle => 'Udhvilet?';

  @override
  String get focusBreakDoneMessage => 'Din pause er slut. Begynd, når du har lyst.';

  @override
  String get focusStartShortBreak => 'Start kort pause';

  @override
  String get focusStartLongBreak => 'Start lang pause';

  @override
  String get focusStartNext => 'Start næste runde';

  @override
  String get focusLeave => 'Færdig for nu';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Denne uge';

  @override
  String get focusGoalLine => 'Mål';

  @override
  String get focusHistory => 'Tidligere runder';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count runder',
      one: '$count runde',
      zero: 'Ingen runder',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Tilføj en runde';

  @override
  String get focusSessionEdit => 'Rediger runde';

  @override
  String get focusSessionLength => 'Fokuseret i';

  @override
  String get focusSessionAhead => 'Denne runde ville slutte i fremtiden';

  @override
  String get focusAverage => 'Snit pr. aktiv dag';

  @override
  String get focusBestDay => 'Bedste dag';

  @override
  String get focusSessionFull => 'Gennemført';

  @override
  String get focusSessionPart => 'Afsluttet før tid';

  @override
  String get focusDeleteTitle => 'Slet denne runde?';

  @override
  String get focusDeleteMessage => 'Dens tid og XP fjernes.';

  @override
  String get focusEmptyTitle => 'Plads til at tænke';

  @override
  String get focusEmptyMessage => 'Vælg én ting, start timeren, og lad resten vente.';

  @override
  String get focusExactTitle => 'Lad timeren ringe til tiden';

  @override
  String get focusExactMessage =>
      'Android kan forsinke slutsignalet, hvis Vaelo ikke må indstille præcise alarmer.';

  @override
  String get focusExactAllow => 'Tillad';

  @override
  String get focusMinimize => 'Minimer';

  @override
  String get journalTitle => 'Dagbog';

  @override
  String get journalToday => 'Hvordan var det i dag?';

  @override
  String get journalWrite => 'Skriv om i dag';

  @override
  String get journalContinue => 'Skriv videre om i dag';

  @override
  String get journalSearch => 'Søg i din dagbog';

  @override
  String get journalMoodQuestion => 'Hvordan har du det?';

  @override
  String get journalMoodRough => 'Hårdt';

  @override
  String get journalMoodLow => 'Trist';

  @override
  String get journalMoodSteady => 'Rolig';

  @override
  String get journalMoodGood => 'Godt';

  @override
  String get journalMoodRadiant => 'Strålende';

  @override
  String get journalHighlight => 'Dagens bedste øjeblik';

  @override
  String get journalHighlightHint => 'Noget småt tæller også';

  @override
  String get journalRating => 'Hvordan gik dagen i det hele taget?';

  @override
  String journalRatingValue(String rating) {
    return '$rating af 10';
  }

  @override
  String get journalQuestions => 'Tre spørgsmål';

  @override
  String get journalOwnQuestions => 'Dine egne spørgsmål';

  @override
  String get journalOwnIntro => 'Dagbogen stiller dem hver dag.';

  @override
  String get journalQuestionNew => 'Nyt spørgsmål';

  @override
  String get journalQuestionEdit => 'Rediger spørgsmål';

  @override
  String get journalQuestionHint => 'For eksempel: Hvad fik mig til at grine?';

  @override
  String get journalQuestionDrop => 'Stop med at spørge';

  @override
  String get journalQuestionsAside => 'Stilles ikke længere';

  @override
  String get journalQuestionAgain => 'Spørg igen';

  @override
  String get journalVaeloQuestions => 'Spørgsmål fra Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Tre hver dag, altid nogle andre';

  @override
  String get journalAnswerHint => 'Dit svar';

  @override
  String get journalReflection => 'Er der andet, du tænker på?';

  @override
  String get journalReflectionHint => 'Skriv frit. Det bliver på din enhed.';

  @override
  String get journalPromptGrateful => 'Hvad er du taknemmelig for i dag?';

  @override
  String get journalPromptLearned => 'Hvad lærte du i dag?';

  @override
  String get journalPromptProud => 'Hvad er du stolt af i dag?';

  @override
  String get journalPromptChallenge => 'Hvad var svært, og hvordan klarede du det?';

  @override
  String get journalPromptEnergy => 'Hvad gav dig energi, og hvad tog den?';

  @override
  String get journalPromptKindness => 'Hvem var sød mod dig, eller hvem hjalp du?';

  @override
  String get journalPromptDifferently => 'Hvad ville du gøre anderledes?';

  @override
  String get journalPromptLookingForward => 'Hvad glæder du dig til?';

  @override
  String get journalPromptLetGo => 'Hvad kan du give slip på i aften?';

  @override
  String get journalEmptyTitle => 'Din historie begynder her';

  @override
  String get journalEmptyMessage =>
      'Et par ærlige linjer om dagen. Krypteret, og kun på denne enhed.';

  @override
  String get journalEntries => 'Dage';

  @override
  String get journalMonthEmpty => 'Intet skrevet i denne måned.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dage i træk',
      one: '$days dag i træk',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Slet denne dag fra dagbogen?';

  @override
  String get journalNoWords => 'Kun humør';

  @override
  String get journalPrivate => 'Privat. Forlader aldrig denne enhed.';

  @override
  String get journalFuture => 'Denne dag er ikke kommet endnu.';

  @override
  String get reviewTitle => 'Ugens tilbageblik';

  @override
  String get reviewScore => 'Ugens score';

  @override
  String reviewScoreUp(String points) {
    return '$points point op fra ugen før';
  }

  @override
  String reviewScoreDown(String points) {
    return '$points point ned fra ugen før';
  }

  @override
  String get reviewScoreSame => 'Det samme som ugen før';

  @override
  String get reviewScoreNone =>
      'Ikke nok data endnu. Scoren vises, når du planlægger, krydser af eller fokuserer.';

  @override
  String get reviewCompleted => 'Færdige';

  @override
  String get reviewPostponed => 'Udskudt';

  @override
  String get reviewHabitRate => 'Vaner holdt';

  @override
  String get reviewFocusTime => 'Fokustid';

  @override
  String get reviewCompletedTasks => 'Det fik du gjort';

  @override
  String get reviewPostponedTasks => 'Det blev udskudt';

  @override
  String get reviewNoCompleted => 'Ingen opgaver afsluttet denne uge.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'og $count mere');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Vaner';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done af $expected';
  }

  @override
  String get reviewGoals => 'Mål i bevægelse';

  @override
  String reviewGoalChange(String before, String after) {
    return 'Fra $before til $after';
  }

  @override
  String get reviewNoGoals => 'Ingen mål rykkede sig denne uge.';

  @override
  String get reviewMoney => 'Penge';

  @override
  String get reviewMoneyNet => 'Tilbage';

  @override
  String get reviewMood => 'Snit for humør';

  @override
  String get reviewNotes => 'Dine noter';

  @override
  String get reviewWins => 'Hvad gik godt?';

  @override
  String get reviewWinsHint => 'Sejre, store og små';

  @override
  String get reviewLessons => 'Hvad tager du med dig?';

  @override
  String get reviewLessonsHint => 'Noget at beholde, ændre eller stoppe';

  @override
  String get reviewIntentions => 'Intentioner for ugen';

  @override
  String get reviewNextIntentions => 'Bestem for næste uge';

  @override
  String get reviewIntentionHint => 'Én ting, der betyder noget';

  @override
  String get reviewIntentionRemove => 'Fjern intention';

  @override
  String get reviewIntention => 'Intention';

  @override
  String get reviewNoIntentions => 'Intet bestemt for denne uge.';

  @override
  String get achTitle => 'Bedrifter';

  @override
  String achLevel(String level) {
    return 'Niveau $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP til niveau $level';
  }

  @override
  String get achBadges => 'Mærker';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked af $total';
  }

  @override
  String get achGroupTasks => 'Ting gjort';

  @override
  String get achGroupHabits => 'Vaner';

  @override
  String get achGroupFocus => 'Fokus';

  @override
  String get achGroupGoals => 'Mål';

  @override
  String get achGroupReflection => 'Eftertanke';

  @override
  String get achGroupConsistency => 'Vedholdenhed';

  @override
  String achProgress(String value, String target) {
    return '$value af $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Optjent: $day';
  }

  @override
  String get achLocked => 'Ikke optjent endnu';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Farveverdener';

  @override
  String get achRewardsMessage => 'Nye niveauer åbner nye farver til hele appen.';

  @override
  String achRewardLocked(String level) {
    return 'Åbner på niveau $level';
  }

  @override
  String get achRewardApplied => 'I brug';

  @override
  String get achHistory => 'XP-historik';

  @override
  String get achHistoryEmpty => 'XP vises her, så snart du afslutter noget.';

  @override
  String get achXpWeek => 'XP de seneste 7 dage';

  @override
  String get achSourceTask => 'Opgave færdig';

  @override
  String get achSourceHabit => 'Vane holdt';

  @override
  String get achSourceFocus => 'Fokusrunde';

  @override
  String get achSourceGoal => 'Mål nået';

  @override
  String get achSourceMilestone => 'Milepæl nået';

  @override
  String get achSourceJournal => 'Dagbog skrevet';

  @override
  String get achSourceReview => 'Ugens tilbageblik';

  @override
  String get achSourceAchievement => 'Mærke optjent';

  @override
  String get achUnlockedTitle => 'Mærke optjent';

  @override
  String achLevelUpTitle(String level) {
    return 'Niveau $level';
  }

  @override
  String get achLevelUpMessage => 'Dit stabile arbejde kan ses.';

  @override
  String achLevelUpReward(String name) {
    return '$name findes nu i Farveverdener.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mærker optjent',
      one: '$count mærke optjent',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Du har været flittig. Find dem alle under Bedrifter.';

  @override
  String get achContinue => 'Fortsæt';

  @override
  String get achView => 'Vis alle';

  @override
  String get auraDawn => 'Morgengry';

  @override
  String get auraTide => 'Tidevand';

  @override
  String get auraPolar => 'Polarlys';

  @override
  String get auraRosewood => 'Rosentræ';

  @override
  String get auraMeadow => 'Eng';

  @override
  String get auraTwilight => 'Skumring';

  @override
  String get auraSolar => 'Sol';

  @override
  String get badgeFirstStep => 'Første skridt';

  @override
  String get badgeFirstStepInfo => 'Klar din første opgave';

  @override
  String get badgeSteadyHands => 'Rolige hænder';

  @override
  String get badgeSteadyHandsInfo => 'Klar 25 opgaver';

  @override
  String get badgeCentury => 'Hundrede';

  @override
  String get badgeCenturyInfo => 'Klar 100 opgaver';

  @override
  String get badgeUnstoppable => 'Ustoppelig';

  @override
  String get badgeUnstoppableInfo => 'Klar 500 opgaver';

  @override
  String get badgeEyeOnTheBall => 'Blikket på målet';

  @override
  String get badgeEyeOnTheBallInfo => 'Klar 20 opgaver med høj prioritet';

  @override
  String get badgeThreeInARow => 'Tre i træk';

  @override
  String get badgeThreeInARowInfo => 'Klar en opgave 3 dage i træk';

  @override
  String get badgeWeekOfWins => 'En uge med sejre';

  @override
  String get badgeWeekOfWinsInfo => 'Klar en opgave 7 dage i træk';

  @override
  String get badgeMonthOfWins => 'En måned med sejre';

  @override
  String get badgeMonthOfWinsInfo => 'Klar en opgave 30 dage i træk';

  @override
  String get badgeSeedPlanted => 'Frøet er sået';

  @override
  String get badgeSeedPlantedInfo => 'Kryds en vane af for første gang';

  @override
  String get badgeWeekStreak => 'Rytme';

  @override
  String get badgeWeekStreakInfo => 'Nå en stime på 7 med en vane';

  @override
  String get badgeTakingRoot => 'Slår rod';

  @override
  String get badgeTakingRootInfo => 'Nå en stime på 21 med en vane';

  @override
  String get badgeSecondNature => 'Anden natur';

  @override
  String get badgeSecondNatureInfo => 'Nå en stime på 66 med en vane';

  @override
  String get badgeHundredCheckIns => 'Hundrede gange';

  @override
  String get badgeHundredCheckInsInfo => 'Kryds vaner af 100 gange';

  @override
  String get badgeDeepBreath => 'Dyb indånding';

  @override
  String get badgeDeepBreathInfo => 'Afslut din første fokusrunde';

  @override
  String get badgeInTheZone => 'I flow';

  @override
  String get badgeInTheZoneInfo => 'Fokusér 2 timer på én dag';

  @override
  String get badgeTenHours => 'Ti timers dybde';

  @override
  String get badgeTenHoursInfo => 'Fokusér 10 timer i alt';

  @override
  String get badgeFiftyHours => 'Stilhedens mester';

  @override
  String get badgeFiftyHoursInfo => 'Fokusér 50 timer i alt';

  @override
  String get badgeFirstMilestone => 'På kortet';

  @override
  String get badgeFirstMilestoneInfo => 'Nå din første milepæl';

  @override
  String get badgeSummit => 'Toppen';

  @override
  String get badgeSummitInfo => 'Fuldfør et mål';

  @override
  String get badgeMountainRange => 'Bjergkæde';

  @override
  String get badgeMountainRangeInfo => 'Fuldfør 5 mål';

  @override
  String get badgeDearDiary => 'Kære dagbog';

  @override
  String get badgeDearDiaryInfo => 'Skriv i dagbogen for første gang';

  @override
  String get badgeHonestWeek => 'Ærlig uge';

  @override
  String get badgeHonestWeekInfo => 'Skriv i dagbogen 7 dage i træk';

  @override
  String get badgePenInHand => 'Pen i hånden';

  @override
  String get badgePenInHandInfo => 'Skriv 25 noter';

  @override
  String get badgeLookingBack => 'Blik tilbage';

  @override
  String get badgeLookingBackInfo => 'Skriv dit første tilbageblik på ugen';

  @override
  String get badgeFourSundays => 'Fire søndage';

  @override
  String get badgeFourSundaysInfo => 'Skriv 4 tilbageblik på ugen';

  @override
  String get badgeLevelFive => 'På vej op';

  @override
  String get badgeLevelFiveInfo => 'Nå niveau 5';

  @override
  String get badgeLevelTen => 'Midt på dagen';

  @override
  String get badgeLevelTenInfo => 'Nå niveau 10';

  @override
  String get badgeSaveTheDate => 'Sæt kryds';

  @override
  String get badgeSaveTheDateInfo => 'Tilføj din første begivenhed til kalenderen';

  @override
  String get badgeWellPlanned => 'Godt planlagt';

  @override
  String get badgeWellPlannedInfo => 'Tilføj 25 begivenheder til kalenderen';

  @override
  String get badgeEveryCoin => 'Hver krone tæller';

  @override
  String get badgeEveryCoinInfo => 'Notér din første indtægt eller udgift';

  @override
  String get badgeClearView => 'Klart overblik';

  @override
  String get badgeClearViewInfo => 'Notér indtægter eller udgifter på 30 forskellige dage';

  @override
  String get badgeInThePlus => 'I plus';

  @override
  String get badgeInThePlusInfo => 'Slut en måned med flere indtægter end udgifter';

  @override
  String get timelineTitle => 'Livslinje';

  @override
  String get timelineTasks => 'Opgaver';

  @override
  String get timelineHabits => 'Vaner';

  @override
  String get timelineGoals => 'Mål';

  @override
  String get timelineFocus => 'Fokus';

  @override
  String get timelineJournal => 'Dagbog';

  @override
  String get timelineNotes => 'Noter';

  @override
  String get timelineMoney => 'Penge';

  @override
  String get timelineBadges => 'Mærker';

  @override
  String get timelineTaskDone => 'Opgave færdig';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Nåede en stime på $days dage',
      one: 'Nåede en stime på $days dag',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Milepæl nået';

  @override
  String get timelineGoal => 'Mål nået';

  @override
  String timelineFocused(String time) {
    return 'Fokuserede i $time';
  }

  @override
  String get timelineJournalWritten => 'Skrev i dagbogen';

  @override
  String get timelineNoteWritten => 'Skrev en note';

  @override
  String get timelineEvent => 'Begivenhed';

  @override
  String get timelineReview => 'Så tilbage på en uge';

  @override
  String timelineMoneyIn(String amount) {
    return 'Modtog $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Brugte $amount';
  }

  @override
  String get timelineBadge => 'Mærke optjent';

  @override
  String get timelineEmptyTitle => 'Din linje begynder i dag';

  @override
  String get timelineEmptyMessage => 'Færdige opgaver, stimer, noter og milepæle samles her.';

  @override
  String get timelineAllTime => 'Al tid';

  @override
  String get statsTitle => 'Statistik';

  @override
  String get statsDay => 'Dag';

  @override
  String get statsWeek => 'Uge';

  @override
  String get statsMonth => 'Måned';

  @override
  String get statsYear => 'År';

  @override
  String statsYearTitle(String year) {
    return 'Dit $year';
  }

  @override
  String get statsYearBest => 'Stærkeste måned';

  @override
  String get statsYearHabit => 'Mest holdte vane';

  @override
  String get statsScore => 'Produktivitet';

  @override
  String get statsScoreInfo => 'Sådan virker scoren';

  @override
  String get statsScoreExplain =>
      'Scoren vægter færdige opgaver (40), holdte vaner (30), fokus i forhold til dit mål (20) og dagbogsdage (10). Det, du ikke bruger, tæller ikke med og trækker derfor aldrig ned.';

  @override
  String get statsNoData => 'Intet registreret i perioden';

  @override
  String get statsNoDataMessage => 'Planlæg en opgave, kryds en vane af, eller fokusér lidt.';

  @override
  String get statsGrowth => 'Udvikling over tid';

  @override
  String get statsTasks => 'Opgaver';

  @override
  String get statsTaskRate => 'Andel færdige';

  @override
  String get statsTasksDone => 'Færdige pr. dag';

  @override
  String get statsTasksDoneMonth => 'Færdige pr. måned';

  @override
  String statsDoneOf(String done, String total) {
    return '$done af $total gjort';
  }

  @override
  String get statsHabits => 'Vaner';

  @override
  String get statsHabitRate => 'Andel holdt';

  @override
  String statsHabitDone(String done, String expected) {
    return '$done af $expected holdt';
  }

  @override
  String get statsFocus => 'Fokus';

  @override
  String get statsFocusPerDay => 'Fokus pr. dag';

  @override
  String get statsFocusPerMonth => 'Fokus pr. måned';

  @override
  String get statsGoals => 'Fremgang i mål';

  @override
  String get statsMoney => 'Penge';

  @override
  String get statsMoneyPerDay => 'Brugt pr. dag';

  @override
  String get statsMood => 'Humør';

  @override
  String get statsPrevious => 'Forrige periode';

  @override
  String get statsNext => 'Næste periode';

  @override
  String statsPoints(String points) {
    return '$points p';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points i forhold til perioden før';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points i forhold til perioden før';
  }

  @override
  String get statsVersusSame => 'Ingen ændring fra perioden før';

  @override
  String get dashMorning => 'Godmorgen';

  @override
  String get dashAfternoon => 'God eftermiddag';

  @override
  String get dashEvening => 'Godaften';

  @override
  String get dashNight => 'Godnat';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'af dagen gjort';

  @override
  String get dashNothingPlanned => 'Intet planlagt endnu';

  @override
  String get dashClear => 'Alt er gjort for i dag';

  @override
  String get dashArcLabel => 'Dagens fremgang';

  @override
  String get dashAgenda => 'Næste';

  @override
  String get dashAgendaEmpty => 'Din dag er åben. Tilføj det vigtigste.';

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
  String get dashEventsSoon => 'På vej';

  @override
  String get dashOverdue => 'Forsinkede';

  @override
  String get dashOverdueMove => 'Flyt alle til i dag';

  @override
  String get dashOverdueMoved => 'Flyttet til i dag';

  @override
  String get dashHabits => 'Vaner';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done af $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaner blev glemt i går',
      one: '$count vane blev glemt i går',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Begynd med én lille vane.';

  @override
  String get dashGoals => 'Mål';

  @override
  String get dashGoalsEmpty => 'Hvad vil du gerne nå?';

  @override
  String get dashFocus => 'Dagens fokus';

  @override
  String get dashFocusStart => 'Start';

  @override
  String get dashMoney => 'Penge denne måned';

  @override
  String dashMoneySpent(String month) {
    return 'brugt i $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Notér den første udgift i $month.';
  }

  @override
  String get dashMood => 'Hvordan går det?';

  @override
  String get dashReviewReady => 'Ugens tilbageblik er klar';

  @override
  String get dashReviewReadyMessage => 'Se, hvordan ugen gik, og forbered den næste.';

  @override
  String get dashIntentions => 'Ugens intentioner';

  @override
  String get dashIntentionsEmpty => 'Vælg, hvad der er vigtigt i denne uge.';

  @override
  String get dashSpark => 'En tanke til i dag';

  @override
  String get dashMemories => 'På denne dag';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'For $count måneder siden',
      one: 'For 1 måned siden',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'For $count år siden',
      one: 'For 1 år siden',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Tilpas I dag';

  @override
  String get dashCustomizeMessage =>
      'Træk for at ændre rækkefølgen. Slå det fra, du ikke har brug for.';

  @override
  String get dashQuickTask => 'Opgave';

  @override
  String get dashQuickHabit => 'Vane';

  @override
  String get dashQuickGoal => 'Mål';

  @override
  String get dashQuickNote => 'Note';

  @override
  String get dashQuickExpense => 'Udgift';

  @override
  String get dashQuickIncome => 'Indtægt';

  @override
  String get dashQuickEvent => 'Begivenhed';

  @override
  String get dashQuickFocus => 'Fokus';

  @override
  String get dashQuickJournal => 'Dagbog';

  @override
  String get dashCreateTitle => 'Hvad har du på hjerte?';

  @override
  String get shareTitle => 'Hvad skal det blive til?';

  @override
  String get shareUnknown => 'Vaelo kan ikke åbne denne fil.';

  @override
  String get spark1 => 'Én færdig ting slår fem påbegyndte.';

  @override
  String get spark2 => 'Små skridt, taget hver dag, bliver til afstand.';

  @override
  String get spark3 => 'Begynd, før du føler dig klar.';

  @override
  String get spark4 => 'Hvile er en del af arbejdet, ikke en pause fra det.';

  @override
  String get spark5 => 'Gør det svære, mens dagen er ung.';

  @override
  String get spark6 => 'Det, du gentager, er det, du bliver.';

  @override
  String get spark7 => 'Lad der være lidt plads til held i dagen.';

  @override
  String get spark8 => 'Fremgang kan lide selskab. Kobl en vane til noget, du allerede gør.';

  @override
  String get spark9 => 'En klar plan er en slags ro.';

  @override
  String get spark10 => 'Du behøver ikke gøre det hele. Kun det næste.';

  @override
  String get spark11 => 'Opmærksomhed er den sjældneste gave. Giv den til én ting.';

  @override
  String get spark12 => 'I går er en lektie, ikke en dom.';

  @override
  String get spark13 => 'Gør det let at begynde og svært at springe over.';

  @override
  String get spark14 => 'Sig nej én gang, og du siger ja til noget bedre.';

  @override
  String get spark15 => 'Langsomt er glidende, og glidende når frem.';

  @override
  String get spark16 => 'Fejr de almindelige dage. De bærer resten.';

  @override
  String get spark17 => 'Hvis det tager to minutter, så lad det tage to minutter nu.';

  @override
  String get spark18 => 'Solen står stille op. Det gør godt arbejde også.';

  @override
  String get spark19 => 'Afslut dagen, og lad den være.';

  @override
  String get spark20 => 'Nysgerrighed bringer dig længere end pres.';

  @override
  String get spark21 => 'Skriv det ned, så kan dit sind give slip.';

  @override
  String get hubTitle => 'Områder';

  @override
  String get hubPlan => 'Planlæg';

  @override
  String get hubReflect => 'Reflektér';

  @override
  String get hubGrow => 'Voks';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count begivenheder i dag',
      one: '$count begivenhed i dag',
      zero: 'Ingen begivenheder i dag',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktive mål',
      one: '$count aktivt mål',
      zero: 'Ingen aktive mål',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noter',
      one: '$count note',
      zero: 'Ingen noter endnu',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '$amount brugt denne måned';
  }

  @override
  String hubFocus(String time) {
    return '$time i dag';
  }

  @override
  String get hubFocusRunning => 'Runde i gang';

  @override
  String get hubJournalToday => 'Skrevet i dag';

  @override
  String get hubJournalOpen => 'Intet skrevet i dag';

  @override
  String hubReview(String day) {
    return 'Ugen fra $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Niveau $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Siden $date';
  }

  @override
  String get hubStatistics => 'Rapporter og udvikling';

  @override
  String get hubSettings => 'Udseende, påmindelser, kopi';

  @override
  String get settingsTitle => 'Indstillinger';

  @override
  String get settingsName => 'Dit navn';

  @override
  String get settingsNameHint => 'Sådan hilser Vaelo på dig';

  @override
  String get settingsNameNone => 'Ikke angivet';

  @override
  String get settingsAppearance => 'Udseende';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Lyst';

  @override
  String get settingsThemeDark => 'Mørkt';

  @override
  String get settingsPureBlack => 'Helt sort';

  @override
  String get settingsPureBlackDetail => 'Sparer strøm på OLED-skærme';

  @override
  String get settingsReducedEffects => 'Færre effekter';

  @override
  String get settingsReducedEffectsDetail =>
      'Mindre sløring og bevægelse, glattere på ældre telefoner';

  @override
  String get settingsCelebrations => 'Fejringer';

  @override
  String get settingsCelebrationsDetail => 'Viser en besked for hvert nyt niveau og mærke';

  @override
  String get settingsRegion => 'Sprog og område';

  @override
  String get settingsLanguage => 'Sprog';

  @override
  String get settingsLanguageName => 'Dansk';

  @override
  String get settingsLanguageSystem => 'Som enheden';

  @override
  String get settingsCurrency => 'Valuta';

  @override
  String get settingsCurrencyDetail => 'Ændrer symbolet, beløbene forbliver de samme';

  @override
  String get settingsOrganize => 'Organisér';

  @override
  String get settingsNotifications => 'Notifikationer';

  @override
  String get settingsNotificationsOn => 'Til';

  @override
  String get settingsNotificationsOff => 'Fra';

  @override
  String get settingsData => 'Data og sikkerhedskopi';

  @override
  String get settingsAbout => 'Om Vaelo';

  @override
  String get settingsMore => 'Mere';

  @override
  String get settingsFirstWeekday => 'Ugen begynder';

  @override
  String get settingsDayHours => 'Min dag';

  @override
  String get settingsDayHoursDetail =>
      'Buen på I dag løber fra det første til det andet tidspunkt.';

  @override
  String get settingsSwipeRight => 'Stryg opgaver til højre';

  @override
  String get settingsSwipeLeft => 'Stryg opgaver til venstre';

  @override
  String get settingsDayStart => 'Min dag begynder kl.';

  @override
  String get settingsDayEnd => 'Min dag slutter kl.';

  @override
  String get settingsLock => 'Applås';

  @override
  String get settingsLockDetail =>
      'Åbnes med dit fingeraftryk, dit ansigt eller telefonens pinkode';

  @override
  String get settingsLockMissing => 'Opret først en skærmlås på din telefon.';

  @override
  String get settingsLockAfter => 'Lås efter';

  @override
  String get settingsHideButtons => 'Påmindelser uden knapper';

  @override
  String get settingsHideButtonsDetail =>
      'Den, der ikke åbner appen, kan ikke krydse noget af eller udskyde noget.';

  @override
  String get settingsLockAtOnce => 'Med det samme';

  @override
  String get settingsHide => 'Skjul i seneste apps';

  @override
  String get settingsHideDetail =>
      'Viser et tomt kort der. På Android 12 og ældre blokerer det også skærmbilleder.';

  @override
  String get settingsHideTitles => 'Skjul titler i påmindelser og widgets';

  @override
  String get settingsHideTitlesDetail => 'De siger kun, at noget venter, ikke hvad.';

  @override
  String get settingsPromise => 'Sådan er dine data beskyttet';

  @override
  String get notifTitle => 'Notifikationer';

  @override
  String get notifBlockedTitle => 'Notifikationer er slået fra';

  @override
  String get notifBlockedMessage => 'Android lader i øjeblikket ikke Vaelo give dig besked.';

  @override
  String get notifAllow => 'Tillad';

  @override
  String get notifTopics => 'Mind mig om';

  @override
  String get notifTopicTasks => 'Opgaver';

  @override
  String get notifTopicHabits => 'Vaner';

  @override
  String get notifTopicEvents => 'Begivenheder';

  @override
  String get notifTopicSubscriptions => 'Fornyelse af abonnementer';

  @override
  String get notifTopicFocus => 'Fokusrunder og pauser';

  @override
  String get notifTopicBudgets => 'Budgetter, der er ved at slippe op';

  @override
  String get notifTopicGoals => 'Mål og milepæle';

  @override
  String get notifSummary => 'Dagens overblik';

  @override
  String get notifSummaryDetail => 'Hvad der er planlagt, hver dag på dette tidspunkt';

  @override
  String get notifSnooze => 'Udsæt i';

  @override
  String get notifSnoozeDetail => 'Når du udsætter en påmindelse';

  @override
  String get notifAllDay => 'Tidspunkt for heldagsting';

  @override
  String get notifAllDayDetail => 'Opgaver og begivenheder uden tidspunkt samt fornyelser';

  @override
  String get notifExact => 'Præcis tid';

  @override
  String get notifExactOn => 'Påmindelser ringer på minuttet';

  @override
  String get notifExactOff => 'Android kan forsinke påmindelser med nogle minutter';

  @override
  String get notifLocal =>
      'Alle påmindelser laves på denne enhed. Intet sendes over internettet.';

  @override
  String get notifJournalDetail => 'Hver dag, medmindre du allerede har skrevet';

  @override
  String get notifReviewDetail => 'På ugens sidste dag';

  @override
  String get notifBackupDetail => '30 dage efter den seneste';

  @override
  String get dataTitle => 'Data og sikkerhedskopi';

  @override
  String get dataBackup => 'Sikkerhedskopi';

  @override
  String get dataBackupCreate => 'Lav sikkerhedskopi';

  @override
  String get dataBackupPlain => 'Uden en adgangskode kan alle, der har filen, læse den.';

  @override
  String get dataBackupSaved => 'Sikkerhedskopien er gemt';

  @override
  String get dataRestore => 'Gendan fra kopi';

  @override
  String get dataRestoreDetail => 'Erstatter det, der er på denne enhed';

  @override
  String get dataRestoreParts => 'Hvad skal komme tilbage?';

  @override
  String get dataRestoreTitle => 'Gendan denne kopi?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Kopi fra $date ($rows). Alt, der er i Vaelo nu, bliver erstattet.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Det, som kopien fra $date har for disse dele, erstatter det, der er der nu: $parts. Alt andet bliver, som det er.';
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
  String get dataRestoreConfirm => 'Gendan';

  @override
  String get dataRestored => 'Kopien er gendannet';

  @override
  String get dataExport => 'Eksportér';

  @override
  String get dataExportDetail => 'CSV-filer til regneark';

  @override
  String get dataExportTasks => 'Opgaver';

  @override
  String get dataExportHabits => 'Historik for vaner';

  @override
  String get dataExportMoney => 'Pengeposter';

  @override
  String get dataExportFocus => 'Fokusrunder';

  @override
  String get dataExportSaved => 'Filen er gemt';

  @override
  String get dataExportPages => 'PDF- eller tekstfiler';

  @override
  String get dataExportNotesPhotos =>
      'Uden billeder. En enkelt note kan gemmes sammen med sine billeder.';

  @override
  String get exportFormat => 'Gem som';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Ser godt ud på papir og på alle skærme';

  @override
  String get exportText => 'Tekstfil';

  @override
  String get exportTextDetail => 'Kun ordene, kan åbnes overalt';

  @override
  String get exportNothing => 'Der er ikke noget at gemme endnu.';

  @override
  String get calendarFileExport => 'Eksportér kalender';

  @override
  String get calendarFileExportDetail =>
      'Begivenheder og åbne opgaver til andre kalenderapps (.ics)';

  @override
  String get calendarFileImport => 'Importér kalender';

  @override
  String get calendarFileImportDetail => 'Tilføjer begivenhederne og opgaverne fra en .ics-fil';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tilføj $count poster?',
      one: 'Tilføj $count post?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Det, der allerede er i Vaelo, bliver, som det er.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poster er der allerede og springes over.',
      one: '$count post er der allerede og springes over.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count poster gentages på en måde, som Vaelo ikke kender. Kun deres første datoer tilføjes.',
      one:
          '$count post gentages på en måde, som Vaelo ikke kender. Kun den første dato tilføjes.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poster tilføjet',
      one: '$count post tilføjet',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'Der er intet nyt i denne fil.';

  @override
  String get calendarFileError => 'Filen er ikke en kalender.';

  @override
  String get dataReset => 'Begynd forfra';

  @override
  String get dataResetAction => 'Slet alle data';

  @override
  String get dataResetDetail => 'Rydder alle opgaver, noter, poster og indstillinger';

  @override
  String get dataResetTitle => 'Slet alt?';

  @override
  String get dataResetMessage =>
      'Alle data i Vaelo fjernes fra denne enhed for altid. Lav først en sikkerhedskopi, hvis du kan få brug for dem.';

  @override
  String get dataResetAgainTitle => 'Er du sikker?';

  @override
  String get dataResetAgainMessage => 'Det er sidste trin. Det kan ikke fortrydes.';

  @override
  String get dataResetConfirm => 'Slet alt';

  @override
  String get dataErrorNotJson => 'Filen er ikke en sikkerhedskopi fra Vaelo.';

  @override
  String get dataErrorNewer => 'Kopien er fra en nyere version af Vaelo. Opdater appen først.';

  @override
  String get dataErrorCorrupted => 'Kopien er beskadiget. Dine nuværende data er ikke ændret.';

  @override
  String get dataErrorSave => 'Filen kunne ikke gemmes.';

  @override
  String get dataErrorRead => 'Filen kunne ikke læses.';

  @override
  String get dataErrorPassword => 'Den adgangskode åbner ikke denne kopi.';

  @override
  String get dataErrorTooLarge => 'Denne fil er for stor til Vaelo.';

  @override
  String get passwordField => 'Adgangskode';

  @override
  String get passwordRepeat => 'Gentag adgangskoden';

  @override
  String get passwordShow => 'Vis adgangskode';

  @override
  String get passwordHide => 'Skjul adgangskode';

  @override
  String passwordShort(int count) {
    return 'Brug mindst $count tegn';
  }

  @override
  String get passwordDiffers => 'De to adgangskoder er forskellige';

  @override
  String get dataBackupWithPassword => 'Gem med adgangskode';

  @override
  String get dataBackupWithout => 'Gem uden adgangskode';

  @override
  String get dataBackupPasswordNote =>
      'Kopien kan kun åbnes med denne adgangskode. Ingen kan genskabe den, så gem den et sikkert sted.';

  @override
  String get dataBackupNone => 'Ingen sikkerhedskopi endnu';

  @override
  String dataBackupLast(String date) {
    return 'Seneste sikkerhedskopi: $date';
  }

  @override
  String get autoBackup => 'Automatisk sikkerhedskopi';

  @override
  String get autoBackupOff => 'Gemmer en kopi hver dag i en mappe, du vælger';

  @override
  String autoBackupOn(String folder) {
    return 'Hver dag i “$folder”. Kopier fra de seneste dage, uger og måneder beholdes.';
  }

  @override
  String get autoBackupFailed => 'Den seneste kopi kunne ikke gemmes';

  @override
  String get autoBackupNow => 'Gem en kopi nu';

  @override
  String get autoBackupChange => 'Skift mappe eller adgangskode';

  @override
  String get autoBackupStop => 'Slå fra';

  @override
  String get autoBackupStarted => 'Automatisk sikkerhedskopi er slået til';

  @override
  String get autoBackupFolderError =>
      'Vaelo kan ikke gemme noget i denne mappe. Vælg en anden.';

  @override
  String get autoBackupToast =>
      'Den automatiske sikkerhedskopi kunne ikke gemmes. Tjek mappen.';

  @override
  String get autoBackupLost => 'Den automatiske sikkerhedskopi er stoppet. Sæt den op igen.';

  @override
  String get dataPasswordTitle => 'Denne kopi har en adgangskode';

  @override
  String get dataPasswordOpen => 'Åbn';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Du kan fortryde det i $days dage.';
  }

  @override
  String get dataUndoRestore => 'Fortryd den seneste gendannelse';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Gendannet: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Det, der var i Vaelo før gendannelsen, kommer tilbage og erstatter det, der er der nu.';

  @override
  String get vaultAside => 'Data, der ikke kunne åbnes';

  @override
  String vaultAsideDetail(String day) {
    return 'Lagt til side: $day. Tryk for at prøve igen.';
  }

  @override
  String get vaultAsideTitle => 'Hent disse data tilbage?';

  @override
  String get vaultAsideMessage => 'De erstatter alt, hvad der er i Vaelo nu.';

  @override
  String get vaultAsideFailed => 'Disse data kan stadig ikke åbnes.';

  @override
  String get dataSamples => 'Slet eksemplerne';

  @override
  String get dataSamplesDetail => 'Det, du selv har tilføjet eller ændret, bliver';

  @override
  String get dataSamplesTitle => 'Slet eksemplerne?';

  @override
  String get dataSamplesMessage =>
      'Alle eksempler, du ikke har ændret, slettes for altid sammen med de XP og mærker, de gav. Dine egne ting bliver.';

  @override
  String get dataSamplesDone => 'Eksemplerne er slettet';

  @override
  String get searchHint => 'Søg overalt';

  @override
  String get searchIdleTitle => 'Hvad leder du efter?';

  @override
  String get searchIdleMessage =>
      'Opgaver, vaner, mål, noter, begivenheder, penge og dagbog samlet ét sted.';

  @override
  String get searchNothingMessage => 'Prøv et andet eller kortere ord.';

  @override
  String get searchRecent => 'Seneste søgninger';

  @override
  String get searchForget => 'Ryd';

  @override
  String get widgetAllDone => 'Alt er klaret for i dag';

  @override
  String get widgetFree => 'Intet planlagt';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ting at gøre',
      one: '1 ting at gøre',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Åbn Vaelo for at se din dag';

  @override
  String get lockTitle => 'Vaelo er låst';

  @override
  String get lockOpen => 'Lås op';

  @override
  String get lockReason => 'Lås Vaelo op';

  @override
  String get lockGone => 'Applåsen er slået fra, fordi telefonen ikke længere har en skærmlås.';

  @override
  String get trashToast => 'Slettet';

  @override
  String get trashRestored => 'Hentet tilbage';

  @override
  String get trashTitle => 'Slettet for nylig';

  @override
  String trashNote(int days) {
    return 'Du kan hente det tilbage i $days dage under Data og sikkerhedskopi.';
  }

  @override
  String get trashDayTaken => 'Der er allerede en side for denne dag. Slet den først.';

  @override
  String get trashEventGone =>
      'Begivenheden, som datoen hører til, findes ikke længere. Hent den tilbage først.';

  @override
  String get trashEmptyAction => 'Tøm';

  @override
  String get trashEmptyTitle => 'Her er intet';

  @override
  String trashEmptyMessage(int days) {
    return 'Det, du sletter, bliver her i $days dage, før det er væk for altid.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Slettet: $day';
  }

  @override
  String get csvDate => 'Dato';

  @override
  String get csvTitle => 'Titel';

  @override
  String get csvDone => 'Færdig';

  @override
  String get csvDue => 'Frist';

  @override
  String get csvPriority => 'Prioritet';

  @override
  String get csvCategory => 'Kategori';

  @override
  String get csvTags => 'Tags';

  @override
  String get csvHabit => 'Vane';

  @override
  String get csvCount => 'Antal';

  @override
  String get csvTarget => 'Mål';

  @override
  String get csvProgress => 'Fremskridt i procent';

  @override
  String get csvRating => 'Vurdering';

  @override
  String get csvText => 'Tekst';

  @override
  String get csvType => 'Type';

  @override
  String get csvAmount => 'Beløb';

  @override
  String get csvCurrency => 'Valuta';

  @override
  String get csvDescription => 'Beskrivelse';

  @override
  String get csvStart => 'Start';

  @override
  String get csvEnd => 'Slut';

  @override
  String get csvMinutes => 'Minutter';

  @override
  String get csvTask => 'Opgave';

  @override
  String get csvYes => 'ja';

  @override
  String get csvNo => 'nej';

  @override
  String get aboutTitle => 'Om';

  @override
  String get aboutTagline => 'Din dag, i det rette lys.';

  @override
  String aboutVersion(String version, String build) {
    return 'Version $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo samler opgaver, vaner, mål, noter, penge og fokus ét roligt sted. Appen virker uden konto og uden internet.';

  @override
  String get aboutPrivacy => 'Privatliv';

  @override
  String get aboutLicenses => 'Open source-licenser';

  @override
  String get errorsTitle => 'Fejlliste';

  @override
  String get errorsNote =>
      'Denne liste bliver på din telefon. Den nævner kun stedet i appen, hvor noget gik galt, og indeholder intet, du har skrevet. Hvis du melder et problem, kan du gemme den og sende den med.';

  @override
  String get errorsEmptyTitle => 'Ingen fejl';

  @override
  String get errorsEmptyMessage => 'Hvis noget går galt, bliver det skrevet ned her.';

  @override
  String get errorsClear => 'Ryd listen';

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
  String get aboutSource => 'Gratis og open source under MIT-licensen';

  @override
  String get creditsTitle => 'Medvirkende';

  @override
  String get creditsRole => 'Udvikling';

  @override
  String creditsText(String name) {
    return 'Vaelo er designet og udviklet af $name.';
  }

  @override
  String get creditsOpen => 'Åbn GitHub-profil';

  @override
  String get creditsFailed => 'Ingen app kunne åbne linket.';

  @override
  String get privacyTitle => 'Privatliv';

  @override
  String get privacyIntro => 'Vaelo er bygget, så dit liv forbliver dit.';

  @override
  String get privacyLocalTitle => 'Alt bliver her';

  @override
  String get privacyLocal =>
      'Dine data gemmes kun på denne enhed. Ingen konto, ingen server, ingen sky.';

  @override
  String get privacyEncryptedTitle => 'Krypteret lagring';

  @override
  String get privacyEncrypted =>
      'Databasen er krypteret med en tilfældig nøgle, som Android Keystore beskytter.';

  @override
  String get privacyOfflineTitle => 'Ingen adgang til internettet';

  @override
  String get privacyOffline =>
      'Vaelo kan ikke gå online. Ingen analyse, ingen reklamer, ingen sporing.';

  @override
  String get privacyRemindersTitle => 'Lokale påmindelser';

  @override
  String get privacyReminders =>
      'Notifikationer laves på din enhed og skjuler deres indhold på låseskærmen, hvis du har indstillet Android sådan. Til påmindelser og widgetten gemmes de titler, der vises, også uden for den krypterede database, i en mappe, som andre apps ikke kan læse.';

  @override
  String get privacyBackupTitle => 'Du bestemmer over kopier';

  @override
  String get privacyBackup =>
      'Data forlader kun Vaelo, når du laver en sikkerhedskopi, vælger en mappe til automatiske kopier eller gemmer noget som fil. Androids automatiske skykopi er slået fra for denne app.';

  @override
  String get welcomeTitle => 'Velkommen til Vaelo';

  @override
  String get welcomeMessage =>
      'Opgaver, vaner, mål, noter, penge og fokus. Ét roligt sted, helt på din telefon.';

  @override
  String get welcomeStart => 'Kom i gang';

  @override
  String get welcomePointOffline => 'Virker uden internet og konto';

  @override
  String get welcomePointPrivate => 'Krypteret og kun på denne enhed';

  @override
  String get welcomePointTogether => 'Alt hænger sammen i én visning';

  @override
  String get setupTitle => 'Gør den til din';

  @override
  String get setupName => 'Hvad skal Vaelo kalde dig?';

  @override
  String get setupNameHint => 'Dit navn (valgfrit)';

  @override
  String get setupTheme => 'Hvilket lys foretrækker du?';

  @override
  String get setupCurrency => 'Din valuta';

  @override
  String get setupContinue => 'Fortsæt';

  @override
  String get readyTitle => 'Begynd, når du har lyst';

  @override
  String get readyMessage =>
      'Begynd med en blank side, eller se dig omkring med eksempeldata først.';

  @override
  String get readyFresh => 'Start på en frisk';

  @override
  String get readySample => 'Udforsk med eksempler';

  @override
  String get readySampleNote =>
      'Du kan altid slette eksemplerne under Indstillinger, Data og sikkerhedskopi.';

  @override
  String get readyRestore => 'Jeg har en sikkerhedskopi';

  @override
  String get readyLoading => 'Gør din dag klar…';

  @override
  String get sampleHabitWalk => 'Morgentur';

  @override
  String get sampleHabitRead => 'Læs 20 sider';

  @override
  String get sampleHabitWater => 'Drik vand';

  @override
  String get sampleHabitStrength => 'Styrketræning';

  @override
  String get sampleHabitMeditate => 'Meditér';

  @override
  String get sampleHabitPlan => 'Planlæg i morgen';

  @override
  String get sampleGoalRun => 'Løb 10 kilometer';

  @override
  String get sampleGoalRunInfo => 'Byg langsomt op: to lette ture og én lang om ugen.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Lancér min portfolio';

  @override
  String get sampleGoalPortfolioInfo => 'En lille side med fem projekter, jeg er stolt af.';

  @override
  String get sampleGoalPortfolioStep1 => 'Vælge fem projekter';

  @override
  String get sampleGoalPortfolioStep2 => 'Skrive casebeskrivelserne';

  @override
  String get sampleGoalPortfolioStep3 => 'Designe forsiden';

  @override
  String get sampleGoalPortfolioStep4 => 'Bygge og teste på mobil';

  @override
  String get sampleGoalPortfolioStep5 => 'Udgive og dele';

  @override
  String get sampleGoalTrip => 'Spar op til Japan';

  @override
  String get sampleGoalTripInfo => 'To uger om foråret: Tokyo, Kyoto og kysten.';

  @override
  String get sampleGoalPhoto => 'Afslut fotokurset';

  @override
  String get sampleGoalPhotoStep1 => 'Lys og komposition';

  @override
  String get sampleGoalPhotoStep2 => 'Gadefotografi';

  @override
  String get sampleGoalPhotoStep3 => 'Afsluttende projekt';

  @override
  String get sampleTaskSlides => 'Færdiggør kvartalspræsentationen';

  @override
  String get sampleTaskSlidesInfo => 'Højst ti slides. Begynd med kundens historie.';

  @override
  String get sampleTaskSlidesStep1 => 'Opdatere tallene';

  @override
  String get sampleTaskSlidesStep2 => 'Forenkle diagrammerne';

  @override
  String get sampleTaskSlidesStep3 => 'Øve højt én gang';

  @override
  String get sampleTaskInbox => 'Svar på tre vigtige mails';

  @override
  String get sampleTaskStandup => 'Kort møde med teamet';

  @override
  String get sampleTaskCase => 'Skriv den anden casebeskrivelse';

  @override
  String get sampleTaskGroceries => 'Køb ind til ugen';

  @override
  String get sampleTaskPlants => 'Vand planterne';

  @override
  String get sampleTaskCall => 'Ring til mormor';

  @override
  String get sampleTaskDentist => 'Bestil tid til bilsyn';

  @override
  String get sampleTaskBill => 'Send fakturaen';

  @override
  String get sampleTaskHero => 'Skitsér forsiden til portfolioen';

  @override
  String get sampleTaskShoes => 'Køb nye løbesko';

  @override
  String get sampleTaskHotel => 'Sammenlign hoteller i Kyoto';

  @override
  String get sampleTaskReport => 'Læs teamets rapport igennem';

  @override
  String get sampleTaskPassport => 'Forny passet';

  @override
  String get samplePast1 => 'Forbered mødets dagsorden';

  @override
  String get samplePast2 => 'Ryd op på skrivebordet';

  @override
  String get samplePast3 => 'Betal elregningen';

  @override
  String get samplePast4 => 'Lav disposition til blogindlægget';

  @override
  String get samplePast5 => 'Reparer køkkenlampen';

  @override
  String get samplePast6 => 'Sikkerhedskopiér billederne';

  @override
  String get samplePast7 => 'Send feedback til designteamet';

  @override
  String get samplePast8 => 'Hent pakken';

  @override
  String get samplePast9 => 'Planlæg weekendturen';

  @override
  String get samplePast10 => 'Opdater projektets tidsplan';

  @override
  String get samplePast11 => 'Ryd op på arbejdspladsen';

  @override
  String get samplePast12 => 'Lær ti nye ord';

  @override
  String get samplePast13 => 'Lav frokost til i morgen';

  @override
  String get samplePast14 => 'Skriv udgivelsesnoter';

  @override
  String get samplePast15 => 'Aflever biblioteksbøgerne';

  @override
  String get samplePast16 => 'Stræk ud i ti minutter';

  @override
  String get sampleTagDeep => 'dybt arbejde';

  @override
  String get sampleTagQuick => 'hurtigt';

  @override
  String get sampleTagTravel => 'rejse';

  @override
  String get sampleTagKitchen => 'køkken';

  @override
  String get sampleNoteKyotoTitle => 'Kyoto på fire dage';

  @override
  String get sampleNoteKyoto =>
      'Begynd tidligt\n• Fushimi Inari før klokken otte\n• Te i Uji på dag to\n• Lad én eftermiddag være uden plan\nDe stille gader bag templerne er det bedste.';

  @override
  String get sampleNoteIdeasTitle => 'Idéer til portfolioen';

  @override
  String get sampleNoteIdeas =>
      'Vis processen, ikke kun resultatet.\nÉn side pr. projekt, én sætning, der forklarer, hvorfor det betød noget.';

  @override
  String get sampleNoteMarketTitle => 'Weekendmarked';

  @override
  String get sampleNoteMarket1 => 'Tomater';

  @override
  String get sampleNoteMarket2 => 'Frisk basilikum';

  @override
  String get sampleNoteMarket3 => 'Surdejsbrød';

  @override
  String get sampleNoteMarket4 => 'Oliven';

  @override
  String get sampleNotePastaTitle => 'Citronpasta';

  @override
  String get sampleNotePasta =>
      'Skallen først, saften sidst. Gem en kop af pastavandet, og gør det hele færdigt på panden.';

  @override
  String get sampleNoteBooksTitle => 'Bøger, jeg vil læse';

  @override
  String get sampleNoteBooks1 => 'En roman ved havet';

  @override
  String get sampleNoteBooks2 => 'Noget om arkitektur';

  @override
  String get sampleNoteBooks3 => 'Essays til toget';

  @override
  String get sampleNoteMeetingTitle => 'Workshop med teamet';

  @override
  String get sampleNoteMeeting =>
      'Beslutninger\n• Udgiv den nye introduktion først\n• Test med fem personer før månedens udgang';

  @override
  String get sampleNoteQuoteTitle => 'Værd at huske';

  @override
  String get sampleNoteQuote => 'Klarhed kommer af at gøre, ikke af at tænke på at gøre.';

  @override
  String get sampleMoneySalary => 'Løn';

  @override
  String get sampleMoneyFreelance => 'Logodesign';

  @override
  String get sampleMoneyRent => 'Husleje';

  @override
  String get sampleMoneyMarket => 'Bondemarked';

  @override
  String get sampleMoneySupermarket => 'Supermarked';

  @override
  String get sampleMoneyTrain => 'Togbillet';

  @override
  String get sampleMoneyFuel => 'Brændstof';

  @override
  String get sampleMoneyCoffee => 'Kaffe med en ven';

  @override
  String get sampleMoneyDinner => 'Middag ude';

  @override
  String get sampleMoneyLunch => 'Frokost på hjørnet';

  @override
  String get sampleMoneyCinema => 'Biograf';

  @override
  String get sampleMoneyBooks => 'Boghandel';

  @override
  String get sampleMoneyPharmacy => 'Apotek';

  @override
  String get sampleMoneyShoes => 'Vinterjakke';

  @override
  String get sampleSubMusic => 'Musikstreaming';

  @override
  String get sampleSubCloud => 'Cloudlager';

  @override
  String get sampleSubGym => 'Klatrehal';

  @override
  String get sampleSubMagazine => 'Designmagasin';

  @override
  String get sampleAccountBank => 'Lønkonto';

  @override
  String get sampleAccountCash => 'Kontanter';

  @override
  String get sampleAccountSavings => 'Opsparing';

  @override
  String get sampleEventDinner => 'Middag med Maya';

  @override
  String get sampleEventDinnerPlace => 'Den Lille Have';

  @override
  String get sampleEventWorkshop => 'Workshop med teamet';

  @override
  String get sampleEventWorkshopPlace => 'Lokale 4';

  @override
  String get sampleEventDentist => 'Tandlæge';

  @override
  String get sampleEventTrip => 'Weekend i bjergene';

  @override
  String get sampleEventConcert => 'Koncert i det fri';

  @override
  String get sampleDay1 => 'Kaffe i solen, før nogen andre var vågne.';

  @override
  String get sampleDay2 => 'Præsentationen gik bedre end ventet.';

  @override
  String get sampleDay3 => 'En lang samtale med en gammel ven.';

  @override
  String get sampleDay4 => 'Fandt fejlen, der havde generet os i en uge.';

  @override
  String get sampleDay5 => 'Lavede noget nyt, og det lykkedes.';

  @override
  String get sampleDay6 => 'Løb længere end nogensinde.';

  @override
  String get sampleDay7 => 'En aften helt uden skærme.';

  @override
  String get sampleDay8 => 'Nogen takkede mig for en lille ting, jeg havde glemt.';

  @override
  String get sampleDay9 => 'Første side i en rigtig god bog.';

  @override
  String get sampleDay10 => 'Regn på ruden og ingen steder at skulle hen.';

  @override
  String get sampleReflection1 =>
      'Rolig dag. Jeg lagde mærke til, at jeg arbejder bedre, når telefonen er i et andet rum.';

  @override
  String get sampleReflection2 =>
      'For mange møder, men gåturen hjem satte tingene på plads igen.';

  @override
  String get sampleReflection3 =>
      'Jeg vil holde morgenerne langsomme. De afgør, hvordan resten går.';

  @override
  String get sampleAnswer1 => 'At der var tid nok i dag.';

  @override
  String get sampleAnswer2 => 'At begynde er det meste af arbejdet.';

  @override
  String get sampleWin1 => 'Holdt gåstimen og blev færdig med præsentationen.';

  @override
  String get sampleWin2 => 'Tre aftener med rigtigt fokus på portfolioen.';

  @override
  String get sampleLesson1 => 'Planlæg færre ting om mandagen.';

  @override
  String get sampleLesson2 => 'Fokus om morgenen, møder om eftermiddagen.';

  @override
  String get sampleIntention1 => 'Færdiggør den anden casebeskrivelse';

  @override
  String get sampleIntention2 => 'To løbeture og én lang gåtur';

  @override
  String get sampleIntention3 => 'Én aften offline';
}

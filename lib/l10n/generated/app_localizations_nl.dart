// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Sluiten';

  @override
  String get commonBack => 'Terug';

  @override
  String get commonCancel => 'Annuleren';

  @override
  String get commonSave => 'Opslaan';

  @override
  String get commonDone => 'Klaar';

  @override
  String get commonDelete => 'Verwijderen';

  @override
  String get commonEdit => 'Bewerken';

  @override
  String get commonClear => 'Wissen';

  @override
  String get commonUndo => 'Ongedaan maken';

  @override
  String get commonRedo => 'Opnieuw';

  @override
  String get commonAdd => 'Toevoegen';

  @override
  String get tasksDuplicate => 'Dupliceren';

  @override
  String get commonNone => 'Geen';

  @override
  String get commonAll => 'Alles';

  @override
  String get commonMore => 'Meer opties';

  @override
  String get commonSearch => 'Zoeken';

  @override
  String get commonFilter => 'Filteren';

  @override
  String get commonLoading => 'Laden';

  @override
  String get commonSeeAll => 'Alles bekijken';

  @override
  String get commonOff => 'Uit';

  @override
  String get commonOn => 'Aan';

  @override
  String get commonDecrease => 'Verlagen';

  @override
  String get commonIncrease => 'Verhogen';

  @override
  String get commonRequired => 'Dit veld is verplicht';

  @override
  String get commonDiscardTitle => 'Wijzigingen weggooien?';

  @override
  String get commonDiscardMessage => 'Wat je hier hebt gewijzigd, wordt niet opgeslagen.';

  @override
  String get commonDiscard => 'Weggooien';

  @override
  String get commonNoResults => 'Niets gevonden';

  @override
  String get commonNoResultsMessage => 'Probeer een ander woord of minder filters.';

  @override
  String get errorTitle => 'Dat is niet gelukt';

  @override
  String get errorMessage => 'Je gegevens zijn veilig op dit apparaat. Probeer het opnieuw.';

  @override
  String get errorRetry => 'Opnieuw proberen';

  @override
  String get vaultTitle => 'Vaelo kan je gegevens niet openen';

  @override
  String get vaultMessage =>
      'De sleutel die je gegevens beschermt, kon niet worden gelezen. Er is niets verwijderd. Je telefoon opnieuw opstarten helpt vaak.';

  @override
  String get vaultMessageKeyGone =>
      'De sleutel die je gegevens beschermt, bestaat niet meer. Niemand kan deze gegevens nog openen. Alleen een back-up kan ze terugbrengen.';

  @override
  String get vaultMessageFull =>
      'Er is geen ruimte meer op deze telefoon. Er is niets verwijderd. Maak wat ruimte vrij en probeer het opnieuw.';

  @override
  String get vaultMessageUpgrade =>
      'Je gegevens konden niet worden klaargemaakt voor deze versie van Vaelo. Ze zijn er nog, precies zoals ze waren. Start je telefoon opnieuw op en probeer het nog eens.';

  @override
  String get vaultMessageOther =>
      'Er ging iets mis bij het openen van je gegevens. Er is niets verwijderd. Je telefoon opnieuw opstarten helpt vaak.';

  @override
  String get vaultRetry => 'Opnieuw proberen';

  @override
  String get saveFailed => 'Dat kon niet worden opgeslagen. Probeer het opnieuw.';

  @override
  String get saveRetrying => 'Nog niet opgeslagen. Vaelo blijft het proberen.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teksten die niet waren opgeslagen, zijn nu notities.',
      one: 'Een tekst die niet was opgeslagen, is nu een notitie.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'De gegevens die niet open kunnen, worden verwijderd en vervangen door de back-up van $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'De gegevens die niet open kunnen, worden $days dagen apart gezet en vervangen door de back-up van $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'De gegevens die niet open kunnen, worden definitief verwijderd en Vaelo begint leeg.';

  @override
  String vaultResetAside(int days) {
    return 'De gegevens die niet open kunnen, worden $days dagen apart gezet en Vaelo begint leeg. Bij Instellingen → Gegevens en back-up kun je proberen ze weer te openen.';
  }

  @override
  String get dayToday => 'Vandaag';

  @override
  String get dayTomorrow => 'Morgen';

  @override
  String get dayYesterday => 'Gisteren';

  @override
  String get dayNextWeek => 'Volgende week';

  @override
  String get timeAllDay => 'Hele dag';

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
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours u');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours u');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes min');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => 'Kies een datum';

  @override
  String get pickerTime => 'Kies een tijd';

  @override
  String get pickerHour => 'Uur';

  @override
  String get pickerMinute => 'Minuut';

  @override
  String pickerUseTime(String time) {
    return '$time gebruiken';
  }

  @override
  String get pickerPreviousMonth => 'Vorige maand';

  @override
  String get pickerNextMonth => 'Volgende maand';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Pictogram $_temp0';
  }

  @override
  String get hueDawn => 'Ochtendoranje';

  @override
  String get hueTide => 'Zeegroen';

  @override
  String get hueGold => 'Goud';

  @override
  String get hueSky => 'Hemelsblauw';

  @override
  String get hueLeaf => 'Bladgroen';

  @override
  String get hueRose => 'Roze';

  @override
  String get hueIris => 'Irispaars';

  @override
  String get hueClay => 'Klei';

  @override
  String get navToday => 'Vandaag';

  @override
  String get navTasks => 'Taken';

  @override
  String get navHabits => 'Gewoontes';

  @override
  String get navSpaces => 'Ruimtes';

  @override
  String get navCreate => 'Iets nieuws maken';

  @override
  String get moduleCalendar => 'Agenda';

  @override
  String get moduleGoals => 'Doelen';

  @override
  String get moduleNotes => 'Notities';

  @override
  String get moduleFinance => 'Geld';

  @override
  String get moduleFocus => 'Focus';

  @override
  String get moduleJournal => 'Dagboek';

  @override
  String get moduleReview => 'Weekoverzicht';

  @override
  String get moduleAchievements => 'Prestaties';

  @override
  String get moduleTimeline => 'Levenslijn';

  @override
  String get moduleStatistics => 'Statistieken';

  @override
  String get moduleSettings => 'Instellingen';

  @override
  String get categoryPersonal => 'Persoonlijk';

  @override
  String get categoryWork => 'Werk';

  @override
  String get categoryHome => 'Thuis';

  @override
  String get categoryErrands => 'Klusjes';

  @override
  String get categoryStudy => 'Studie';

  @override
  String get categoryHealth => 'Gezondheid';

  @override
  String get categoryMind => 'Geest';

  @override
  String get categoryMovement => 'Beweging';

  @override
  String get categoryGrowth => 'Groei';

  @override
  String get categoryCareer => 'Loopbaan';

  @override
  String get categoryWellbeing => 'Welzijn';

  @override
  String get categoryLearning => 'Leren';

  @override
  String get categoryFinances => 'Financiën';

  @override
  String get categoryRelationships => 'Relaties';

  @override
  String get categoryIdeas => 'Ideeën';

  @override
  String get categoryReference => 'Naslag';

  @override
  String get categoryGroceries => 'Boodschappen';

  @override
  String get categoryHousing => 'Wonen';

  @override
  String get categoryTransport => 'Vervoer';

  @override
  String get categoryDining => 'Uit eten';

  @override
  String get categoryLeisure => 'Vrije tijd';

  @override
  String get categoryShopping => 'Winkelen';

  @override
  String get categorySubscriptions => 'Abonnementen';

  @override
  String get categorySalary => 'Salaris';

  @override
  String get categoryFreelance => 'Freelance';

  @override
  String get categoryGifts => 'Cadeaus';

  @override
  String get categoryOtherIncome => 'Overige inkomsten';

  @override
  String get categoryNone => 'Geen categorie';

  @override
  String get categoryField => 'Categorie';

  @override
  String get categoryNew => 'Nieuwe categorie';

  @override
  String get categoryEdit => 'Categorie bewerken';

  @override
  String get categoryName => 'Naam';

  @override
  String get categoryNameHint => 'Bijvoorbeeld Tuin';

  @override
  String get categoryColor => 'Kleur';

  @override
  String get categoryIcon => 'Pictogram';

  @override
  String get categoryDeleteTitle => 'Deze categorie verwijderen?';

  @override
  String get categoryDeleteMessage =>
      'De items erin blijven en verliezen alleen hun categorie. Een budget ervoor wordt verwijderd.';

  @override
  String get categoriesTitle => 'Categorieën';

  @override
  String get categoriesTasks => 'Taken';

  @override
  String get categoriesHabits => 'Gewoontes';

  @override
  String get categoriesGoals => 'Doelen';

  @override
  String get categoriesNotes => 'Notities';

  @override
  String get reminderField => 'Herinnering';

  @override
  String get reminderAdd => 'Tijd toevoegen';

  @override
  String get reminderNone => 'Geen herinnering';

  @override
  String get reminderAtTime => 'Op het moment zelf';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten ervoor',
      one: '$minutes minuut ervoor',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours uur ervoor',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagen ervoor',
      one: '$days dag ervoor',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Meldingen toestaan?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo heeft je toestemming nodig om je te herinneren. Herinneringen worden alleen op dit apparaat gemaakt.';

  @override
  String get reminderPermissionAllow => 'Toestaan';

  @override
  String get reminderBlocked =>
      'Meldingen van Vaelo zijn geblokkeerd in de Android-instellingen.';

  @override
  String get reminderOpenSettings => 'Instellingen openen';

  @override
  String get tagsField => 'Labels';

  @override
  String get tagsHint => 'Label toevoegen';

  @override
  String tagsRemove(String name) {
    return 'Label $name verwijderen';
  }

  @override
  String get tagsEmptyTitle => 'Nog geen labels';

  @override
  String get tagsEmptyMessage => 'Labels die je aan taken en notities geeft, komen hier samen.';

  @override
  String get tagsPageDetail => 'Hernoemen, samenvoegen of verwijderen';

  @override
  String get tagsEdit => 'Label bewerken';

  @override
  String tagsMerge(String name) {
    return 'Samenvoegen met #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Alles met #$tag krijgt in plaats daarvan #$name.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return '#$name overal verwijderen?';
  }

  @override
  String get tagsRemoveMessage => 'De taken en notities zelf blijven.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count taken',
      one: '$count taak',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Dit is hier niet meer';

  @override
  String get commonMissingMessage =>
      'Misschien is het verwijderd. Ga terug om al het andere te zien.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Deadline: $when';
  }

  @override
  String get notifyHabitBody => 'Een kleine stap telt ook. Begin wanneer je wilt.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Je reeks van $days dagen wacht op vandaag.',
      one: 'Je reeks van $days dag wacht op vandaag.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name wordt binnenkort verlengd';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Budget bereikt';

  @override
  String get notifyBudgetCloseTitle => 'Budget bijna op';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: $spent van $budget uitgegeven deze maand.';
  }

  @override
  String get notifyFocusDoneTitle => 'Focussessie voltooid';

  @override
  String get notifyFocusDoneBody => 'Goed gedaan. Tijd voor een pauze.';

  @override
  String get notifyBreakDoneTitle => 'De pauze is voorbij';

  @override
  String get notifyBreakDoneBody => 'Klaar voor de volgende ronde?';

  @override
  String get notifyFocusRunning => 'Aan het focussen';

  @override
  String get notifyBreakRunning => 'Pauze';

  @override
  String get notifyFocusLiveBody => 'Tik om terug te gaan naar Vaelo.';

  @override
  String get channelTasks => 'Taakherinneringen';

  @override
  String get channelHabits => 'Gewoonteherinneringen';

  @override
  String get channelEvents => 'Afspraakherinneringen';

  @override
  String get channelSubscriptions => 'Verlenging van abonnementen';

  @override
  String get channelFocus => 'Focus en pauzes';

  @override
  String get channelFocusLive => 'Lopende timer';

  @override
  String get channelBudgets => 'Budgetmeldingen';

  @override
  String get channelJournal => 'Dagboekherinnering';

  @override
  String get channelReview => 'Herinnering aan het weekoverzicht';

  @override
  String get channelBackup => 'Back-upherinnering';

  @override
  String get channelGoals => 'Doelherinneringen';

  @override
  String get channelSummary => 'Dagoverzicht';

  @override
  String get notifyActionDone => 'Klaar';

  @override
  String notifyActionSnooze(String time) {
    return 'Over $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name komt binnenkort';
  }

  @override
  String get notifyJournalTitle => 'Hoe was je dag?';

  @override
  String get notifyJournalBody => 'Een paar woorden in je dagboek zijn genoeg.';

  @override
  String get notifyReviewTitle => 'Tijd om terug te kijken';

  @override
  String get notifyReviewBody => 'Je week is klaar voor het overzicht.';

  @override
  String get notifyBackupTitle => 'Tijd voor een back-up';

  @override
  String get notifyBackupNever => 'Je hebt nog geen back-up.';

  @override
  String notifyBackupLast(String date) {
    return 'Je laatste back-up is van $date.';
  }

  @override
  String get notifySummaryTitle => 'Jouw dag';

  @override
  String get notifyHidden => 'Open Vaelo om het te zien.';

  @override
  String get tasksTitle => 'Taken';

  @override
  String get tasksViewToday => 'Vandaag';

  @override
  String get tasksViewUpcoming => 'Gepland';

  @override
  String get tasksViewOverdue => 'Te laat';

  @override
  String get tasksViewAll => 'Open';

  @override
  String get tasksViewDone => 'Klaar';

  @override
  String get tasksSearchHint => 'Zoek taken, labels en stappen';

  @override
  String get tasksQuickAdd => 'Taak voor vandaag toevoegen';

  @override
  String get tasksQuickAddAny => 'Taak toevoegen';

  @override
  String tasksQuickHelp(String time) {
    return 'Typ een dag zoals ‘morgen’, een ritme zoals ‘elke maandag’, een tijd zoals $time, #woord voor een label of !, !! en !!! voor de prioriteit';
  }

  @override
  String get tasksQuickDays =>
      'elke, iedere, vorige, afgelopen, volgende, goede, de, een, witte, goede, tweede |  | vandaag | morgen | overmorgen | maandag, op maandag | dinsdag, op dinsdag | woensdag, op woensdag | donderdag, op donderdag | vrijdag, op vrijdag | zaterdag, op zaterdag | zondag, op zondag';

  @override
  String get tasksQuickRepeats =>
      'elke dag, dagelijks, iedere dag | elke week, wekelijks, iedere week | elke maand, maandelijks, iedere maand | elk jaar, jaarlijks, ieder jaar | elke werkdag, iedere werkdag | elke maandag, iedere maandag | elke dinsdag, iedere dinsdag | elke woensdag, iedere woensdag | elke donderdag, iedere donderdag | elke vrijdag, iedere vrijdag | elke zaterdag, iedere zaterdag | elke zondag, iedere zondag | elke # dagen, om de # dagen | elke # weken, om de # weken | elke # maanden, om de # maanden';

  @override
  String tasksQuickAdded(String day) {
    return 'Taak toegevoegd: $day';
  }

  @override
  String get tasksNew => 'Nieuwe taak';

  @override
  String get tasksEdit => 'Taak bewerken';

  @override
  String get tasksFieldTitle => 'Titel';

  @override
  String get tasksFieldTitleHint => 'Wat moet er gebeuren?';

  @override
  String get tasksFieldDescription => 'Beschrijving';

  @override
  String get tasksFieldDescriptionHint => 'Details, links, context';

  @override
  String get tasksFieldPriority => 'Prioriteit';

  @override
  String get tasksFieldDue => 'Deadline';

  @override
  String get tasksFieldTime => 'Tijd';

  @override
  String get tasksFieldRepeat => 'Herhalen';

  @override
  String get tasksFieldGoal => 'Doel';

  @override
  String get tasksFieldSteps => 'Stappen';

  @override
  String get tasksNoGoal => 'Niet gekoppeld aan een doel';

  @override
  String get tasksNoDate => 'Geen datum';

  @override
  String get tasksNoTime => 'Elk moment';

  @override
  String get tasksStepHint => 'Stap toevoegen';

  @override
  String get tasksStepRemove => 'Stap verwijderen';

  @override
  String get tasksPriorityNone => 'Geen';

  @override
  String get tasksPriorityLow => 'Laag';

  @override
  String get tasksPriorityMedium => 'Gemiddeld';

  @override
  String get tasksPriorityHigh => 'Hoog';

  @override
  String tasksPriorityLabel(String level) {
    return 'Prioriteit: $level';
  }

  @override
  String get tasksRepeatNever => 'Herhaalt niet';

  @override
  String get tasksRepeatDaily => 'Elke dag';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elke $count dagen',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Elke week';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elke $count weken',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Elke maand';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elke $count maanden',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Elk jaar';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Elke $count jaar');
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule: $days';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(nth, {
      'first': 'eerste $name',
      'second': 'tweede $name',
      'third': 'derde $name',
      'fourth': 'vierde $name',
      'other': 'laatste $name',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return 'Dag $day';
  }

  @override
  String get tasksRepeatFromDone => 'na voltooiing';

  @override
  String get tasksRepeatUnitDay => 'Dag';

  @override
  String get tasksRepeatUnitWeek => 'Week';

  @override
  String get tasksRepeatUnitMonth => 'Maand';

  @override
  String get tasksRepeatUnitYear => 'Jaar';

  @override
  String get tasksRepeatEvery => 'Elke';

  @override
  String get tasksRepeatWeekdays => 'Op deze dagen';

  @override
  String get tasksRepeatWhichDay => 'Welke dag';

  @override
  String get tasksRepeatAfterDone => 'Tel vanaf voltooiing';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'De volgende datum volgt op de dag waarop je klaar bent, niet op de geplande dag.';

  @override
  String get tasksRepeatEndDate => 'Tot een datum';

  @override
  String get tasksRepeatEndTimes => 'Een aantal keer';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer',
      one: 'Eén keer',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Niet herhalen';

  @override
  String get tasksComplete => 'Markeren als klaar';

  @override
  String get tasksReopen => 'Heropenen';

  @override
  String get tasksCompletedToast => 'Klaar. Goed gedaan.';

  @override
  String tasksCompletedNext(String day) {
    return 'Klaar. De volgende: $day';
  }

  @override
  String get tasksPostponedToast => 'Verplaatst naar morgen';

  @override
  String get tasksDeleteTitle => 'Deze taak verwijderen?';

  @override
  String tasksSkippedToast(String day) {
    return 'Overgeslagen. De volgende: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Niets meer voor vandaag';

  @override
  String get tasksEmptyTodayMessage => 'Geniet van de ruimte, of plan iets kleins.';

  @override
  String get tasksEmptyUpcomingTitle => 'De weg ligt open';

  @override
  String get tasksEmptyUpcomingMessage => 'Taken met een latere datum wachten hier.';

  @override
  String get tasksEmptyOverdueTitle => 'Helemaal bij';

  @override
  String get tasksEmptyOverdueMessage => 'Geen enkele taak is te laat.';

  @override
  String get tasksEmptyUndatedTitle => 'Elke taak heeft een datum';

  @override
  String get tasksEmptyUndatedMessage =>
      'Ideeën en taken voor ooit wachten hier, zonder datum.';

  @override
  String get tasksEmptyAllTitle => 'Begin met één taak';

  @override
  String get tasksEmptyAllMessage => 'Schrijf op wat je bezighoudt. Details kunnen later.';

  @override
  String get tasksEmptyDoneTitle => 'Nog niets afgerond';

  @override
  String get tasksEmptyDoneMessage => 'Voltooide taken komen hier samen.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done van $total stappen';
  }

  @override
  String get tasksDetail => 'Taak';

  @override
  String tasksCompletedOn(String day) {
    return 'Voltooid: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Gemaakt: $day';
  }

  @override
  String get tasksStartFocus => 'Hierop focussen';

  @override
  String get tasksFilterTitle => 'Sorteren en filteren';

  @override
  String get tasksFilterReset => 'Filters wissen';

  @override
  String filterRemove(String name) {
    return 'Filter verwijderen: $name';
  }

  @override
  String get tasksSavedFilters => 'Opgeslagen filters';

  @override
  String get tasksFilterName => 'Dit filter opslaan als…';

  @override
  String get tasksChange => 'Wijzigen';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count taken gewijzigd',
      one: '$count taak gewijzigd',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Geschatte tijd';

  @override
  String get tasksNoPlanned => 'Geen schatting';

  @override
  String get tasksSwipePostpone => 'Uitstellen';

  @override
  String get tasksSwipeMove => 'Een andere dag kiezen';

  @override
  String get tasksSort => 'Sorteren op';

  @override
  String get tasksSortOwn => 'Mijn eigen volgorde';

  @override
  String get tasksSortDue => 'Deadline';

  @override
  String get tasksSortPriority => 'Prioriteit';

  @override
  String get tasksSortTitle => 'Titel';

  @override
  String get tasksSortNewest => 'Nieuwste eerst';

  @override
  String get tasksSelect => 'Taken selecteren';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geselecteerd',
    );
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Alles selecteren';

  @override
  String get tasksMove => 'Verplaatsen';

  @override
  String tasksMovedTo(String day) {
    return 'Verplaatst naar: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count taken klaar',
      one: '$count taak klaar',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count taken verwijderen?',
      one: '$count taak verwijderen?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Te laat';

  @override
  String get habitsTitle => 'Gewoontes';

  @override
  String get habitsNew => 'Nieuwe gewoonte';

  @override
  String get habitsEdit => 'Gewoonte bewerken';

  @override
  String get habitsDetail => 'Gewoonte';

  @override
  String habitsProgressToday(String done, String total) {
    return '$done van $total gedaan';
  }

  @override
  String get habitsAllDone => 'Alle gewoontes gedaan. Prachtig.';

  @override
  String get habitsKeepGoing => 'Eén kleine stap tegelijk.';

  @override
  String get habitsNoneDue => 'Niets gepland voor deze dag.';

  @override
  String get habitsEmptyTitle => 'Laat je eerste gewoonte groeien';

  @override
  String get habitsEmptyMessage =>
      'Kies iets dat zo klein is dat het ook op je slechtste dag lukt.';

  @override
  String get habitsFieldName => 'Naam';

  @override
  String get habitsFieldNameHint => 'Bijvoorbeeld 10 bladzijden lezen';

  @override
  String get habitsFieldDescription => 'Waarom het ertoe doet';

  @override
  String get habitsFieldDescriptionHint => 'Een reden om naar terug te keren';

  @override
  String get habitsFieldSchedule => 'Hoe vaak';

  @override
  String get habitsFieldTarget => 'Keer per dag';

  @override
  String get habitsFieldUnit => 'Eenheid';

  @override
  String get habitsFieldUnitHint => 'glazen, minuten, pagina\'s…';

  @override
  String get habitsReachTarget => 'Aanvullen tot het doel';

  @override
  String get habitsFocusMinutes => 'Focus telt in minuten';

  @override
  String get habitsFocusMinutesDetail =>
      'Een focussessie telt met haar minuten mee. Anders telt ze één keer.';

  @override
  String get habitsFieldStart => 'Startdatum';

  @override
  String get habitsFieldReminder => 'Dagelijkse herinnering';

  @override
  String get habitsFieldColor => 'Kleur';

  @override
  String get habitsFieldIcon => 'Pictogram';

  @override
  String get habitsScheduleDaily => 'Dagelijks';

  @override
  String get habitsScheduleWeekdays => 'Dagen';

  @override
  String get habitsSchedulePerWeek => 'Wekelijks';

  @override
  String get habitsScheduleInterval => 'Anders';

  @override
  String get habitsScheduleTimesPerWeek => 'Keer per week';

  @override
  String get habitsScheduleEveryDays => 'Dagen ertussen';

  @override
  String get habitsLabelDaily => 'Elke dag';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer per week',
      one: 'Eén keer per week',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elke $count dagen',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'In het weekend';

  @override
  String get habitsLabelWorkdays => 'Doordeweeks';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen',
      one: '$count dag',
      zero: 'Nog geen reeks',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weken',
      one: '$count week',
      zero: 'Nog geen reeks',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Huidige reeks';

  @override
  String get habitsStatBest => 'Beste reeks';

  @override
  String get habitsStatMonth => 'Laatste 30 dagen';

  @override
  String get habitsStatWeek => 'Deze week';

  @override
  String get habitsStatTotal => 'Totaal';

  @override
  String get habitsHistoryHint => 'Tik op een eerdere dag om die te wijzigen.';

  @override
  String get habitsWeeklyChart => 'Succes per week';

  @override
  String get habitsWeeklyChartLabel => 'Slagingspercentage van elk van de laatste weken';

  @override
  String habitsMark(String name) {
    return '$name markeren als gedaan';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: $done van $total vandaag. Eén toevoegen';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: vandaag $done van $total. Aantal wijzigen';
  }

  @override
  String habitsUnmark(String name) {
    return '$name wissen voor deze dag';
  }

  @override
  String get habitsArchive => 'Archiveren';

  @override
  String get habitsRestore => 'Terugzetten';

  @override
  String get habitsArchived => 'Gearchiveerde gewoontes';

  @override
  String get habitsArchivedToast => 'Gewoonte gearchiveerd';

  @override
  String get habitsRestoredToast => 'Gewoonte teruggezet';

  @override
  String get habitsArchivedEmpty => 'Geen gearchiveerde gewoontes';

  @override
  String get habitsArchivedEmptyMessage =>
      'Gewoontes die je archiveert, rusten hier met hun geschiedenis.';

  @override
  String get habitsDeleteTitle => 'Deze gewoonte verwijderen?';

  @override
  String get habitsDeleteMessage =>
      'Ook de hele geschiedenis wordt verwijderd. Archiveer de gewoonte om die te bewaren.';

  @override
  String get habitsDone => 'Gedaan';

  @override
  String get habitsNotDone => 'Niet gedaan';

  @override
  String habitsWeekOf(String day) {
    return 'Week van $day';
  }

  @override
  String get habitsReorder => 'Volgorde wijzigen';

  @override
  String habitsPausedUntil(String day) {
    return 'Gepauzeerd tot en met $day';
  }

  @override
  String get habitsPauseTitle => 'Hoe lang wil je pauzeren?';

  @override
  String get habitsPauseOpen => 'Tot ik hem hervat';

  @override
  String get habitsPauseDetail => 'Je reeks blijft zoals hij is';

  @override
  String get goalsTitle => 'Doelen';

  @override
  String get goalsNew => 'Nieuw doel';

  @override
  String get goalsEdit => 'Doel bewerken';

  @override
  String get goalsDetail => 'Doel';

  @override
  String get goalsActive => 'Actief';

  @override
  String get goalsCompleted => 'Behaald';

  @override
  String get goalsShortTerm => 'Korte termijn';

  @override
  String get goalsLongTerm => 'Lange termijn';

  @override
  String get goalsEmptyTitle => 'Geef je volgende top een naam';

  @override
  String get goalsEmptyMessage =>
      'Stel een doel, verdeel het in mijlpalen en zie het vooruitgaan.';

  @override
  String get goalsEmptyCompletedTitle => 'Je archief wacht';

  @override
  String get goalsEmptyCompletedMessage => 'Doelen die je behaalt, worden hier bewaard.';

  @override
  String get goalsFieldTitle => 'Titel';

  @override
  String get goalsFieldTitleHint => 'Bijvoorbeeld een halve marathon lopen';

  @override
  String get goalsFieldDescription => 'Beschrijving';

  @override
  String get goalsFieldDescriptionHint => 'Wat is er anders als je er bent?';

  @override
  String get goalsFieldHorizon => 'Termijn';

  @override
  String get goalsFieldStart => 'Begin';

  @override
  String get goalsFieldEnd => 'Streefdatum';

  @override
  String get goalsFieldNoEnd => 'Geen einddatum';

  @override
  String get goalsFieldTracking => 'Voortgang meten met';

  @override
  String get goalsFieldTarget => 'Streefwaarde';

  @override
  String get goalsFieldUnit => 'Eenheid';

  @override
  String get goalsFieldUnitHint => 'km, bladzijden, …';

  @override
  String get goalsFieldMilestones => 'Mijlpalen';

  @override
  String get goalsTrackMilestones => 'Mijlpalen';

  @override
  String get goalsTrackTasks => 'Taken';

  @override
  String get goalsTrackValue => 'Een getal';

  @override
  String get goalsMilestoneHint => 'Mijlpaal toevoegen';

  @override
  String get goalsMilestoneRemove => 'Mijlpaal verwijderen';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done van $total mijlpalen';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done van $total taken';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value van $target';
  }

  @override
  String get goalsTargetInvalid => 'Voer een getal boven nul in';

  @override
  String get goalsEndBeforeStart => 'De streefdatum ligt voor het begin';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Nog $days dagen',
      one: 'Nog $days dag',
      zero: 'Vandaag klaar',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagen te laat',
      one: '$days dag te laat',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Waarde bijwerken';

  @override
  String get goalsCurrentValue => 'Huidige waarde';

  @override
  String get goalsComplete => 'Doel voltooien';

  @override
  String get goalsReopen => 'Doel heropenen';

  @override
  String goalsCompletedOn(String day) {
    return 'Behaald: $day';
  }

  @override
  String get goalsReadyTitle => 'Het is je gelukt';

  @override
  String get goalsReadyMessage =>
      'Alles is gedaan. Voltooi het doel om het in je archief te bewaren.';

  @override
  String get goalsLinkedTasks => 'Gekoppelde taken';

  @override
  String get goalsAddTask => 'Taak toevoegen';

  @override
  String get goalsNoTasks => 'Nog geen taken. Voeg de volgende stap toe.';

  @override
  String get goalsNoMilestones =>
      'Nog geen mijlpalen. Bewerk het doel om er een paar toe te voegen.';

  @override
  String get goalsChart => 'Voortgang door de tijd';

  @override
  String get goalsDeleteTitle => 'Dit doel verwijderen?';

  @override
  String get goalsDeleteMessage => 'De mijlpalen worden verwijderd. Gekoppelde taken blijven.';

  @override
  String get goalsCelebrate => 'Doel bereikt. Daar was karakter voor nodig.';

  @override
  String get goalsLinkedHabits => 'Gekoppelde gewoontes';

  @override
  String get goalsNoHabits =>
      'Koppel gewoontes via hun bewerkscherm, dan telt elke voltooide dag hier mee.';

  @override
  String get goalsTargetSame => 'Begin en doel kunnen niet gelijk zijn';

  @override
  String get goalsFieldTimes => 'Voltooide dagen om te halen';

  @override
  String get goalsHabitsHint =>
      'Elke dag dat je een gekoppelde gewoonte voltooit, telt als één.';

  @override
  String get goalsFieldStartValue => 'Beginwaarde';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done van $total dagen';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, omlaag naar $target';
  }

  @override
  String get notesTitle => 'Notities';

  @override
  String get notesNew => 'Nieuwe notitie';

  @override
  String get notesNewChecklist => 'Nieuwe checklist';

  @override
  String get notesActive => 'Notities';

  @override
  String get notesFavorites => 'Favorieten';

  @override
  String get notesArchived => 'Archief';

  @override
  String get notesSearchHint => 'Zoek notities en labels';

  @override
  String get notesPinned => 'Vastgezet';

  @override
  String get notesOthers => 'Al het andere';

  @override
  String get notesSortEdited => 'Laatst bewerkt';

  @override
  String get notesEmptyTitle => 'Een stille pagina';

  @override
  String get notesEmptyMessage =>
      'Ideeën, lijstjes en dingen die je wilt bewaren. Vaelo slaat op terwijl je typt.';

  @override
  String get notesEmptyFavorites => 'Nog geen favorieten';

  @override
  String get notesEmptyFavoritesMessage =>
      'Tik in een notitie op de ster om die dichtbij te houden.';

  @override
  String get notesEmptyArchive => 'Het archief is leeg';

  @override
  String get notesEmptyArchiveMessage => 'Notities die je weglegt, blijven hier vindbaar.';

  @override
  String get notesTitleHint => 'Titel';

  @override
  String get notesBodyHint => 'Begin met schrijven…';

  @override
  String get notesItemHint => 'Item toevoegen';

  @override
  String get notesItemRemove => 'Item verwijderen';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afgevinkte items verwijderen',
      one: '$count afgevinkt item verwijderen',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items verwijderd',
      one: '$count item verwijderd',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Afgevinkte items onderaan zetten';

  @override
  String get notesToChecklist => 'Omzetten in een checklist';

  @override
  String get notesToText => 'Omzetten in tekst';

  @override
  String get notesNowChecklist => 'De notitie is nu een checklist';

  @override
  String get notesNowText => 'De checklist is nu een tekst';

  @override
  String get notesMakeTask => 'Er een taak van maken';

  @override
  String get notesMakeTasks => 'Taken maken van items';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count taken toegevoegd',
      one: '$count taak toegevoegd',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Er is geen open item';

  @override
  String get notesUntitled => 'Zonder titel';

  @override
  String notesEditedAt(String when) {
    return 'Bewerkt: $when';
  }

  @override
  String get notesSaving => 'Opslaan…';

  @override
  String get notesPin => 'Vastzetten';

  @override
  String get notesUnpin => 'Losmaken';

  @override
  String get notesFavorite => 'Toevoegen aan favorieten';

  @override
  String get notesUnfavorite => 'Verwijderen uit favorieten';

  @override
  String get notesArchive => 'Archiveren';

  @override
  String get notesUnarchive => 'Uit archief halen';

  @override
  String get notesArchivedToast => 'Notitie gearchiveerd';

  @override
  String get notesRestoredToast => 'Notitie teruggezet';

  @override
  String get notesDetails => 'Details';

  @override
  String get notesColor => 'Kleur';

  @override
  String get notesNoColor => 'Geen kleur';

  @override
  String get notesDeleteTitle => 'Deze notitie verwijderen?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done van $total';
  }

  @override
  String get notesFormatBold => 'Vet';

  @override
  String get notesFormatItalic => 'Cursief';

  @override
  String get notesFormatUnderline => 'Onderstrepen';

  @override
  String get notesFormatStrike => 'Doorhalen';

  @override
  String get notesFormatHighlight => 'Markeren';

  @override
  String get notesFormatHeading => 'Kop';

  @override
  String get notesFormatBullets => 'Opsomming';

  @override
  String get notesSaveAs => 'Opslaan als bestand';

  @override
  String get notesPhotosAdd => 'Foto\'s toevoegen';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Foto $number van $count';
  }

  @override
  String get notesPhotoRemoved => 'Foto verwijderd';

  @override
  String photosFull(String count) {
    return 'Hier passen niet meer dan $count foto\'s';
  }

  @override
  String get notesPhotosFailed => 'De foto\'s konden niet worden toegevoegd';

  @override
  String get notesFormatQuote => 'Citaat';

  @override
  String get financeTitle => 'Geld';

  @override
  String get financeAdd => 'Nieuwe boeking';

  @override
  String get financeEdit => 'Boeking bewerken';

  @override
  String get financeNet => 'Over deze maand';

  @override
  String get financeNetPast => 'Over';

  @override
  String get financeIncome => 'Inkomst';

  @override
  String get financeExpense => 'Uitgave';

  @override
  String get financeExpenses => 'Uitgaven';

  @override
  String get financeIncomes => 'Inkomsten';

  @override
  String get financeOverallBudget => 'Hele maand';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$spent van $budget uitgegeven';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'Nog $amount over';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Inclusief $amount over van vorige maand';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Inclusief $amount over van eerdere maanden';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount boven budget';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name zit $amount boven het maandbudget.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name is bijna op. Nog $amount.';
  }

  @override
  String get financeBudgets => 'Budgetten';

  @override
  String get financeBudgetsEdit => 'Bewerken';

  @override
  String get financeBudgetsEmpty =>
      'Stel een maandlimiet in en Vaelo zegt het als het krap wordt.';

  @override
  String get financeBudgetsSet => 'Budgetten instellen';

  @override
  String get financeBudgetsIntro =>
      'Limieten gelten voor elke maand. Laat een veld leeg voor geen limiet.';

  @override
  String get financeMonthStart => 'Maand begint op';

  @override
  String get financeMonthStartDetail =>
      'Bijvoorbeeld op je betaaldag. Alle bedragen van een maand volgen deze dag.';

  @override
  String get financeCarryOver => 'Neem mee wat over is';

  @override
  String get financeCarryOverDetail =>
      'Wat vorige maand van een budget over was, komt er deze maand bij.';

  @override
  String get financeCarryLast => 'Alleen van vorige maand';

  @override
  String get financeCarryAll => 'Spaart elke maand op';

  @override
  String financeBudgetField(String name) {
    return 'Maandlimiet voor $name';
  }

  @override
  String get financeBudgetRemove => 'Limiet verwijderen';

  @override
  String get financeNoLimit => 'Geen limiet';

  @override
  String get financeCategories => 'Waar het heen ging';

  @override
  String get financeOther => 'Overig';

  @override
  String get financeTrend => 'Uitgaven per maand';

  @override
  String get financeRecent => 'Recente boekingen';

  @override
  String get financeHistory => 'Geschiedenis';

  @override
  String get financeHistorySearch => 'Zoek in beschrijvingen';

  @override
  String get financeEmptyTitle => 'Een schone start';

  @override
  String get financeEmptyMessage =>
      'Voeg toe wat erin komt en eruit gaat. De maand telt zichzelf op.';

  @override
  String get financeFieldAmount => 'Bedrag';

  @override
  String get financeAmountInvalid => 'Voer een bedrag boven nul in';

  @override
  String get financeFieldDescription => 'Beschrijving';

  @override
  String get financeFieldDescriptionHint => 'Waar was het voor?';

  @override
  String get financeFieldDay => 'Datum';

  @override
  String get financeFieldStarred => 'Belangrijk';

  @override
  String get financeFieldStarredDetail => 'Ook te zien op je levenslijn';

  @override
  String get financeFromSubscription => 'Geboekt vanuit een abonnement';

  @override
  String get financeDeleteTitle => 'Deze boeking verwijderen?';

  @override
  String get financeDeleteMessage => 'Die verdwijnt uit alle totalen.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Verlengingen die deze maand nog komen: $amount';
  }

  @override
  String get entryPartAdd => 'Een deel afsplitsen';

  @override
  String get entryPartAddDetail => 'Bijvoorbeeld de zeep tussen de boodschappen';

  @override
  String get entryPartsTooMuch => 'De delen zijn samen meer dan het bedrag';

  @override
  String get entryReceipt => 'Bon';

  @override
  String get rulesTitle => 'Categorieregels';

  @override
  String get rulesIntro =>
      'Betalingen van je bank met deze woorden krijgen vanzelf hun categorie.';

  @override
  String get rulesNew => 'Nieuwe regel';

  @override
  String get rulesWords => 'Woorden in de betaling';

  @override
  String get rulesWordsHint => 'Bijvoorbeeld de naam van een winkel';

  @override
  String get rangeAny => 'Alle data';

  @override
  String get rangeOwn => 'Dagen kiezen';

  @override
  String get rangeFirst => 'Eerste dag';

  @override
  String get rangeLast => 'Laatste dag';

  @override
  String get accountsTitle => 'Rekeningen';

  @override
  String get accountsField => 'Rekening';

  @override
  String get accountsNone => 'Geen rekening';

  @override
  String get accountsNew => 'Nieuwe rekening';

  @override
  String get accountsEdit => 'Rekening bewerken';

  @override
  String get accountsTotal => 'Alle rekeningen samen';

  @override
  String get accountsBalance => 'Saldo';

  @override
  String get accountsEmptyTitle => 'Waar je geld staat';

  @override
  String get accountsEmptyMessage =>
      'Voeg je bankrekeningen, kaarten en contant geld toe om te zien wat erop staat.';

  @override
  String get accountsNameHint => 'Bijvoorbeeld Betaalrekening';

  @override
  String get accountsOpening => 'Wat er in het begin op stond';

  @override
  String get accountsOpeningDetail => 'Vóór de eerste boeking die je in Vaelo toevoegt.';

  @override
  String get accountsHas => 'Tegoed';

  @override
  String get accountsOwes => 'Schuld';

  @override
  String get accountsGone => 'Verwijderde rekening';

  @override
  String get accountsNoMoves => 'Wat van deze rekening af gaat of erop komt, verschijnt hier.';

  @override
  String get accountsDeleteTitle => 'Deze rekening verwijderen?';

  @override
  String get accountsDeleteMessage =>
      'De boekingen blijven, maar horen bij geen rekening meer.';

  @override
  String get transfersTitle => 'Overboekingen';

  @override
  String get transferNew => 'Geld overboeken';

  @override
  String get transferEdit => 'Overboeking bewerken';

  @override
  String get transferFrom => 'Van';

  @override
  String get transferTo => 'Naar';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return 'Van $name';
  }

  @override
  String transferToName(String name) {
    return 'Naar $name';
  }

  @override
  String get transferSame => 'Kies twee verschillende rekeningen';

  @override
  String get transferNote => 'Een overboeking telt niet als inkomst en niet als uitgave.';

  @override
  String get transferDeleteTitle => 'Deze overboeking verwijderen?';

  @override
  String get statementTitle => 'Bankafschrift';

  @override
  String get statementImport => 'Bankafschrift importeren';

  @override
  String get statementImportDetail =>
      'Voegt de betalingen uit een bestand van je bank toe: CSV, OFX, QIF, CAMT of MT940';

  @override
  String get statementEmpty =>
      'Geen betalingen gevonden. Kies een CSV-, OFX-, QIF-, CAMT- of MT940-bestand van je bank.';

  @override
  String get statementNothing => 'Geen betalingen met deze kolommen';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieuwe betalingen',
      one: '$count nieuwe betaling',
      zero: 'Geen nieuwe betalingen',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count betalingen staan al in Vaelo en worden overgeslagen.',
      one: '$count betaling staat al in Vaelo en wordt overgeslagen.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count betalingen toegevoegd',
      one: '$count betaling toegevoegd',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Kolommen in het bestand';

  @override
  String statementColumn(String number) {
    return 'Kolom $number';
  }

  @override
  String get statementOrder => 'Volgorde in de datum';

  @override
  String get statementDayFirst => 'Dag, dan maand';

  @override
  String get statementMonthFirst => 'Maand, dan dag';

  @override
  String get statementIncome => 'Aparte kolom voor inkomsten';

  @override
  String get statementPlus => 'Bedragen zonder min';

  @override
  String get subsTitle => 'Abonnementen';

  @override
  String get subsNew => 'Nieuw abonnement';

  @override
  String get subsEdit => 'Abonnement bewerken';

  @override
  String get subsPerMonth => 'Per maand';

  @override
  String get subsPerYear => 'Per jaar';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actieve abonnementen',
      one: '$count actief abonnement',
      zero: 'Geen actieve abonnementen',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Volgende: $name, $day';
  }

  @override
  String get subsUpcoming => 'Binnenkort';

  @override
  String get subsPaused => 'Gepauzeerd';

  @override
  String get subsOver => 'Afgelopen';

  @override
  String subsInstalment(String number, String total) {
    return '$number van $total';
  }

  @override
  String get subsEmptyTitle => 'Er wordt nog niets verlengd';

  @override
  String get subsEmptyMessage =>
      'Voeg toe wat je regelmatig betaalt. Elke verlenging wordt op de vervaldag als één uitgave geboekt.';

  @override
  String get subsFieldName => 'Naam';

  @override
  String get subsFieldNameHint => 'Bijvoorbeeld Muziekstreaming';

  @override
  String get subsFieldCycle => 'Betaalperiode';

  @override
  String get subsWeekly => 'Wekelijks';

  @override
  String get subsMonthly => 'Maandelijks';

  @override
  String get subsQuarterly => 'Per kwartaal';

  @override
  String get subsYearly => 'Jaarlijks';

  @override
  String get subsPerWeekShort => '/ week';

  @override
  String get subsPerMonthShort => '/ maand';

  @override
  String get subsPerQuarterShort => '/ kwartaal';

  @override
  String get subsPerYearShort => '/ jaar';

  @override
  String get subsFieldStart => 'Eerste betaling';

  @override
  String get subsFieldStartDetail => 'Verlengingen van voor vandaag worden niet geboekt';

  @override
  String get subsFieldNote => 'Notitie';

  @override
  String get subsFieldNoteHint => 'Pakket, account of hoe je opzegt';

  @override
  String get subsReminderDay => 'Op de dag zelf';

  @override
  String get subsPause => 'Pauzeren';

  @override
  String get subsResume => 'Hervatten';

  @override
  String get subsPausedToast => 'Gepauzeerd. Geen verlengingen tot je het hervat.';

  @override
  String get subsResumedToast => 'Hervat';

  @override
  String get subsDeleteTitle => 'Dit abonnement verwijderen?';

  @override
  String get subsDeleteMessage => 'Al geboekte betalingen blijven in je geschiedenis.';

  @override
  String subsRenews(String day) {
    return 'Wordt verlengd: $day';
  }

  @override
  String get subsBookedOnce => 'Verlengingen komen vanzelf bij je uitgaven, precies één keer.';

  @override
  String get subsIncome => 'Vast inkomen';

  @override
  String get subsIncomeNew => 'Nieuw vast inkomen';

  @override
  String get subsIncomeEdit => 'Vast inkomen bewerken';

  @override
  String subsIncomeNext(String day) {
    return 'Volgende betaling: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Dit vaste inkomen verwijderen?';

  @override
  String get calendarTitle => 'Agenda';

  @override
  String get calendarMonth => 'Maand';

  @override
  String get calendarWeek => 'Week';

  @override
  String get calendarDay => 'Dag';

  @override
  String get calendarPreviousDay => 'Vorige dag';

  @override
  String get calendarNextDay => 'Volgende dag';

  @override
  String get calendarNewEvent => 'Nieuwe afspraak';

  @override
  String get calendarEditEvent => 'Afspraak bewerken';

  @override
  String get calendarToday => 'Naar vandaag';

  @override
  String get calendarEvents => 'Afspraken';

  @override
  String get calendarFilterTasks => 'Taken';

  @override
  String get calendarFilterHabits => 'Gewoontes';

  @override
  String get calendarFilterGoals => 'Doelen';

  @override
  String get calendarFilterMoney => 'Verlengingen';

  @override
  String get calendarNothing => 'Niets gepland';

  @override
  String get calendarNothingMessage => 'Een vrije dag. Geniet ervan of vul hem.';

  @override
  String get calendarUpcoming => 'Komende afspraken';

  @override
  String get calendarNoUpcoming => 'Geen afspraken in de komende 60 dagen.';

  @override
  String get calendarFieldTitle => 'Titel';

  @override
  String get calendarFieldTitleHint => 'Wat gaat er gebeuren?';

  @override
  String get calendarFieldAllDay => 'Hele dag';

  @override
  String get calendarFieldStarts => 'Begint';

  @override
  String get calendarFieldEnds => 'Eindigt';

  @override
  String get calendarFieldLocation => 'Plaats';

  @override
  String get calendarFieldLocationHint => 'Waar?';

  @override
  String get calendarFieldNotes => 'Notities';

  @override
  String get calendarFieldNotesHint => 'Iets om te onthouden';

  @override
  String get calendarEndInvalid => 'Het einde ligt voor het begin';

  @override
  String get calendarDeleteTitle => 'Deze afspraak verwijderen?';

  @override
  String get calendarDeleteMessage => 'De afspraak en de herinnering worden verwijderd.';

  @override
  String get calendarGoalDue => 'Streefdatum van doel';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Mijlpaal van $goal';
  }

  @override
  String get calendarHabitDone => 'Gedaan';

  @override
  String get calendarRenewal => 'Verlenging van abonnement';

  @override
  String get calendarPreviousWeek => 'Vorige week';

  @override
  String get calendarNextWeek => 'Volgende week';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '$count item',
      zero: 'niets gepland',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'tot en met $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Alleen $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day en later';
  }

  @override
  String get calendarDeleteAll => 'Alle datums';

  @override
  String get calendarFieldUntil => 'Herhalen tot en met';

  @override
  String get calendarSaveTitle => 'Wat moet er veranderen?';

  @override
  String get focusTitle => 'Focus';

  @override
  String get focusToday => 'Vandaag gefocust';

  @override
  String focusGoalOf(String goal) {
    return 'doel: $goal';
  }

  @override
  String get focusStart => 'Begin met focussen';

  @override
  String get focusPhaseFocus => 'Focus';

  @override
  String get focusPhaseShortBreak => 'Korte pauze';

  @override
  String get focusPhaseLongBreak => 'Lange pauze';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Ronde $round van $rounds';
  }

  @override
  String get focusPause => 'Pauzeren';

  @override
  String get focusResume => 'Hervatten';

  @override
  String get focusFinish => 'Nu afronden';

  @override
  String get focusSkipBreak => 'Pauze overslaan';

  @override
  String get focusFinishTitle => 'Deze sessie afronden?';

  @override
  String focusFinishMessage(String minutes) {
    return 'De tijd die je tot nu toe hebt gefocust, blijft bewaard: $minutes.';
  }

  @override
  String get focusFinishShortMessage =>
      'Er is nog geen minuut voorbij, dus er wordt niets vastgelegd.';

  @override
  String get focusPausedState => 'Gepauzeerd';

  @override
  String get focusReturn => 'Sessie openen';

  @override
  String focusEndsAt(String time) {
    return 'Klaar om $time';
  }

  @override
  String focusSince(String time) {
    return 'Sinds $time';
  }

  @override
  String get focusPlanTitle => 'Ritme';

  @override
  String get focusPlanEdit => 'Ritme aanpassen';

  @override
  String get focusFieldLength => 'Focus';

  @override
  String get focusFieldShortBreak => 'Korte pauze';

  @override
  String get focusFieldLongBreak => 'Lange pauze';

  @override
  String get focusFieldRounds => 'Rondes voor een lange pauze';

  @override
  String get focusFieldGoal => 'Dagdoel';

  @override
  String get focusOpenEnded => 'Stopwatch';

  @override
  String get focusOpenEndedDetail => 'Telt op tot je klaar bent';

  @override
  String get focusPresets => 'Jouw ritmes';

  @override
  String get focusPresetName => 'Dit ritme opslaan als…';

  @override
  String get focusAutoStart => 'Vanzelf doorgaan';

  @override
  String get focusAutoStartDetail =>
      'Pauzes en rondes volgen elkaar zonder tikken op zolang Vaelo open is';

  @override
  String get focusKeepAwake => 'Scherm aan laten';

  @override
  String get focusKeepAwakeDetail => 'Terwijl de timer in beeld loopt';

  @override
  String get focusTask => 'Bezig met';

  @override
  String get focusTaskNone => 'Niets specifieks';

  @override
  String get focusTaskPick => 'Waar ga je aan werken?';

  @override
  String get focusDoneTitle => 'Goed gedaan';

  @override
  String focusDoneMessage(String time) {
    return '$time onverdeelde aandacht.';
  }

  @override
  String get focusBreakDoneTitle => 'Opgeladen?';

  @override
  String get focusBreakDoneMessage => 'Je pauze is voorbij. Begin wanneer je wilt.';

  @override
  String get focusStartShortBreak => 'Korte pauze starten';

  @override
  String get focusStartLongBreak => 'Lange pauze starten';

  @override
  String get focusStartNext => 'Volgende ronde starten';

  @override
  String get focusLeave => 'Klaar voor nu';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Deze week';

  @override
  String get focusGoalLine => 'Doel';

  @override
  String get focusHistory => 'Eerdere sessies';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessies',
      one: '$count sessie',
      zero: 'Geen sessies',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Sessie toevoegen';

  @override
  String get focusSessionEdit => 'Sessie bewerken';

  @override
  String get focusSessionLength => 'Tijd in focus';

  @override
  String get focusSessionAhead => 'Deze sessie zou in de toekomst eindigen';

  @override
  String get focusAverage => 'Gemiddeld per actieve dag';

  @override
  String get focusBestDay => 'Beste dag';

  @override
  String get focusSessionFull => 'Voltooid';

  @override
  String get focusSessionPart => 'Eerder gestopt';

  @override
  String get focusDeleteTitle => 'Deze sessie verwijderen?';

  @override
  String get focusDeleteMessage => 'De tijd en XP ervan worden verwijderd.';

  @override
  String get focusEmptyTitle => 'Ruimte om te denken';

  @override
  String get focusEmptyMessage => 'Kies één ding, start de timer en laat de rest wachten.';

  @override
  String get focusExactTitle => 'Laat de timer op tijd afgaan';

  @override
  String get focusExactMessage =>
      'Android kan het eindsignaal vertragen als Vaelo geen exacte wekkers mag instellen.';

  @override
  String get focusExactAllow => 'Toestaan';

  @override
  String get focusMinimize => 'Minimaliseren';

  @override
  String get journalTitle => 'Dagboek';

  @override
  String get journalToday => 'Hoe was het vandaag?';

  @override
  String get journalWrite => 'Schrijf over vandaag';

  @override
  String get journalContinue => 'Verder schrijven over vandaag';

  @override
  String get journalSearch => 'Zoek in je dagboek';

  @override
  String get journalMoodQuestion => 'Hoe voel je je?';

  @override
  String get journalMoodRough => 'Rot';

  @override
  String get journalMoodLow => 'Somber';

  @override
  String get journalMoodSteady => 'Rustig';

  @override
  String get journalMoodGood => 'Goed';

  @override
  String get journalMoodRadiant => 'Stralend';

  @override
  String get journalHighlight => 'Mooiste moment van de dag';

  @override
  String get journalHighlightHint => 'Iets kleins telt ook';

  @override
  String get journalRating => 'Hoe was de dag als geheel?';

  @override
  String journalRatingValue(String rating) {
    return '$rating van 10';
  }

  @override
  String get journalQuestions => 'Drie vragen';

  @override
  String get journalOwnQuestions => 'Je eigen vragen';

  @override
  String get journalOwnIntro => 'Het dagboek stelt ze elke dag.';

  @override
  String get journalQuestionNew => 'Nieuwe vraag';

  @override
  String get journalQuestionEdit => 'Vraag bewerken';

  @override
  String get journalQuestionHint => 'Bijvoorbeeld: waar moest ik om lachen?';

  @override
  String get journalQuestionDrop => 'Niet meer vragen';

  @override
  String get journalQuestionsAside => 'Niet meer gesteld';

  @override
  String get journalQuestionAgain => 'Weer vragen';

  @override
  String get journalVaeloQuestions => 'Vragen van Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Elke dag drie, steeds andere';

  @override
  String get journalAnswerHint => 'Je antwoord';

  @override
  String get journalReflection => 'Speelt er nog iets anders?';

  @override
  String get journalReflectionHint => 'Schrijf vrijuit. Dit blijft op je apparaat.';

  @override
  String get journalPromptGrateful => 'Waar ben je vandaag dankbaar voor?';

  @override
  String get journalPromptLearned => 'Wat heb je vandaag geleerd?';

  @override
  String get journalPromptProud => 'Waar ben je vandaag trots op?';

  @override
  String get journalPromptChallenge => 'Wat was moeilijk, en hoe ging je ermee om?';

  @override
  String get journalPromptEnergy => 'Wat gaf je energie, en wat kostte je energie?';

  @override
  String get journalPromptKindness => 'Wie was aardig voor je, of wie heb je geholpen?';

  @override
  String get journalPromptDifferently => 'Wat zou je anders doen?';

  @override
  String get journalPromptLookingForward => 'Waar kijk je naar uit?';

  @override
  String get journalPromptLetGo => 'Wat kun je vanavond loslaten?';

  @override
  String get journalEmptyTitle => 'Je verhaal begint hier';

  @override
  String get journalEmptyMessage =>
      'Een paar eerlijke regels per dag. Versleuteld, en alleen op dit apparaat.';

  @override
  String get journalEntries => 'Dagen';

  @override
  String get journalMonthEmpty => 'Niets geschreven in deze maand.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagen op rij',
      one: '$days dag op rij',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Deze dag uit je dagboek verwijderen?';

  @override
  String get journalNoWords => 'Alleen stemming';

  @override
  String get journalPrivate => 'Privé. Verlaat dit apparaat nooit.';

  @override
  String get journalFuture => 'Deze dag moet nog komen.';

  @override
  String get reviewTitle => 'Weekoverzicht';

  @override
  String get reviewScore => 'Weekscore';

  @override
  String reviewScoreUp(String points) {
    return '$points punten meer dan de week ervoor';
  }

  @override
  String reviewScoreDown(String points) {
    return '$points punten minder dan de week ervoor';
  }

  @override
  String get reviewScoreSame => 'Gelijk aan de week ervoor';

  @override
  String get reviewScoreNone =>
      'Nog te weinig gegevens. De score verschijnt zodra je plant, bijhoudt of focust.';

  @override
  String get reviewCompleted => 'Voltooid';

  @override
  String get reviewPostponed => 'Uitgesteld';

  @override
  String get reviewHabitRate => 'Volgehouden';

  @override
  String get reviewFocusTime => 'Focustijd';

  @override
  String get reviewCompletedTasks => 'Wat je hebt gedaan';

  @override
  String get reviewPostponedTasks => 'Wat is doorgeschoven';

  @override
  String get reviewNoCompleted => 'Geen taken afgerond deze week.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'en nog $count');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Gewoontes';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done van $expected';
  }

  @override
  String get reviewGoals => 'Doelen in beweging';

  @override
  String reviewGoalChange(String before, String after) {
    return 'Van $before naar $after';
  }

  @override
  String get reviewNoGoals => 'Deze week kwam geen doel in beweging.';

  @override
  String get reviewMoney => 'Geld';

  @override
  String get reviewMoneyNet => 'Over';

  @override
  String get reviewMood => 'Gemiddelde stemming';

  @override
  String get reviewNotes => 'Je notities';

  @override
  String get reviewWins => 'Wat ging er goed?';

  @override
  String get reviewWinsHint => 'Successen, groot en klein';

  @override
  String get reviewLessons => 'Wat neem je mee?';

  @override
  String get reviewLessonsHint => 'Iets om te houden, te veranderen of te stoppen';

  @override
  String get reviewIntentions => 'Voornemens voor deze week';

  @override
  String get reviewNextIntentions => 'Instellen voor volgende week';

  @override
  String get reviewIntentionHint => 'Eén ding dat ertoe doet';

  @override
  String get reviewIntentionRemove => 'Voornemen verwijderen';

  @override
  String get reviewIntention => 'Voornemen';

  @override
  String get reviewNoIntentions => 'Niets ingesteld voor deze week.';

  @override
  String get achTitle => 'Prestaties';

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
    return '$xp XP tot niveau $level';
  }

  @override
  String get achBadges => 'Badges';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked van $total';
  }

  @override
  String get achGroupTasks => 'Dingen gedaan';

  @override
  String get achGroupHabits => 'Gewoontes';

  @override
  String get achGroupFocus => 'Focus';

  @override
  String get achGroupGoals => 'Doelen';

  @override
  String get achGroupReflection => 'Reflectie';

  @override
  String get achGroupConsistency => 'Volharding';

  @override
  String achProgress(String value, String target) {
    return '$value van $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Verdiend: $day';
  }

  @override
  String get achLocked => 'Nog niet verdiend';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Kleurwerelden';

  @override
  String get achRewardsMessage => 'Nieuwe niveaus geven nieuwe kleuren voor de hele app.';

  @override
  String achRewardLocked(String level) {
    return 'Vanaf niveau $level';
  }

  @override
  String get achRewardApplied => 'In gebruik';

  @override
  String get achHistory => 'XP-geschiedenis';

  @override
  String get achHistoryEmpty => 'XP verschijnt hier zodra je iets afrondt.';

  @override
  String get achXpWeek => 'XP in de laatste 7 dagen';

  @override
  String get achSourceTask => 'Taak voltooid';

  @override
  String get achSourceHabit => 'Gewoonte volgehouden';

  @override
  String get achSourceFocus => 'Focussessie';

  @override
  String get achSourceGoal => 'Doel bereikt';

  @override
  String get achSourceMilestone => 'Mijlpaal bereikt';

  @override
  String get achSourceJournal => 'In dagboek geschreven';

  @override
  String get achSourceReview => 'Weekoverzicht';

  @override
  String get achSourceAchievement => 'Badge verdiend';

  @override
  String get achUnlockedTitle => 'Badge verdiend';

  @override
  String achLevelUpTitle(String level) {
    return 'Niveau $level';
  }

  @override
  String get achLevelUpMessage => 'Je gestage werk werpt vruchten af.';

  @override
  String achLevelUpReward(String name) {
    return '$name is nu beschikbaar bij Kleurwerelden.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count badges verdiend',
      one: '$count badge verdiend',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Je hebt niet stilgezeten. Je vindt ze allemaal bij Prestaties.';

  @override
  String get achContinue => 'Doorgaan';

  @override
  String get achView => 'Alles bekijken';

  @override
  String get auraDawn => 'Dageraad';

  @override
  String get auraTide => 'Getij';

  @override
  String get auraPolar => 'Poollicht';

  @override
  String get auraRosewood => 'Rozenhout';

  @override
  String get auraMeadow => 'Weide';

  @override
  String get auraTwilight => 'Schemering';

  @override
  String get auraSolar => 'Zon';

  @override
  String get badgeFirstStep => 'Eerste stap';

  @override
  String get badgeFirstStepInfo => 'Voltooi je eerste taak';

  @override
  String get badgeSteadyHands => 'Vaste hand';

  @override
  String get badgeSteadyHandsInfo => 'Voltooi 25 taken';

  @override
  String get badgeCentury => 'Honderdtal';

  @override
  String get badgeCenturyInfo => 'Voltooi 100 taken';

  @override
  String get badgeUnstoppable => 'Niet te stoppen';

  @override
  String get badgeUnstoppableInfo => 'Voltooi 500 taken';

  @override
  String get badgeEyeOnTheBall => 'Oog op het doel';

  @override
  String get badgeEyeOnTheBallInfo => 'Voltooi 20 taken met hoge prioriteit';

  @override
  String get badgeThreeInARow => 'Drie op rij';

  @override
  String get badgeThreeInARowInfo => 'Voltooi 3 dagen op rij een taak';

  @override
  String get badgeWeekOfWins => 'Week vol succes';

  @override
  String get badgeWeekOfWinsInfo => 'Voltooi 7 dagen op rij een taak';

  @override
  String get badgeMonthOfWins => 'Maand vol succes';

  @override
  String get badgeMonthOfWinsInfo => 'Voltooi 30 dagen op rij een taak';

  @override
  String get badgeSeedPlanted => 'Zaadje geplant';

  @override
  String get badgeSeedPlantedInfo => 'Vink voor het eerst een gewoonte af';

  @override
  String get badgeWeekStreak => 'Ritme';

  @override
  String get badgeWeekStreakInfo => 'Haal met een gewoonte een reeks van 7';

  @override
  String get badgeTakingRoot => 'Wortel schieten';

  @override
  String get badgeTakingRootInfo => 'Haal met een gewoonte een reeks van 21';

  @override
  String get badgeSecondNature => 'Tweede natuur';

  @override
  String get badgeSecondNatureInfo => 'Haal met een gewoonte een reeks van 66';

  @override
  String get badgeHundredCheckIns => 'Honderd keer';

  @override
  String get badgeHundredCheckInsInfo => 'Vink 100 keer een gewoonte af';

  @override
  String get badgeDeepBreath => 'Diep ademhalen';

  @override
  String get badgeDeepBreathInfo => 'Rond je eerste focussessie af';

  @override
  String get badgeInTheZone => 'In de flow';

  @override
  String get badgeInTheZoneInfo => 'Focus 2 uur op één dag';

  @override
  String get badgeTenHours => 'Tien uur diep';

  @override
  String get badgeTenHoursInfo => 'Focus in totaal 10 uur';

  @override
  String get badgeFiftyHours => 'Meester van de stilte';

  @override
  String get badgeFiftyHoursInfo => 'Focus in totaal 50 uur';

  @override
  String get badgeFirstMilestone => 'Op de kaart';

  @override
  String get badgeFirstMilestoneInfo => 'Bereik je eerste mijlpaal';

  @override
  String get badgeSummit => 'Top';

  @override
  String get badgeSummitInfo => 'Voltooi een doel';

  @override
  String get badgeMountainRange => 'Bergketen';

  @override
  String get badgeMountainRangeInfo => 'Voltooi 5 doelen';

  @override
  String get badgeDearDiary => 'Lief dagboek';

  @override
  String get badgeDearDiaryInfo => 'Schrijf voor het eerst in je dagboek';

  @override
  String get badgeHonestWeek => 'Eerlijke week';

  @override
  String get badgeHonestWeekInfo => 'Schrijf 7 dagen op rij in je dagboek';

  @override
  String get badgePenInHand => 'Pen in de hand';

  @override
  String get badgePenInHandInfo => 'Schrijf 25 notities';

  @override
  String get badgeLookingBack => 'Terugblik';

  @override
  String get badgeLookingBackInfo => 'Schrijf je eerste weekoverzicht';

  @override
  String get badgeFourSundays => 'Vier zondagen';

  @override
  String get badgeFourSundaysInfo => 'Schrijf 4 weekoverzichten';

  @override
  String get badgeLevelFive => 'In opkomst';

  @override
  String get badgeLevelFiveInfo => 'Bereik niveau 5';

  @override
  String get badgeLevelTen => 'Volle zon';

  @override
  String get badgeLevelTenInfo => 'Bereik niveau 10';

  @override
  String get badgeSaveTheDate => 'In de agenda';

  @override
  String get badgeSaveTheDateInfo => 'Zet je eerste afspraak in de agenda';

  @override
  String get badgeWellPlanned => 'Goed gepland';

  @override
  String get badgeWellPlannedInfo => 'Zet 25 afspraken in de agenda';

  @override
  String get badgeEveryCoin => 'Elke cent telt';

  @override
  String get badgeEveryCoinInfo => 'Noteer je eerste inkomsten of uitgave';

  @override
  String get badgeClearView => 'Helder overzicht';

  @override
  String get badgeClearViewInfo => 'Noteer op 30 verschillende dagen inkomsten of uitgaven';

  @override
  String get badgeInThePlus => 'In de plus';

  @override
  String get badgeInThePlusInfo => 'Sluit een maand af met meer inkomsten dan uitgaven';

  @override
  String get timelineTitle => 'Levenslijn';

  @override
  String get timelineTasks => 'Taken';

  @override
  String get timelineHabits => 'Gewoontes';

  @override
  String get timelineGoals => 'Doelen';

  @override
  String get timelineFocus => 'Focus';

  @override
  String get timelineJournal => 'Dagboek';

  @override
  String get timelineNotes => 'Notities';

  @override
  String get timelineMoney => 'Geld';

  @override
  String get timelineBadges => 'Badges';

  @override
  String get timelineTaskDone => 'Taak voltooid';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Reeks van $days dagen bereikt',
      one: 'Reeks van $days dag bereikt',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Mijlpaal bereikt';

  @override
  String get timelineGoal => 'Doel behaald';

  @override
  String timelineFocused(String time) {
    return '$time gefocust';
  }

  @override
  String get timelineJournalWritten => 'In dagboek geschreven';

  @override
  String get timelineNoteWritten => 'Notitie geschreven';

  @override
  String get timelineEvent => 'Afspraak';

  @override
  String get timelineReview => 'Teruggeblikt op een week';

  @override
  String timelineMoneyIn(String amount) {
    return '$amount ontvangen';
  }

  @override
  String timelineMoneyOut(String amount) {
    return '$amount uitgegeven';
  }

  @override
  String get timelineBadge => 'Badge verdiend';

  @override
  String get timelineEmptyTitle => 'Je lijn begint vandaag';

  @override
  String get timelineEmptyMessage =>
      'Afgeronde taken, reeksen, notities en mijlpalen komen hier samen.';

  @override
  String get timelineAllTime => 'Alle tijd';

  @override
  String get statsTitle => 'Statistieken';

  @override
  String get statsDay => 'Dag';

  @override
  String get statsWeek => 'Week';

  @override
  String get statsMonth => 'Maand';

  @override
  String get statsYear => 'Jaar';

  @override
  String statsYearTitle(String year) {
    return 'Jouw $year';
  }

  @override
  String get statsYearBest => 'Sterkste maand';

  @override
  String get statsYearHabit => 'Trouwste gewoonte';

  @override
  String get statsScore => 'Productiviteit';

  @override
  String get statsScoreInfo => 'Zo werkt de score';

  @override
  String get statsScoreExplain =>
      'De score weegt voltooide taken (40), volgehouden gewoontes (30), focus ten opzichte van je doel (20) en dagboekdagen (10). Wat je niet gebruikt, telt niet mee en trekt de score dus nooit omlaag.';

  @override
  String get statsNoData => 'Niets vastgelegd in deze periode';

  @override
  String get statsNoDataMessage => 'Plan een taak, vink een gewoonte af of focus een tijdje.';

  @override
  String get statsGrowth => 'Groei door de tijd';

  @override
  String get statsTasks => 'Taken';

  @override
  String get statsTaskRate => 'Voltooiingspercentage';

  @override
  String get statsTasksDone => 'Voltooid per dag';

  @override
  String get statsTasksDoneMonth => 'Voltooid per maand';

  @override
  String statsDoneOf(String done, String total) {
    return '$done van $total gedaan';
  }

  @override
  String get statsHabits => 'Gewoontes';

  @override
  String get statsHabitRate => 'Slagingspercentage';

  @override
  String statsHabitDone(String done, String expected) {
    return '$done van $expected volgehouden';
  }

  @override
  String get statsFocus => 'Focus';

  @override
  String get statsFocusPerDay => 'Focus per dag';

  @override
  String get statsFocusPerMonth => 'Focus per maand';

  @override
  String get statsGoals => 'Voortgang van doelen';

  @override
  String get statsMoney => 'Geld';

  @override
  String get statsMoneyPerDay => 'Uitgegeven per dag';

  @override
  String get statsMood => 'Stemming';

  @override
  String get statsPrevious => 'Vorige periode';

  @override
  String get statsNext => 'Volgende periode';

  @override
  String statsPoints(String points) {
    return '$points ptn';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points vergeleken met de periode ervoor';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points vergeleken met de periode ervoor';
  }

  @override
  String get statsVersusSame => 'Geen verandering met de periode ervoor';

  @override
  String get dashMorning => 'Goedemorgen';

  @override
  String get dashAfternoon => 'Goedemiddag';

  @override
  String get dashEvening => 'Goedenavond';

  @override
  String get dashNight => 'Goedenacht';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'van vandaag gedaan';

  @override
  String get dashNothingPlanned => 'Nog niets gepland';

  @override
  String get dashClear => 'Alles gedaan voor vandaag';

  @override
  String get dashArcLabel => 'Voortgang van vandaag';

  @override
  String get dashAgenda => 'Straks';

  @override
  String get dashAgendaEmpty => 'Je dag ligt open. Voeg toe wat het belangrijkst is.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prioriteiten',
      one: '$count prioriteit',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Binnenkort';

  @override
  String get dashOverdue => 'Te laat';

  @override
  String get dashOverdueMove => 'Alles naar vandaag';

  @override
  String get dashOverdueMoved => 'Verplaatst naar vandaag';

  @override
  String get dashHabits => 'Gewoontes';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done van $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gewoontes gisteren gemist',
      one: '$count gewoonte gisteren gemist',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Begin met één kleine gewoonte.';

  @override
  String get dashGoals => 'Doelen';

  @override
  String get dashGoalsEmpty => 'Wat zou je willen bereiken?';

  @override
  String get dashFocus => 'Focus vandaag';

  @override
  String get dashFocusStart => 'Starten';

  @override
  String get dashMoney => 'Geld deze maand';

  @override
  String dashMoneySpent(String month) {
    return 'uitgegeven in $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Noteer de eerste uitgave van $month.';
  }

  @override
  String get dashMood => 'Hoe gaat het?';

  @override
  String get dashReviewReady => 'Je weekoverzicht staat klaar';

  @override
  String get dashReviewReadyMessage => 'Kijk hoe de week ging en bereid de volgende voor.';

  @override
  String get dashIntentions => 'Voornemens van deze week';

  @override
  String get dashIntentionsEmpty => 'Kies wat er deze week toe doet.';

  @override
  String get dashSpark => 'Een gedachte voor vandaag';

  @override
  String get dashMemories => 'Op deze dag';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maanden geleden',
      one: '1 maand geleden',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jaar geleden',
      one: '1 jaar geleden',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Vandaag aanpassen';

  @override
  String get dashCustomizeMessage => 'Sleep om te ordenen. Zet uit wat je niet nodig hebt.';

  @override
  String get dashQuickTask => 'Taak';

  @override
  String get dashQuickHabit => 'Gewoonte';

  @override
  String get dashQuickGoal => 'Doel';

  @override
  String get dashQuickNote => 'Notitie';

  @override
  String get dashQuickExpense => 'Uitgave';

  @override
  String get dashQuickIncome => 'Inkomst';

  @override
  String get dashQuickEvent => 'Afspraak';

  @override
  String get dashQuickFocus => 'Focus';

  @override
  String get dashQuickJournal => 'Dagboek';

  @override
  String get dashCreateTitle => 'Wat houdt je bezig?';

  @override
  String get shareTitle => 'Wat moet het worden?';

  @override
  String get shareUnknown => 'Vaelo kan dit bestand niet openen.';

  @override
  String get spark1 => 'Eén ding af is beter dan vijf dingen begonnen.';

  @override
  String get spark2 => 'Kleine stappen, elke dag gezet, worden een afstand.';

  @override
  String get spark3 => 'Begin voordat je je er klaar voor voelt.';

  @override
  String get spark4 => 'Rust hoort bij het werk, het is er geen onderbreking van.';

  @override
  String get spark5 => 'Doe het moeilijke zolang de dag nog jong is.';

  @override
  String get spark6 => 'Wat je herhaalt, dat word je.';

  @override
  String get spark7 => 'Laat in de dag wat ruimte voor geluk.';

  @override
  String get spark8 =>
      'Vooruitgang houdt van gezelschap. Koppel een gewoonte aan iets dat je al doet.';

  @override
  String get spark9 => 'Een helder plan is een soort rust.';

  @override
  String get spark10 => 'Je hoeft niet alles te doen. Alleen het volgende.';

  @override
  String get spark11 => 'Aandacht is het zeldzaamste cadeau. Geef het aan één ding.';

  @override
  String get spark12 => 'Gisteren is een les, geen vonnis.';

  @override
  String get spark13 => 'Maak beginnen makkelijk en overslaan moeilijk.';

  @override
  String get spark14 => 'Zeg één keer nee, en je zegt ja tegen iets beters.';

  @override
  String get spark15 => 'Langzaam is soepel, en soepel komt er wel.';

  @override
  String get spark16 => 'Vier de gewone dagen. Ze dragen de rest.';

  @override
  String get spark17 => 'Als het twee minuten kost, laat het dan nu twee minuten kosten.';

  @override
  String get spark18 => 'De zon komt stil op. Goed werk ook.';

  @override
  String get spark19 => 'Rond de dag af en laat hem los.';

  @override
  String get spark20 => 'Nieuwsgierigheid brengt je verder dan druk.';

  @override
  String get spark21 => 'Schrijf het op, dan kan je hoofd het loslaten.';

  @override
  String get hubTitle => 'Ruimtes';

  @override
  String get hubPlan => 'Plannen';

  @override
  String get hubReflect => 'Terugkijken';

  @override
  String get hubGrow => 'Groeien';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afspraken vandaag',
      one: '$count afspraak vandaag',
      zero: 'Geen afspraken vandaag',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actieve doelen',
      one: '$count actief doel',
      zero: 'Geen actieve doelen',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notities',
      one: '$count notitie',
      zero: 'Nog geen notities',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '$amount uitgegeven deze maand';
  }

  @override
  String hubFocus(String time) {
    return '$time vandaag';
  }

  @override
  String get hubFocusRunning => 'Sessie bezig';

  @override
  String get hubJournalToday => 'Vandaag geschreven';

  @override
  String get hubJournalOpen => 'Vandaag nog niets geschreven';

  @override
  String hubReview(String day) {
    return 'Week van $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Niveau $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Sinds $date';
  }

  @override
  String get hubStatistics => 'Rapporten en groei';

  @override
  String get hubSettings => 'Uiterlijk, meldingen, back-up';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get settingsName => 'Je naam';

  @override
  String get settingsNameHint => 'Hoe Vaelo je begroet';

  @override
  String get settingsNameNone => 'Niet ingesteld';

  @override
  String get settingsAppearance => 'Weergave';

  @override
  String get settingsThemeSystem => 'Systeem';

  @override
  String get settingsThemeLight => 'Licht';

  @override
  String get settingsThemeDark => 'Donker';

  @override
  String get settingsPureBlack => 'Puur zwart';

  @override
  String get settingsPureBlackDetail => 'Bespaart stroom op oledschermen';

  @override
  String get settingsReducedEffects => 'Minder effecten';

  @override
  String get settingsReducedEffectsDetail =>
      'Minder vervaging en beweging, soepeler op oudere telefoons';

  @override
  String get settingsCelebrations => 'Felicitaties';

  @override
  String get settingsCelebrationsDetail =>
      'Toont een bericht bij elk nieuw niveau en elke nieuwe badge';

  @override
  String get settingsRegion => 'Taal en regio';

  @override
  String get settingsLanguage => 'Taal';

  @override
  String get settingsLanguageName => 'Nederlands';

  @override
  String get settingsLanguageSystem => 'Zoals het apparaat';

  @override
  String get settingsCurrency => 'Valuta';

  @override
  String get settingsCurrencyDetail => 'Verandert het symbool, bedragen blijven gelijk';

  @override
  String get settingsOrganize => 'Ordenen';

  @override
  String get settingsNotifications => 'Meldingen';

  @override
  String get settingsNotificationsOn => 'Aan';

  @override
  String get settingsNotificationsOff => 'Uit';

  @override
  String get settingsData => 'Gegevens en back-up';

  @override
  String get settingsAbout => 'Over Vaelo';

  @override
  String get settingsMore => 'Meer';

  @override
  String get settingsFirstWeekday => 'Week begint op';

  @override
  String get settingsDayHours => 'Mijn dag';

  @override
  String get settingsDayHoursDetail =>
      'De boog op Vandaag loopt van de eerste tot de tweede tijd.';

  @override
  String get settingsSwipeRight => 'Taken naar rechts vegen';

  @override
  String get settingsSwipeLeft => 'Taken naar links vegen';

  @override
  String get settingsDayStart => 'Mijn dag begint om';

  @override
  String get settingsDayEnd => 'Mijn dag eindigt om';

  @override
  String get settingsLock => 'Appvergrendeling';

  @override
  String get settingsLockDetail =>
      'Opent met je vingerafdruk, je gezicht of de pincode van je telefoon';

  @override
  String get settingsLockMissing => 'Stel eerst een schermvergrendeling in op je telefoon.';

  @override
  String get settingsLockAfter => 'Vergrendelen na';

  @override
  String get settingsHideButtons => 'Herinneringen zonder knoppen';

  @override
  String get settingsHideButtonsDetail =>
      'Wie de app niet opent, kan niets afvinken of uitstellen.';

  @override
  String get settingsLockAtOnce => 'Meteen';

  @override
  String get settingsHide => 'Verbergen bij recente apps';

  @override
  String get settingsHideDetail =>
      'Toont daar een lege kaart. Op Android 12 en ouder blokkeert dit ook schermafbeeldingen.';

  @override
  String get settingsHideTitles => 'Titels in herinneringen en widgets verbergen';

  @override
  String get settingsHideTitlesDetail => 'Ze zeggen alleen dat er iets te doen is, niet wat.';

  @override
  String get settingsPromise => 'Hoe je gegevens beschermd zijn';

  @override
  String get notifTitle => 'Meldingen';

  @override
  String get notifBlockedTitle => 'Meldingen staan uit';

  @override
  String get notifBlockedMessage => 'Android laat Vaelo op dit moment geen meldingen sturen.';

  @override
  String get notifAllow => 'Toestaan';

  @override
  String get notifTopics => 'Herinner me aan';

  @override
  String get notifTopicTasks => 'Taken';

  @override
  String get notifTopicHabits => 'Gewoontes';

  @override
  String get notifTopicEvents => 'Afspraken';

  @override
  String get notifTopicSubscriptions => 'Verlenging van abonnementen';

  @override
  String get notifTopicFocus => 'Focussessies en pauzes';

  @override
  String get notifTopicBudgets => 'Budgetten die bijna op zijn';

  @override
  String get notifTopicGoals => 'Doelen en mijlpalen';

  @override
  String get notifSummary => 'Dagoverzicht';

  @override
  String get notifSummaryDetail => 'Wat er gepland staat, elke dag om deze tijd';

  @override
  String get notifSnooze => 'Uitsteltijd';

  @override
  String get notifSnoozeDetail => 'Als je een herinnering uitstelt';

  @override
  String get notifAllDay => 'Tijd voor items van de hele dag';

  @override
  String get notifAllDayDetail => 'Taken en afspraken zonder tijd, en verlengingen';

  @override
  String get notifExact => 'Exacte tijd';

  @override
  String get notifExactOn => 'Herinneringen gaan op de minuut af';

  @override
  String get notifExactOff => 'Android kan herinneringen enkele minuten vertragen';

  @override
  String get notifLocal =>
      'Elke herinnering wordt op dit apparaat gemaakt. Er wordt niets via internet verstuurd.';

  @override
  String get notifJournalDetail => 'Elke dag, tenzij je al hebt geschreven';

  @override
  String get notifReviewDetail => 'Op de laatste dag van de week';

  @override
  String get notifBackupDetail => '30 dagen na de laatste';

  @override
  String get dataTitle => 'Gegevens en back-up';

  @override
  String get dataBackup => 'Back-up';

  @override
  String get dataBackupCreate => 'Back-up maken';

  @override
  String get dataBackupPlain =>
      'Zonder wachtwoord kan iedereen die het bestand heeft het lezen.';

  @override
  String get dataBackupSaved => 'Back-up opgeslagen';

  @override
  String get dataRestore => 'Back-up terugzetten';

  @override
  String get dataRestoreDetail => 'Vervangt wat er op dit apparaat staat';

  @override
  String get dataRestoreParts => 'Wat wil je terug?';

  @override
  String get dataRestoreTitle => 'Deze back-up terugzetten?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Back-up van $date ($rows). Alles wat nu in Vaelo staat, wordt vervangen.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Wat de back-up van $date voor deze onderdelen heeft, vervangt wat er nu staat: $parts. Al het andere blijft zoals het is.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '$count item',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Terugzetten';

  @override
  String get dataRestored => 'Back-up teruggezet';

  @override
  String get dataExport => 'Exporteren';

  @override
  String get dataExportDetail => 'CSV-bestanden voor spreadsheets';

  @override
  String get dataExportTasks => 'Taken';

  @override
  String get dataExportHabits => 'Gewoontes per dag';

  @override
  String get dataExportMoney => 'Geldboekingen';

  @override
  String get dataExportFocus => 'Focussessies';

  @override
  String get dataExportSaved => 'Bestand opgeslagen';

  @override
  String get dataExportPages => 'Pdf- of tekstbestanden';

  @override
  String get dataExportNotesPhotos =>
      'Zonder foto\'s. Eén notitie kun je samen met haar foto\'s opslaan.';

  @override
  String get exportFormat => 'Opslaan als';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Ziet er goed uit op papier en op elk scherm';

  @override
  String get exportText => 'Tekstbestand';

  @override
  String get exportTextDetail => 'Alleen de woorden, gaat overal open';

  @override
  String get exportNothing => 'Er is nog niets om op te slaan.';

  @override
  String get calendarFileExport => 'Agenda exporteren';

  @override
  String get calendarFileExportDetail =>
      'Afspraken en open taken voor andere agenda-apps (.ics)';

  @override
  String get calendarFileImport => 'Agenda importeren';

  @override
  String get calendarFileImportDetail => 'Voegt de afspraken en taken uit een .ics-bestand toe';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items toevoegen?',
      one: '$count item toevoegen?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Wat al in Vaelo staat, blijft zoals het is.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items zijn er al en worden overgeslagen.',
      one: '$count item is er al en wordt overgeslagen.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items worden herhaald op een manier die Vaelo niet kent. Alleen de eerste datums worden toegevoegd.',
      one:
          '$count item wordt herhaald op een manier die Vaelo niet kent. Alleen de eerste datum wordt toegevoegd.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items toegevoegd',
      one: '$count item toegevoegd',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'In dit bestand staat niets nieuws.';

  @override
  String get calendarFileError => 'Dit bestand is geen agenda.';

  @override
  String get dataReset => 'Opnieuw beginnen';

  @override
  String get dataResetAction => 'Alle gegevens verwijderen';

  @override
  String get dataResetDetail => 'Wist elke taak, notitie, boeking en instelling';

  @override
  String get dataResetTitle => 'Alles verwijderen?';

  @override
  String get dataResetMessage =>
      'Alle gegevens in Vaelo worden definitief van dit apparaat verwijderd. Maak eerst een back-up als je ze nog nodig kunt hebben.';

  @override
  String get dataResetAgainTitle => 'Weet je het zeker?';

  @override
  String get dataResetAgainMessage =>
      'Dit is de laatste stap. Die kan niet ongedaan worden gemaakt.';

  @override
  String get dataResetConfirm => 'Alles verwijderen';

  @override
  String get dataErrorNotJson => 'Dit bestand is geen back-up van Vaelo.';

  @override
  String get dataErrorNewer =>
      'Deze back-up komt uit een nieuwere versie van Vaelo. Werk eerst de app bij.';

  @override
  String get dataErrorCorrupted =>
      'Deze back-up is beschadigd. Je huidige gegevens zijn niet gewijzigd.';

  @override
  String get dataErrorSave => 'Het bestand kon niet worden opgeslagen.';

  @override
  String get dataErrorRead => 'Het bestand kon niet worden gelezen.';

  @override
  String get dataErrorPassword => 'Dat wachtwoord opent deze back-up niet.';

  @override
  String get dataErrorTooLarge => 'Dit bestand is te groot voor Vaelo.';

  @override
  String get passwordField => 'Wachtwoord';

  @override
  String get passwordRepeat => 'Wachtwoord herhalen';

  @override
  String get passwordShow => 'Wachtwoord tonen';

  @override
  String get passwordHide => 'Wachtwoord verbergen';

  @override
  String passwordShort(int count) {
    return 'Gebruik minstens $count tekens';
  }

  @override
  String get passwordDiffers => 'De twee wachtwoorden zijn verschillend';

  @override
  String get dataBackupWithPassword => 'Opslaan met wachtwoord';

  @override
  String get dataBackupWithout => 'Opslaan zonder wachtwoord';

  @override
  String get dataBackupPasswordNote =>
      'De back-up opent alleen met dit wachtwoord. Niemand kan het herstellen, dus bewaar het goed.';

  @override
  String get dataBackupNone => 'Nog geen back-up';

  @override
  String dataBackupLast(String date) {
    return 'Laatste back-up: $date';
  }

  @override
  String get autoBackup => 'Automatische back-up';

  @override
  String get autoBackupOff => 'Bewaart elke dag een kopie in een map die jij kiest';

  @override
  String autoBackupOn(String folder) {
    return 'Elke dag in ‘$folder’. Kopieën van de laatste dagen, weken en maanden blijven bewaard.';
  }

  @override
  String get autoBackupFailed => 'De laatste kopie kon niet worden opgeslagen';

  @override
  String get autoBackupNow => 'Nu een kopie opslaan';

  @override
  String get autoBackupChange => 'Map of wachtwoord wijzigen';

  @override
  String get autoBackupStop => 'Uitschakelen';

  @override
  String get autoBackupStarted => 'Automatische back-up staat aan';

  @override
  String get autoBackupFolderError => 'Vaelo kan niets in deze map opslaan. Kies een andere.';

  @override
  String get autoBackupToast =>
      'De automatische back-up kon niet worden opgeslagen. Controleer de map.';

  @override
  String get autoBackupLost => 'De automatische back-up is gestopt. Stel hem opnieuw in.';

  @override
  String get dataPasswordTitle => 'Deze back-up heeft een wachtwoord';

  @override
  String get dataPasswordOpen => 'Openen';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Je kunt dit $days dagen lang ongedaan maken.';
  }

  @override
  String get dataUndoRestore => 'Laatste terugzetting ongedaan maken';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Teruggezet: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Wat er vóór het terugzetten in Vaelo stond, komt terug en vervangt wat er nu staat.';

  @override
  String get vaultAside => 'Gegevens die niet open konden';

  @override
  String vaultAsideDetail(String day) {
    return 'Apart gezet: $day. Tik om het opnieuw te proberen.';
  }

  @override
  String get vaultAsideTitle => 'Deze gegevens terughalen?';

  @override
  String get vaultAsideMessage => 'Ze vervangen alles wat nu in Vaelo staat.';

  @override
  String get vaultAsideFailed => 'Deze gegevens gaan nog steeds niet open.';

  @override
  String get dataSamples => 'Voorbeelden verwijderen';

  @override
  String get dataSamplesDetail => 'Wat je zelf hebt toegevoegd of bewerkt, blijft';

  @override
  String get dataSamplesTitle => 'De voorbeelden verwijderen?';

  @override
  String get dataSamplesMessage =>
      'Alle voorbeelden die je niet hebt bewerkt, worden definitief verwijderd, met de XP en badges die ze opleverden. Wat van jou is, blijft.';

  @override
  String get dataSamplesDone => 'Voorbeelden verwijderd';

  @override
  String get searchHint => 'Overal zoeken';

  @override
  String get searchIdleTitle => 'Wat zoek je?';

  @override
  String get searchIdleMessage =>
      'Taken, gewoontes, doelen, notities, afspraken, geld en dagboek op één plek.';

  @override
  String get searchNothingMessage => 'Probeer een ander of korter woord.';

  @override
  String get searchRecent => 'Recente zoekopdrachten';

  @override
  String get searchForget => 'Wissen';

  @override
  String get widgetAllDone => 'Alles klaar voor vandaag';

  @override
  String get widgetFree => 'Niets gepland';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dingen te doen',
      one: '1 ding te doen',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Open Vaelo om je dag te zien';

  @override
  String get lockTitle => 'Vaelo is vergrendeld';

  @override
  String get lockOpen => 'Ontgrendelen';

  @override
  String get lockReason => 'Vaelo ontgrendelen';

  @override
  String get lockGone =>
      'De appvergrendeling staat uit, omdat deze telefoon geen schermvergrendeling meer heeft.';

  @override
  String get trashToast => 'Verwijderd';

  @override
  String get trashRestored => 'Teruggehaald';

  @override
  String get trashTitle => 'Onlangs verwijderd';

  @override
  String trashNote(int days) {
    return 'Je kunt het $days dagen lang terughalen via Gegevens en back-up.';
  }

  @override
  String get trashDayTaken => 'Er is al een pagina voor deze dag. Verwijder die eerst.';

  @override
  String get trashEventGone =>
      'De afspraak waar deze datum bij hoort, bestaat niet meer. Zet die eerst terug.';

  @override
  String get trashEmptyAction => 'Leegmaken';

  @override
  String get trashEmptyTitle => 'Hier is niets';

  @override
  String trashEmptyMessage(int days) {
    return 'Wat je verwijdert, blijft hier $days dagen voordat het definitief weg is.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Verwijderd: $day';
  }

  @override
  String get csvDate => 'Datum';

  @override
  String get csvTitle => 'Titel';

  @override
  String get csvDone => 'Klaar';

  @override
  String get csvDue => 'Deadline';

  @override
  String get csvPriority => 'Prioriteit';

  @override
  String get csvCategory => 'Categorie';

  @override
  String get csvTags => 'Labels';

  @override
  String get csvHabit => 'Gewoonte';

  @override
  String get csvCount => 'Aantal';

  @override
  String get csvTarget => 'Doel';

  @override
  String get csvProgress => 'Voortgang in procent';

  @override
  String get csvRating => 'Beoordeling';

  @override
  String get csvText => 'Tekst';

  @override
  String get csvType => 'Soort';

  @override
  String get csvAmount => 'Bedrag';

  @override
  String get csvCurrency => 'Valuta';

  @override
  String get csvDescription => 'Beschrijving';

  @override
  String get csvStart => 'Begin';

  @override
  String get csvEnd => 'Einde';

  @override
  String get csvMinutes => 'Minuten';

  @override
  String get csvTask => 'Taak';

  @override
  String get csvYes => 'ja';

  @override
  String get csvNo => 'nee';

  @override
  String get aboutTitle => 'Over';

  @override
  String get aboutTagline => 'Jouw dag, in het juiste licht.';

  @override
  String aboutVersion(String version, String build) {
    return 'Versie $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo brengt taken, gewoontes, doelen, notities, geld en focus samen op één rustige plek. Het werkt zonder account en zonder internet.';

  @override
  String get aboutPrivacy => 'Privacy';

  @override
  String get aboutLicenses => 'Opensourcelicenties';

  @override
  String get errorsTitle => 'Foutenlijst';

  @override
  String get errorsNote =>
      'Deze lijst blijft op je telefoon. Ze noemt alleen de plek in de app waar iets misging en bevat niets van wat je hebt geschreven. Als je een probleem meldt, kun je de lijst opslaan en meesturen.';

  @override
  String get errorsEmptyTitle => 'Geen fouten';

  @override
  String get errorsEmptyMessage => 'Als er iets misgaat, wordt het hier genoteerd.';

  @override
  String get errorsClear => 'Lijst wissen';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licenties',
      one: '$count licentie',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Gratis en open source onder de MIT-licentie';

  @override
  String get creditsTitle => 'Met dank aan';

  @override
  String get creditsRole => 'Ontwikkeling';

  @override
  String creditsText(String name) {
    return 'Vaelo is ontworpen en ontwikkeld door $name.';
  }

  @override
  String get creditsOpen => 'GitHub-profiel openen';

  @override
  String get creditsFailed => 'Geen app kon de link openen.';

  @override
  String get privacyTitle => 'Privacy';

  @override
  String get privacyIntro => 'Vaelo is zo gemaakt dat je leven van jou blijft.';

  @override
  String get privacyLocalTitle => 'Alles blijft hier';

  @override
  String get privacyLocal =>
      'Je gegevens staan alleen op dit apparaat. Geen account, geen server, geen cloud.';

  @override
  String get privacyEncryptedTitle => 'Versleuteld opgeslagen';

  @override
  String get privacyEncrypted =>
      'De database is versleuteld met een willekeurige sleutel die de Android Keystore beschermt.';

  @override
  String get privacyOfflineTitle => 'Geen toegang tot internet';

  @override
  String get privacyOffline =>
      'Vaelo kan niet online gaan. Geen analyse, geen advertenties, geen tracking.';

  @override
  String get privacyRemindersTitle => 'Lokale herinneringen';

  @override
  String get privacyReminders =>
      'Meldingen worden op je apparaat gemaakt en verbergen hun inhoud op het vergrendelscherm als je Android zo hebt ingesteld. Voor herinneringen en de widget staan de titels die te zien zijn ook buiten de versleutelde database, in een map die andere apps niet kunnen lezen.';

  @override
  String get privacyBackupTitle => 'Jij beslist over kopieën';

  @override
  String get privacyBackup =>
      'Gegevens verlaten Vaelo alleen als je een back-up maakt, een map voor automatische back-ups kiest of iets als bestand opslaat. De automatische cloudback-up van Android staat uit voor deze app.';

  @override
  String get welcomeTitle => 'Welkom bij Vaelo';

  @override
  String get welcomeMessage =>
      'Taken, gewoontes, doelen, notities, geld en focus. Eén rustige plek, helemaal op je telefoon.';

  @override
  String get welcomeStart => 'Aan de slag';

  @override
  String get welcomePointOffline => 'Werkt zonder internet of account';

  @override
  String get welcomePointPrivate => 'Versleuteld en alleen op dit apparaat';

  @override
  String get welcomePointTogether => 'Alles verbonden in één overzicht';

  @override
  String get setupTitle => 'Maak het van jou';

  @override
  String get setupName => 'Hoe mag Vaelo je noemen?';

  @override
  String get setupNameHint => 'Je naam (optioneel)';

  @override
  String get setupTheme => 'Welk licht heb je het liefst?';

  @override
  String get setupCurrency => 'Je valuta';

  @override
  String get setupContinue => 'Doorgaan';

  @override
  String get readyTitle => 'Begin wanneer je wilt';

  @override
  String get readyMessage =>
      'Begin met een lege pagina, of kijk eerst rond met voorbeeldgegevens.';

  @override
  String get readyFresh => 'Leeg beginnen';

  @override
  String get readySample => 'Verkennen met voorbeelden';

  @override
  String get readySampleNote =>
      'Je kunt de voorbeelden altijd verwijderen via Instellingen, Gegevens en back-up.';

  @override
  String get readyRestore => 'Ik heb een back-up';

  @override
  String get readyLoading => 'Je dag wordt klaargezet…';

  @override
  String get sampleHabitWalk => 'Ochtendwandeling';

  @override
  String get sampleHabitRead => '20 bladzijden lezen';

  @override
  String get sampleHabitWater => 'Water drinken';

  @override
  String get sampleHabitStrength => 'Krachttraining';

  @override
  String get sampleHabitMeditate => 'Mediteren';

  @override
  String get sampleHabitPlan => 'Morgen plannen';

  @override
  String get sampleGoalRun => '10 kilometer hardlopen';

  @override
  String get sampleGoalRunInfo =>
      'Rustig opbouwen: twee makkelijke rondes en één lange per week.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Mijn portfolio lanceren';

  @override
  String get sampleGoalPortfolioInfo =>
      'Een kleine site met vijf projecten waar ik trots op ben.';

  @override
  String get sampleGoalPortfolioStep1 => 'Vijf projecten kiezen';

  @override
  String get sampleGoalPortfolioStep2 => 'De casestudy\'s schrijven';

  @override
  String get sampleGoalPortfolioStep3 => 'De startpagina ontwerpen';

  @override
  String get sampleGoalPortfolioStep4 => 'Bouwen en testen op mobiel';

  @override
  String get sampleGoalPortfolioStep5 => 'Publiceren en delen';

  @override
  String get sampleGoalTrip => 'Sparen voor Japan';

  @override
  String get sampleGoalTripInfo => 'Twee weken in het voorjaar: Tokio, Kyoto en de kust.';

  @override
  String get sampleGoalPhoto => 'De fotografiecursus afmaken';

  @override
  String get sampleGoalPhotoStep1 => 'Licht en compositie';

  @override
  String get sampleGoalPhotoStep2 => 'Straatfotografie';

  @override
  String get sampleGoalPhotoStep3 => 'Eindproject';

  @override
  String get sampleTaskSlides => 'Kwartaalpresentatie afmaken';

  @override
  String get sampleTaskSlidesInfo => 'Hooguit tien dia\'s. Beginnen met het klantverhaal.';

  @override
  String get sampleTaskSlidesStep1 => 'Cijfers bijwerken';

  @override
  String get sampleTaskSlidesStep2 => 'Grafieken vereenvoudigen';

  @override
  String get sampleTaskSlidesStep3 => 'Eén keer hardop oefenen';

  @override
  String get sampleTaskInbox => 'Drie belangrijke e-mails beantwoorden';

  @override
  String get sampleTaskStandup => 'Teamoverleg';

  @override
  String get sampleTaskCase => 'De tweede casestudy schrijven';

  @override
  String get sampleTaskGroceries => 'Weekboodschappen doen';

  @override
  String get sampleTaskPlants => 'Planten water geven';

  @override
  String get sampleTaskCall => 'Oma bellen';

  @override
  String get sampleTaskDentist => 'APK-afspraak maken';

  @override
  String get sampleTaskBill => 'Factuur versturen';

  @override
  String get sampleTaskHero => 'Startpagina van portfolio schetsen';

  @override
  String get sampleTaskShoes => 'Nieuwe hardloopschoenen kopen';

  @override
  String get sampleTaskHotel => 'Hotels in Kyoto vergelijken';

  @override
  String get sampleTaskReport => 'Teamrapport nalezen';

  @override
  String get sampleTaskPassport => 'Paspoort verlengen';

  @override
  String get samplePast1 => 'Vergaderagenda voorbereiden';

  @override
  String get samplePast2 => 'Bureaublad opruimen';

  @override
  String get samplePast3 => 'Energierekening betalen';

  @override
  String get samplePast4 => 'Opzet voor blogpost maken';

  @override
  String get samplePast5 => 'Keukenlamp repareren';

  @override
  String get samplePast6 => 'Foto\'s veiligstellen';

  @override
  String get samplePast7 => 'Feedback naar het designteam sturen';

  @override
  String get samplePast8 => 'Pakket ophalen';

  @override
  String get samplePast9 => 'Weekendje weg plannen';

  @override
  String get samplePast10 => 'Projectplanning bijwerken';

  @override
  String get samplePast11 => 'Werkplek opruimen';

  @override
  String get samplePast12 => 'Tien nieuwe woorden leren';

  @override
  String get samplePast13 => 'Lunch voor morgen klaarmaken';

  @override
  String get samplePast14 => 'Release-opmerkingen schrijven';

  @override
  String get samplePast15 => 'Bibliotheekboeken terugbrengen';

  @override
  String get samplePast16 => 'Tien minuten rekken';

  @override
  String get sampleTagDeep => 'diep werk';

  @override
  String get sampleTagQuick => 'snel';

  @override
  String get sampleTagTravel => 'reizen';

  @override
  String get sampleTagKitchen => 'keuken';

  @override
  String get sampleNoteKyotoTitle => 'Kyoto in vier dagen';

  @override
  String get sampleNoteKyoto =>
      'Vroeg beginnen\n• Fushimi Inari voor acht uur\n• Thee in Uji op dag twee\n• Eén middag zonder plan laten\nDe stille straten achter de tempels zijn het mooist.';

  @override
  String get sampleNoteIdeasTitle => 'Ideeën voor portfolio';

  @override
  String get sampleNoteIdeas =>
      'Laat het proces zien, niet alleen het resultaat.\nEén pagina per project, één zin die uitlegt waarom het ertoe deed.';

  @override
  String get sampleNoteMarketTitle => 'Weekendmarkt';

  @override
  String get sampleNoteMarket1 => 'Tomaten';

  @override
  String get sampleNoteMarket2 => 'Verse basilicum';

  @override
  String get sampleNoteMarket3 => 'Zuurdesembrood';

  @override
  String get sampleNoteMarket4 => 'Olijven';

  @override
  String get sampleNotePastaTitle => 'Citroenpasta';

  @override
  String get sampleNotePasta =>
      'Eerst de rasp, het sap als laatste. Bewaar een kop pastawater en maak alles af in de pan.';

  @override
  String get sampleNoteBooksTitle => 'Boeken om te lezen';

  @override
  String get sampleNoteBooks1 => 'Een roman aan zee';

  @override
  String get sampleNoteBooks2 => 'Iets over architectuur';

  @override
  String get sampleNoteBooks3 => 'Essays voor in de trein';

  @override
  String get sampleNoteMeetingTitle => 'Teamworkshop';

  @override
  String get sampleNoteMeeting =>
      'Besluiten\n• Eerst de nieuwe introductie uitbrengen\n• Voor het eind van de maand testen met vijf mensen';

  @override
  String get sampleNoteQuoteTitle => 'Om te onthouden';

  @override
  String get sampleNoteQuote => 'Helderheid komt van doen, niet van denken over doen.';

  @override
  String get sampleMoneySalary => 'Salaris';

  @override
  String get sampleMoneyFreelance => 'Logo-ontwerp';

  @override
  String get sampleMoneyRent => 'Huur';

  @override
  String get sampleMoneyMarket => 'Boerenmarkt';

  @override
  String get sampleMoneySupermarket => 'Supermarkt';

  @override
  String get sampleMoneyTrain => 'Treinkaartje';

  @override
  String get sampleMoneyFuel => 'Brandstof';

  @override
  String get sampleMoneyCoffee => 'Koffie met een vriend';

  @override
  String get sampleMoneyDinner => 'Uit eten';

  @override
  String get sampleMoneyLunch => 'Lunch om de hoek';

  @override
  String get sampleMoneyCinema => 'Bioscoop';

  @override
  String get sampleMoneyBooks => 'Boekwinkel';

  @override
  String get sampleMoneyPharmacy => 'Apotheek';

  @override
  String get sampleMoneyShoes => 'Winterjas';

  @override
  String get sampleSubMusic => 'Muziekstreaming';

  @override
  String get sampleSubCloud => 'Cloudopslag';

  @override
  String get sampleSubGym => 'Klimhal';

  @override
  String get sampleSubMagazine => 'Designtijdschrift';

  @override
  String get sampleAccountBank => 'Betaalrekening';

  @override
  String get sampleAccountCash => 'Contant geld';

  @override
  String get sampleAccountSavings => 'Spaargeld';

  @override
  String get sampleEventDinner => 'Eten met Maya';

  @override
  String get sampleEventDinnerPlace => 'De Kleine Tuin';

  @override
  String get sampleEventWorkshop => 'Teamworkshop';

  @override
  String get sampleEventWorkshopPlace => 'Kamer 4';

  @override
  String get sampleEventDentist => 'Tandarts';

  @override
  String get sampleEventTrip => 'Weekend in de bergen';

  @override
  String get sampleEventConcert => 'Openluchtconcert';

  @override
  String get sampleDay1 => 'Koffie in de zon voordat iemand anders wakker was.';

  @override
  String get sampleDay2 => 'De presentatie ging beter dan verwacht.';

  @override
  String get sampleDay3 => 'Een lang gesprek met een oude vriend.';

  @override
  String get sampleDay4 => 'De fout gevonden die ons al een week dwarszat.';

  @override
  String get sampleDay5 => 'Iets nieuws gekookt, en het lukte.';

  @override
  String get sampleDay6 => 'Verder gelopen dan ooit.';

  @override
  String get sampleDay7 => 'Een avond zonder schermen.';

  @override
  String get sampleDay8 => 'Iemand bedankte me voor iets kleins dat ik vergeten was.';

  @override
  String get sampleDay9 => 'De eerste bladzijde van een heel goed boek.';

  @override
  String get sampleDay10 => 'Regen op het raam en nergens heen hoeven.';

  @override
  String get sampleReflection1 =>
      'Rustige dag. Ik merkte dat ik beter werk als mijn telefoon in een andere kamer ligt.';

  @override
  String get sampleReflection2 =>
      'Te veel overleg, maar de wandeling naar huis zette alles weer op zijn plek.';

  @override
  String get sampleReflection3 =>
      'Ik wil de ochtenden rustig houden. Ze bepalen hoe de rest gaat.';

  @override
  String get sampleAnswer1 => 'Dat er vandaag genoeg tijd was.';

  @override
  String get sampleAnswer2 => 'Beginnen is het grootste deel van het werk.';

  @override
  String get sampleWin1 => 'Wandelreeks volgehouden en de presentatie afgemaakt.';

  @override
  String get sampleWin2 => 'Drie avonden echte focus op het portfolio.';

  @override
  String get sampleLesson1 => 'Op maandag minder plannen.';

  @override
  String get sampleLesson2 => '\'s Ochtends focus, \'s middags overleg.';

  @override
  String get sampleIntention1 => 'De tweede casestudy afmaken';

  @override
  String get sampleIntention2 => 'Twee keer hardlopen en één lange wandeling';

  @override
  String get sampleIntention3 => 'Eén avond offline';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian (`no`).
class AppLocalizationsNo extends AppLocalizations {
  AppLocalizationsNo([String locale = 'no']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Lukk';

  @override
  String get commonBack => 'Tilbake';

  @override
  String get commonCancel => 'Avbryt';

  @override
  String get commonSave => 'Lagre';

  @override
  String get commonDone => 'Ferdig';

  @override
  String get commonDelete => 'Slett';

  @override
  String get commonEdit => 'Rediger';

  @override
  String get commonClear => 'Tøm';

  @override
  String get commonUndo => 'Angre';

  @override
  String get commonRedo => 'Gjør om';

  @override
  String get commonAdd => 'Legg til';

  @override
  String get tasksDuplicate => 'Dupliser';

  @override
  String get commonNone => 'Ingen';

  @override
  String get commonAll => 'Alle';

  @override
  String get commonMore => 'Flere valg';

  @override
  String get commonSearch => 'Søk';

  @override
  String get commonFilter => 'Filtrer';

  @override
  String get commonLoading => 'Laster';

  @override
  String get commonSeeAll => 'Se alle';

  @override
  String get commonOff => 'Av';

  @override
  String get commonOn => 'På';

  @override
  String get commonDecrease => 'Reduser';

  @override
  String get commonIncrease => 'Øk';

  @override
  String get commonRequired => 'Feltet må fylles ut';

  @override
  String get commonDiscardTitle => 'Forkaste endringene?';

  @override
  String get commonDiscardMessage => 'Det du har endret her, blir ikke lagret.';

  @override
  String get commonDiscard => 'Forkast';

  @override
  String get commonNoResults => 'Ingenting funnet';

  @override
  String get commonNoResultsMessage => 'Prøv et annet ord eller færre filtre.';

  @override
  String get errorTitle => 'Det gikk ikke';

  @override
  String get errorMessage => 'Dataene dine er trygge på denne enheten. Prøv igjen.';

  @override
  String get errorRetry => 'Prøv igjen';

  @override
  String get vaultTitle => 'Vaelo kan ikke åpne dataene dine';

  @override
  String get vaultMessage =>
      'Nøkkelen som beskytter dataene dine, kunne ikke leses. Ingenting er slettet. Det hjelper ofte å starte telefonen på nytt.';

  @override
  String get vaultMessageKeyGone =>
      'Nøkkelen som beskytter dataene dine, finnes ikke lenger, så ingen kan åpne disse dataene. Bare en sikkerhetskopi kan hente dem tilbake.';

  @override
  String get vaultMessageFull =>
      'Det er ikke mer plass på telefonen. Ingenting er slettet. Frigjør litt plass, og prøv igjen.';

  @override
  String get vaultMessageUpgrade =>
      'Dataene dine kunne ikke gjøres klare for denne versjonen av Vaelo. De er der fortsatt, akkurat som de var. Start telefonen på nytt, og prøv igjen.';

  @override
  String get vaultMessageOther =>
      'Noe gikk galt da dataene dine skulle åpnes. Ingenting er slettet. Det hjelper ofte å starte telefonen på nytt.';

  @override
  String get vaultRetry => 'Prøv igjen';

  @override
  String get saveFailed => 'Det kunne ikke lagres. Prøv igjen.';

  @override
  String get saveRetrying => 'Ikke lagret ennå. Vaelo fortsetter å prøve.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tekster som ikke var lagret, er nå notater.',
      one: 'En tekst som ikke var lagret, er nå et notat.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Dataene som ikke kan åpnes, slettes og erstattes av kopien fra $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Dataene som ikke kan åpnes, legges til side i $days dager og erstattes av kopien fra $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'Dataene som ikke kan åpnes, slettes for godt, og Vaelo starter tomt.';

  @override
  String vaultResetAside(int days) {
    return 'Dataene som ikke kan åpnes, legges til side i $days dager, og Vaelo starter tomt. Under Innstillinger → Data og sikkerhetskopi kan du prøve å åpne dem igjen.';
  }

  @override
  String get dayToday => 'I dag';

  @override
  String get dayTomorrow => 'I morgen';

  @override
  String get dayYesterday => 'I går';

  @override
  String get dayNextWeek => 'Neste uke';

  @override
  String get timeAllDay => 'Hele dagen';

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
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours t');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours t');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes min');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => 'Velg en dato';

  @override
  String get pickerTime => 'Velg et klokkeslett';

  @override
  String get pickerHour => 'Time';

  @override
  String get pickerMinute => 'Minutt';

  @override
  String pickerUseTime(String time) {
    return 'Bruk $time';
  }

  @override
  String get pickerPreviousMonth => 'Forrige måned';

  @override
  String get pickerNextMonth => 'Neste måned';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Ikon $_temp0';
  }

  @override
  String get hueDawn => 'Morgenoransje';

  @override
  String get hueTide => 'Havgrønn';

  @override
  String get hueGold => 'Gull';

  @override
  String get hueSky => 'Himmelblå';

  @override
  String get hueLeaf => 'Løvgrønn';

  @override
  String get hueRose => 'Rosa';

  @override
  String get hueIris => 'Irisfiolett';

  @override
  String get hueClay => 'Leire';

  @override
  String get navToday => 'I dag';

  @override
  String get navTasks => 'Oppgaver';

  @override
  String get navHabits => 'Vaner';

  @override
  String get navSpaces => 'Områder';

  @override
  String get navCreate => 'Lag noe nytt';

  @override
  String get moduleCalendar => 'Kalender';

  @override
  String get moduleGoals => 'Mål';

  @override
  String get moduleNotes => 'Notater';

  @override
  String get moduleFinance => 'Penger';

  @override
  String get moduleFocus => 'Fokus';

  @override
  String get moduleJournal => 'Dagbok';

  @override
  String get moduleReview => 'Ukens tilbakeblikk';

  @override
  String get moduleAchievements => 'Prestasjoner';

  @override
  String get moduleTimeline => 'Livslinje';

  @override
  String get moduleStatistics => 'Statistikk';

  @override
  String get moduleSettings => 'Innstillinger';

  @override
  String get categoryPersonal => 'Privat';

  @override
  String get categoryWork => 'Jobb';

  @override
  String get categoryHome => 'Hjem';

  @override
  String get categoryErrands => 'Ærend';

  @override
  String get categoryStudy => 'Studier';

  @override
  String get categoryHealth => 'Helse';

  @override
  String get categoryMind => 'Sinn';

  @override
  String get categoryMovement => 'Bevegelse';

  @override
  String get categoryGrowth => 'Utvikling';

  @override
  String get categoryCareer => 'Karriere';

  @override
  String get categoryWellbeing => 'Velvære';

  @override
  String get categoryLearning => 'Læring';

  @override
  String get categoryFinances => 'Økonomi';

  @override
  String get categoryRelationships => 'Relasjoner';

  @override
  String get categoryIdeas => 'Ideer';

  @override
  String get categoryReference => 'Referanse';

  @override
  String get categoryGroceries => 'Dagligvarer';

  @override
  String get categoryHousing => 'Bolig';

  @override
  String get categoryTransport => 'Transport';

  @override
  String get categoryDining => 'Spise ute';

  @override
  String get categoryLeisure => 'Fritid';

  @override
  String get categoryShopping => 'Shopping';

  @override
  String get categorySubscriptions => 'Abonnementer';

  @override
  String get categorySalary => 'Lønn';

  @override
  String get categoryFreelance => 'Frilans';

  @override
  String get categoryGifts => 'Gaver';

  @override
  String get categoryOtherIncome => 'Andre inntekter';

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
  String get categoryNameHint => 'For eksempel Hage';

  @override
  String get categoryColor => 'Farge';

  @override
  String get categoryIcon => 'Ikon';

  @override
  String get categoryDeleteTitle => 'Slette denne kategorien?';

  @override
  String get categoryDeleteMessage =>
      'Det som ligger i den, blir værende og mister bare kategorien. Et budsjett for den fjernes.';

  @override
  String get categoriesTitle => 'Kategorier';

  @override
  String get categoriesTasks => 'Oppgaver';

  @override
  String get categoriesHabits => 'Vaner';

  @override
  String get categoriesGoals => 'Mål';

  @override
  String get categoriesNotes => 'Notater';

  @override
  String get reminderField => 'Påminnelse';

  @override
  String get reminderAdd => 'Legg til et tidspunkt';

  @override
  String get reminderNone => 'Ingen påminnelse';

  @override
  String get reminderAtTime => 'På tidspunktet';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutter før',
      one: '$minutes minutt før',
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
      other: '$days dager før',
      one: '$days dag før',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Tillate varsler?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo trenger din tillatelse for å minne deg på ting. Påminnelser lages bare på denne enheten.';

  @override
  String get reminderPermissionAllow => 'Tillat';

  @override
  String get reminderBlocked => 'Varsler fra Vaelo er blokkert i Android-innstillingene.';

  @override
  String get reminderOpenSettings => 'Åpne innstillinger';

  @override
  String get tagsField => 'Etiketter';

  @override
  String get tagsHint => 'Legg til en etikett';

  @override
  String tagsRemove(String name) {
    return 'Fjern etiketten $name';
  }

  @override
  String get tagsEmptyTitle => 'Ingen etiketter ennå';

  @override
  String get tagsEmptyMessage => 'Etiketter du gir oppgaver og notater, samles her.';

  @override
  String get tagsPageDetail => 'Gi nytt navn, slå sammen eller fjern dem';

  @override
  String get tagsEdit => 'Rediger etikett';

  @override
  String tagsMerge(String name) {
    return 'Slå sammen med #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Alt med #$tag får #$name i stedet.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Fjerne #$name overalt?';
  }

  @override
  String get tagsRemoveMessage => 'Selve oppgavene og notatene blir værende.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oppgaver',
      one: '$count oppgave',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Dette er ikke her lenger';

  @override
  String get commonMissingMessage => 'Det kan ha blitt slettet. Gå tilbake for å se alt annet.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Frist: $when';
  }

  @override
  String get notifyHabitBody => 'Et lite steg teller også. Begynn når du vil.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Rekken din på $days dager venter på i dag.',
      one: 'Rekken din på $days dag venter på i dag.',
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
  String get notifyBudgetTitle => 'Budsjettet er nådd';

  @override
  String get notifyBudgetCloseTitle => 'Budsjettet er nesten brukt opp';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: $spent av $budget brukt denne måneden.';
  }

  @override
  String get notifyFocusDoneTitle => 'Fokusøkten er ferdig';

  @override
  String get notifyFocusDoneBody => 'Bra jobbet. På tide med en pause.';

  @override
  String get notifyBreakDoneTitle => 'Pausen er over';

  @override
  String get notifyBreakDoneBody => 'Klar for neste runde?';

  @override
  String get notifyFocusRunning => 'Fokuserer';

  @override
  String get notifyBreakRunning => 'På pause';

  @override
  String get notifyFocusLiveBody => 'Trykk for å gå tilbake til Vaelo.';

  @override
  String get channelTasks => 'Påminnelser om oppgaver';

  @override
  String get channelHabits => 'Påminnelser om vaner';

  @override
  String get channelEvents => 'Påminnelser om hendelser';

  @override
  String get channelSubscriptions => 'Fornyelse av abonnementer';

  @override
  String get channelFocus => 'Fokus og pauser';

  @override
  String get channelFocusLive => 'Aktiv tidtaker';

  @override
  String get channelBudgets => 'Budsjettvarsler';

  @override
  String get channelJournal => 'Påminnelse om dagboken';

  @override
  String get channelReview => 'Påminnelse om ukens tilbakeblikk';

  @override
  String get channelBackup => 'Påminnelse om sikkerhetskopi';

  @override
  String get channelGoals => 'Påminnelser om mål';

  @override
  String get channelSummary => 'Dagens oversikt';

  @override
  String get notifyActionDone => 'Ferdig';

  @override
  String notifyActionSnooze(String time) {
    return 'Om $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name kommer snart';
  }

  @override
  String get notifyJournalTitle => 'Hvordan var dagen din?';

  @override
  String get notifyJournalBody => 'Noen få ord i dagboken er nok.';

  @override
  String get notifyReviewTitle => 'På tide å se tilbake';

  @override
  String get notifyReviewBody => 'Uken din er klar for tilbakeblikket.';

  @override
  String get notifyBackupTitle => 'På tide med en sikkerhetskopi';

  @override
  String get notifyBackupNever => 'Du har ingen sikkerhetskopi ennå.';

  @override
  String notifyBackupLast(String date) {
    return 'Den siste sikkerhetskopien din er fra $date.';
  }

  @override
  String get notifySummaryTitle => 'Dagen din';

  @override
  String get notifyHidden => 'Åpne Vaelo for å se det.';

  @override
  String get tasksTitle => 'Oppgaver';

  @override
  String get tasksViewToday => 'I dag';

  @override
  String get tasksViewUpcoming => 'Kommende';

  @override
  String get tasksViewOverdue => 'Forfalte';

  @override
  String get tasksViewAll => 'Åpne';

  @override
  String get tasksViewDone => 'Ferdige';

  @override
  String get tasksSearchHint => 'Søk i oppgaver, etiketter og steg';

  @override
  String get tasksQuickAdd => 'Legg til en oppgave for i dag';

  @override
  String get tasksQuickAddAny => 'Legg til en oppgave';

  @override
  String tasksQuickHelp(String time) {
    return 'Skriv en dag som «i morgen», en rytme som «hver mandag», et klokkeslett som $time, #ord for en etikett eller !, !! og !!! for prioriteten';
  }

  @override
  String get tasksQuickDays =>
      'hver, forrige, siste, neste, god |  | i dag, idag | i morgen, imorgen | i overmorgen, overmorgen, i overimorgen | mandag, på mandag | tirsdag, på tirsdag | onsdag, på onsdag | torsdag, på torsdag | fredag, på fredag | lørdag, på lørdag | søndag, på søndag';

  @override
  String get tasksQuickRepeats =>
      'hver dag, daglig | hver uke, ukentlig | hver måned, månedlig | hvert år, årlig | hver ukedag, alle hverdager | hver mandag | hver tirsdag | hver onsdag | hver torsdag | hver fredag | hver lørdag | hver søndag | hver # dag, hver # dager | hver # uke, hver # uker | hver # måned, hver # måneder';

  @override
  String tasksQuickAdded(String day) {
    return 'Oppgave lagt til: $day';
  }

  @override
  String get tasksNew => 'Ny oppgave';

  @override
  String get tasksEdit => 'Rediger oppgave';

  @override
  String get tasksFieldTitle => 'Tittel';

  @override
  String get tasksFieldTitleHint => 'Hva må gjøres?';

  @override
  String get tasksFieldDescription => 'Beskrivelse';

  @override
  String get tasksFieldDescriptionHint => 'Detaljer, lenker, sammenheng';

  @override
  String get tasksFieldPriority => 'Prioritet';

  @override
  String get tasksFieldDue => 'Frist';

  @override
  String get tasksFieldTime => 'Klokkeslett';

  @override
  String get tasksFieldRepeat => 'Gjenta';

  @override
  String get tasksFieldGoal => 'Mål';

  @override
  String get tasksFieldSteps => 'Steg';

  @override
  String get tasksNoGoal => 'Ikke knyttet til et mål';

  @override
  String get tasksNoDate => 'Ingen dato';

  @override
  String get tasksNoTime => 'Når som helst';

  @override
  String get tasksStepHint => 'Legg til et steg';

  @override
  String get tasksStepRemove => 'Fjern steg';

  @override
  String get tasksPriorityNone => 'Ingen';

  @override
  String get tasksPriorityLow => 'Lav';

  @override
  String get tasksPriorityMedium => 'Middels';

  @override
  String get tasksPriorityHigh => 'Høy';

  @override
  String tasksPriorityLabel(String level) {
    return 'Prioritet: $level';
  }

  @override
  String get tasksRepeatNever => 'Gjentas ikke';

  @override
  String get tasksRepeatDaily => 'Hver dag';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Hver $count. dag');
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Hver uke';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Hver $count. uke');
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
      'second': 'andre $name',
      'third': 'tredje $name',
      'fourth': 'fjerde $name',
      'other': 'siste $name',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return 'Den $day.';
  }

  @override
  String get tasksRepeatFromDone => 'etter fullføring';

  @override
  String get tasksRepeatUnitDay => 'Dag';

  @override
  String get tasksRepeatUnitWeek => 'Uke';

  @override
  String get tasksRepeatUnitMonth => 'Måned';

  @override
  String get tasksRepeatUnitYear => 'År';

  @override
  String get tasksRepeatEvery => 'Intervall';

  @override
  String get tasksRepeatWeekdays => 'På disse dagene';

  @override
  String get tasksRepeatWhichDay => 'Hvilken dag';

  @override
  String get tasksRepeatAfterDone => 'Tell fra fullføringen';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'Neste dato følger dagen du blir ferdig, ikke den planlagte.';

  @override
  String get tasksRepeatEndDate => 'Til en dato';

  @override
  String get tasksRepeatEndTimes => 'Et antall ganger';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ganger',
      one: 'Én gang',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Ikke gjenta';

  @override
  String get tasksComplete => 'Merk som ferdig';

  @override
  String get tasksReopen => 'Åpne igjen';

  @override
  String get tasksCompletedToast => 'Ferdig. Bra jobbet.';

  @override
  String tasksCompletedNext(String day) {
    return 'Ferdig. Neste gang: $day';
  }

  @override
  String get tasksPostponedToast => 'Flyttet til i morgen';

  @override
  String get tasksDeleteTitle => 'Slette denne oppgaven?';

  @override
  String tasksSkippedToast(String day) {
    return 'Hoppet over. Neste gang: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Ingenting igjen for i dag';

  @override
  String get tasksEmptyTodayMessage => 'Nyt rommet, eller planlegg noe lite.';

  @override
  String get tasksEmptyUpcomingTitle => 'Veien ligger åpen';

  @override
  String get tasksEmptyUpcomingMessage => 'Oppgaver med senere dato venter her.';

  @override
  String get tasksEmptyOverdueTitle => 'Alt er i rute';

  @override
  String get tasksEmptyOverdueMessage => 'Ingen oppgaver har gått over fristen.';

  @override
  String get tasksEmptyUndatedTitle => 'Alle oppgaver har en dato';

  @override
  String get tasksEmptyUndatedMessage =>
      'Ideer og oppgaver for en gang i fremtiden venter her uten dato.';

  @override
  String get tasksEmptyAllTitle => 'Begynn med én oppgave';

  @override
  String get tasksEmptyAllMessage => 'Skriv ned det du tenker på. Detaljene kan komme senere.';

  @override
  String get tasksEmptyDoneTitle => 'Ingenting fullført ennå';

  @override
  String get tasksEmptyDoneMessage => 'Fullførte oppgaver samles her.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done av $total steg';
  }

  @override
  String get tasksDetail => 'Oppgave';

  @override
  String tasksCompletedOn(String day) {
    return 'Fullført: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Opprettet: $day';
  }

  @override
  String get tasksStartFocus => 'Fokuser på dette';

  @override
  String get tasksFilterTitle => 'Sorter og filtrer';

  @override
  String get tasksFilterReset => 'Nullstill filtre';

  @override
  String filterRemove(String name) {
    return 'Fjern filter: $name';
  }

  @override
  String get tasksSavedFilters => 'Lagrede filtre';

  @override
  String get tasksFilterName => 'Lagre filteret som…';

  @override
  String get tasksChange => 'Endre';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oppgaver endret',
      one: '$count oppgave endret',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Beregnet tid';

  @override
  String get tasksNoPlanned => 'Ikke anslått';

  @override
  String get tasksSwipePostpone => 'Utsett';

  @override
  String get tasksSwipeMove => 'Velg en annen dag';

  @override
  String get tasksSort => 'Sorter etter';

  @override
  String get tasksSortOwn => 'Min egen rekkefølge';

  @override
  String get tasksSortDue => 'Frist';

  @override
  String get tasksSortPriority => 'Prioritet';

  @override
  String get tasksSortTitle => 'Tittel';

  @override
  String get tasksSortNewest => 'Nyeste først';

  @override
  String get tasksSelect => 'Velg oppgaver';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count valgt');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Velg alle';

  @override
  String get tasksMove => 'Flytt';

  @override
  String tasksMovedTo(String day) {
    return 'Ny dato: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oppgaver ferdige',
      one: '$count oppgave ferdig',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slette $count oppgaver?',
      one: 'Slette $count oppgave?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Forfalt';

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
    return '$done av $total gjort';
  }

  @override
  String get habitsAllDone => 'Alle vaner gjort. Nydelig.';

  @override
  String get habitsKeepGoing => 'Ett lite steg om gangen.';

  @override
  String get habitsNoneDue => 'Ingenting planlagt for denne dagen.';

  @override
  String get habitsEmptyTitle => 'La den første vanen din vokse';

  @override
  String get habitsEmptyMessage => 'Velg noe så lite at du får det til selv på din verste dag.';

  @override
  String get habitsFieldName => 'Navn';

  @override
  String get habitsFieldNameHint => 'For eksempel Les 10 sider';

  @override
  String get habitsFieldDescription => 'Hvorfor det betyr noe';

  @override
  String get habitsFieldDescriptionHint => 'En grunn til å komme tilbake';

  @override
  String get habitsFieldSchedule => 'Hvor ofte';

  @override
  String get habitsFieldTarget => 'Ganger per dag';

  @override
  String get habitsFieldUnit => 'Enhet';

  @override
  String get habitsFieldUnitHint => 'glass, minutter, sider …';

  @override
  String get habitsReachTarget => 'Fyll opp til målet';

  @override
  String get habitsFocusMinutes => 'Fokus teller i minutter';

  @override
  String get habitsFocusMinutesDetail =>
      'En fokusøkt teller med minuttene sine. Ellers teller den én gang.';

  @override
  String get habitsFieldStart => 'Startdato';

  @override
  String get habitsFieldReminder => 'Daglig påminnelse';

  @override
  String get habitsFieldColor => 'Farge';

  @override
  String get habitsFieldIcon => 'Ikon';

  @override
  String get habitsScheduleDaily => 'Daglig';

  @override
  String get habitsScheduleWeekdays => 'Dager';

  @override
  String get habitsSchedulePerWeek => 'Ukentlig';

  @override
  String get habitsScheduleInterval => 'Eget';

  @override
  String get habitsScheduleTimesPerWeek => 'Ganger per uke';

  @override
  String get habitsScheduleEveryDays => 'Dager mellom';

  @override
  String get habitsLabelDaily => 'Hver dag';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ganger i uken',
      one: 'Én gang i uken',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Hver $count. dag');
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'Helger';

  @override
  String get habitsLabelWorkdays => 'Hverdager';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dager',
      one: '$count dag',
      zero: 'Ingen rekke ennå',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uker',
      one: '$count uke',
      zero: 'Ingen rekke ennå',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Nåværende rekke';

  @override
  String get habitsStatBest => 'Beste rekke';

  @override
  String get habitsStatMonth => 'Siste 30 dager';

  @override
  String get habitsStatWeek => 'Denne uken';

  @override
  String get habitsStatTotal => 'Totalt';

  @override
  String get habitsHistoryHint => 'Trykk på en tidligere dag for å endre den.';

  @override
  String get habitsWeeklyChart => 'Resultat per uke';

  @override
  String get habitsWeeklyChartLabel => 'Andel gjennomført for hver av de siste ukene';

  @override
  String habitsMark(String name) {
    return 'Merk $name som gjort';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: $done av $total i dag. Legg til én';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: $done av $total i dag. Endre antallet';
  }

  @override
  String habitsUnmark(String name) {
    return 'Nullstill $name for denne dagen';
  }

  @override
  String get habitsArchive => 'Arkiver';

  @override
  String get habitsRestore => 'Gjenopprett';

  @override
  String get habitsArchived => 'Arkiverte vaner';

  @override
  String get habitsArchivedToast => 'Vanen er arkivert';

  @override
  String get habitsRestoredToast => 'Vanen er gjenopprettet';

  @override
  String get habitsArchivedEmpty => 'Ingen arkiverte vaner';

  @override
  String get habitsArchivedEmptyMessage =>
      'Vaner du arkiverer, hviler her med historikken sin.';

  @override
  String get habitsDeleteTitle => 'Slette denne vanen?';

  @override
  String get habitsDeleteMessage =>
      'Hele historikken slettes også. Arkiver den i stedet for å beholde den.';

  @override
  String get habitsDone => 'Gjort';

  @override
  String get habitsNotDone => 'Ikke gjort';

  @override
  String habitsWeekOf(String day) {
    return 'Uken fra $day';
  }

  @override
  String get habitsReorder => 'Endre rekkefølge';

  @override
  String habitsPausedUntil(String day) {
    return 'På pause til og med $day';
  }

  @override
  String get habitsPauseTitle => 'Hvor lenge vil du ta pause?';

  @override
  String get habitsPauseOpen => 'Til jeg gjenopptar den';

  @override
  String get habitsPauseDetail => 'Rekken din blir som den er';

  @override
  String get goalsTitle => 'Mål';

  @override
  String get goalsNew => 'Nytt mål';

  @override
  String get goalsEdit => 'Rediger mål';

  @override
  String get goalsDetail => 'Mål';

  @override
  String get goalsActive => 'Aktive';

  @override
  String get goalsCompleted => 'Nådd';

  @override
  String get goalsShortTerm => 'Kort sikt';

  @override
  String get goalsLongTerm => 'Lang sikt';

  @override
  String get goalsEmptyTitle => 'Sett navn på neste topp';

  @override
  String get goalsEmptyMessage => 'Sett et mål, del det i milepæler og se det bevege seg.';

  @override
  String get goalsEmptyCompletedTitle => 'Arkivet ditt venter';

  @override
  String get goalsEmptyCompletedMessage => 'Mål du når, blir tatt vare på her.';

  @override
  String get goalsFieldTitle => 'Tittel';

  @override
  String get goalsFieldTitleHint => 'For eksempel Løpe et halvmaraton';

  @override
  String get goalsFieldDescription => 'Beskrivelse';

  @override
  String get goalsFieldDescriptionHint => 'Hva er annerledes når du er framme?';

  @override
  String get goalsFieldHorizon => 'Tidshorisont';

  @override
  String get goalsFieldStart => 'Start';

  @override
  String get goalsFieldEnd => 'Måldato';

  @override
  String get goalsFieldNoEnd => 'Uten slutt';

  @override
  String get goalsFieldTracking => 'Mål framgang med';

  @override
  String get goalsFieldTarget => 'Målverdi';

  @override
  String get goalsFieldUnit => 'Enhet';

  @override
  String get goalsFieldUnitHint => 'km, sider, …';

  @override
  String get goalsFieldMilestones => 'Milepæler';

  @override
  String get goalsTrackMilestones => 'Milepæler';

  @override
  String get goalsTrackTasks => 'Oppgaver';

  @override
  String get goalsTrackValue => 'Et tall';

  @override
  String get goalsMilestoneHint => 'Legg til en milepæl';

  @override
  String get goalsMilestoneRemove => 'Fjern milepæl';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done av $total milepæler';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done av $total oppgaver';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value av $target';
  }

  @override
  String get goalsTargetInvalid => 'Skriv inn et tall over null';

  @override
  String get goalsEndBeforeStart => 'Måldatoen er før starten';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dager igjen',
      one: '$days dag igjen',
      zero: 'Siste dag i dag',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dager over tiden',
      one: '$days dag over tiden',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Oppdater verdi';

  @override
  String get goalsCurrentValue => 'Nåværende verdi';

  @override
  String get goalsComplete => 'Fullfør mål';

  @override
  String get goalsReopen => 'Åpne målet igjen';

  @override
  String goalsCompletedOn(String day) {
    return 'Nådd: $day';
  }

  @override
  String get goalsReadyTitle => 'Du klarte det';

  @override
  String get goalsReadyMessage => 'Alt er gjort. Fullfør målet for å beholde det i arkivet.';

  @override
  String get goalsLinkedTasks => 'Tilknyttede oppgaver';

  @override
  String get goalsAddTask => 'Legg til oppgave';

  @override
  String get goalsNoTasks => 'Ingen oppgaver ennå. Legg til neste steg.';

  @override
  String get goalsNoMilestones => 'Ingen milepæler ennå. Rediger målet for å legge til noen.';

  @override
  String get goalsChart => 'Framgang over tid';

  @override
  String get goalsDeleteTitle => 'Slette dette målet?';

  @override
  String get goalsDeleteMessage => 'Milepælene slettes. Tilknyttede oppgaver blir værende.';

  @override
  String get goalsCelebrate => 'Målet er nådd. Det krevde karakter.';

  @override
  String get goalsLinkedHabits => 'Tilknyttede vaner';

  @override
  String get goalsNoHabits =>
      'Knytt til vaner når du redigerer dem, så teller hver fullførte dag her.';

  @override
  String get goalsTargetSame => 'Start og mål kan ikke være like';

  @override
  String get goalsFieldTimes => 'Fullførte dager å nå';

  @override
  String get goalsHabitsHint => 'Hver dag du fullfører en tilknyttet vane, teller som én.';

  @override
  String get goalsFieldStartValue => 'Startverdi';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done av $total dager';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, ned til $target';
  }

  @override
  String get notesTitle => 'Notater';

  @override
  String get notesNew => 'Nytt notat';

  @override
  String get notesNewChecklist => 'Ny sjekkliste';

  @override
  String get notesActive => 'Notater';

  @override
  String get notesFavorites => 'Favoritter';

  @override
  String get notesArchived => 'Arkiv';

  @override
  String get notesSearchHint => 'Søk i notater og etiketter';

  @override
  String get notesPinned => 'Festet';

  @override
  String get notesOthers => 'Alt annet';

  @override
  String get notesSortEdited => 'Sist redigert';

  @override
  String get notesEmptyTitle => 'En stille side';

  @override
  String get notesEmptyMessage =>
      'Ideer, lister og ting det er verdt å ta vare på. Vaelo lagrer mens du skriver.';

  @override
  String get notesEmptyFavorites => 'Ingen favoritter ennå';

  @override
  String get notesEmptyFavoritesMessage =>
      'Trykk på stjernen i et notat for å ha det i nærheten.';

  @override
  String get notesEmptyArchive => 'Arkivet er tomt';

  @override
  String get notesEmptyArchiveMessage => 'Notater du legger bort, kan fortsatt søkes opp her.';

  @override
  String get notesTitleHint => 'Tittel';

  @override
  String get notesBodyHint => 'Begynn å skrive…';

  @override
  String get notesItemHint => 'Legg til et punkt';

  @override
  String get notesItemRemove => 'Fjern punkt';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fjern $count ferdige punkter',
      one: 'Fjern $count ferdig punkt',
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
  String get notesDoneLast => 'Flytt ferdige punkter ned';

  @override
  String get notesToChecklist => 'Gjør om til sjekkliste';

  @override
  String get notesToText => 'Gjør om til tekst';

  @override
  String get notesNowChecklist => 'Notatet er nå en sjekkliste';

  @override
  String get notesNowText => 'Sjekklisten er nå en tekst';

  @override
  String get notesMakeTask => 'Lag en oppgave av det';

  @override
  String get notesMakeTasks => 'Lag oppgaver av punkter';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oppgaver lagt til',
      one: '$count oppgave lagt til',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Det er ingen åpne punkter';

  @override
  String get notesUntitled => 'Uten tittel';

  @override
  String notesEditedAt(String when) {
    return 'Redigert: $when';
  }

  @override
  String get notesSaving => 'Lagrer…';

  @override
  String get notesPin => 'Fest';

  @override
  String get notesUnpin => 'Løsne';

  @override
  String get notesFavorite => 'Legg til i favoritter';

  @override
  String get notesUnfavorite => 'Fjern fra favoritter';

  @override
  String get notesArchive => 'Arkiver';

  @override
  String get notesUnarchive => 'Hent fra arkivet';

  @override
  String get notesArchivedToast => 'Notatet er arkivert';

  @override
  String get notesRestoredToast => 'Notatet er gjenopprettet';

  @override
  String get notesDetails => 'Detaljer';

  @override
  String get notesColor => 'Farge';

  @override
  String get notesNoColor => 'Ingen farge';

  @override
  String get notesDeleteTitle => 'Slette dette notatet?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done av $total';
  }

  @override
  String get notesFormatBold => 'Fet';

  @override
  String get notesFormatItalic => 'Kursiv';

  @override
  String get notesFormatUnderline => 'Understreket';

  @override
  String get notesFormatStrike => 'Gjennomstreket';

  @override
  String get notesFormatHighlight => 'Uthevet';

  @override
  String get notesFormatHeading => 'Overskrift';

  @override
  String get notesFormatBullets => 'Punktliste';

  @override
  String get notesSaveAs => 'Lagre som fil';

  @override
  String get notesPhotosAdd => 'Legg til bilder';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Bilde $number av $count';
  }

  @override
  String get notesPhotoRemoved => 'Bildet er slettet';

  @override
  String photosFull(String count) {
    return 'Her er det ikke plass til mer enn $count bilder';
  }

  @override
  String get notesPhotosFailed => 'Bildene kunne ikke legges til';

  @override
  String get notesFormatQuote => 'Sitat';

  @override
  String get financeTitle => 'Penger';

  @override
  String get financeAdd => 'Ny post';

  @override
  String get financeEdit => 'Rediger post';

  @override
  String get financeNet => 'Igjen denne måneden';

  @override
  String get financeNetPast => 'Igjen';

  @override
  String get financeIncome => 'Inntekt';

  @override
  String get financeExpense => 'Utgift';

  @override
  String get financeExpenses => 'Utgifter';

  @override
  String get financeIncomes => 'Inntekter';

  @override
  String get financeOverallBudget => 'Hele måneden';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$spent av $budget brukt';
  }

  @override
  String financeBudgetLeft(String amount) {
    return '$amount igjen';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Inkluderer $amount igjen fra forrige måned';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Inkluderer $amount igjen fra tidligere måneder';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount over budsjett';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name er $amount over månedsbudsjettet.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name er nesten brukt opp. $amount igjen.';
  }

  @override
  String get financeBudgets => 'Budsjetter';

  @override
  String get financeBudgetsEdit => 'Rediger';

  @override
  String get financeBudgetsEmpty =>
      'Sett en månedsgrense, så sier Vaelo fra når det blir trangt.';

  @override
  String get financeBudgetsSet => 'Sett budsjetter';

  @override
  String get financeBudgetsIntro =>
      'Grensene gjelder hver måned. La et felt stå tomt om du ikke vil ha noen grense.';

  @override
  String get financeMonthStart => 'Måneden begynner';

  @override
  String get financeMonthStartDetail =>
      'For eksempel på lønningsdagen. Alle beløpene i en måned følger den.';

  @override
  String get financeCarryOver => 'Overfør det som er igjen';

  @override
  String get financeCarryOverDetail =>
      'Det som var igjen av et budsjett forrige måned, legges til denne måneden.';

  @override
  String get financeCarryLast => 'Bare fra forrige måned';

  @override
  String get financeCarryAll => 'Legges sammen hver måned';

  @override
  String financeBudgetField(String name) {
    return 'Månedsgrense for $name';
  }

  @override
  String get financeBudgetRemove => 'Fjern grense';

  @override
  String get financeNoLimit => 'Ingen grense';

  @override
  String get financeCategories => 'Hvor de ble av';

  @override
  String get financeOther => 'Annet';

  @override
  String get financeTrend => 'Forbruk per måned';

  @override
  String get financeRecent => 'Siste poster';

  @override
  String get financeHistory => 'Historikk';

  @override
  String get financeHistorySearch => 'Søk i beskrivelser';

  @override
  String get financeEmptyTitle => 'En ren start';

  @override
  String get financeEmptyMessage =>
      'Legg til det som kommer inn og går ut. Måneden regner seg sammen selv.';

  @override
  String get financeFieldAmount => 'Beløp';

  @override
  String get financeAmountInvalid => 'Skriv inn et beløp over null';

  @override
  String get financeFieldDescription => 'Beskrivelse';

  @override
  String get financeFieldDescriptionHint => 'Hva var det til?';

  @override
  String get financeFieldDay => 'Dato';

  @override
  String get financeFieldStarred => 'Viktig';

  @override
  String get financeFieldStarredDetail => 'Vises også på livslinjen din';

  @override
  String get financeFromSubscription => 'Bokført fra et abonnement';

  @override
  String get financeDeleteTitle => 'Slette denne posten?';

  @override
  String get financeDeleteMessage => 'Den forsvinner fra alle summer.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Fornyelser som gjenstår denne måneden: $amount';
  }

  @override
  String get entryPartAdd => 'Skill ut en del';

  @override
  String get entryPartAddDetail => 'For eksempel såpen blant dagligvarene';

  @override
  String get entryPartsTooMuch => 'Delene er mer enn beløpet';

  @override
  String get entryReceipt => 'Kvittering';

  @override
  String get rulesTitle => 'Regler for kategorier';

  @override
  String get rulesIntro =>
      'Betalinger fra banken din med disse ordene får kategorien sin av seg selv.';

  @override
  String get rulesNew => 'Ny regel';

  @override
  String get rulesWords => 'Ord i betalingen';

  @override
  String get rulesWordsHint => 'For eksempel navnet på en butikk';

  @override
  String get rangeAny => 'Når som helst';

  @override
  String get rangeOwn => 'Velg dager';

  @override
  String get rangeFirst => 'Første dag';

  @override
  String get rangeLast => 'Siste dag';

  @override
  String get accountsTitle => 'Kontoer';

  @override
  String get accountsField => 'Konto';

  @override
  String get accountsNone => 'Ingen konto';

  @override
  String get accountsNew => 'Ny konto';

  @override
  String get accountsEdit => 'Rediger konto';

  @override
  String get accountsTotal => 'Alle kontoer til sammen';

  @override
  String get accountsBalance => 'Saldo';

  @override
  String get accountsEmptyTitle => 'Her er pengene dine';

  @override
  String get accountsEmptyMessage =>
      'Legg til bankkontoer, kort og kontanter for å se hva som står på dem.';

  @override
  String get accountsNameHint => 'For eksempel Brukskonto';

  @override
  String get accountsOpening => 'Det som sto der fra starten';

  @override
  String get accountsOpeningDetail => 'Før den første posten du legger til i Vaelo.';

  @override
  String get accountsHas => 'Penger';

  @override
  String get accountsOwes => 'Gjeld';

  @override
  String get accountsGone => 'Slettet konto';

  @override
  String get accountsNoMoves => 'Det som går ut av kontoen eller inn på den, vises her.';

  @override
  String get accountsDeleteTitle => 'Slette denne kontoen?';

  @override
  String get accountsDeleteMessage => 'Postene blir, men hører ikke lenger til noen konto.';

  @override
  String get transfersTitle => 'Overføringer';

  @override
  String get transferNew => 'Overfør penger';

  @override
  String get transferEdit => 'Rediger overføring';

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
  String get transferSame => 'Velg to forskjellige kontoer';

  @override
  String get transferNote => 'En overføring teller verken som inntekt eller utgift.';

  @override
  String get transferDeleteTitle => 'Slette denne overføringen?';

  @override
  String get statementTitle => 'Kontoutskrift';

  @override
  String get statementImport => 'Importer kontoutskrift';

  @override
  String get statementImportDetail =>
      'Legger til betalingene fra en fil fra banken din: CSV, OFX, QIF, CAMT eller MT940';

  @override
  String get statementEmpty =>
      'Fant ingen betalinger. Velg en CSV-, OFX-, QIF-, CAMT- eller MT940-fil fra banken din.';

  @override
  String get statementNothing => 'Ingen betalinger med disse kolonnene';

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
      other: '$count betalinger er allerede i Vaelo og hoppes over.',
      one: '$count betaling er allerede i Vaelo og hoppes over.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count betalinger lagt til',
      one: '$count betaling lagt til',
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
  String get statementOrder => 'Rekkefølge i datoen';

  @override
  String get statementDayFirst => 'Dag, så måned';

  @override
  String get statementMonthFirst => 'Måned, så dag';

  @override
  String get statementIncome => 'Egen kolonne for inntekter';

  @override
  String get statementPlus => 'Beløp uten minus';

  @override
  String get subsTitle => 'Abonnementer';

  @override
  String get subsNew => 'Nytt abonnement';

  @override
  String get subsEdit => 'Rediger abonnement';

  @override
  String get subsPerMonth => 'Per måned';

  @override
  String get subsPerYear => 'Per år';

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
    return 'Neste: $name, $day';
  }

  @override
  String get subsUpcoming => 'Kommer snart';

  @override
  String get subsPaused => 'På pause';

  @override
  String get subsOver => 'Avsluttet';

  @override
  String subsInstalment(String number, String total) {
    return '$number av $total';
  }

  @override
  String get subsEmptyTitle => 'Ingenting fornyes ennå';

  @override
  String get subsEmptyMessage =>
      'Legg til det du betaler for jevnlig. Hver fornyelse bokføres som én utgift på dagen den forfaller.';

  @override
  String get subsFieldName => 'Navn';

  @override
  String get subsFieldNameHint => 'For eksempel Musikkstrømming';

  @override
  String get subsFieldCycle => 'Betalingsperiode';

  @override
  String get subsWeekly => 'Ukentlig';

  @override
  String get subsMonthly => 'Månedlig';

  @override
  String get subsQuarterly => 'Kvartalsvis';

  @override
  String get subsYearly => 'Årlig';

  @override
  String get subsPerWeekShort => '/ uke';

  @override
  String get subsPerMonthShort => '/ måned';

  @override
  String get subsPerQuarterShort => '/ kvartal';

  @override
  String get subsPerYearShort => '/ år';

  @override
  String get subsFieldStart => 'Første betaling';

  @override
  String get subsFieldStartDetail => 'Fornyelser før i dag bokføres ikke';

  @override
  String get subsFieldNote => 'Notat';

  @override
  String get subsFieldNoteHint => 'Plan, konto eller hvordan du sier opp';

  @override
  String get subsReminderDay => 'Samme dag';

  @override
  String get subsPause => 'Sett på pause';

  @override
  String get subsResume => 'Fortsett';

  @override
  String get subsPausedToast => 'Satt på pause. Ingen fornyelser før du fortsetter.';

  @override
  String get subsResumedToast => 'Fortsatt';

  @override
  String get subsDeleteTitle => 'Slette dette abonnementet?';

  @override
  String get subsDeleteMessage => 'Betalinger som allerede er bokført, blir i historikken.';

  @override
  String subsRenews(String day) {
    return 'Fornyes: $day';
  }

  @override
  String get subsBookedOnce =>
      'Fornyelser legges til i utgiftene dine automatisk, nøyaktig én gang.';

  @override
  String get subsIncome => 'Fast inntekt';

  @override
  String get subsIncomeNew => 'Ny fast inntekt';

  @override
  String get subsIncomeEdit => 'Rediger fast inntekt';

  @override
  String subsIncomeNext(String day) {
    return 'Neste betaling: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Slette denne faste inntekten?';

  @override
  String get calendarTitle => 'Kalender';

  @override
  String get calendarMonth => 'Måned';

  @override
  String get calendarWeek => 'Uke';

  @override
  String get calendarDay => 'Dag';

  @override
  String get calendarPreviousDay => 'Forrige dag';

  @override
  String get calendarNextDay => 'Neste dag';

  @override
  String get calendarNewEvent => 'Ny hendelse';

  @override
  String get calendarEditEvent => 'Rediger hendelse';

  @override
  String get calendarToday => 'Gå til i dag';

  @override
  String get calendarEvents => 'Hendelser';

  @override
  String get calendarFilterTasks => 'Oppgaver';

  @override
  String get calendarFilterHabits => 'Vaner';

  @override
  String get calendarFilterGoals => 'Mål';

  @override
  String get calendarFilterMoney => 'Fornyelser';

  @override
  String get calendarNothing => 'Ingenting planlagt';

  @override
  String get calendarNothingMessage => 'En fri dag. Nyt den eller fyll den.';

  @override
  String get calendarUpcoming => 'Kommende hendelser';

  @override
  String get calendarNoUpcoming => 'Ingen hendelser de neste 60 dagene.';

  @override
  String get calendarFieldTitle => 'Tittel';

  @override
  String get calendarFieldTitleHint => 'Hva skjer?';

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
  String get calendarFieldNotes => 'Notater';

  @override
  String get calendarFieldNotesHint => 'Noe å huske';

  @override
  String get calendarEndInvalid => 'Slutten er før starten';

  @override
  String get calendarDeleteTitle => 'Slette denne hendelsen?';

  @override
  String get calendarDeleteMessage => 'Hendelsen og påminnelsen fjernes.';

  @override
  String get calendarGoalDue => 'Måldato';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Milepæl i $goal';
  }

  @override
  String get calendarHabitDone => 'Gjort';

  @override
  String get calendarRenewal => 'Fornyelse av abonnement';

  @override
  String get calendarPreviousWeek => 'Forrige uke';

  @override
  String get calendarNextWeek => 'Neste uke';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer',
      one: '$count element',
      zero: 'ingenting planlagt',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'til $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Bare $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day og senere';
  }

  @override
  String get calendarDeleteAll => 'Alle datoer';

  @override
  String get calendarFieldUntil => 'Gjenta til og med';

  @override
  String get calendarSaveTitle => 'Hva skal endres?';

  @override
  String get focusTitle => 'Fokus';

  @override
  String get focusToday => 'Fokusert i dag';

  @override
  String focusGoalOf(String goal) {
    return 'mål: $goal';
  }

  @override
  String get focusStart => 'Begynn å fokusere';

  @override
  String get focusPhaseFocus => 'Fokus';

  @override
  String get focusPhaseShortBreak => 'Kort pause';

  @override
  String get focusPhaseLongBreak => 'Lang pause';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Runde $round av $rounds';
  }

  @override
  String get focusPause => 'Pause';

  @override
  String get focusResume => 'Fortsett';

  @override
  String get focusFinish => 'Avslutt nå';

  @override
  String get focusSkipBreak => 'Hopp over pausen';

  @override
  String get focusFinishTitle => 'Avslutte denne økten?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Tiden du har fokusert til nå, blir lagret: $minutes.';
  }

  @override
  String get focusFinishShortMessage =>
      'Det har gått under ett minutt, så ingenting blir registrert.';

  @override
  String get focusPausedState => 'På pause';

  @override
  String get focusReturn => 'Åpne økten';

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
  String get focusPlanEdit => 'Juster rytmen';

  @override
  String get focusFieldLength => 'Fokus';

  @override
  String get focusFieldShortBreak => 'Kort pause';

  @override
  String get focusFieldLongBreak => 'Lang pause';

  @override
  String get focusFieldRounds => 'Runder før lang pause';

  @override
  String get focusFieldGoal => 'Dagsmål';

  @override
  String get focusOpenEnded => 'Stoppeklokke';

  @override
  String get focusOpenEndedDetail => 'Teller opp til du er ferdig';

  @override
  String get focusPresets => 'Rytmene dine';

  @override
  String get focusPresetName => 'Lagre rytmen som…';

  @override
  String get focusAutoStart => 'Fortsett av seg selv';

  @override
  String get focusAutoStartDetail =>
      'Pauser og runder følger etter hverandre uten trykk så lenge Vaelo er åpen';

  @override
  String get focusKeepAwake => 'Hold skjermen på';

  @override
  String get focusKeepAwakeDetail => 'Mens tidtakeren vises på skjermen';

  @override
  String get focusTask => 'Jobber med';

  @override
  String get focusTaskNone => 'Ingenting bestemt';

  @override
  String get focusTaskPick => 'Hva skal du jobbe med?';

  @override
  String get focusDoneTitle => 'Bra jobbet';

  @override
  String focusDoneMessage(String time) {
    return '$time med udelt oppmerksomhet.';
  }

  @override
  String get focusBreakDoneTitle => 'Uthvilt?';

  @override
  String get focusBreakDoneMessage => 'Pausen er over. Begynn når du vil.';

  @override
  String get focusStartShortBreak => 'Start kort pause';

  @override
  String get focusStartLongBreak => 'Start lang pause';

  @override
  String get focusStartNext => 'Start neste runde';

  @override
  String get focusLeave => 'Ferdig for nå';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Denne uken';

  @override
  String get focusGoalLine => 'Mål';

  @override
  String get focusHistory => 'Tidligere økter';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count økter',
      one: '$count økt',
      zero: 'Ingen økter',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Legg til en økt';

  @override
  String get focusSessionEdit => 'Rediger økt';

  @override
  String get focusSessionLength => 'Fokusert i';

  @override
  String get focusSessionAhead => 'Denne økten ville slutte i fremtiden';

  @override
  String get focusAverage => 'Snitt per aktiv dag';

  @override
  String get focusBestDay => 'Beste dag';

  @override
  String get focusSessionFull => 'Fullført';

  @override
  String get focusSessionPart => 'Avsluttet tidlig';

  @override
  String get focusDeleteTitle => 'Slette denne økten?';

  @override
  String get focusDeleteMessage => 'Tiden og XP-en fjernes.';

  @override
  String get focusEmptyTitle => 'Rom til å tenke';

  @override
  String get focusEmptyMessage => 'Velg én ting, start tidtakeren og la resten vente.';

  @override
  String get focusExactTitle => 'La tidtakeren ringe i tide';

  @override
  String get focusExactMessage =>
      'Android kan forsinke sluttsignalet hvis Vaelo ikke får stille nøyaktige alarmer.';

  @override
  String get focusExactAllow => 'Tillat';

  @override
  String get focusMinimize => 'Minimer';

  @override
  String get journalTitle => 'Dagbok';

  @override
  String get journalToday => 'Hvordan var det i dag?';

  @override
  String get journalWrite => 'Skriv om i dag';

  @override
  String get journalContinue => 'Fortsett å skrive om i dag';

  @override
  String get journalSearch => 'Søk i dagboken';

  @override
  String get journalMoodQuestion => 'Hvordan har du det?';

  @override
  String get journalMoodRough => 'Tungt';

  @override
  String get journalMoodLow => 'Lavt';

  @override
  String get journalMoodSteady => 'Stødig';

  @override
  String get journalMoodGood => 'Bra';

  @override
  String get journalMoodRadiant => 'Strålende';

  @override
  String get journalHighlight => 'Dagens beste øyeblikk';

  @override
  String get journalHighlightHint => 'Noe lite teller også';

  @override
  String get journalRating => 'Hvordan var dagen totalt sett?';

  @override
  String journalRatingValue(String rating) {
    return '$rating av 10';
  }

  @override
  String get journalQuestions => 'Tre spørsmål';

  @override
  String get journalOwnQuestions => 'Dine egne spørsmål';

  @override
  String get journalOwnIntro => 'Dagboken stiller dem hver dag.';

  @override
  String get journalQuestionNew => 'Nytt spørsmål';

  @override
  String get journalQuestionEdit => 'Rediger spørsmål';

  @override
  String get journalQuestionHint => 'For eksempel: Hva fikk meg til å le?';

  @override
  String get journalQuestionDrop => 'Slutt å spørre';

  @override
  String get journalQuestionsAside => 'Stilles ikke lenger';

  @override
  String get journalQuestionAgain => 'Spør igjen';

  @override
  String get journalVaeloQuestions => 'Spørsmål fra Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Tre hver dag, alltid forskjellige';

  @override
  String get journalAnswerHint => 'Svaret ditt';

  @override
  String get journalReflection => 'Er det noe annet du tenker på?';

  @override
  String get journalReflectionHint => 'Skriv fritt. Dette blir på enheten din.';

  @override
  String get journalPromptGrateful => 'Hva er du takknemlig for i dag?';

  @override
  String get journalPromptLearned => 'Hva lærte du i dag?';

  @override
  String get journalPromptProud => 'Hva er du stolt av i dag?';

  @override
  String get journalPromptChallenge => 'Hva var vanskelig, og hvordan taklet du det?';

  @override
  String get journalPromptEnergy => 'Hva ga deg energi, og hva tok den?';

  @override
  String get journalPromptKindness => 'Hvem var snill mot deg, eller hvem hjalp du?';

  @override
  String get journalPromptDifferently => 'Hva ville du gjort annerledes?';

  @override
  String get journalPromptLookingForward => 'Hva gleder du deg til?';

  @override
  String get journalPromptLetGo => 'Hva kan du gi slipp på i kveld?';

  @override
  String get journalEmptyTitle => 'Historien din begynner her';

  @override
  String get journalEmptyMessage =>
      'Noen ærlige linjer om dagen. Kryptert, og bare på denne enheten.';

  @override
  String get journalEntries => 'Dager';

  @override
  String get journalMonthEmpty => 'Ingenting skrevet denne måneden.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dager på rad',
      one: '$days dag på rad',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Slette denne dagen fra dagboken?';

  @override
  String get journalNoWords => 'Bare humør';

  @override
  String get journalPrivate => 'Privat. Forlater aldri denne enheten.';

  @override
  String get journalFuture => 'Denne dagen har ikke kommet ennå.';

  @override
  String get reviewTitle => 'Ukens tilbakeblikk';

  @override
  String get reviewScore => 'Ukens poeng';

  @override
  String reviewScoreUp(String points) {
    return '$points poeng opp fra uken før';
  }

  @override
  String reviewScoreDown(String points) {
    return '$points poeng ned fra uken før';
  }

  @override
  String get reviewScoreSame => 'Samme som uken før';

  @override
  String get reviewScoreNone =>
      'Ikke nok data ennå. Poengene vises når du planlegger, krysser av eller fokuserer.';

  @override
  String get reviewCompleted => 'Fullført';

  @override
  String get reviewPostponed => 'Utsatt';

  @override
  String get reviewHabitRate => 'Vaner holdt';

  @override
  String get reviewFocusTime => 'Fokustid';

  @override
  String get reviewCompletedTasks => 'Dette fikk du gjort';

  @override
  String get reviewPostponedTasks => 'Dette ble utsatt';

  @override
  String get reviewNoCompleted => 'Ingen oppgaver fullført denne uken.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'og $count til');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Vaner';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done av $expected';
  }

  @override
  String get reviewGoals => 'Mål i bevegelse';

  @override
  String reviewGoalChange(String before, String after) {
    return 'Fra $before til $after';
  }

  @override
  String get reviewNoGoals => 'Ingen mål beveget seg denne uken.';

  @override
  String get reviewMoney => 'Penger';

  @override
  String get reviewMoneyNet => 'Igjen';

  @override
  String get reviewMood => 'Snitthumør';

  @override
  String get reviewNotes => 'Notatene dine';

  @override
  String get reviewWins => 'Hva gikk bra?';

  @override
  String get reviewWinsHint => 'Seirer, store og små';

  @override
  String get reviewLessons => 'Hva tar du med deg?';

  @override
  String get reviewLessonsHint => 'Noe å beholde, endre eller slutte med';

  @override
  String get reviewIntentions => 'Intensjoner for uken';

  @override
  String get reviewNextIntentions => 'Bestem for neste uke';

  @override
  String get reviewIntentionHint => 'Én ting som betyr noe';

  @override
  String get reviewIntentionRemove => 'Fjern intensjon';

  @override
  String get reviewIntention => 'Intensjon';

  @override
  String get reviewNoIntentions => 'Ingenting bestemt for denne uken.';

  @override
  String get achTitle => 'Prestasjoner';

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
    return '$xp XP til nivå $level';
  }

  @override
  String get achBadges => 'Merker';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked av $total';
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
  String get achGroupReflection => 'Ettertanke';

  @override
  String get achGroupConsistency => 'Utholdenhet';

  @override
  String achProgress(String value, String target) {
    return '$value av $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Oppnådd: $day';
  }

  @override
  String get achLocked => 'Ikke oppnådd ennå';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Fargeverdener';

  @override
  String get achRewardsMessage => 'Nye nivåer låser opp nye farger for hele appen.';

  @override
  String achRewardLocked(String level) {
    return 'Åpnes på nivå $level';
  }

  @override
  String get achRewardApplied => 'I bruk';

  @override
  String get achHistory => 'XP-historikk';

  @override
  String get achHistoryEmpty => 'XP vises her så snart du fullfører noe.';

  @override
  String get achXpWeek => 'XP de siste 7 dagene';

  @override
  String get achSourceTask => 'Oppgave fullført';

  @override
  String get achSourceHabit => 'Vane holdt';

  @override
  String get achSourceFocus => 'Fokusøkt';

  @override
  String get achSourceGoal => 'Mål nådd';

  @override
  String get achSourceMilestone => 'Milepæl nådd';

  @override
  String get achSourceJournal => 'Dagbok skrevet';

  @override
  String get achSourceReview => 'Ukens tilbakeblikk';

  @override
  String get achSourceAchievement => 'Merke oppnådd';

  @override
  String get achUnlockedTitle => 'Merke oppnådd';

  @override
  String achLevelUpTitle(String level) {
    return 'Nivå $level';
  }

  @override
  String get achLevelUpMessage => 'Det jevne arbeidet ditt synes.';

  @override
  String achLevelUpReward(String name) {
    return '$name finnes nå i Fargeverdener.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count merker oppnådd',
      one: '$count merke oppnådd',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Du har vært flittig. Finn alle under Prestasjoner.';

  @override
  String get achContinue => 'Fortsett';

  @override
  String get achView => 'Se alle';

  @override
  String get auraDawn => 'Morgengry';

  @override
  String get auraTide => 'Tidevann';

  @override
  String get auraPolar => 'Polarlys';

  @override
  String get auraRosewood => 'Rosentre';

  @override
  String get auraMeadow => 'Eng';

  @override
  String get auraTwilight => 'Skumring';

  @override
  String get auraSolar => 'Sol';

  @override
  String get badgeFirstStep => 'Første steg';

  @override
  String get badgeFirstStepInfo => 'Fullfør din første oppgave';

  @override
  String get badgeSteadyHands => 'Stødige hender';

  @override
  String get badgeSteadyHandsInfo => 'Fullfør 25 oppgaver';

  @override
  String get badgeCentury => 'Hundre';

  @override
  String get badgeCenturyInfo => 'Fullfør 100 oppgaver';

  @override
  String get badgeUnstoppable => 'Ustoppelig';

  @override
  String get badgeUnstoppableInfo => 'Fullfør 500 oppgaver';

  @override
  String get badgeEyeOnTheBall => 'Blikket på målet';

  @override
  String get badgeEyeOnTheBallInfo => 'Fullfør 20 oppgaver med høy prioritet';

  @override
  String get badgeThreeInARow => 'Tre på rad';

  @override
  String get badgeThreeInARowInfo => 'Fullfør en oppgave 3 dager på rad';

  @override
  String get badgeWeekOfWins => 'En uke med seirer';

  @override
  String get badgeWeekOfWinsInfo => 'Fullfør en oppgave 7 dager på rad';

  @override
  String get badgeMonthOfWins => 'En måned med seirer';

  @override
  String get badgeMonthOfWinsInfo => 'Fullfør en oppgave 30 dager på rad';

  @override
  String get badgeSeedPlanted => 'Frøet er sådd';

  @override
  String get badgeSeedPlantedInfo => 'Kryss av en vane for første gang';

  @override
  String get badgeWeekStreak => 'Rytme';

  @override
  String get badgeWeekStreakInfo => 'Nå en rekke på 7 med en vane';

  @override
  String get badgeTakingRoot => 'Slår rot';

  @override
  String get badgeTakingRootInfo => 'Nå en rekke på 21 med en vane';

  @override
  String get badgeSecondNature => 'En vane i blodet';

  @override
  String get badgeSecondNatureInfo => 'Nå en rekke på 66 med en vane';

  @override
  String get badgeHundredCheckIns => 'Hundre ganger';

  @override
  String get badgeHundredCheckInsInfo => 'Kryss av vaner 100 ganger';

  @override
  String get badgeDeepBreath => 'Dypt pust';

  @override
  String get badgeDeepBreathInfo => 'Fullfør din første fokusøkt';

  @override
  String get badgeInTheZone => 'I flytsonen';

  @override
  String get badgeInTheZoneInfo => 'Fokuser 2 timer på én dag';

  @override
  String get badgeTenHours => 'Ti timer dypt';

  @override
  String get badgeTenHoursInfo => 'Fokuser 10 timer totalt';

  @override
  String get badgeFiftyHours => 'Stillhetens mester';

  @override
  String get badgeFiftyHoursInfo => 'Fokuser 50 timer totalt';

  @override
  String get badgeFirstMilestone => 'På kartet';

  @override
  String get badgeFirstMilestoneInfo => 'Nå din første milepæl';

  @override
  String get badgeSummit => 'Toppen';

  @override
  String get badgeSummitInfo => 'Fullfør et mål';

  @override
  String get badgeMountainRange => 'Fjellkjede';

  @override
  String get badgeMountainRangeInfo => 'Fullfør 5 mål';

  @override
  String get badgeDearDiary => 'Kjære dagbok';

  @override
  String get badgeDearDiaryInfo => 'Skriv i dagboken for første gang';

  @override
  String get badgeHonestWeek => 'Ærlig uke';

  @override
  String get badgeHonestWeekInfo => 'Skriv i dagboken 7 dager på rad';

  @override
  String get badgePenInHand => 'Penn i hånd';

  @override
  String get badgePenInHandInfo => 'Skriv 25 notater';

  @override
  String get badgeLookingBack => 'Blikk bakover';

  @override
  String get badgeLookingBackInfo => 'Skriv ditt første tilbakeblikk på uken';

  @override
  String get badgeFourSundays => 'Fire søndager';

  @override
  String get badgeFourSundaysInfo => 'Skriv 4 tilbakeblikk på uken';

  @override
  String get badgeLevelFive => 'På vei opp';

  @override
  String get badgeLevelFiveInfo => 'Nå nivå 5';

  @override
  String get badgeLevelTen => 'Midt på dagen';

  @override
  String get badgeLevelTenInfo => 'Nå nivå 10';

  @override
  String get badgeSaveTheDate => 'Hold av dagen';

  @override
  String get badgeSaveTheDateInfo => 'Legg til den første hendelsen i kalenderen';

  @override
  String get badgeWellPlanned => 'Godt planlagt';

  @override
  String get badgeWellPlannedInfo => 'Legg til 25 hendelser i kalenderen';

  @override
  String get badgeEveryCoin => 'Hver krone teller';

  @override
  String get badgeEveryCoinInfo => 'Noter din første inntekt eller utgift';

  @override
  String get badgeClearView => 'Klar oversikt';

  @override
  String get badgeClearViewInfo => 'Noter inntekter eller utgifter på 30 ulike dager';

  @override
  String get badgeInThePlus => 'I pluss';

  @override
  String get badgeInThePlusInfo => 'Avslutt en måned med mer inntekter enn utgifter';

  @override
  String get timelineTitle => 'Livslinje';

  @override
  String get timelineTasks => 'Oppgaver';

  @override
  String get timelineHabits => 'Vaner';

  @override
  String get timelineGoals => 'Mål';

  @override
  String get timelineFocus => 'Fokus';

  @override
  String get timelineJournal => 'Dagbok';

  @override
  String get timelineNotes => 'Notater';

  @override
  String get timelineMoney => 'Penger';

  @override
  String get timelineBadges => 'Merker';

  @override
  String get timelineTaskDone => 'Oppgave fullført';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Nådde en rekke på $days dager',
      one: 'Nådde en rekke på $days dag',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Milepæl nådd';

  @override
  String get timelineGoal => 'Mål nådd';

  @override
  String timelineFocused(String time) {
    return 'Fokuserte i $time';
  }

  @override
  String get timelineJournalWritten => 'Skrev i dagboken';

  @override
  String get timelineNoteWritten => 'Skrev et notat';

  @override
  String get timelineEvent => 'Hendelse';

  @override
  String get timelineReview => 'Så tilbake på en uke';

  @override
  String timelineMoneyIn(String amount) {
    return 'Mottok $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Brukte $amount';
  }

  @override
  String get timelineBadge => 'Merke oppnådd';

  @override
  String get timelineEmptyTitle => 'Linjen din begynner i dag';

  @override
  String get timelineEmptyMessage =>
      'Fullførte oppgaver, rekker, notater og milepæler samles her.';

  @override
  String get timelineAllTime => 'All tid';

  @override
  String get statsTitle => 'Statistikk';

  @override
  String get statsDay => 'Dag';

  @override
  String get statsWeek => 'Uke';

  @override
  String get statsMonth => 'Måned';

  @override
  String get statsYear => 'År';

  @override
  String statsYearTitle(String year) {
    return 'Ditt $year';
  }

  @override
  String get statsYearBest => 'Sterkeste måned';

  @override
  String get statsYearHabit => 'Mest holdte vane';

  @override
  String get statsScore => 'Produktivitet';

  @override
  String get statsScoreInfo => 'Slik fungerer poengene';

  @override
  String get statsScoreExplain =>
      'Poengene vekter fullførte oppgaver (40), vaner du har holdt (30), fokus mot målet ditt (20) og dagbokdager (10). Det du ikke bruker, teller ikke, så det trekker aldri ned.';

  @override
  String get statsNoData => 'Ingenting registrert i perioden';

  @override
  String get statsNoDataMessage =>
      'Planlegg en oppgave, kryss av en vane eller fokuser en stund.';

  @override
  String get statsGrowth => 'Utvikling over tid';

  @override
  String get statsTasks => 'Oppgaver';

  @override
  String get statsTaskRate => 'Andel fullført';

  @override
  String get statsTasksDone => 'Fullført per dag';

  @override
  String get statsTasksDoneMonth => 'Fullført per måned';

  @override
  String statsDoneOf(String done, String total) {
    return '$done av $total gjort';
  }

  @override
  String get statsHabits => 'Vaner';

  @override
  String get statsHabitRate => 'Andel holdt';

  @override
  String statsHabitDone(String done, String expected) {
    return '$done av $expected holdt';
  }

  @override
  String get statsFocus => 'Fokus';

  @override
  String get statsFocusPerDay => 'Fokus per dag';

  @override
  String get statsFocusPerMonth => 'Fokus per måned';

  @override
  String get statsGoals => 'Framgang i mål';

  @override
  String get statsMoney => 'Penger';

  @override
  String get statsMoneyPerDay => 'Brukt per dag';

  @override
  String get statsMood => 'Humør';

  @override
  String get statsPrevious => 'Forrige periode';

  @override
  String get statsNext => 'Neste periode';

  @override
  String statsPoints(String points) {
    return '$points p';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points sammenlignet med perioden før';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points sammenlignet med perioden før';
  }

  @override
  String get statsVersusSame => 'Ingen endring fra perioden før';

  @override
  String get dashMorning => 'God morgen';

  @override
  String get dashAfternoon => 'God ettermiddag';

  @override
  String get dashEvening => 'God kveld';

  @override
  String get dashNight => 'God natt';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'av dagen gjort';

  @override
  String get dashNothingPlanned => 'Ingenting planlagt ennå';

  @override
  String get dashClear => 'Alt gjort for i dag';

  @override
  String get dashArcLabel => 'Dagens framgang';

  @override
  String get dashAgenda => 'Neste';

  @override
  String get dashAgendaEmpty => 'Dagen er åpen. Legg til det viktigste.';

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
  String get dashEventsSoon => 'Kommer snart';

  @override
  String get dashOverdue => 'Forfalt';

  @override
  String get dashOverdueMove => 'Flytt alle til i dag';

  @override
  String get dashOverdueMoved => 'Flyttet til i dag';

  @override
  String get dashHabits => 'Vaner';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done av $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaner ble glemt i går',
      one: '$count vane ble glemt i går',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Begynn med én liten vane.';

  @override
  String get dashGoals => 'Mål';

  @override
  String get dashGoalsEmpty => 'Hva vil du oppnå?';

  @override
  String get dashFocus => 'Dagens fokus';

  @override
  String get dashFocusStart => 'Start';

  @override
  String get dashMoney => 'Penger denne måneden';

  @override
  String dashMoneySpent(String month) {
    return 'brukt i $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Noter den første utgiften i $month.';
  }

  @override
  String get dashMood => 'Hvordan går det?';

  @override
  String get dashReviewReady => 'Ukens tilbakeblikk er klart';

  @override
  String get dashReviewReadyMessage => 'Se hvordan uken gikk, og forbered den neste.';

  @override
  String get dashIntentions => 'Ukens intensjoner';

  @override
  String get dashIntentionsEmpty => 'Velg hva som er viktig denne uken.';

  @override
  String get dashSpark => 'En tanke for dagen';

  @override
  String get dashMemories => 'På denne dagen';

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
  String get dashCustomize => 'Tilpass I dag';

  @override
  String get dashCustomizeMessage => 'Dra for å endre rekkefølgen. Slå av det du ikke trenger.';

  @override
  String get dashQuickTask => 'Oppgave';

  @override
  String get dashQuickHabit => 'Vane';

  @override
  String get dashQuickGoal => 'Mål';

  @override
  String get dashQuickNote => 'Notat';

  @override
  String get dashQuickExpense => 'Utgift';

  @override
  String get dashQuickIncome => 'Inntekt';

  @override
  String get dashQuickEvent => 'Hendelse';

  @override
  String get dashQuickFocus => 'Fokus';

  @override
  String get dashQuickJournal => 'Dagbok';

  @override
  String get dashCreateTitle => 'Hva har du på hjertet?';

  @override
  String get shareTitle => 'Hva skal det bli til?';

  @override
  String get shareUnknown => 'Vaelo kan ikke åpne denne filen.';

  @override
  String get spark1 => 'Én ferdig ting slår fem påbegynte.';

  @override
  String get spark2 => 'Små steg, tatt hver dag, blir til avstand.';

  @override
  String get spark3 => 'Begynn før du føler deg klar.';

  @override
  String get spark4 => 'Hvile er en del av arbeidet, ikke en pause fra det.';

  @override
  String get spark5 => 'Gjør det vanskelige mens dagen er ung.';

  @override
  String get spark6 => 'Det du gjentar, er det du blir.';

  @override
  String get spark7 => 'La det være litt plass til flaks i dagen.';

  @override
  String get spark8 => 'Framgang liker selskap. Koble en vane til noe du allerede gjør.';

  @override
  String get spark9 => 'En tydelig plan er en slags ro.';

  @override
  String get spark10 => 'Du trenger ikke gjøre alt. Bare det neste.';

  @override
  String get spark11 => 'Oppmerksomhet er den sjeldneste gaven. Gi den til én ting.';

  @override
  String get spark12 => 'Gårsdagen er en lærdom, ikke en dom.';

  @override
  String get spark13 => 'Gjør det lett å begynne og vanskelig å hoppe over.';

  @override
  String get spark14 => 'Si nei én gang, så sier du ja til noe bedre.';

  @override
  String get spark15 => 'Sakte er smidig, og smidig kommer fram.';

  @override
  String get spark16 => 'Feir de vanlige dagene. De bærer resten.';

  @override
  String get spark17 => 'Hvis det tar to minutter, la det ta to minutter nå.';

  @override
  String get spark18 => 'Solen står opp i stillhet. Det gjør godt arbeid også.';

  @override
  String get spark19 => 'Avslutt dagen og la den ligge.';

  @override
  String get spark20 => 'Nysgjerrighet tar deg lenger enn press.';

  @override
  String get spark21 => 'Skriv det ned, så kan hodet slippe det.';

  @override
  String get hubTitle => 'Områder';

  @override
  String get hubPlan => 'Planlegg';

  @override
  String get hubReflect => 'Reflekter';

  @override
  String get hubGrow => 'Voks';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hendelser i dag',
      one: '$count hendelse i dag',
      zero: 'Ingen hendelser i dag',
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
      other: '$count notater',
      one: '$count notat',
      zero: 'Ingen notater ennå',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '$amount brukt denne måneden';
  }

  @override
  String hubFocus(String time) {
    return '$time i dag';
  }

  @override
  String get hubFocusRunning => 'Økt pågår';

  @override
  String get hubJournalToday => 'Skrevet i dag';

  @override
  String get hubJournalOpen => 'Ingenting skrevet i dag';

  @override
  String hubReview(String day) {
    return 'Uken fra $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Nivå $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Siden $date';
  }

  @override
  String get hubStatistics => 'Rapporter og utvikling';

  @override
  String get hubSettings => 'Utseende, varsler, kopi';

  @override
  String get settingsTitle => 'Innstillinger';

  @override
  String get settingsName => 'Navnet ditt';

  @override
  String get settingsNameHint => 'Slik hilser Vaelo på deg';

  @override
  String get settingsNameNone => 'Ikke angitt';

  @override
  String get settingsAppearance => 'Utseende';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Lyst';

  @override
  String get settingsThemeDark => 'Mørkt';

  @override
  String get settingsPureBlack => 'Helt svart';

  @override
  String get settingsPureBlackDetail => 'Sparer strøm på OLED-skjermer';

  @override
  String get settingsReducedEffects => 'Reduser effekter';

  @override
  String get settingsReducedEffectsDetail =>
      'Mindre uskarphet og bevegelse, jevnere på eldre telefoner';

  @override
  String get settingsCelebrations => 'Feiringer';

  @override
  String get settingsCelebrationsDetail => 'Viser en melding for hvert nytt nivå og merke';

  @override
  String get settingsRegion => 'Språk og region';

  @override
  String get settingsLanguage => 'Språk';

  @override
  String get settingsLanguageName => 'Norsk';

  @override
  String get settingsLanguageSystem => 'Samme som enheten';

  @override
  String get settingsCurrency => 'Valuta';

  @override
  String get settingsCurrencyDetail => 'Endrer symbolet, beløpene forblir de samme';

  @override
  String get settingsOrganize => 'Organiser';

  @override
  String get settingsNotifications => 'Varsler';

  @override
  String get settingsNotificationsOn => 'På';

  @override
  String get settingsNotificationsOff => 'Av';

  @override
  String get settingsData => 'Data og sikkerhetskopi';

  @override
  String get settingsAbout => 'Om Vaelo';

  @override
  String get settingsMore => 'Mer';

  @override
  String get settingsFirstWeekday => 'Uken begynner på';

  @override
  String get settingsDayHours => 'Dagen min';

  @override
  String get settingsDayHoursDetail =>
      'Buen på I dag går fra det første til det andre klokkeslettet.';

  @override
  String get settingsSwipeRight => 'Sveip oppgaver mot høyre';

  @override
  String get settingsSwipeLeft => 'Sveip oppgaver mot venstre';

  @override
  String get settingsDayStart => 'Dagen min begynner kl.';

  @override
  String get settingsDayEnd => 'Dagen min slutter kl.';

  @override
  String get settingsLock => 'Applås';

  @override
  String get settingsLockDetail => 'Åpnes med fingeravtrykk, ansikt eller telefonens PIN-kode';

  @override
  String get settingsLockMissing => 'Sett først opp en skjermlås på telefonen.';

  @override
  String get settingsLockAfter => 'Lås etter';

  @override
  String get settingsHideButtons => 'Påminnelser uten knapper';

  @override
  String get settingsHideButtonsDetail =>
      'Den som ikke åpner appen, kan verken krysse av eller utsette noe.';

  @override
  String get settingsLockAtOnce => 'Med en gang';

  @override
  String get settingsHide => 'Skjul i nylige apper';

  @override
  String get settingsHideDetail =>
      'Viser et tomt kort der. På Android 12 og eldre blokkerer dette også skjermbilder.';

  @override
  String get settingsHideTitles => 'Skjul titler i påminnelser og widgeter';

  @override
  String get settingsHideTitlesDetail => 'De sier bare at noe venter, ikke hva.';

  @override
  String get settingsPromise => 'Slik er dataene dine beskyttet';

  @override
  String get notifTitle => 'Varsler';

  @override
  String get notifBlockedTitle => 'Varsler er slått av';

  @override
  String get notifBlockedMessage => 'Android lar for øyeblikket ikke Vaelo varsle deg.';

  @override
  String get notifAllow => 'Tillat';

  @override
  String get notifTopics => 'Minn meg på';

  @override
  String get notifTopicTasks => 'Oppgaver';

  @override
  String get notifTopicHabits => 'Vaner';

  @override
  String get notifTopicEvents => 'Hendelser';

  @override
  String get notifTopicSubscriptions => 'Fornyelse av abonnementer';

  @override
  String get notifTopicFocus => 'Fokusøkter og pauser';

  @override
  String get notifTopicBudgets => 'Budsjetter som snart er brukt opp';

  @override
  String get notifTopicGoals => 'Mål og milepæler';

  @override
  String get notifSummary => 'Dagens oversikt';

  @override
  String get notifSummaryDetail => 'Det som er planlagt, hver dag på dette tidspunktet';

  @override
  String get notifSnooze => 'Utsett i';

  @override
  String get notifSnoozeDetail => 'Når du utsetter en påminnelse';

  @override
  String get notifAllDay => 'Tidspunkt for heldagsting';

  @override
  String get notifAllDayDetail => 'Oppgaver og hendelser uten klokkeslett, og fornyelser';

  @override
  String get notifExact => 'Nøyaktig tid';

  @override
  String get notifExactOn => 'Påminnelser ringer på minuttet';

  @override
  String get notifExactOff => 'Android kan forsinke påminnelser med noen minutter';

  @override
  String get notifLocal =>
      'Hver påminnelse lages på denne enheten. Ingenting sendes over internett.';

  @override
  String get notifJournalDetail => 'Hver dag, med mindre du allerede har skrevet';

  @override
  String get notifReviewDetail => 'På den siste dagen i uken';

  @override
  String get notifBackupDetail => '30 dager etter den siste';

  @override
  String get dataTitle => 'Data og sikkerhetskopi';

  @override
  String get dataBackup => 'Sikkerhetskopi';

  @override
  String get dataBackupCreate => 'Lag sikkerhetskopi';

  @override
  String get dataBackupPlain => 'Uten passord kan alle som har filen, lese den.';

  @override
  String get dataBackupSaved => 'Sikkerhetskopien er lagret';

  @override
  String get dataRestore => 'Gjenopprett fra kopi';

  @override
  String get dataRestoreDetail => 'Erstatter det som er på denne enheten';

  @override
  String get dataRestoreParts => 'Hva skal komme tilbake?';

  @override
  String get dataRestoreTitle => 'Gjenopprette denne kopien?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Kopi fra $date ($rows). Alt som er i Vaelo nå, blir erstattet.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Det kopien fra $date har for disse delene, erstatter det som er der nå: $parts. Alt annet blir som det er.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oppføringer',
      one: '$count oppføring',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Gjenopprett';

  @override
  String get dataRestored => 'Kopien er gjenopprettet';

  @override
  String get dataExport => 'Eksporter';

  @override
  String get dataExportDetail => 'CSV-filer for regneark';

  @override
  String get dataExportTasks => 'Oppgaver';

  @override
  String get dataExportHabits => 'Historikk for vaner';

  @override
  String get dataExportMoney => 'Pengeposter';

  @override
  String get dataExportFocus => 'Fokusøkter';

  @override
  String get dataExportSaved => 'Filen er lagret';

  @override
  String get dataExportPages => 'PDF- eller tekstfiler';

  @override
  String get dataExportNotesPhotos =>
      'Uten bilder. Et enkelt notat kan lagres sammen med bildene sine.';

  @override
  String get exportFormat => 'Lagre som';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Ser bra ut på papir og på alle skjermer';

  @override
  String get exportText => 'Tekstfil';

  @override
  String get exportTextDetail => 'Bare ordene, kan åpnes overalt';

  @override
  String get exportNothing => 'Det er ingenting å lagre ennå.';

  @override
  String get calendarFileExport => 'Eksporter kalender';

  @override
  String get calendarFileExportDetail =>
      'Hendelser og åpne oppgaver for andre kalenderapper (.ics)';

  @override
  String get calendarFileImport => 'Importer kalender';

  @override
  String get calendarFileImportDetail => 'Legger til hendelsene og oppgavene fra en .ics-fil';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Legge til $count oppføringer?',
      one: 'Legge til $count oppføring?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Det som allerede er i Vaelo, blir som det er.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oppføringer er der allerede og hoppes over.',
      one: '$count oppføring er der allerede og hoppes over.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count oppføringer gjentas på en måte Vaelo ikke kjenner. Bare de første datoene legges til.',
      one:
          '$count oppføring gjentas på en måte Vaelo ikke kjenner. Bare den første datoen legges til.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oppføringer lagt til',
      one: '$count oppføring lagt til',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'Det er ikke noe nytt i denne filen.';

  @override
  String get calendarFileError => 'Filen er ikke en kalender.';

  @override
  String get dataReset => 'Begynn på nytt';

  @override
  String get dataResetAction => 'Slett alle data';

  @override
  String get dataResetDetail => 'Tømmer alle oppgaver, notater, poster og innstillinger';

  @override
  String get dataResetTitle => 'Slette alt?';

  @override
  String get dataResetMessage =>
      'Alle data i Vaelo fjernes fra denne enheten for godt. Lag en sikkerhetskopi først hvis du kan få bruk for dem.';

  @override
  String get dataResetAgainTitle => 'Er du sikker?';

  @override
  String get dataResetAgainMessage => 'Dette er siste steg. Det kan ikke angres.';

  @override
  String get dataResetConfirm => 'Slett alt';

  @override
  String get dataErrorNotJson => 'Denne filen er ikke en sikkerhetskopi fra Vaelo.';

  @override
  String get dataErrorNewer => 'Kopien er fra en nyere versjon av Vaelo. Oppdater appen først.';

  @override
  String get dataErrorCorrupted => 'Kopien er skadet. Dataene du har nå, er ikke endret.';

  @override
  String get dataErrorSave => 'Filen kunne ikke lagres.';

  @override
  String get dataErrorRead => 'Filen kunne ikke leses.';

  @override
  String get dataErrorPassword => 'Det passordet åpner ikke denne kopien.';

  @override
  String get dataErrorTooLarge => 'Denne filen er for stor for Vaelo.';

  @override
  String get passwordField => 'Passord';

  @override
  String get passwordRepeat => 'Gjenta passordet';

  @override
  String get passwordShow => 'Vis passord';

  @override
  String get passwordHide => 'Skjul passord';

  @override
  String passwordShort(int count) {
    return 'Bruk minst $count tegn';
  }

  @override
  String get passwordDiffers => 'De to passordene er forskjellige';

  @override
  String get dataBackupWithPassword => 'Lagre med passord';

  @override
  String get dataBackupWithout => 'Lagre uten passord';

  @override
  String get dataBackupPasswordNote =>
      'Kopien kan bare åpnes med dette passordet. Ingen kan gjenopprette det, så ta godt vare på det.';

  @override
  String get dataBackupNone => 'Ingen sikkerhetskopi ennå';

  @override
  String dataBackupLast(String date) {
    return 'Siste sikkerhetskopi: $date';
  }

  @override
  String get autoBackup => 'Automatisk sikkerhetskopi';

  @override
  String get autoBackupOff => 'Lagrer en kopi hver dag i en mappe du velger';

  @override
  String autoBackupOn(String folder) {
    return 'Hver dag i «$folder». Kopier fra de siste dagene, ukene og månedene beholdes.';
  }

  @override
  String get autoBackupFailed => 'Den siste kopien kunne ikke lagres';

  @override
  String get autoBackupNow => 'Lagre en kopi nå';

  @override
  String get autoBackupChange => 'Bytt mappe eller passord';

  @override
  String get autoBackupStop => 'Slå av';

  @override
  String get autoBackupStarted => 'Automatisk sikkerhetskopi er på';

  @override
  String get autoBackupFolderError => 'Vaelo kan ikke lagre noe i denne mappen. Velg en annen.';

  @override
  String get autoBackupToast =>
      'Den automatiske sikkerhetskopien kunne ikke lagres. Sjekk mappen.';

  @override
  String get autoBackupLost =>
      'Den automatiske sikkerhetskopieringen har stoppet. Sett den opp på nytt.';

  @override
  String get dataPasswordTitle => 'Denne kopien har et passord';

  @override
  String get dataPasswordOpen => 'Åpne';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Du kan angre dette i $days dager.';
  }

  @override
  String get dataUndoRestore => 'Angre den siste gjenopprettingen';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Gjenopprettet: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Det som var i Vaelo før gjenopprettingen, kommer tilbake og erstatter det som er der nå.';

  @override
  String get vaultAside => 'Data som ikke kunne åpnes';

  @override
  String vaultAsideDetail(String day) {
    return 'Lagt til side: $day. Trykk for å prøve igjen.';
  }

  @override
  String get vaultAsideTitle => 'Hente tilbake disse dataene?';

  @override
  String get vaultAsideMessage => 'De erstatter alt som er i Vaelo nå.';

  @override
  String get vaultAsideFailed => 'Disse dataene kan fortsatt ikke åpnes.';

  @override
  String get dataSamples => 'Slett eksemplene';

  @override
  String get dataSamplesDetail => 'Det du selv har lagt til eller endret, blir';

  @override
  String get dataSamplesTitle => 'Slette eksemplene?';

  @override
  String get dataSamplesMessage =>
      'Alle eksempler du ikke har endret, slettes for godt sammen med XP og merker de ga. Dine egne ting blir.';

  @override
  String get dataSamplesDone => 'Eksemplene er slettet';

  @override
  String get searchHint => 'Søk overalt';

  @override
  String get searchIdleTitle => 'Hva leter du etter?';

  @override
  String get searchIdleMessage =>
      'Oppgaver, vaner, mål, notater, hendelser, penger og dagbok på ett sted.';

  @override
  String get searchNothingMessage => 'Prøv et annet eller kortere ord.';

  @override
  String get searchRecent => 'Siste søk';

  @override
  String get searchForget => 'Tøm';

  @override
  String get widgetAllDone => 'Alt er gjort for i dag';

  @override
  String get widgetFree => 'Ingenting planlagt';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ting å gjøre',
      one: '1 ting å gjøre',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Åpne Vaelo for å se dagen din';

  @override
  String get lockTitle => 'Vaelo er låst';

  @override
  String get lockOpen => 'Lås opp';

  @override
  String get lockReason => 'Lås opp Vaelo';

  @override
  String get lockGone => 'Applåsen er av fordi telefonen ikke lenger har skjermlås.';

  @override
  String get trashToast => 'Slettet';

  @override
  String get trashRestored => 'Hentet tilbake';

  @override
  String get trashTitle => 'Nylig slettet';

  @override
  String trashNote(int days) {
    return 'Du kan hente det tilbake i $days dager under Data og sikkerhetskopi.';
  }

  @override
  String get trashDayTaken => 'Det finnes allerede en side for denne dagen. Slett den først.';

  @override
  String get trashEventGone =>
      'Hendelsen datoen hører til, finnes ikke lenger. Hent den tilbake først.';

  @override
  String get trashEmptyAction => 'Tøm';

  @override
  String get trashEmptyTitle => 'Ingenting her';

  @override
  String trashEmptyMessage(int days) {
    return 'Det du sletter, blir her i $days dager før det er borte for godt.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Slettet: $day';
  }

  @override
  String get csvDate => 'Dato';

  @override
  String get csvTitle => 'Tittel';

  @override
  String get csvDone => 'Ferdig';

  @override
  String get csvDue => 'Frist';

  @override
  String get csvPriority => 'Prioritet';

  @override
  String get csvCategory => 'Kategori';

  @override
  String get csvTags => 'Etiketter';

  @override
  String get csvHabit => 'Vane';

  @override
  String get csvCount => 'Antall';

  @override
  String get csvTarget => 'Mål';

  @override
  String get csvProgress => 'Fremdrift i prosent';

  @override
  String get csvRating => 'Vurdering';

  @override
  String get csvText => 'Tekst';

  @override
  String get csvType => 'Type';

  @override
  String get csvAmount => 'Beløp';

  @override
  String get csvCurrency => 'Valuta';

  @override
  String get csvDescription => 'Beskrivelse';

  @override
  String get csvStart => 'Start';

  @override
  String get csvEnd => 'Slutt';

  @override
  String get csvMinutes => 'Minutter';

  @override
  String get csvTask => 'Oppgave';

  @override
  String get csvYes => 'ja';

  @override
  String get csvNo => 'nei';

  @override
  String get aboutTitle => 'Om';

  @override
  String get aboutTagline => 'Dagen din, i riktig lys.';

  @override
  String aboutVersion(String version, String build) {
    return 'Versjon $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo samler oppgaver, vaner, mål, notater, penger og fokus på ett rolig sted. Appen fungerer uten konto og uten internett.';

  @override
  String get aboutPrivacy => 'Personvern';

  @override
  String get aboutLicenses => 'Lisenser for åpen kildekode';

  @override
  String get errorsTitle => 'Feilliste';

  @override
  String get errorsNote =>
      'Denne listen blir på telefonen din. Den nevner bare stedet i appen der noe gikk galt, og inneholder ingenting du har skrevet. Hvis du melder fra om et problem, kan du lagre den og sende den med.';

  @override
  String get errorsEmptyTitle => 'Ingen feil';

  @override
  String get errorsEmptyMessage => 'Hvis noe går galt, blir det skrevet ned her.';

  @override
  String get errorsClear => 'Tøm listen';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lisenser',
      one: '$count lisens',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Gratis og åpen kildekode under MIT-lisensen';

  @override
  String get creditsTitle => 'Bidragsytere';

  @override
  String get creditsRole => 'Utvikling';

  @override
  String creditsText(String name) {
    return 'Vaelo er designet og utviklet av $name.';
  }

  @override
  String get creditsOpen => 'Åpne GitHub-profil';

  @override
  String get creditsFailed => 'Ingen app kunne åpne lenken.';

  @override
  String get privacyTitle => 'Personvern';

  @override
  String get privacyIntro => 'Vaelo er laget slik at livet ditt forblir ditt.';

  @override
  String get privacyLocalTitle => 'Alt blir her';

  @override
  String get privacyLocal =>
      'Dataene dine lagres bare på denne enheten. Ingen konto, ingen server, ingen sky.';

  @override
  String get privacyEncryptedTitle => 'Kryptert lagring';

  @override
  String get privacyEncrypted =>
      'Databasen er kryptert med en tilfeldig nøkkel som Android Keystore beskytter.';

  @override
  String get privacyOfflineTitle => 'Ingen tilgang til internett';

  @override
  String get privacyOffline =>
      'Vaelo kan ikke gå på nett. Ingen analyse, ingen annonser, ingen sporing.';

  @override
  String get privacyRemindersTitle => 'Lokale påminnelser';

  @override
  String get privacyReminders =>
      'Varsler lages på enheten din og skjuler innholdet på låseskjermen hvis du har stilt inn Android slik. For påminnelser og widgeten lagres titlene som vises, også utenfor den krypterte databasen, i en mappe som andre apper ikke kan lese.';

  @override
  String get privacyBackupTitle => 'Du bestemmer over kopier';

  @override
  String get privacyBackup =>
      'Data forlater Vaelo bare når du lager en sikkerhetskopi, velger en mappe for automatiske kopier eller lagrer noe som fil. Androids automatiske skykopi er slått av for denne appen.';

  @override
  String get welcomeTitle => 'Velkommen til Vaelo';

  @override
  String get welcomeMessage =>
      'Oppgaver, vaner, mål, notater, penger og fokus. Ett rolig sted, helt på telefonen din.';

  @override
  String get welcomeStart => 'Kom i gang';

  @override
  String get welcomePointOffline => 'Fungerer uten internett og konto';

  @override
  String get welcomePointPrivate => 'Kryptert og bare på denne enheten';

  @override
  String get welcomePointTogether => 'Alt henger sammen i én visning';

  @override
  String get setupTitle => 'Gjør den til din';

  @override
  String get setupName => 'Hva skal Vaelo kalle deg?';

  @override
  String get setupNameHint => 'Navnet ditt (valgfritt)';

  @override
  String get setupTheme => 'Hvilket lys foretrekker du?';

  @override
  String get setupCurrency => 'Valutaen din';

  @override
  String get setupContinue => 'Fortsett';

  @override
  String get readyTitle => 'Begynn når du vil';

  @override
  String get readyMessage =>
      'Begynn med en blank side, eller se deg rundt med eksempeldata først.';

  @override
  String get readyFresh => 'Start med blanke ark';

  @override
  String get readySample => 'Utforsk med eksempler';

  @override
  String get readySampleNote =>
      'Du kan slette eksemplene når som helst under Innstillinger, Data og sikkerhetskopi.';

  @override
  String get readyRestore => 'Jeg har en sikkerhetskopi';

  @override
  String get readyLoading => 'Gjør dagen din klar…';

  @override
  String get sampleHabitWalk => 'Morgentur';

  @override
  String get sampleHabitRead => 'Les 20 sider';

  @override
  String get sampleHabitWater => 'Drikk vann';

  @override
  String get sampleHabitStrength => 'Styrketrening';

  @override
  String get sampleHabitMeditate => 'Mediter';

  @override
  String get sampleHabitPlan => 'Planlegg morgendagen';

  @override
  String get sampleGoalRun => 'Løp 10 kilometer';

  @override
  String get sampleGoalRunInfo => 'Bygg opp sakte: to rolige turer og én lang i uken.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Lansere porteføljen min';

  @override
  String get sampleGoalPortfolioInfo => 'Et lite nettsted med fem prosjekter jeg er stolt av.';

  @override
  String get sampleGoalPortfolioStep1 => 'Velge fem prosjekter';

  @override
  String get sampleGoalPortfolioStep2 => 'Skrive prosjektbeskrivelsene';

  @override
  String get sampleGoalPortfolioStep3 => 'Designe forsiden';

  @override
  String get sampleGoalPortfolioStep4 => 'Bygge og teste på mobil';

  @override
  String get sampleGoalPortfolioStep5 => 'Publisere og dele';

  @override
  String get sampleGoalTrip => 'Spare til Japan';

  @override
  String get sampleGoalTripInfo => 'To uker om våren: Tokyo, Kyoto og kysten.';

  @override
  String get sampleGoalPhoto => 'Fullfør fotokurset';

  @override
  String get sampleGoalPhotoStep1 => 'Lys og komposisjon';

  @override
  String get sampleGoalPhotoStep2 => 'Gatefotografi';

  @override
  String get sampleGoalPhotoStep3 => 'Avsluttende prosjekt';

  @override
  String get sampleTaskSlides => 'Fullfør kvartalspresentasjonen';

  @override
  String get sampleTaskSlidesInfo => 'Høyst ti lysbilder. Start med kundens historie.';

  @override
  String get sampleTaskSlidesStep1 => 'Oppdatere tallene';

  @override
  String get sampleTaskSlidesStep2 => 'Forenkle diagrammene';

  @override
  String get sampleTaskSlidesStep3 => 'Øve høyt én gang';

  @override
  String get sampleTaskInbox => 'Svar på tre viktige e-poster';

  @override
  String get sampleTaskStandup => 'Kort møte med teamet';

  @override
  String get sampleTaskCase => 'Skriv den andre prosjektbeskrivelsen';

  @override
  String get sampleTaskGroceries => 'Handle mat for uken';

  @override
  String get sampleTaskPlants => 'Vann plantene';

  @override
  String get sampleTaskCall => 'Ring bestemor';

  @override
  String get sampleTaskDentist => 'Bestill EU-kontroll av bilen';

  @override
  String get sampleTaskBill => 'Send fakturaen';

  @override
  String get sampleTaskHero => 'Skisser forsiden til porteføljen';

  @override
  String get sampleTaskShoes => 'Kjøp nye joggesko';

  @override
  String get sampleTaskHotel => 'Sammenlign hoteller i Kyoto';

  @override
  String get sampleTaskReport => 'Les gjennom teamets rapport';

  @override
  String get sampleTaskPassport => 'Forny passet';

  @override
  String get samplePast1 => 'Forbered møteagendaen';

  @override
  String get samplePast2 => 'Rydd skrivebordet på PC-en';

  @override
  String get samplePast3 => 'Betal strømregningen';

  @override
  String get samplePast4 => 'Lag disposisjon til blogginnlegget';

  @override
  String get samplePast5 => 'Reparer kjøkkenlampen';

  @override
  String get samplePast6 => 'Sikkerhetskopier bildene';

  @override
  String get samplePast7 => 'Send tilbakemelding til designteamet';

  @override
  String get samplePast8 => 'Hent pakken';

  @override
  String get samplePast9 => 'Planlegg helgeturen';

  @override
  String get samplePast10 => 'Oppdater prosjektets tidslinje';

  @override
  String get samplePast11 => 'Rydd arbeidsplassen';

  @override
  String get samplePast12 => 'Lær ti nye ord';

  @override
  String get samplePast13 => 'Lag lunsj til i morgen';

  @override
  String get samplePast14 => 'Skriv versjonsnotatene';

  @override
  String get samplePast15 => 'Lever bibliotekbøkene';

  @override
  String get samplePast16 => 'Tøy ut i ti minutter';

  @override
  String get sampleTagDeep => 'dypt arbeid';

  @override
  String get sampleTagQuick => 'raskt';

  @override
  String get sampleTagTravel => 'reise';

  @override
  String get sampleTagKitchen => 'kjøkken';

  @override
  String get sampleNoteKyotoTitle => 'Kyoto på fire dager';

  @override
  String get sampleNoteKyoto =>
      'Start tidlig\n• Fushimi Inari før klokken åtte\n• Te i Uji på dag to\n• La én ettermiddag stå uten plan\nDe stille gatene bak templene er det beste.';

  @override
  String get sampleNoteIdeasTitle => 'Ideer til porteføljen';

  @override
  String get sampleNoteIdeas =>
      'Vis prosessen, ikke bare resultatet.\nÉn side per prosjekt, én setning som forklarer hvorfor det betydde noe.';

  @override
  String get sampleNoteMarketTitle => 'Helgemarked';

  @override
  String get sampleNoteMarket1 => 'Tomater';

  @override
  String get sampleNoteMarket2 => 'Fersk basilikum';

  @override
  String get sampleNoteMarket3 => 'Surdeigsbrød';

  @override
  String get sampleNoteMarket4 => 'Oliven';

  @override
  String get sampleNotePastaTitle => 'Sitronpasta';

  @override
  String get sampleNotePasta =>
      'Skallet først, saften sist. Spar en kopp av pastavannet og gjør alt ferdig i pannen.';

  @override
  String get sampleNoteBooksTitle => 'Bøker å lese';

  @override
  String get sampleNoteBooks1 => 'En roman fra havet';

  @override
  String get sampleNoteBooks2 => 'Noe om arkitektur';

  @override
  String get sampleNoteBooks3 => 'Essays til toget';

  @override
  String get sampleNoteMeetingTitle => 'Workshop med teamet';

  @override
  String get sampleNoteMeeting =>
      'Beslutninger\n• Slipp den nye introduksjonen først\n• Test med fem personer før månedens slutt';

  @override
  String get sampleNoteQuoteTitle => 'Verdt å huske';

  @override
  String get sampleNoteQuote => 'Klarhet kommer av å gjøre, ikke av å tenke på å gjøre.';

  @override
  String get sampleMoneySalary => 'Lønn';

  @override
  String get sampleMoneyFreelance => 'Logodesign';

  @override
  String get sampleMoneyRent => 'Husleie';

  @override
  String get sampleMoneyMarket => 'Bondens marked';

  @override
  String get sampleMoneySupermarket => 'Matbutikk';

  @override
  String get sampleMoneyTrain => 'Togbillett';

  @override
  String get sampleMoneyFuel => 'Drivstoff';

  @override
  String get sampleMoneyCoffee => 'Kaffe med en venn';

  @override
  String get sampleMoneyDinner => 'Middag ute';

  @override
  String get sampleMoneyLunch => 'Lunsj på hjørnet';

  @override
  String get sampleMoneyCinema => 'Kino';

  @override
  String get sampleMoneyBooks => 'Bokhandel';

  @override
  String get sampleMoneyPharmacy => 'Apotek';

  @override
  String get sampleMoneyShoes => 'Vinterjakke';

  @override
  String get sampleSubMusic => 'Musikkstrømming';

  @override
  String get sampleSubCloud => 'Skylagring';

  @override
  String get sampleSubGym => 'Klatresenter';

  @override
  String get sampleSubMagazine => 'Designmagasin';

  @override
  String get sampleAccountBank => 'Brukskonto';

  @override
  String get sampleAccountCash => 'Kontanter';

  @override
  String get sampleAccountSavings => 'Sparepenger';

  @override
  String get sampleEventDinner => 'Middag med Maya';

  @override
  String get sampleEventDinnerPlace => 'Den lille hagen';

  @override
  String get sampleEventWorkshop => 'Workshop med teamet';

  @override
  String get sampleEventWorkshopPlace => 'Rom 4';

  @override
  String get sampleEventDentist => 'Tannlege';

  @override
  String get sampleEventTrip => 'Helg på fjellet';

  @override
  String get sampleEventConcert => 'Utendørskonsert';

  @override
  String get sampleDay1 => 'Kaffe i solen før noen andre var våkne.';

  @override
  String get sampleDay2 => 'Presentasjonen gikk bedre enn ventet.';

  @override
  String get sampleDay3 => 'En lang samtale med en gammel venn.';

  @override
  String get sampleDay4 => 'Fant feilen som hadde plaget oss i en uke.';

  @override
  String get sampleDay5 => 'Laget noe nytt, og det ble godt.';

  @override
  String get sampleDay6 => 'Løp lenger enn noen gang.';

  @override
  String get sampleDay7 => 'En kveld helt uten skjermer.';

  @override
  String get sampleDay8 => 'Noen takket meg for en liten ting jeg hadde glemt.';

  @override
  String get sampleDay9 => 'Første side i en veldig god bok.';

  @override
  String get sampleDay10 => 'Regn på ruten og ingen steder å være.';

  @override
  String get sampleReflection1 =>
      'Rolig dag. Jeg merket at jeg jobber bedre når telefonen ligger i et annet rom.';

  @override
  String get sampleReflection2 => 'For mange møter, men turen hjem satte ting på plass igjen.';

  @override
  String get sampleReflection3 =>
      'Jeg vil holde morgenene rolige. De avgjør hvordan resten går.';

  @override
  String get sampleAnswer1 => 'At det var nok tid i dag.';

  @override
  String get sampleAnswer2 => 'Å begynne er det meste av jobben.';

  @override
  String get sampleWin1 => 'Holdt turrekken og ble ferdig med presentasjonen.';

  @override
  String get sampleWin2 => 'Tre kvelder med ekte fokus på porteføljen.';

  @override
  String get sampleLesson1 => 'Planlegg færre ting på mandager.';

  @override
  String get sampleLesson2 => 'Fokus om morgenen, møter om ettermiddagen.';

  @override
  String get sampleIntention1 => 'Fullfør den andre prosjektbeskrivelsen';

  @override
  String get sampleIntention2 => 'To løpeturer og én lang gåtur';

  @override
  String get sampleIntention3 => 'Én kveld uten nett';
}

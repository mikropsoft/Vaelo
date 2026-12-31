// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Zatvori';

  @override
  String get commonBack => 'Natrag';

  @override
  String get commonCancel => 'Odustani';

  @override
  String get commonSave => 'Spremi';

  @override
  String get commonDone => 'Gotovo';

  @override
  String get commonDelete => 'Izbriši';

  @override
  String get commonEdit => 'Uredi';

  @override
  String get commonClear => 'Očisti';

  @override
  String get commonUndo => 'Poništi';

  @override
  String get commonRedo => 'Ponovi';

  @override
  String get commonAdd => 'Dodaj';

  @override
  String get tasksDuplicate => 'Dupliciraj';

  @override
  String get commonNone => 'Nema';

  @override
  String get commonAll => 'Sve';

  @override
  String get commonMore => 'Više opcija';

  @override
  String get commonSearch => 'Traži';

  @override
  String get commonFilter => 'Filtriraj';

  @override
  String get commonLoading => 'Učitavanje';

  @override
  String get commonSeeAll => 'Prikaži sve';

  @override
  String get commonOff => 'Isključeno';

  @override
  String get commonOn => 'Uključeno';

  @override
  String get commonDecrease => 'Smanji';

  @override
  String get commonIncrease => 'Povećaj';

  @override
  String get commonRequired => 'Ovo je polje obavezno';

  @override
  String get commonDiscardTitle => 'Odbaciti promjene?';

  @override
  String get commonDiscardMessage => 'Ono što je ovdje promijenjeno neće se spremiti.';

  @override
  String get commonDiscard => 'Odbaci';

  @override
  String get commonNoResults => 'Ništa nije pronađeno';

  @override
  String get commonNoResultsMessage => 'Pokušaj s drugom riječi ili manje filtara.';

  @override
  String get errorTitle => 'To nije uspjelo';

  @override
  String get errorMessage => 'Tvoji su podaci sigurni na ovom uređaju. Pokušaj ponovno.';

  @override
  String get errorRetry => 'Pokušaj ponovno';

  @override
  String get vaultTitle => 'Vaelo ne može otvoriti tvoje podatke';

  @override
  String get vaultMessage =>
      'Ključ koji štiti tvoje podatke nije se mogao pročitati. Ništa nije izbrisano. Često pomaže ponovno pokrenuti telefon.';

  @override
  String get vaultMessageKeyGone =>
      'Ključ koji štiti tvoje podatke više ne postoji, pa ih nitko ne može otvoriti. Vratiti ih može samo sigurnosna kopija.';

  @override
  String get vaultMessageFull =>
      'Na telefonu više nema mjesta. Ništa nije izbrisano. Oslobodi malo mjesta pa pokušaj ponovno.';

  @override
  String get vaultMessageUpgrade =>
      'Tvoje podatke nije bilo moguće pripremiti za ovu verziju Vaela. Još su tu, baš kakvi su bili. Ponovno pokreni telefon pa pokušaj još jednom.';

  @override
  String get vaultMessageOther =>
      'Nešto je pošlo po zlu pri otvaranju tvojih podataka. Ništa nije izbrisano. Često pomaže ponovno pokrenuti telefon.';

  @override
  String get vaultRetry => 'Pokušaj ponovno';

  @override
  String get saveFailed => 'Spremanje nije uspjelo. Pokušaj ponovno.';

  @override
  String get saveRetrying => 'Još nije spremljeno. Vaelo i dalje pokušava.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tekstova koji nisu bili spremljeni sada su bilješke.',
      few: '$count teksta koja nisu bila spremljena sada su bilješke.',
      one: 'Tekst koji nije bio spremljen sada je bilješka.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Podaci koji se ne mogu otvoriti brišu se i zamjenjuju kopijom od $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Podaci koji se ne mogu otvoriti stavljaju se sa strane na $days dana i zamjenjuju kopijom od $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'Podaci koji se ne mogu otvoriti trajno se brišu, a Vaelo počinje prazan.';

  @override
  String vaultResetAside(int days) {
    return 'Podaci koji se ne mogu otvoriti stavljaju se sa strane na $days dana, a Vaelo počinje prazan. Pod Postavke → Podaci i kopija možeš ih pokušati ponovno otvoriti.';
  }

  @override
  String get dayToday => 'Danas';

  @override
  String get dayTomorrow => 'Sutra';

  @override
  String get dayYesterday => 'Jučer';

  @override
  String get dayNextWeek => 'Sljedeći tjedan';

  @override
  String get timeAllDay => 'Cijeli dan';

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
  String get pickerDate => 'Odaberi datum';

  @override
  String get pickerTime => 'Odaberi vrijeme';

  @override
  String get pickerHour => 'Sat';

  @override
  String get pickerMinute => 'Minuta';

  @override
  String pickerUseTime(String time) {
    return 'Postavi $time';
  }

  @override
  String get pickerPreviousMonth => 'Prethodni mjesec';

  @override
  String get pickerNextMonth => 'Sljedeći mjesec';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Ikona $_temp0';
  }

  @override
  String get hueDawn => 'Narančasta zora';

  @override
  String get hueTide => 'Morska zelena';

  @override
  String get hueGold => 'Zlatna';

  @override
  String get hueSky => 'Nebesko plava';

  @override
  String get hueLeaf => 'Lisnato zelena';

  @override
  String get hueRose => 'Ružičasta';

  @override
  String get hueIris => 'Ljubičasta perunika';

  @override
  String get hueClay => 'Glina';

  @override
  String get navToday => 'Danas';

  @override
  String get navTasks => 'Zadaci';

  @override
  String get navHabits => 'Navike';

  @override
  String get navSpaces => 'Prostori';

  @override
  String get navCreate => 'Stvori nešto novo';

  @override
  String get moduleCalendar => 'Kalendar';

  @override
  String get moduleGoals => 'Ciljevi';

  @override
  String get moduleNotes => 'Bilješke';

  @override
  String get moduleFinance => 'Novac';

  @override
  String get moduleFocus => 'Fokus';

  @override
  String get moduleJournal => 'Dnevnik';

  @override
  String get moduleReview => 'Tjedni pregled';

  @override
  String get moduleAchievements => 'Postignuća';

  @override
  String get moduleTimeline => 'Crta života';

  @override
  String get moduleStatistics => 'Statistika';

  @override
  String get moduleSettings => 'Postavke';

  @override
  String get categoryPersonal => 'Osobno';

  @override
  String get categoryWork => 'Posao';

  @override
  String get categoryHome => 'Dom';

  @override
  String get categoryErrands => 'Obaveze';

  @override
  String get categoryStudy => 'Učenje';

  @override
  String get categoryHealth => 'Zdravlje';

  @override
  String get categoryMind => 'Um';

  @override
  String get categoryMovement => 'Kretanje';

  @override
  String get categoryGrowth => 'Razvoj';

  @override
  String get categoryCareer => 'Karijera';

  @override
  String get categoryWellbeing => 'Dobrobit';

  @override
  String get categoryLearning => 'Obrazovanje';

  @override
  String get categoryFinances => 'Financije';

  @override
  String get categoryRelationships => 'Odnosi';

  @override
  String get categoryIdeas => 'Ideje';

  @override
  String get categoryReference => 'Podsjetnici';

  @override
  String get categoryGroceries => 'Namirnice';

  @override
  String get categoryHousing => 'Stanovanje';

  @override
  String get categoryTransport => 'Prijevoz';

  @override
  String get categoryDining => 'Jelo vani';

  @override
  String get categoryLeisure => 'Slobodno vrijeme';

  @override
  String get categoryShopping => 'Kupnja';

  @override
  String get categorySubscriptions => 'Pretplate';

  @override
  String get categorySalary => 'Plaća';

  @override
  String get categoryFreelance => 'Honorari';

  @override
  String get categoryGifts => 'Darovi';

  @override
  String get categoryOtherIncome => 'Ostali prihodi';

  @override
  String get categoryNone => 'Bez kategorije';

  @override
  String get categoryField => 'Kategorija';

  @override
  String get categoryNew => 'Nova kategorija';

  @override
  String get categoryEdit => 'Uredi kategoriju';

  @override
  String get categoryName => 'Naziv';

  @override
  String get categoryNameHint => 'Na primjer Vrt';

  @override
  String get categoryColor => 'Boja';

  @override
  String get categoryIcon => 'Ikona';

  @override
  String get categoryDeleteTitle => 'Izbrisati ovu kategoriju?';

  @override
  String get categoryDeleteMessage =>
      'Sadržaj ostaje i samo gubi kategoriju. Njezin se proračun uklanja.';

  @override
  String get categoriesTitle => 'Kategorije';

  @override
  String get categoriesTasks => 'Zadaci';

  @override
  String get categoriesHabits => 'Navike';

  @override
  String get categoriesGoals => 'Ciljevi';

  @override
  String get categoriesNotes => 'Bilješke';

  @override
  String get reminderField => 'Podsjetnik';

  @override
  String get reminderAdd => 'Dodaj vrijeme';

  @override
  String get reminderNone => 'Bez podsjetnika';

  @override
  String get reminderAtTime => 'Točno na vrijeme';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuta prije',
      few: '$minutes minute prije',
      one: '$minutes minutu prije',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours sati prije',
      few: '$hours sata prije',
      one: '$hours sat prije',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dana prije',
      few: '$days dana prije',
      one: '$days dan prije',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Dopustiti obavijesti?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo treba tvoje dopuštenje da te podsjeti. Podsjetnici nastaju samo na ovom uređaju.';

  @override
  String get reminderPermissionAllow => 'Dopusti';

  @override
  String get reminderBlocked => 'Obavijesti za Vaelo blokirane su u postavkama Androida.';

  @override
  String get reminderOpenSettings => 'Otvori postavke';

  @override
  String get tagsField => 'Oznake';

  @override
  String get tagsHint => 'Dodaj oznaku';

  @override
  String tagsRemove(String name) {
    return 'Ukloni oznaku $name';
  }

  @override
  String get tagsEmptyTitle => 'Još nema oznaka';

  @override
  String get tagsEmptyMessage => 'Ovdje se skupljaju oznake koje daješ zadacima i bilješkama.';

  @override
  String get tagsPageDetail => 'Preimenuj, spoji ili ukloni';

  @override
  String get tagsEdit => 'Uredi oznaku';

  @override
  String tagsMerge(String name) {
    return 'Spoji s #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Sve s oznakom #$tag umjesto nje dobiva #$name.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Ukloniti #$name posvuda?';
  }

  @override
  String get tagsRemoveMessage => 'Zadaci i bilješke ostaju.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zadataka',
      few: '$count zadatka',
      one: '$count zadatak',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Ovoga više nema';

  @override
  String get commonMissingMessage => 'Možda je izbrisano. Vrati se natrag i vidi sve ostalo.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Rok: $when';
  }

  @override
  String get notifyHabitBody => 'I mali se korak broji. Kreni kad ti odgovara.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tvoj niz od $days dana čeka današnji dan.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name: uskoro se obnavlja';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Proračun je potrošen';

  @override
  String get notifyBudgetCloseTitle => 'Proračun je gotovo potrošen';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: ovaj mjesec potrošeno $spent od $budget.';
  }

  @override
  String get notifyFocusDoneTitle => 'Sesija fokusa završena';

  @override
  String get notifyFocusDoneBody => 'Bravo. Vrijeme je za pauzu.';

  @override
  String get notifyBreakDoneTitle => 'Pauza je gotova';

  @override
  String get notifyBreakDoneBody => 'Idemo u sljedeći krug?';

  @override
  String get notifyFocusRunning => 'Fokus u tijeku';

  @override
  String get notifyBreakRunning => 'Pauza u tijeku';

  @override
  String get notifyFocusLiveBody => 'Dodirni za povratak u Vaelo.';

  @override
  String get channelTasks => 'Podsjetnici za zadatke';

  @override
  String get channelHabits => 'Podsjetnici za navike';

  @override
  String get channelEvents => 'Podsjetnici za događaje';

  @override
  String get channelSubscriptions => 'Obnove pretplata';

  @override
  String get channelFocus => 'Fokus i pauze';

  @override
  String get channelFocusLive => 'Mjerač u tijeku';

  @override
  String get channelBudgets => 'Upozorenja o proračunu';

  @override
  String get channelJournal => 'Podsjetnik za dnevnik';

  @override
  String get channelReview => 'Podsjetnik za tjedni pregled';

  @override
  String get channelBackup => 'Podsjetnik za kopiju';

  @override
  String get channelGoals => 'Podsjetnici za ciljeve';

  @override
  String get channelSummary => 'Pregled dana';

  @override
  String get notifyActionDone => 'Gotovo';

  @override
  String notifyActionSnooze(String time) {
    return 'Za $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name: uskoro stiže';
  }

  @override
  String get notifyJournalTitle => 'Kakav je bio tvoj dan?';

  @override
  String get notifyJournalBody => 'Dovoljno je nekoliko riječi u dnevniku.';

  @override
  String get notifyReviewTitle => 'Vrijeme je za pogled unatrag';

  @override
  String get notifyReviewBody => 'Tvoj je tjedan spreman za pregled.';

  @override
  String get notifyBackupTitle => 'Vrijeme je za kopiju';

  @override
  String get notifyBackupNever => 'Još nemaš kopiju.';

  @override
  String notifyBackupLast(String date) {
    return 'Tvoja je zadnja kopija od $date.';
  }

  @override
  String get notifySummaryTitle => 'Tvoj dan';

  @override
  String get notifyHidden => 'Otvori Vaelo da vidiš.';

  @override
  String get tasksTitle => 'Zadaci';

  @override
  String get tasksViewToday => 'Danas';

  @override
  String get tasksViewUpcoming => 'Nadolazeći';

  @override
  String get tasksViewOverdue => 'Zakašnjeli';

  @override
  String get tasksViewAll => 'Otvoreni';

  @override
  String get tasksViewDone => 'Gotovi';

  @override
  String get tasksSearchHint => 'Traži zadatke, oznake i korake';

  @override
  String get tasksQuickAdd => 'Dodaj zadatak za danas';

  @override
  String get tasksQuickAddAny => 'Dodaj zadatak';

  @override
  String tasksQuickHelp(String time) {
    return 'Upiši dan kao „sutra”, ritam kao „svaki ponedjeljak”, vrijeme kao $time, #riječ za oznaku ili !, !! i !!! za prioritet';
  }

  @override
  String get tasksQuickDays =>
      'svaki, svaku, svake, prošli, prošlu, sljedeći, sljedeću, idući, iduću, veliki, crni |  | danas | sutra | prekosutra | ponedjeljak, u ponedjeljak | utorak, u utorak | srijeda, u srijedu, srijedu | četvrtak, u četvrtak | petak, u petak | subota, u subotu, subotu | nedjelja, u nedjelju, nedjelju';

  @override
  String get tasksQuickRepeats =>
      'svaki dan, dnevno, svakog dana | svaki tjedan, tjedno, svakog tjedna | svaki mjesec, mjesečno, svakog mjeseca | svake godine, godišnje | svaki radni dan, radnim danom | svaki ponedjeljak, svakog ponedjeljka, ponedjeljkom | svaki utorak, svakog utorka, utorkom | svaku srijedu, svake srijede, srijedom | svaki četvrtak, svakog četvrtka, četvrtkom | svaki petak, svakog petka, petkom | svaku subotu, svake subote, subotom | svaku nedjelju, svake nedjelje, nedjeljom | svaka # dana, svakih # dana | svaka # tjedna, svakih # tjedana | svaka # mjeseca, svakih # mjeseci';

  @override
  String tasksQuickAdded(String day) {
    return 'Zadatak dodan: $day';
  }

  @override
  String get tasksNew => 'Novi zadatak';

  @override
  String get tasksEdit => 'Uredi zadatak';

  @override
  String get tasksFieldTitle => 'Naslov';

  @override
  String get tasksFieldTitleHint => 'Što treba napraviti?';

  @override
  String get tasksFieldDescription => 'Opis';

  @override
  String get tasksFieldDescriptionHint => 'Detalji, poveznice, kontekst';

  @override
  String get tasksFieldPriority => 'Prioritet';

  @override
  String get tasksFieldDue => 'Rok';

  @override
  String get tasksFieldTime => 'Vrijeme';

  @override
  String get tasksFieldRepeat => 'Ponavljanje';

  @override
  String get tasksFieldGoal => 'Cilj';

  @override
  String get tasksFieldSteps => 'Koraci';

  @override
  String get tasksNoGoal => 'Nije povezano s ciljem';

  @override
  String get tasksNoDate => 'Bez datuma';

  @override
  String get tasksNoTime => 'Bilo kada';

  @override
  String get tasksStepHint => 'Dodaj korak';

  @override
  String get tasksStepRemove => 'Ukloni korak';

  @override
  String get tasksPriorityNone => 'Nema';

  @override
  String get tasksPriorityLow => 'Nizak';

  @override
  String get tasksPriorityMedium => 'Srednji';

  @override
  String get tasksPriorityHigh => 'Visok';

  @override
  String tasksPriorityLabel(String level) {
    return 'Prioritet: $level';
  }

  @override
  String get tasksRepeatNever => 'Ne ponavlja se';

  @override
  String get tasksRepeatDaily => 'Svaki dan';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count dana',
      few: 'Svaka $count dana',
      one: 'Svaki $count dan',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Svaki tjedan';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count tjedana',
      few: 'Svaka $count tjedna',
      one: 'Svaki $count tjedan',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Svaki mjesec';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count mjeseci',
      few: 'Svaka $count mjeseca',
      one: 'Svaki $count mjesec',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Svake godine';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count godina',
      few: 'Svake $count godine',
      one: 'Svaku $count godinu',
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
      'wed': 'prva',
      'sat': 'prva',
      'sun': 'prva',
      'other': 'prvi',
    });
    String _temp1 = intl.Intl.selectLogic(day, {
      'wed': 'druga',
      'sat': 'druga',
      'sun': 'druga',
      'other': 'drugi',
    });
    String _temp2 = intl.Intl.selectLogic(day, {
      'wed': 'treća',
      'sat': 'treća',
      'sun': 'treća',
      'other': 'treći',
    });
    String _temp3 = intl.Intl.selectLogic(day, {
      'wed': 'četvrta',
      'sat': 'četvrta',
      'sun': 'četvrta',
      'other': 'četvrti',
    });
    String _temp4 = intl.Intl.selectLogic(day, {
      'wed': 'posljednja',
      'sat': 'posljednja',
      'sun': 'posljednja',
      'other': 'posljednji',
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
    return '$day. dan';
  }

  @override
  String get tasksRepeatFromDone => 'nakon dovršetka';

  @override
  String get tasksRepeatUnitDay => 'Dan';

  @override
  String get tasksRepeatUnitWeek => 'Tjedan';

  @override
  String get tasksRepeatUnitMonth => 'Mjesec';

  @override
  String get tasksRepeatUnitYear => 'Godina';

  @override
  String get tasksRepeatEvery => 'Razmak';

  @override
  String get tasksRepeatWeekdays => 'Na ove dane';

  @override
  String get tasksRepeatWhichDay => 'Koji dan';

  @override
  String get tasksRepeatAfterDone => 'Broji od dovršetka';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'Sljedeći datum ovisi o danu kad dovršiš, a ne o planiranom.';

  @override
  String get tasksRepeatEndDate => 'Do datuma';

  @override
  String get tasksRepeatEndTimes => 'Određeni broj puta';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puta',
      few: '$count puta',
      one: 'Jednom',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Ne ponavljaj';

  @override
  String get tasksComplete => 'Označi kao gotovo';

  @override
  String get tasksReopen => 'Ponovno otvori';

  @override
  String get tasksCompletedToast => 'Gotovo. Bravo.';

  @override
  String tasksCompletedNext(String day) {
    return 'Gotovo. Sljedeći: $day';
  }

  @override
  String get tasksPostponedToast => 'Premješteno na sutra';

  @override
  String get tasksDeleteTitle => 'Izbrisati ovaj zadatak?';

  @override
  String tasksSkippedToast(String day) {
    return 'Preskočeno. Sljedeći put: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Za danas više nema ničega';

  @override
  String get tasksEmptyTodayMessage => 'Uživaj u slobodnom vremenu ili isplaniraj nešto malo.';

  @override
  String get tasksEmptyUpcomingTitle => 'Put je slobodan';

  @override
  String get tasksEmptyUpcomingMessage => 'Ovdje će čekati zadaci s kasnijim datumom.';

  @override
  String get tasksEmptyOverdueTitle => 'Sve je na vrijeme';

  @override
  String get tasksEmptyOverdueMessage => 'Nijedan zadatak ne kasni.';

  @override
  String get tasksEmptyUndatedTitle => 'Svaki zadatak ima datum';

  @override
  String get tasksEmptyUndatedMessage => 'Ideje i zadaci za jednom čekaju ovdje, bez datuma.';

  @override
  String get tasksEmptyAllTitle => 'Počni s jednim zadatkom';

  @override
  String get tasksEmptyAllMessage => 'Zapiši što ti je na umu. Detalje možeš dodati kasnije.';

  @override
  String get tasksEmptyDoneTitle => 'Još ništa nije dovršeno';

  @override
  String get tasksEmptyDoneMessage => 'Ovdje se skupljaju dovršeni zadaci.';

  @override
  String tasksStepsProgress(String done, String total) {
    return 'Koraci: $done od $total';
  }

  @override
  String get tasksDetail => 'Zadatak';

  @override
  String tasksCompletedOn(String day) {
    return 'Dovršeno: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Stvoreno: $day';
  }

  @override
  String get tasksStartFocus => 'Fokusiraj se na ovo';

  @override
  String get tasksFilterTitle => 'Poredaj i filtriraj';

  @override
  String get tasksFilterReset => 'Poništi filtre';

  @override
  String filterRemove(String name) {
    return 'Ukloni filtar: $name';
  }

  @override
  String get tasksSavedFilters => 'Spremljeni filtri';

  @override
  String get tasksFilterName => 'Spremi ovaj filtar kao…';

  @override
  String get tasksChange => 'Promijeni';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zadataka promijenjeno',
      few: '$count zadatka promijenjena',
      one: '$count zadatak promijenjen',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Procijenjeno vrijeme';

  @override
  String get tasksNoPlanned => 'Bez procjene';

  @override
  String get tasksSwipePostpone => 'Odgodi';

  @override
  String get tasksSwipeMove => 'Odaberi drugi dan';

  @override
  String get tasksSort => 'Poredaj po';

  @override
  String get tasksSortOwn => 'Moj redoslijed';

  @override
  String get tasksSortDue => 'Rok';

  @override
  String get tasksSortPriority => 'Prioritet';

  @override
  String get tasksSortTitle => 'Naslov';

  @override
  String get tasksSortNewest => 'Prvo najnovije';

  @override
  String get tasksSelect => 'Odaberi zadatke';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Odabrano: $count');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Odaberi sve';

  @override
  String get tasksMove => 'Premjesti';

  @override
  String tasksMovedTo(String day) {
    return 'Novi datum: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zadataka gotovo',
      few: '$count zadatka gotova',
      one: '$count zadatak gotov',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Izbrisati $count zadataka?',
      few: 'Izbrisati $count zadatka?',
      one: 'Izbrisati $count zadatak?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Kasni';

  @override
  String get habitsTitle => 'Navike';

  @override
  String get habitsNew => 'Nova navika';

  @override
  String get habitsEdit => 'Uredi naviku';

  @override
  String get habitsDetail => 'Navika';

  @override
  String habitsProgressToday(String done, String total) {
    return 'Gotovo $done od $total';
  }

  @override
  String get habitsAllDone => 'Sve navike su odrađene. Prekrasno.';

  @override
  String get habitsKeepGoing => 'Jedan mali korak po korak.';

  @override
  String get habitsNoneDue => 'Ništa nije planirano za ovaj dan.';

  @override
  String get habitsEmptyTitle => 'Uzgoji svoju prvu naviku';

  @override
  String get habitsEmptyMessage => 'Odaberi nešto toliko malo da uspije i na najgori dan.';

  @override
  String get habitsFieldName => 'Naziv';

  @override
  String get habitsFieldNameHint => 'Na primjer Pročitaj 10 stranica';

  @override
  String get habitsFieldDescription => 'Zašto je važno';

  @override
  String get habitsFieldDescriptionHint => 'Razlog kojem se vraćaš';

  @override
  String get habitsFieldSchedule => 'Koliko često';

  @override
  String get habitsFieldTarget => 'Puta dnevno';

  @override
  String get habitsFieldUnit => 'Jedinica';

  @override
  String get habitsFieldUnitHint => 'čaše, minute, stranice…';

  @override
  String get habitsReachTarget => 'Dopuni do cilja';

  @override
  String get habitsFocusMinutes => 'Fokus se broji u minutama';

  @override
  String get habitsFocusMinutesDetail =>
      'Sesija fokusa dodaje svoje minute. Inače se broji jednom.';

  @override
  String get habitsFieldStart => 'Datum početka';

  @override
  String get habitsFieldReminder => 'Dnevni podsjetnik';

  @override
  String get habitsFieldColor => 'Boja';

  @override
  String get habitsFieldIcon => 'Ikona';

  @override
  String get habitsScheduleDaily => 'Dnevno';

  @override
  String get habitsScheduleWeekdays => 'Dani';

  @override
  String get habitsSchedulePerWeek => 'Tjedno';

  @override
  String get habitsScheduleInterval => 'Drugo';

  @override
  String get habitsScheduleTimesPerWeek => 'Puta tjedno';

  @override
  String get habitsScheduleEveryDays => 'Razmak u danima';

  @override
  String get habitsLabelDaily => 'Svaki dan';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puta tjedno',
      few: '$count puta tjedno',
      one: '$count put tjedno',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count dana',
      few: 'Svaka $count dana',
      one: 'Svaki $count dan',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'Vikendom';

  @override
  String get habitsLabelWorkdays => 'Radnim danom';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana',
      few: '$count dana',
      one: '$count dan',
      zero: 'Još nema niza',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tjedana',
      few: '$count tjedna',
      one: '$count tjedan',
      zero: 'Još nema niza',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Trenutačni niz';

  @override
  String get habitsStatBest => 'Najbolji niz';

  @override
  String get habitsStatMonth => 'Zadnjih 30 dana';

  @override
  String get habitsStatWeek => 'Ovaj tjedan';

  @override
  String get habitsStatTotal => 'Ukupno';

  @override
  String get habitsHistoryHint => 'Dodirni prošli dan da ga promijeniš.';

  @override
  String get habitsWeeklyChart => 'Uspjeh po tjednima';

  @override
  String get habitsWeeklyChartLabel => 'Postotak uspjeha za svaki od zadnjih tjedana';

  @override
  String habitsMark(String name) {
    return 'Označi kao odrađeno: $name';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: danas $done od $total. Dodaj jedno';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: danas $done od $total. Promijeni broj';
  }

  @override
  String habitsUnmark(String name) {
    return 'Očisti za ovaj dan: $name';
  }

  @override
  String get habitsArchive => 'Arhiviraj';

  @override
  String get habitsRestore => 'Vrati';

  @override
  String get habitsArchived => 'Arhivirane navike';

  @override
  String get habitsArchivedToast => 'Navika je arhivirana';

  @override
  String get habitsRestoredToast => 'Navika je vraćena';

  @override
  String get habitsArchivedEmpty => 'Nema arhiviranih navika';

  @override
  String get habitsArchivedEmptyMessage =>
      'Arhivirane navike ovdje se odmaraju sa svojom poviješću.';

  @override
  String get habitsDeleteTitle => 'Izbrisati ovu naviku?';

  @override
  String get habitsDeleteMessage =>
      'Briše se i cijela njezina povijest. Arhiviraj je ako želiš sačuvati zapise.';

  @override
  String get habitsDone => 'Odrađeno';

  @override
  String get habitsNotDone => 'Nije odrađeno';

  @override
  String habitsWeekOf(String day) {
    return 'Tjedan od $day';
  }

  @override
  String get habitsReorder => 'Promijeni redoslijed';

  @override
  String habitsPausedUntil(String day) {
    return 'Pauzirano do $day';
  }

  @override
  String get habitsPauseTitle => 'Koliko dugo želiš pauzirati?';

  @override
  String get habitsPauseOpen => 'Dok je ne nastavim';

  @override
  String get habitsPauseDetail => 'Tvoj niz ostaje kakav jest';

  @override
  String get goalsTitle => 'Ciljevi';

  @override
  String get goalsNew => 'Novi cilj';

  @override
  String get goalsEdit => 'Uredi cilj';

  @override
  String get goalsDetail => 'Cilj';

  @override
  String get goalsActive => 'Aktivni';

  @override
  String get goalsCompleted => 'Postignuti';

  @override
  String get goalsShortTerm => 'Kratkoročni';

  @override
  String get goalsLongTerm => 'Dugoročni';

  @override
  String get goalsEmptyTitle => 'Imenuj svoj sljedeći vrh';

  @override
  String get goalsEmptyMessage => 'Postavi cilj, podijeli ga na etape i gledaj kako napreduje.';

  @override
  String get goalsEmptyCompletedTitle => 'Tvoja arhiva čeka';

  @override
  String get goalsEmptyCompletedMessage => 'Postignuti ciljevi ostaju ovdje.';

  @override
  String get goalsFieldTitle => 'Naslov';

  @override
  String get goalsFieldTitleHint => 'Na primjer Istrči polumaraton';

  @override
  String get goalsFieldDescription => 'Opis';

  @override
  String get goalsFieldDescriptionHint => 'Što će biti drukčije kad stigneš?';

  @override
  String get goalsFieldHorizon => 'Rok';

  @override
  String get goalsFieldStart => 'Početak';

  @override
  String get goalsFieldEnd => 'Ciljni datum';

  @override
  String get goalsFieldNoEnd => 'Bez kraja';

  @override
  String get goalsFieldTracking => 'Mjeri napredak prema';

  @override
  String get goalsFieldTarget => 'Ciljna vrijednost';

  @override
  String get goalsFieldUnit => 'Jedinica';

  @override
  String get goalsFieldUnitHint => 'km, stranice, …';

  @override
  String get goalsFieldMilestones => 'Etape';

  @override
  String get goalsTrackMilestones => 'Etape';

  @override
  String get goalsTrackTasks => 'Zadaci';

  @override
  String get goalsTrackValue => 'Broj';

  @override
  String get goalsMilestoneHint => 'Dodaj etapu';

  @override
  String get goalsMilestoneRemove => 'Ukloni etapu';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return 'Etape: $done od $total';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return 'Zadaci: $done od $total';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value od $target';
  }

  @override
  String get goalsTargetInvalid => 'Unesi broj veći od nule';

  @override
  String get goalsEndBeforeStart => 'Ciljni datum je prije početka';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Još $days dana',
      few: 'Još $days dana',
      one: 'Još $days dan',
      zero: 'Rok je danas',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dana kašnjenja',
      few: '$days dana kašnjenja',
      one: '$days dan kašnjenja',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Ažuriraj vrijednost';

  @override
  String get goalsCurrentValue => 'Trenutačna vrijednost';

  @override
  String get goalsComplete => 'Dovrši cilj';

  @override
  String get goalsReopen => 'Ponovno otvori cilj';

  @override
  String goalsCompletedOn(String day) {
    return 'Postignuto: $day';
  }

  @override
  String get goalsReadyTitle => 'Uspjelo ti je';

  @override
  String get goalsReadyMessage => 'Sve je gotovo. Dovrši cilj da ostane u tvojoj arhivi.';

  @override
  String get goalsLinkedTasks => 'Povezani zadaci';

  @override
  String get goalsAddTask => 'Dodaj zadatak';

  @override
  String get goalsNoTasks => 'Još nema zadataka. Dodaj sljedeći korak.';

  @override
  String get goalsNoMilestones => 'Još nema etapa. Uredi cilj da ih dodaš.';

  @override
  String get goalsChart => 'Napredak kroz vrijeme';

  @override
  String get goalsDeleteTitle => 'Izbrisati ovaj cilj?';

  @override
  String get goalsDeleteMessage => 'Njegove se etape brišu. Povezani zadaci ostaju.';

  @override
  String get goalsCelebrate => 'Cilj je postignut. Za to treba karaktera.';

  @override
  String get goalsLinkedHabits => 'Povezane navike';

  @override
  String get goalsNoHabits =>
      'Poveži navike kad ih uređuješ i svaki se dovršeni dan broji ovdje.';

  @override
  String get goalsTargetSame => 'Početak i cilj ne mogu biti isti';

  @override
  String get goalsFieldTimes => 'Dovršeni dani do cilja';

  @override
  String get goalsHabitsHint => 'Svaki dan kad dovršiš povezanu naviku broji se kao jedan.';

  @override
  String get goalsFieldStartValue => 'Početna vrijednost';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done od $total dana';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, spustiti na $target';
  }

  @override
  String get notesTitle => 'Bilješke';

  @override
  String get notesNew => 'Nova bilješka';

  @override
  String get notesNewChecklist => 'Novi popis';

  @override
  String get notesActive => 'Bilješke';

  @override
  String get notesFavorites => 'Omiljene';

  @override
  String get notesArchived => 'Arhiva';

  @override
  String get notesSearchHint => 'Traži bilješke i oznake';

  @override
  String get notesPinned => 'Prikvačene';

  @override
  String get notesOthers => 'Sve ostalo';

  @override
  String get notesSortEdited => 'Zadnje uređeno';

  @override
  String get notesEmptyTitle => 'Tiha stranica';

  @override
  String get notesEmptyMessage =>
      'Ideje, popisi i stvari vrijedne čuvanja. Vaelo sprema dok pišeš.';

  @override
  String get notesEmptyFavorites => 'Još nema omiljenih';

  @override
  String get notesEmptyFavoritesMessage => 'Dodirni zvjezdicu u bilješci da ti bude pri ruci.';

  @override
  String get notesEmptyArchive => 'Arhiva je prazna';

  @override
  String get notesEmptyArchiveMessage => 'Spremljene bilješke i dalje možeš pronaći ovdje.';

  @override
  String get notesTitleHint => 'Naslov';

  @override
  String get notesBodyHint => 'Počni pisati…';

  @override
  String get notesItemHint => 'Dodaj stavku';

  @override
  String get notesItemRemove => 'Ukloni stavku';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ukloni $count gotovih stavki',
      few: 'Ukloni $count gotove stavke',
      one: 'Ukloni $count gotovu stavku',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki uklonjeno',
      few: '$count stavke uklonjene',
      one: '$count stavka uklonjena',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Premještaj gotove stavke dolje';

  @override
  String get notesToChecklist => 'Pretvori u popis';

  @override
  String get notesToText => 'Pretvori u tekst';

  @override
  String get notesNowChecklist => 'Bilješka je sada popis';

  @override
  String get notesNowText => 'Popis je sada tekst';

  @override
  String get notesMakeTask => 'Napravi od toga zadatak';

  @override
  String get notesMakeTasks => 'Napravi zadatke od stavki';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zadataka dodano',
      few: '$count zadatka dodana',
      one: '$count zadatak dodan',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Nema otvorenih stavki';

  @override
  String get notesUntitled => 'Bez naslova';

  @override
  String notesEditedAt(String when) {
    return 'Uređeno: $when';
  }

  @override
  String get notesSaving => 'Spremanje…';

  @override
  String get notesPin => 'Prikvači';

  @override
  String get notesUnpin => 'Otkvači';

  @override
  String get notesFavorite => 'Dodaj u omiljene';

  @override
  String get notesUnfavorite => 'Ukloni iz omiljenih';

  @override
  String get notesArchive => 'Arhiviraj';

  @override
  String get notesUnarchive => 'Vrati iz arhive';

  @override
  String get notesArchivedToast => 'Bilješka je arhivirana';

  @override
  String get notesRestoredToast => 'Bilješka je vraćena';

  @override
  String get notesDetails => 'Detalji';

  @override
  String get notesColor => 'Boja';

  @override
  String get notesNoColor => 'Bez boje';

  @override
  String get notesDeleteTitle => 'Izbrisati ovu bilješku?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done od $total';
  }

  @override
  String get notesFormatBold => 'Podebljano';

  @override
  String get notesFormatItalic => 'Kurziv';

  @override
  String get notesFormatUnderline => 'Podcrtano';

  @override
  String get notesFormatStrike => 'Precrtano';

  @override
  String get notesFormatHighlight => 'Istaknuto';

  @override
  String get notesFormatHeading => 'Naslov';

  @override
  String get notesFormatBullets => 'Popis s točkama';

  @override
  String get notesSaveAs => 'Spremi kao datoteku';

  @override
  String get notesPhotosAdd => 'Dodaj fotografije';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Fotografija $number od $count';
  }

  @override
  String get notesPhotoRemoved => 'Fotografija je izbrisana';

  @override
  String photosFull(String count) {
    return 'Ovdje stane najviše $count fotografija';
  }

  @override
  String get notesPhotosFailed => 'Fotografije se nisu mogle dodati';

  @override
  String get notesFormatQuote => 'Citat';

  @override
  String get financeTitle => 'Novac';

  @override
  String get financeAdd => 'Novi unos';

  @override
  String get financeEdit => 'Uredi unos';

  @override
  String get financeNet => 'Preostalo ovaj mjesec';

  @override
  String get financeNetPast => 'Preostalo';

  @override
  String get financeIncome => 'Prihod';

  @override
  String get financeExpense => 'Trošak';

  @override
  String get financeExpenses => 'Troškovi';

  @override
  String get financeIncomes => 'Prihodi';

  @override
  String get financeOverallBudget => 'Cijeli mjesec';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return 'Potrošeno $spent od $budget';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'Preostalo $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Uključuje $amount od prošlog mjeseca';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Uključuje $amount od ranijih mjeseci';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount iznad proračuna';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name: mjesečni proračun premašen za $amount.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name: proračun je skoro potrošen. Preostalo $amount.';
  }

  @override
  String get financeBudgets => 'Proračuni';

  @override
  String get financeBudgetsEdit => 'Uredi';

  @override
  String get financeBudgetsEmpty =>
      'Postavi mjesečni limit i Vaelo će ti reći kad postane tijesno.';

  @override
  String get financeBudgetsSet => 'Postavi proračune';

  @override
  String get financeBudgetsIntro =>
      'Limiti vrijede za svaki mjesec. Ostavi polje prazno ako ne želiš limit.';

  @override
  String get financeMonthStart => 'Mjesec počinje';

  @override
  String get financeMonthStartDetail =>
      'Na primjer na dan plaće. Svi iznosi u mjesecu računaju se od njega.';

  @override
  String get financeCarryOver => 'Prenesi ostatak';

  @override
  String get financeCarryOverDetail =>
      'Što je prošli mjesec ostalo od proračuna, dodaje se ovom mjesecu.';

  @override
  String get financeCarryLast => 'Samo od prošlog mjeseca';

  @override
  String get financeCarryAll => 'Zbraja se svaki mjesec';

  @override
  String financeBudgetField(String name) {
    return 'Mjesečni limit: $name';
  }

  @override
  String get financeBudgetRemove => 'Ukloni limit';

  @override
  String get financeNoLimit => 'Bez limita';

  @override
  String get financeCategories => 'Kamo je otišlo';

  @override
  String get financeOther => 'Ostalo';

  @override
  String get financeTrend => 'Potrošnja po mjesecima';

  @override
  String get financeRecent => 'Nedavni unosi';

  @override
  String get financeHistory => 'Povijest';

  @override
  String get financeHistorySearch => 'Traži u opisima';

  @override
  String get financeEmptyTitle => 'Čist početak';

  @override
  String get financeEmptyMessage => 'Dodaj što ulazi i što izlazi. Mjesec se zbraja sam.';

  @override
  String get financeFieldAmount => 'Iznos';

  @override
  String get financeAmountInvalid => 'Unesi iznos veći od nule';

  @override
  String get financeFieldDescription => 'Opis';

  @override
  String get financeFieldDescriptionHint => 'Za što je to bilo?';

  @override
  String get financeFieldDay => 'Datum';

  @override
  String get financeFieldStarred => 'Važno';

  @override
  String get financeFieldStarredDetail => 'Vidi se i na tvojoj crti života';

  @override
  String get financeFromSubscription => 'Upisano iz pretplate';

  @override
  String get financeDeleteTitle => 'Izbrisati ovaj unos?';

  @override
  String get financeDeleteMessage => 'Nestaje iz svih zbrojeva.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Obnove koje još dolaze ovaj mjesec: $amount';
  }

  @override
  String get entryPartAdd => 'Izdvoji dio';

  @override
  String get entryPartAddDetail => 'Na primjer sapun među namirnicama';

  @override
  String get entryPartsTooMuch => 'Dijelovi su veći od iznosa';

  @override
  String get entryReceipt => 'Račun';

  @override
  String get rulesTitle => 'Pravila kategorija';

  @override
  String get rulesIntro => 'Plaćanja iz tvoje banke s ovim riječima sama dobivaju kategoriju.';

  @override
  String get rulesNew => 'Novo pravilo';

  @override
  String get rulesWords => 'Riječi u plaćanju';

  @override
  String get rulesWordsHint => 'Na primjer naziv trgovine';

  @override
  String get rangeAny => 'Bilo kada';

  @override
  String get rangeOwn => 'Odaberi dane';

  @override
  String get rangeFirst => 'Prvi dan';

  @override
  String get rangeLast => 'Zadnji dan';

  @override
  String get accountsTitle => 'Računi';

  @override
  String get accountsField => 'Račun';

  @override
  String get accountsNone => 'Bez računa';

  @override
  String get accountsNew => 'Novi račun';

  @override
  String get accountsEdit => 'Uredi račun';

  @override
  String get accountsTotal => 'Svi računi zajedno';

  @override
  String get accountsBalance => 'Stanje';

  @override
  String get accountsEmptyTitle => 'Gdje je tvoj novac';

  @override
  String get accountsEmptyMessage =>
      'Dodaj bankovne račune, kartice i gotovinu da vidiš koliko je na njima.';

  @override
  String get accountsNameHint => 'Na primjer Tekući račun';

  @override
  String get accountsOpening => 'Koliko je bilo na početku';

  @override
  String get accountsOpeningDetail => 'Prije prvog unosa koji dodaš u aplikaciju Vaelo.';

  @override
  String get accountsHas => 'Novac';

  @override
  String get accountsOwes => 'Dug';

  @override
  String get accountsGone => 'Izbrisani račun';

  @override
  String get accountsNoMoves =>
      'Ovdje se prikazuje što odlazi s ovog računa ili dolazi na njega.';

  @override
  String get accountsDeleteTitle => 'Izbrisati ovaj račun?';

  @override
  String get accountsDeleteMessage =>
      'Njegovi unosi ostaju, ali više ne pripadaju nijednom računu.';

  @override
  String get transfersTitle => 'Prijenosi';

  @override
  String get transferNew => 'Prenesi novac';

  @override
  String get transferEdit => 'Uredi prijenos';

  @override
  String get transferFrom => 'S računa';

  @override
  String get transferTo => 'Na račun';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return 'S računa $name';
  }

  @override
  String transferToName(String name) {
    return 'Na račun $name';
  }

  @override
  String get transferSame => 'Odaberi dva različita računa';

  @override
  String get transferNote => 'Prijenos se ne broji ni kao prihod ni kao trošak.';

  @override
  String get transferDeleteTitle => 'Izbrisati ovaj prijenos?';

  @override
  String get statementTitle => 'Bankovni izvadak';

  @override
  String get statementImport => 'Uvezi bankovni izvadak';

  @override
  String get statementImportDetail =>
      'Dodaje plaćanja iz datoteke tvoje banke: CSV, OFX, QIF, CAMT ili MT940';

  @override
  String get statementEmpty =>
      'Nema pronađenih plaćanja. Odaberi datoteku CSV, OFX, QIF, CAMT ili MT940 svoje banke.';

  @override
  String get statementNothing => 'Nema plaćanja s ovim stupcima';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count novih plaćanja',
      few: '$count nova plaćanja',
      one: '$count novo plaćanje',
      zero: 'Nema novih plaćanja',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plaćanja već je u aplikaciji Vaelo i preskače se.',
      few: '$count plaćanja već su u aplikaciji Vaelo i preskaču se.',
      one: '$count plaćanje već je u aplikaciji Vaelo i preskače se.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plaćanja dodano',
      few: '$count plaćanja dodana',
      one: '$count plaćanje dodano',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Stupci u datoteci';

  @override
  String statementColumn(String number) {
    return 'Stupac $number';
  }

  @override
  String get statementOrder => 'Redoslijed u datumu';

  @override
  String get statementDayFirst => 'Dan, pa mjesec';

  @override
  String get statementMonthFirst => 'Mjesec, pa dan';

  @override
  String get statementIncome => 'Zaseban stupac za prihode';

  @override
  String get statementPlus => 'Iznosi bez minusa';

  @override
  String get subsTitle => 'Pretplate';

  @override
  String get subsNew => 'Nova pretplata';

  @override
  String get subsEdit => 'Uredi pretplatu';

  @override
  String get subsPerMonth => 'Mjesečno';

  @override
  String get subsPerYear => 'Godišnje';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktivnih pretplata',
      few: '$count aktivne pretplate',
      one: '$count aktivna pretplata',
      zero: 'Nema aktivnih pretplata',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Sljedeća: $name, $day';
  }

  @override
  String get subsUpcoming => 'Uskoro';

  @override
  String get subsPaused => 'Pauzirano';

  @override
  String get subsOver => 'Završeno';

  @override
  String subsInstalment(String number, String total) {
    return '$number od $total';
  }

  @override
  String get subsEmptyTitle => 'Još se ništa ne obnavlja';

  @override
  String get subsEmptyMessage =>
      'Dodaj što redovito plaćaš. Svaka se obnova na svoj dan upisuje kao jedan trošak.';

  @override
  String get subsFieldName => 'Naziv';

  @override
  String get subsFieldNameHint => 'Na primjer Glazbena usluga';

  @override
  String get subsFieldCycle => 'Razdoblje plaćanja';

  @override
  String get subsWeekly => 'Tjedno';

  @override
  String get subsMonthly => 'Mjesečno';

  @override
  String get subsQuarterly => 'Tromjesečno';

  @override
  String get subsYearly => 'Godišnje';

  @override
  String get subsPerWeekShort => '/ tjedan';

  @override
  String get subsPerMonthShort => '/ mjesec';

  @override
  String get subsPerQuarterShort => '/ tromjesečje';

  @override
  String get subsPerYearShort => '/ godina';

  @override
  String get subsFieldStart => 'Prvo plaćanje';

  @override
  String get subsFieldStartDetail => 'Obnove prije današnjeg dana ne upisuju se';

  @override
  String get subsFieldNote => 'Bilješka';

  @override
  String get subsFieldNoteHint => 'Paket, račun ili kako otkazati';

  @override
  String get subsReminderDay => 'Istog dana';

  @override
  String get subsPause => 'Pauziraj';

  @override
  String get subsResume => 'Nastavi';

  @override
  String get subsPausedToast => 'Pauzirano. Nema obnova dok je ne nastaviš.';

  @override
  String get subsResumedToast => 'Nastavljeno';

  @override
  String get subsDeleteTitle => 'Izbrisati ovu pretplatu?';

  @override
  String get subsDeleteMessage => 'Već upisana plaćanja ostaju u povijesti.';

  @override
  String subsRenews(String day) {
    return 'Obnavlja se: $day';
  }

  @override
  String get subsBookedOnce => 'Obnove se same dodaju u troškove, točno jednom.';

  @override
  String get subsIncome => 'Redoviti prihod';

  @override
  String get subsIncomeNew => 'Novi redoviti prihod';

  @override
  String get subsIncomeEdit => 'Uredi redoviti prihod';

  @override
  String subsIncomeNext(String day) {
    return 'Sljedeća uplata: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Izbrisati ovaj redoviti prihod?';

  @override
  String get calendarTitle => 'Kalendar';

  @override
  String get calendarMonth => 'Mjesec';

  @override
  String get calendarWeek => 'Tjedan';

  @override
  String get calendarDay => 'Dan';

  @override
  String get calendarPreviousDay => 'Prethodni dan';

  @override
  String get calendarNextDay => 'Sljedeći dan';

  @override
  String get calendarNewEvent => 'Novi događaj';

  @override
  String get calendarEditEvent => 'Uredi događaj';

  @override
  String get calendarToday => 'Idi na danas';

  @override
  String get calendarEvents => 'Događaji';

  @override
  String get calendarFilterTasks => 'Zadaci';

  @override
  String get calendarFilterHabits => 'Navike';

  @override
  String get calendarFilterGoals => 'Ciljevi';

  @override
  String get calendarFilterMoney => 'Obnove';

  @override
  String get calendarNothing => 'Ništa u planu';

  @override
  String get calendarNothingMessage => 'Slobodan dan. Uživaj u njemu ili ga ispuni.';

  @override
  String get calendarUpcoming => 'Nadolazeći događaji';

  @override
  String get calendarNoUpcoming => 'Nema događaja u sljedećih 60 dana.';

  @override
  String get calendarFieldTitle => 'Naslov';

  @override
  String get calendarFieldTitleHint => 'Što se događa?';

  @override
  String get calendarFieldAllDay => 'Cijeli dan';

  @override
  String get calendarFieldStarts => 'Početak';

  @override
  String get calendarFieldEnds => 'Kraj';

  @override
  String get calendarFieldLocation => 'Mjesto';

  @override
  String get calendarFieldLocationHint => 'Gdje?';

  @override
  String get calendarFieldNotes => 'Bilješke';

  @override
  String get calendarFieldNotesHint => 'Nešto za zapamtiti';

  @override
  String get calendarEndInvalid => 'Kraj je prije početka';

  @override
  String get calendarDeleteTitle => 'Izbrisati ovaj događaj?';

  @override
  String get calendarDeleteMessage => 'Događaj i njegov podsjetnik uklanjaju se.';

  @override
  String get calendarGoalDue => 'Ciljni datum';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Etapa cilja $goal';
  }

  @override
  String get calendarHabitDone => 'Odrađeno';

  @override
  String get calendarRenewal => 'Obnova pretplate';

  @override
  String get calendarPreviousWeek => 'Prethodni tjedan';

  @override
  String get calendarNextWeek => 'Sljedeći tjedan';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki',
      few: '$count stavke',
      one: '$count stavka',
      zero: 'ništa u planu',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'do $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Samo $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day i kasnije';
  }

  @override
  String get calendarDeleteAll => 'Svi datumi';

  @override
  String get calendarFieldUntil => 'Ponavljaj do';

  @override
  String get calendarSaveTitle => 'Što treba promijeniti?';

  @override
  String get focusTitle => 'Fokus';

  @override
  String get focusToday => 'Današnji fokus';

  @override
  String focusGoalOf(String goal) {
    return 'cilj: $goal';
  }

  @override
  String get focusStart => 'Počni';

  @override
  String get focusPhaseFocus => 'Fokus';

  @override
  String get focusPhaseShortBreak => 'Kratka pauza';

  @override
  String get focusPhaseLongBreak => 'Duga pauza';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Krug $round od $rounds';
  }

  @override
  String get focusPause => 'Pauziraj';

  @override
  String get focusResume => 'Nastavi';

  @override
  String get focusFinish => 'Završi sada';

  @override
  String get focusSkipBreak => 'Preskoči pauzu';

  @override
  String get focusFinishTitle => 'Završiti ovu sesiju?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Dosadašnje vrijeme fokusa ostaje spremljeno: $minutes.';
  }

  @override
  String get focusFinishShortMessage => 'Prošlo je manje od minute, pa se ništa ne bilježi.';

  @override
  String get focusPausedState => 'Pauzirano';

  @override
  String get focusReturn => 'Otvori sesiju';

  @override
  String focusEndsAt(String time) {
    return 'Završava u $time';
  }

  @override
  String focusSince(String time) {
    return 'Od $time';
  }

  @override
  String get focusPlanTitle => 'Ritam';

  @override
  String get focusPlanEdit => 'Prilagodi ritam';

  @override
  String get focusFieldLength => 'Fokus';

  @override
  String get focusFieldShortBreak => 'Kratka pauza';

  @override
  String get focusFieldLongBreak => 'Duga pauza';

  @override
  String get focusFieldRounds => 'Krugova prije duge pauze';

  @override
  String get focusFieldGoal => 'Dnevni cilj';

  @override
  String get focusOpenEnded => 'Štoperica';

  @override
  String get focusOpenEndedDetail => 'Broji dok ne završiš';

  @override
  String get focusPresets => 'Tvoji ritmovi';

  @override
  String get focusPresetName => 'Spremi ovaj ritam kao…';

  @override
  String get focusAutoStart => 'Nastavi samo od sebe';

  @override
  String get focusAutoStartDetail => 'Pauze i krugovi slijede bez dodira dok je Vaelo otvoren';

  @override
  String get focusKeepAwake => 'Ne gasi zaslon';

  @override
  String get focusKeepAwakeDetail => 'Dok mjerač radi na zaslonu';

  @override
  String get focusTask => 'Radiš na';

  @override
  String get focusTaskNone => 'Ništa određeno';

  @override
  String get focusTaskPick => 'Na čemu ćeš raditi?';

  @override
  String get focusDoneTitle => 'Bravo';

  @override
  String focusDoneMessage(String time) {
    return '$time potpune pažnje.';
  }

  @override
  String get focusBreakDoneTitle => 'Je li lakše?';

  @override
  String get focusBreakDoneMessage => 'Pauza je gotova. Kreni kad ti odgovara.';

  @override
  String get focusStartShortBreak => 'Počni kratku pauzu';

  @override
  String get focusStartLongBreak => 'Počni dugu pauzu';

  @override
  String get focusStartNext => 'Počni sljedeći krug';

  @override
  String get focusLeave => 'Dosta za sada';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Ovaj tjedan';

  @override
  String get focusGoalLine => 'Cilj';

  @override
  String get focusHistory => 'Povijest sesija';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesija',
      few: '$count sesije',
      one: '$count sesija',
      zero: 'Nema sesija',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Dodaj sesiju';

  @override
  String get focusSessionEdit => 'Uredi sesiju';

  @override
  String get focusSessionLength => 'Vrijeme fokusa';

  @override
  String get focusSessionAhead => 'Ova bi sesija završila u budućnosti';

  @override
  String get focusAverage => 'Prosjek po aktivnom danu';

  @override
  String get focusBestDay => 'Najbolji dan';

  @override
  String get focusSessionFull => 'Dovršena';

  @override
  String get focusSessionPart => 'Završena ranije';

  @override
  String get focusDeleteTitle => 'Izbrisati ovu sesiju?';

  @override
  String get focusDeleteMessage => 'Njezino vrijeme i XP uklanjaju se.';

  @override
  String get focusEmptyTitle => 'Prostor za misli';

  @override
  String get focusEmptyMessage => 'Odaberi jednu stvar, pokreni mjerač i neka ostalo pričeka.';

  @override
  String get focusExactTitle => 'Neka mjerač zazvoni na vrijeme';

  @override
  String get focusExactMessage =>
      'Android može odgoditi završni signal ako Vaelo ne smije postavljati točne alarme.';

  @override
  String get focusExactAllow => 'Dopusti';

  @override
  String get focusMinimize => 'Smanji';

  @override
  String get journalTitle => 'Dnevnik';

  @override
  String get journalToday => 'Kakav je bio dan?';

  @override
  String get journalWrite => 'Zapiši današnji dan';

  @override
  String get journalContinue => 'Nastavi današnji zapis';

  @override
  String get journalSearch => 'Traži u zapisima';

  @override
  String get journalMoodQuestion => 'Kako si?';

  @override
  String get journalMoodRough => 'Loše';

  @override
  String get journalMoodLow => 'Tužno';

  @override
  String get journalMoodSteady => 'Mirno';

  @override
  String get journalMoodGood => 'Dobro';

  @override
  String get journalMoodRadiant => 'Odlično';

  @override
  String get journalHighlight => 'Najljepši trenutak dana';

  @override
  String get journalHighlightHint => 'I sitnica se broji';

  @override
  String get journalRating => 'Kakav je dan bio u cjelini?';

  @override
  String journalRatingValue(String rating) {
    return '$rating od 10';
  }

  @override
  String get journalQuestions => 'Tri pitanja';

  @override
  String get journalOwnQuestions => 'Tvoja vlastita pitanja';

  @override
  String get journalOwnIntro => 'Dnevnik ih postavlja svaki dan.';

  @override
  String get journalQuestionNew => 'Novo pitanje';

  @override
  String get journalQuestionEdit => 'Uredi pitanje';

  @override
  String get journalQuestionHint => 'Na primjer: Što me nasmijalo?';

  @override
  String get journalQuestionDrop => 'Prestani pitati';

  @override
  String get journalQuestionsAside => 'Više se ne pita';

  @override
  String get journalQuestionAgain => 'Pitaj ponovno';

  @override
  String get journalVaeloQuestions => 'Pitanja iz Vaela';

  @override
  String get journalVaeloQuestionsDetail => 'Tri svaki dan, uvijek druga';

  @override
  String get journalAnswerHint => 'Tvoj odgovor';

  @override
  String get journalReflection => 'Još nešto na umu?';

  @override
  String get journalReflectionHint => 'Piši slobodno. Ovo ostaje na tvom uređaju.';

  @override
  String get journalPromptGrateful => 'Na čemu danas osjećaš zahvalnost?';

  @override
  String get journalPromptLearned => 'Što te današnji dan naučio?';

  @override
  String get journalPromptProud => 'Na što danas osjećaš ponos?';

  @override
  String get journalPromptChallenge => 'Što je bilo teško i kako si to riješiš?';

  @override
  String get journalPromptEnergy => 'Što ti je dalo snagu, a što ju je uzelo?';

  @override
  String get journalPromptKindness => 'Tko je bio dobar prema tebi ili kome pomažeš?';

  @override
  String get journalPromptDifferently => 'Što bi sljedeći put drukčije?';

  @override
  String get journalPromptLookingForward => 'Čemu se veseliš?';

  @override
  String get journalPromptLetGo => 'Što večeras možeš pustiti?';

  @override
  String get journalEmptyTitle => 'Tvoja priča počinje ovdje';

  @override
  String get journalEmptyMessage =>
      'Nekoliko iskrenih redaka dnevno. Šifrirano i samo na ovom uređaju.';

  @override
  String get journalEntries => 'Zapisi';

  @override
  String get journalMonthEmpty => 'Nema zapisa u ovom mjesecu.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dana zaredom',
      few: '$days dana zaredom',
      one: '$days dan zaredom',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Izbrisati ovaj zapis?';

  @override
  String get journalNoWords => 'Samo raspoloženje';

  @override
  String get journalPrivate => 'Privatno. Nikad ne napušta ovaj uređaj.';

  @override
  String get journalFuture => 'Ovaj dan još nije došao.';

  @override
  String get reviewTitle => 'Tjedni pregled';

  @override
  String get reviewScore => 'Rezultat tjedna';

  @override
  String reviewScoreUp(String points) {
    return '$points bodova više nego tjedan prije';
  }

  @override
  String reviewScoreDown(String points) {
    return '$points bodova manje nego tjedan prije';
  }

  @override
  String get reviewScoreSame => 'Isto kao tjedan prije';

  @override
  String get reviewScoreNone =>
      'Još nema dovoljno podataka. Rezultat se pojavi kad počneš planirati, bilježiti ili se fokusirati.';

  @override
  String get reviewCompleted => 'Dovršeno';

  @override
  String get reviewPostponed => 'Odgođeno';

  @override
  String get reviewHabitRate => 'Navike';

  @override
  String get reviewFocusTime => 'Vrijeme fokusa';

  @override
  String get reviewCompletedTasks => 'Što je napravljeno';

  @override
  String get reviewPostponedTasks => 'Što je pomaknuto dalje';

  @override
  String get reviewNoCompleted => 'Ovaj tjedan nema dovršenih zadataka.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'i još $count');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Navike';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done od $expected';
  }

  @override
  String get reviewGoals => 'Ciljevi u pokretu';

  @override
  String reviewGoalChange(String before, String after) {
    return 'S $before na $after';
  }

  @override
  String get reviewNoGoals => 'Nijedan se cilj ovaj tjedan nije pomaknuo.';

  @override
  String get reviewMoney => 'Novac';

  @override
  String get reviewMoneyNet => 'Preostalo';

  @override
  String get reviewMood => 'Prosječno raspoloženje';

  @override
  String get reviewNotes => 'Tvoje bilješke';

  @override
  String get reviewWins => 'Što je prošlo dobro?';

  @override
  String get reviewWinsHint => 'Pobjede, velike i male';

  @override
  String get reviewLessons => 'Što nosiš sa sobom?';

  @override
  String get reviewLessonsHint => 'Nešto za zadržati, promijeniti ili prestati';

  @override
  String get reviewIntentions => 'Namjere za ovaj tjedan';

  @override
  String get reviewNextIntentions => 'Postavi za sljedeći tjedan';

  @override
  String get reviewIntentionHint => 'Jedna stvar koja je važna';

  @override
  String get reviewIntentionRemove => 'Ukloni namjeru';

  @override
  String get reviewIntention => 'Namjera';

  @override
  String get reviewNoIntentions => 'Ništa nije postavljeno za ovaj tjedan.';

  @override
  String get achTitle => 'Postignuća';

  @override
  String achLevel(String level) {
    return 'Razina $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP do razine $level';
  }

  @override
  String get achBadges => 'Značke';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked od $total';
  }

  @override
  String get achGroupTasks => 'Obavljene stvari';

  @override
  String get achGroupHabits => 'Navike';

  @override
  String get achGroupFocus => 'Fokus';

  @override
  String get achGroupGoals => 'Ciljevi';

  @override
  String get achGroupReflection => 'Promišljanje';

  @override
  String get achGroupConsistency => 'Dosljednost';

  @override
  String achProgress(String value, String target) {
    return '$value od $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Osvojeno: $day';
  }

  @override
  String get achLocked => 'Još nije osvojeno';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Svjetovi boja';

  @override
  String get achRewardsMessage => 'Nove razine otključavaju nove boje za cijelu aplikaciju.';

  @override
  String achRewardLocked(String level) {
    return 'Od razine $level';
  }

  @override
  String get achRewardApplied => 'U upotrebi';

  @override
  String get achHistory => 'Povijest XP';

  @override
  String get achHistoryEmpty => 'XP se pojavi ovdje čim nešto dovršiš.';

  @override
  String get achXpWeek => 'XP u zadnjih 7 dana';

  @override
  String get achSourceTask => 'Zadatak dovršen';

  @override
  String get achSourceHabit => 'Navika odrađena';

  @override
  String get achSourceFocus => 'Sesija fokusa';

  @override
  String get achSourceGoal => 'Cilj postignut';

  @override
  String get achSourceMilestone => 'Etapa postignuta';

  @override
  String get achSourceJournal => 'Zapis u dnevniku';

  @override
  String get achSourceReview => 'Tjedni pregled';

  @override
  String get achSourceAchievement => 'Značka osvojena';

  @override
  String get achUnlockedTitle => 'Značka osvojena';

  @override
  String achLevelUpTitle(String level) {
    return 'Razina $level';
  }

  @override
  String get achLevelUpMessage => 'Tvoj se ustrajan rad vidi.';

  @override
  String achLevelUpReward(String name) {
    return '$name je sada dostupno u Svjetovima boja.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Osvojeno $count znački',
      few: 'Osvojene $count značke',
      one: 'Osvojena $count značka',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Bilo je posla. Sve su u Postignućima.';

  @override
  String get achContinue => 'Nastavi';

  @override
  String get achView => 'Prikaži sve';

  @override
  String get auraDawn => 'Zora';

  @override
  String get auraTide => 'Plima';

  @override
  String get auraPolar => 'Polarna';

  @override
  String get auraRosewood => 'Palisander';

  @override
  String get auraMeadow => 'Livada';

  @override
  String get auraTwilight => 'Sumrak';

  @override
  String get auraSolar => 'Sunce';

  @override
  String get badgeFirstStep => 'Prvi korak';

  @override
  String get badgeFirstStepInfo => 'Dovrši prvi zadatak';

  @override
  String get badgeSteadyHands => 'Sigurna ruka';

  @override
  String get badgeSteadyHandsInfo => 'Dovrši 25 zadataka';

  @override
  String get badgeCentury => 'Stotka';

  @override
  String get badgeCenturyInfo => 'Dovrši 100 zadataka';

  @override
  String get badgeUnstoppable => 'Nezaustavljivo';

  @override
  String get badgeUnstoppableInfo => 'Dovrši 500 zadataka';

  @override
  String get badgeEyeOnTheBall => 'Oko na cilju';

  @override
  String get badgeEyeOnTheBallInfo => 'Dovrši 20 zadataka visokog prioriteta';

  @override
  String get badgeThreeInARow => 'Tri zaredom';

  @override
  String get badgeThreeInARowInfo => 'Dovrši zadatak 3 dana zaredom';

  @override
  String get badgeWeekOfWins => 'Tjedan pobjeda';

  @override
  String get badgeWeekOfWinsInfo => 'Dovrši zadatak 7 dana zaredom';

  @override
  String get badgeMonthOfWins => 'Mjesec pobjeda';

  @override
  String get badgeMonthOfWinsInfo => 'Dovrši zadatak 30 dana zaredom';

  @override
  String get badgeSeedPlanted => 'Posijano sjeme';

  @override
  String get badgeSeedPlantedInfo => 'Prvi put označi naviku';

  @override
  String get badgeWeekStreak => 'Ritam';

  @override
  String get badgeWeekStreakInfo => 'Dosegni niz od 7 s navikom';

  @override
  String get badgeTakingRoot => 'Pušta korijenje';

  @override
  String get badgeTakingRootInfo => 'Dosegni niz od 21 s navikom';

  @override
  String get badgeSecondNature => 'Druga priroda';

  @override
  String get badgeSecondNatureInfo => 'Dosegni niz od 66 s navikom';

  @override
  String get badgeHundredCheckIns => 'Sto puta';

  @override
  String get badgeHundredCheckInsInfo => 'Označi navike 100 puta';

  @override
  String get badgeDeepBreath => 'Dubok dah';

  @override
  String get badgeDeepBreathInfo => 'Dovrši prvu sesiju fokusa';

  @override
  String get badgeInTheZone => 'U zanosu';

  @override
  String get badgeInTheZoneInfo => 'Fokusiraj se 2 sata u jednom danu';

  @override
  String get badgeTenHours => 'Deset sati dubine';

  @override
  String get badgeTenHoursInfo => 'Fokusiraj se ukupno 10 sati';

  @override
  String get badgeFiftyHours => 'Majstorstvo tišine';

  @override
  String get badgeFiftyHoursInfo => 'Fokusiraj se ukupno 50 sati';

  @override
  String get badgeFirstMilestone => 'Na karti';

  @override
  String get badgeFirstMilestoneInfo => 'Dosegni prvu etapu';

  @override
  String get badgeSummit => 'Vrh';

  @override
  String get badgeSummitInfo => 'Postigni cilj';

  @override
  String get badgeMountainRange => 'Planinski lanac';

  @override
  String get badgeMountainRangeInfo => 'Postigni 5 ciljeva';

  @override
  String get badgeDearDiary => 'Dragi dnevniče';

  @override
  String get badgeDearDiaryInfo => 'Napiši prvi zapis u dnevnik';

  @override
  String get badgeHonestWeek => 'Iskren tjedan';

  @override
  String get badgeHonestWeekInfo => 'Piši dnevnik 7 dana zaredom';

  @override
  String get badgePenInHand => 'Olovka u ruci';

  @override
  String get badgePenInHandInfo => 'Napiši 25 bilješki';

  @override
  String get badgeLookingBack => 'Pogled unatrag';

  @override
  String get badgeLookingBackInfo => 'Napiši prvi tjedni pregled';

  @override
  String get badgeFourSundays => 'Četiri nedjelje';

  @override
  String get badgeFourSundaysInfo => 'Napiši 4 tjedna pregleda';

  @override
  String get badgeLevelFive => 'U usponu';

  @override
  String get badgeLevelFiveInfo => 'Dosegni razinu 5';

  @override
  String get badgeLevelTen => 'Točno u podne';

  @override
  String get badgeLevelTenInfo => 'Dosegni razinu 10';

  @override
  String get badgeSaveTheDate => 'Datum zapisan';

  @override
  String get badgeSaveTheDateInfo => 'Dodaj prvi događaj u kalendar';

  @override
  String get badgeWellPlanned => 'Dobro isplanirano';

  @override
  String get badgeWellPlannedInfo => 'Dodaj 25 događaja u kalendar';

  @override
  String get badgeEveryCoin => 'Svaki cent se broji';

  @override
  String get badgeEveryCoinInfo => 'Zapiši prvi prihod ili trošak';

  @override
  String get badgeClearView => 'Jasan pregled';

  @override
  String get badgeClearViewInfo => 'Zapiši prihode ili troškove u 30 različitih dana';

  @override
  String get badgeInThePlus => 'U plusu';

  @override
  String get badgeInThePlusInfo => 'Završi mjesec s više prihoda nego troškova';

  @override
  String get timelineTitle => 'Crta života';

  @override
  String get timelineTasks => 'Zadaci';

  @override
  String get timelineHabits => 'Navike';

  @override
  String get timelineGoals => 'Ciljevi';

  @override
  String get timelineFocus => 'Fokus';

  @override
  String get timelineJournal => 'Dnevnik';

  @override
  String get timelineNotes => 'Bilješke';

  @override
  String get timelineMoney => 'Novac';

  @override
  String get timelineBadges => 'Značke';

  @override
  String get timelineTaskDone => 'Dovršen zadatak';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Dosegnut niz od $days dana',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Dosegnuta etapa';

  @override
  String get timelineGoal => 'Postignut cilj';

  @override
  String timelineFocused(String time) {
    return 'Fokus: $time';
  }

  @override
  String get timelineJournalWritten => 'Zapis u dnevniku';

  @override
  String get timelineNoteWritten => 'Napisana bilješka';

  @override
  String get timelineEvent => 'Događaj';

  @override
  String get timelineReview => 'Osvrt na tjedan';

  @override
  String timelineMoneyIn(String amount) {
    return 'Primljeno $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Potrošeno $amount';
  }

  @override
  String get timelineBadge => 'Osvojena značka';

  @override
  String get timelineEmptyTitle => 'Tvoja crta počinje danas';

  @override
  String get timelineEmptyMessage =>
      'Ovdje se skupljaju dovršeni zadaci, nizovi, bilješke i etape.';

  @override
  String get timelineAllTime => 'Cijelo vrijeme';

  @override
  String get statsTitle => 'Statistika';

  @override
  String get statsDay => 'Dan';

  @override
  String get statsWeek => 'Tjedan';

  @override
  String get statsMonth => 'Mjesec';

  @override
  String get statsYear => 'Godina';

  @override
  String statsYearTitle(String year) {
    return 'Tvoja $year.';
  }

  @override
  String get statsYearBest => 'Najjači mjesec';

  @override
  String get statsYearHabit => 'Najustrajnija navika';

  @override
  String get statsScore => 'Produktivnost';

  @override
  String get statsScoreInfo => 'Kako rezultat radi';

  @override
  String get statsScoreExplain =>
      'Rezultat važe dovršene zadatke (40), odrađene navike (30), fokus u odnosu na tvoj cilj (20) i dane s dnevnikom (10). Ono što ne koristiš ne računa se, pa nikad ne snižava rezultat.';

  @override
  String get statsNoData => 'Ništa nije zabilježeno u ovom razdoblju';

  @override
  String get statsNoDataMessage => 'Isplaniraj zadatak, označi naviku ili se malo fokusiraj.';

  @override
  String get statsGrowth => 'Rast kroz vrijeme';

  @override
  String get statsTasks => 'Zadaci';

  @override
  String get statsTaskRate => 'Udio dovršenih';

  @override
  String get statsTasksDone => 'Dovršeno po danu';

  @override
  String get statsTasksDoneMonth => 'Dovršeno po mjesecu';

  @override
  String statsDoneOf(String done, String total) {
    return 'Gotovo $done od $total';
  }

  @override
  String get statsHabits => 'Navike';

  @override
  String get statsHabitRate => 'Postotak uspjeha';

  @override
  String statsHabitDone(String done, String expected) {
    return 'Odrađeno $done od $expected';
  }

  @override
  String get statsFocus => 'Fokus';

  @override
  String get statsFocusPerDay => 'Fokus po danu';

  @override
  String get statsFocusPerMonth => 'Fokus po mjesecu';

  @override
  String get statsGoals => 'Napredak ciljeva';

  @override
  String get statsMoney => 'Novac';

  @override
  String get statsMoneyPerDay => 'Potrošeno po danu';

  @override
  String get statsMood => 'Raspoloženje';

  @override
  String get statsPrevious => 'Prethodno razdoblje';

  @override
  String get statsNext => 'Sljedeće razdoblje';

  @override
  String statsPoints(String points) {
    return '$points bod.';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points u odnosu na prethodno razdoblje';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points u odnosu na prethodno razdoblje';
  }

  @override
  String get statsVersusSame => 'Bez promjene u odnosu na prethodno razdoblje';

  @override
  String get dashMorning => 'Dobro jutro';

  @override
  String get dashAfternoon => 'Dobar dan';

  @override
  String get dashEvening => 'Dobra večer';

  @override
  String get dashNight => 'Laku noć';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'dana odrađeno';

  @override
  String get dashNothingPlanned => 'Još ništa u planu';

  @override
  String get dashClear => 'Za danas je sve gotovo';

  @override
  String get dashArcLabel => 'Današnji napredak';

  @override
  String get dashAgenda => 'Slijedi';

  @override
  String get dashAgendaEmpty => 'Dan ti je slobodan. Dodaj ono najvažnije.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prioriteta',
      few: '$count prioriteta',
      one: '$count prioritet',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Uskoro';

  @override
  String get dashOverdue => 'Zakašnjeli';

  @override
  String get dashOverdueMove => 'Premjesti sve na danas';

  @override
  String get dashOverdueMoved => 'Premješteno na danas';

  @override
  String get dashHabits => 'Navike';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done od $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jučer propušteno $count navika',
      few: 'Jučer propuštene $count navike',
      one: 'Jučer propuštena $count navika',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Počni s jednom malom navikom.';

  @override
  String get dashGoals => 'Ciljevi';

  @override
  String get dashGoalsEmpty => 'Što želiš postići?';

  @override
  String get dashFocus => 'Fokus danas';

  @override
  String get dashFocusStart => 'Počni';

  @override
  String get dashMoney => 'Novac ovaj mjesec';

  @override
  String dashMoneySpent(String month) {
    return 'troškovi $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Zapiši prvi trošak $month.';
  }

  @override
  String get dashMood => 'Kako si?';

  @override
  String get dashReviewReady => 'Tjedni pregled je spreman';

  @override
  String get dashReviewReadyMessage => 'Pogledaj kako je prošao tjedan i pripremi sljedeći.';

  @override
  String get dashIntentions => 'Namjere za ovaj tjedan';

  @override
  String get dashIntentionsEmpty => 'Odaberi što je važno ovaj tjedan.';

  @override
  String get dashSpark => 'Misao za danas';

  @override
  String get dashMemories => 'Na današnji dan';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prije $count mjeseci',
      few: 'Prije $count mjeseca',
      one: 'Prije 1 mjesec',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prije $count godina',
      few: 'Prije $count godine',
      one: 'Prije 1 godinu',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Prilagodi Danas';

  @override
  String get dashCustomizeMessage =>
      'Povuci za promjenu redoslijeda. Isključi što ti ne treba.';

  @override
  String get dashQuickTask => 'Zadatak';

  @override
  String get dashQuickHabit => 'Navika';

  @override
  String get dashQuickGoal => 'Cilj';

  @override
  String get dashQuickNote => 'Bilješka';

  @override
  String get dashQuickExpense => 'Trošak';

  @override
  String get dashQuickIncome => 'Prihod';

  @override
  String get dashQuickEvent => 'Događaj';

  @override
  String get dashQuickFocus => 'Fokus';

  @override
  String get dashQuickJournal => 'Dnevnik';

  @override
  String get dashCreateTitle => 'Što ti je na umu?';

  @override
  String get shareTitle => 'Što da od ovoga nastane?';

  @override
  String get shareUnknown => 'Vaelo ne može otvoriti ovu datoteku.';

  @override
  String get spark1 => 'Jedna gotova stvar vrijedi više od pet započetih.';

  @override
  String get spark2 => 'Mali koraci, svakoga dana, pretvore se u udaljenost.';

  @override
  String get spark3 => 'Počni prije nego što osjetiš spremnost.';

  @override
  String get spark4 => 'Odmor je dio posla, a ne bijeg od njega.';

  @override
  String get spark5 => 'Napravi ono teško dok je dan mlad.';

  @override
  String get spark6 => 'Ono što ponavljaš, to i postaješ.';

  @override
  String get spark7 => 'Ostavi u danu malo mjesta za sreću.';

  @override
  String get spark8 => 'Napredak voli društvo. Poveži naviku s nečim što već radiš.';

  @override
  String get spark9 => 'Jasan plan je vrsta mira.';

  @override
  String get spark10 => 'Ne moraš sve. Moraš samo sljedeću stvar.';

  @override
  String get spark11 => 'Pažnja je najrjeđi dar. Daj je jednoj stvari.';

  @override
  String get spark12 => 'Jučer je lekcija, a ne presuda.';

  @override
  String get spark13 => 'Neka bude lako početi, a teško preskočiti.';

  @override
  String get spark14 => 'Reci jednom ne i reći ćeš da nečemu boljem.';

  @override
  String get spark15 => 'Sporo je glatko, a glatko stiže na cilj.';

  @override
  String get spark16 => 'Slavi obične dane. Oni nose sve ostale.';

  @override
  String get spark17 => 'Ako traje dvije minute, neka to budu dvije minute sada.';

  @override
  String get spark18 => 'Sunce izlazi tiho. Tako i dobar rad.';

  @override
  String get spark19 => 'Završi dan i pusti ga.';

  @override
  String get spark20 => 'Znatiželja će te odvesti dalje od pritiska.';

  @override
  String get spark21 => 'Zapiši to i um će moći pustiti.';

  @override
  String get hubTitle => 'Prostori';

  @override
  String get hubPlan => 'Planiraj';

  @override
  String get hubReflect => 'Promišljaj';

  @override
  String get hubGrow => 'Rasti';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count događaja danas',
      few: '$count događaja danas',
      one: '$count događaj danas',
      zero: 'Danas nema događaja',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktivnih ciljeva',
      few: '$count aktivna cilja',
      one: '$count aktivan cilj',
      zero: 'Nema aktivnih ciljeva',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bilješki',
      few: '$count bilješke',
      one: '$count bilješka',
      zero: 'Još nema bilješki',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return 'Potrošeno ovaj mjesec: $amount';
  }

  @override
  String hubFocus(String time) {
    return 'Danas $time';
  }

  @override
  String get hubFocusRunning => 'Sesija u tijeku';

  @override
  String get hubJournalToday => 'Danas zapisano';

  @override
  String get hubJournalOpen => 'Danas još ništa';

  @override
  String hubReview(String day) {
    return 'Tjedan od $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Razina $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Od $date';
  }

  @override
  String get hubStatistics => 'Izvještaji i rast';

  @override
  String get hubSettings => 'Izgled, podsjetnici, kopija';

  @override
  String get settingsTitle => 'Postavke';

  @override
  String get settingsName => 'Tvoje ime';

  @override
  String get settingsNameHint => 'Kako te Vaelo pozdravlja';

  @override
  String get settingsNameNone => 'Nije postavljeno';

  @override
  String get settingsAppearance => 'Izgled';

  @override
  String get settingsThemeSystem => 'Sustav';

  @override
  String get settingsThemeLight => 'Svijetlo';

  @override
  String get settingsThemeDark => 'Tamno';

  @override
  String get settingsPureBlack => 'Potpuno crno';

  @override
  String get settingsPureBlackDetail => 'Štedi bateriju na OLED zaslonima';

  @override
  String get settingsReducedEffects => 'Smanji efekte';

  @override
  String get settingsReducedEffectsDetail =>
      'Manje zamućenja i kretanja, glatkije na starijim telefonima';

  @override
  String get settingsCelebrations => 'Čestitke';

  @override
  String get settingsCelebrationsDetail => 'Prikazuje poruku za svaku novu razinu i značku';

  @override
  String get settingsRegion => 'Jezik i regija';

  @override
  String get settingsLanguage => 'Jezik';

  @override
  String get settingsLanguageName => 'Hrvatski';

  @override
  String get settingsLanguageSystem => 'Kao na uređaju';

  @override
  String get settingsCurrency => 'Valuta';

  @override
  String get settingsCurrencyDetail => 'Mijenja znak, iznosi ostaju isti';

  @override
  String get settingsOrganize => 'Organizacija';

  @override
  String get settingsNotifications => 'Obavijesti';

  @override
  String get settingsNotificationsOn => 'Uključeno';

  @override
  String get settingsNotificationsOff => 'Isključeno';

  @override
  String get settingsData => 'Podaci i kopija';

  @override
  String get settingsAbout => 'O aplikaciji Vaelo';

  @override
  String get settingsMore => 'Više';

  @override
  String get settingsFirstWeekday => 'Tjedan počinje';

  @override
  String get settingsDayHours => 'Moj dan';

  @override
  String get settingsDayHoursDetail => 'Luk na stranici Danas ide od prvog do drugog vremena.';

  @override
  String get settingsSwipeRight => 'Povlačenje zadatka udesno';

  @override
  String get settingsSwipeLeft => 'Povlačenje zadatka ulijevo';

  @override
  String get settingsDayStart => 'Moj dan počinje u';

  @override
  String get settingsDayEnd => 'Moj dan završava u';

  @override
  String get settingsLock => 'Zaključavanje aplikacije';

  @override
  String get settingsLockDetail => 'Otvara se otiskom prsta, licem ili PIN-om telefona';

  @override
  String get settingsLockMissing => 'Najprije postavi zaključavanje zaslona na telefonu.';

  @override
  String get settingsLockAfter => 'Zaključaj nakon';

  @override
  String get settingsHideButtons => 'Podsjetnici bez gumba';

  @override
  String get settingsHideButtonsDetail =>
      'Tko ne otvori aplikaciju, ne može ništa označiti ni odgoditi.';

  @override
  String get settingsLockAtOnce => 'Odmah';

  @override
  String get settingsHide => 'Sakrij u nedavnim aplikacijama';

  @override
  String get settingsHideDetail =>
      'Ondje prikazuje praznu karticu. Na Androidu 12 i starijem to blokira i snimke zaslona.';

  @override
  String get settingsHideTitles => 'Sakrij naslove u podsjetnicima i widgetima';

  @override
  String get settingsHideTitlesDetail => 'Kažu samo da nešto čeka, a ne što.';

  @override
  String get settingsPromise => 'Kako su tvoji podaci zaštićeni';

  @override
  String get notifTitle => 'Obavijesti';

  @override
  String get notifBlockedTitle => 'Obavijesti su isključene';

  @override
  String get notifBlockedMessage =>
      'Android trenutačno ne dopušta aplikaciji Vaelo slanje obavijesti.';

  @override
  String get notifAllow => 'Dopusti';

  @override
  String get notifTopics => 'Podsjeti me na';

  @override
  String get notifTopicTasks => 'Zadaci';

  @override
  String get notifTopicHabits => 'Navike';

  @override
  String get notifTopicEvents => 'Događaji';

  @override
  String get notifTopicSubscriptions => 'Obnove pretplata';

  @override
  String get notifTopicFocus => 'Sesije fokusa i pauze';

  @override
  String get notifTopicBudgets => 'Proračuni pri kraju';

  @override
  String get notifTopicGoals => 'Ciljevi i etape';

  @override
  String get notifSummary => 'Pregled dana';

  @override
  String get notifSummaryDetail => 'Što je u planu, svaki dan u ovo vrijeme';

  @override
  String get notifSnooze => 'Odgodi za';

  @override
  String get notifSnoozeDetail => 'Kad odgodiš podsjetnik';

  @override
  String get notifAllDay => 'Vrijeme za cjelodnevne stavke';

  @override
  String get notifAllDayDetail => 'Zadaci i događaji bez vremena te obnove';

  @override
  String get notifExact => 'Točno vrijeme';

  @override
  String get notifExactOn => 'Podsjetnici zvone u minutu';

  @override
  String get notifExactOff => 'Android može odgoditi podsjetnike za nekoliko minuta';

  @override
  String get notifLocal =>
      'Svaki podsjetnik nastaje na ovom uređaju. Ništa se ne šalje internetom.';

  @override
  String get notifJournalDetail => 'Svaki dan, osim ako već imaš zapis';

  @override
  String get notifReviewDetail => 'Zadnjeg dana u tjednu';

  @override
  String get notifBackupDetail => '30 dana nakon zadnje';

  @override
  String get dataTitle => 'Podaci i kopija';

  @override
  String get dataBackup => 'Sigurnosna kopija';

  @override
  String get dataBackupCreate => 'Napravi kopiju';

  @override
  String get dataBackupPlain => 'Bez lozinke datoteku može pročitati svatko tko je ima.';

  @override
  String get dataBackupSaved => 'Kopija je spremljena';

  @override
  String get dataRestore => 'Vrati iz kopije';

  @override
  String get dataRestoreDetail => 'Zamjenjuje ono što je na ovom uređaju';

  @override
  String get dataRestoreParts => 'Što se treba vratiti?';

  @override
  String get dataRestoreTitle => 'Vratiti ovu kopiju?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Kopija od $date ($rows). Zamjenjuje se sve što je sada u aplikaciji Vaelo.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Ono što sigurnosna kopija od $date ima za ove dijelove zamjenjuje ono što je sada ondje: $parts. Sve ostalo ostaje kako jest.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zapisa',
      few: '$count zapisa',
      one: '$count zapis',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Vrati';

  @override
  String get dataRestored => 'Kopija je vraćena';

  @override
  String get dataExport => 'Izvoz';

  @override
  String get dataExportDetail => 'CSV datoteke za proračunske tablice';

  @override
  String get dataExportTasks => 'Zadaci';

  @override
  String get dataExportHabits => 'Zapisi navika';

  @override
  String get dataExportMoney => 'Novčani unosi';

  @override
  String get dataExportFocus => 'Sesije fokusa';

  @override
  String get dataExportSaved => 'Datoteka je spremljena';

  @override
  String get dataExportPages => 'PDF ili tekstualne datoteke';

  @override
  String get dataExportNotesPhotos =>
      'Bez fotografija. Pojedinačna bilješka može se spremiti sa svojim fotografijama.';

  @override
  String get exportFormat => 'Spremi kao';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Lijepo izgleda na papiru i na svakom zaslonu';

  @override
  String get exportText => 'Tekstualna datoteka';

  @override
  String get exportTextDetail => 'Samo riječi, otvara se svugdje';

  @override
  String get exportNothing => 'Još nema ničega za spremanje.';

  @override
  String get calendarFileExport => 'Izvezi kalendar';

  @override
  String get calendarFileExportDetail =>
      'Događaji i otvoreni zadaci za druge kalendarske aplikacije (.ics)';

  @override
  String get calendarFileImport => 'Uvezi kalendar';

  @override
  String get calendarFileImportDetail => 'Dodaje događaje i zadatke iz datoteke .ics';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dodati $count stavki?',
      few: 'Dodati $count stavke?',
      one: 'Dodati $count stavku?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Ono što je već u Vaelu ostaje kako jest.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki već je ovdje i preskače se.',
      few: '$count stavke već su ovdje i preskaču se.',
      one: '$count stavka već je ovdje i preskače se.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count stavki ponavlja se na način koji Vaelo ne poznaje. Dodaju se samo njihovi prvi datumi.',
      few:
          '$count stavke ponavljaju se na način koji Vaelo ne poznaje. Dodaju se samo njihovi prvi datumi.',
      one:
          '$count stavka ponavlja se na način koji Vaelo ne poznaje. Dodaje se samo njezin prvi datum.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki dodano',
      few: '$count stavke dodane',
      one: '$count stavka dodana',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'U ovoj datoteci nema ničega novog.';

  @override
  String get calendarFileError => 'Ova datoteka nije kalendar.';

  @override
  String get dataReset => 'Počni ispočetka';

  @override
  String get dataResetAction => 'Izbriši sve podatke';

  @override
  String get dataResetDetail => 'Briše sve zadatke, bilješke, unose i postavke';

  @override
  String get dataResetTitle => 'Izbrisati sve?';

  @override
  String get dataResetMessage =>
      'Svi podaci iz aplikacije Vaelo trajno se uklanjaju s ovog uređaja. Prvo napravi kopiju ako bi ti mogli zatrebati.';

  @override
  String get dataResetAgainTitle => 'Sigurno?';

  @override
  String get dataResetAgainMessage => 'Ovo je zadnji korak. Ne može se poništiti.';

  @override
  String get dataResetConfirm => 'Izbriši sve';

  @override
  String get dataErrorNotJson => 'Ova datoteka nije kopija aplikacije Vaelo.';

  @override
  String get dataErrorNewer =>
      'Ova je kopija iz novije verzije aplikacije Vaelo. Prvo ažuriraj aplikaciju.';

  @override
  String get dataErrorCorrupted =>
      'Ova je kopija oštećena. Tvoji sadašnji podaci nisu promijenjeni.';

  @override
  String get dataErrorSave => 'Datoteka se nije mogla spremiti.';

  @override
  String get dataErrorRead => 'Datoteka se nije mogla pročitati.';

  @override
  String get dataErrorPassword => 'Ta lozinka ne otvara ovu kopiju.';

  @override
  String get dataErrorTooLarge => 'Ova je datoteka prevelika za Vaelo.';

  @override
  String get passwordField => 'Lozinka';

  @override
  String get passwordRepeat => 'Ponovi lozinku';

  @override
  String get passwordShow => 'Prikaži lozinku';

  @override
  String get passwordHide => 'Sakrij lozinku';

  @override
  String passwordShort(int count) {
    return 'Upotrijebi najmanje $count znakova';
  }

  @override
  String get passwordDiffers => 'Dvije su lozinke različite';

  @override
  String get dataBackupWithPassword => 'Spremi s lozinkom';

  @override
  String get dataBackupWithout => 'Spremi bez lozinke';

  @override
  String get dataBackupPasswordNote =>
      'Kopija se otvara samo ovom lozinkom. Nitko je ne može vratiti, zato je čuvaj na sigurnom.';

  @override
  String get dataBackupNone => 'Još nema kopije';

  @override
  String dataBackupLast(String date) {
    return 'Zadnja kopija: $date';
  }

  @override
  String get autoBackup => 'Automatska kopija';

  @override
  String get autoBackupOff => 'Svaki dan sprema kopiju u mapu koju odabereš';

  @override
  String autoBackupOn(String folder) {
    return 'Svaki dan u „$folder”. Čuvaju se kopije zadnjih dana, tjedana i mjeseci.';
  }

  @override
  String get autoBackupFailed => 'Zadnju kopiju nije bilo moguće spremiti';

  @override
  String get autoBackupNow => 'Spremi kopiju sada';

  @override
  String get autoBackupChange => 'Promijeni mapu ili lozinku';

  @override
  String get autoBackupStop => 'Isključi';

  @override
  String get autoBackupStarted => 'Automatska kopija je uključena';

  @override
  String get autoBackupFolderError => 'Vaelo ne može ništa spremiti u ovu mapu. Odaberi drugu.';

  @override
  String get autoBackupToast => 'Automatsku kopiju nije bilo moguće spremiti. Provjeri mapu.';

  @override
  String get autoBackupLost => 'Automatsko kopiranje je stalo. Postavi ga ponovno.';

  @override
  String get dataPasswordTitle => 'Ova kopija ima lozinku';

  @override
  String get dataPasswordOpen => 'Otvori';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Ovo možeš poništiti tijekom $days dana.';
  }

  @override
  String get dataUndoRestore => 'Poništi zadnje vraćanje';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Vraćeno: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Ono što je bilo u aplikaciji Vaelo prije vraćanja vraća se i zamjenjuje ono što je sada ondje.';

  @override
  String get vaultAside => 'Podaci koji se nisu otvorili';

  @override
  String vaultAsideDetail(String day) {
    return 'Stavljeno sa strane: $day. Dodirni za novi pokušaj.';
  }

  @override
  String get vaultAsideTitle => 'Vratiti ove podatke?';

  @override
  String get vaultAsideMessage => 'Zamijenit će sve što je sada u aplikaciji Vaelo.';

  @override
  String get vaultAsideFailed => 'Ovi se podaci još uvijek ne mogu otvoriti.';

  @override
  String get dataSamples => 'Izbriši primjere';

  @override
  String get dataSamplesDetail => 'Tvoji dodaci i izmjene ostaju';

  @override
  String get dataSamplesTitle => 'Izbrisati primjere?';

  @override
  String get dataSamplesMessage =>
      'Svi primjeri koji nisu uređeni trajno se brišu, zajedno s XP-om i značkama koje su donijeli. Tvoje stvari ostaju.';

  @override
  String get dataSamplesDone => 'Primjeri su izbrisani';

  @override
  String get searchHint => 'Traži posvuda';

  @override
  String get searchIdleTitle => 'Što tražiš?';

  @override
  String get searchIdleMessage =>
      'Zadaci, navike, ciljevi, bilješke, događaji, novac i dnevnik na jednom mjestu.';

  @override
  String get searchNothingMessage => 'Pokušaj s drugom ili kraćom riječi.';

  @override
  String get searchRecent => 'Nedavna pretraživanja';

  @override
  String get searchForget => 'Očisti';

  @override
  String get widgetAllDone => 'Za danas je sve gotovo';

  @override
  String get widgetFree => 'Ništa u planu';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stvari za obaviti',
      few: '$count stvari za obaviti',
      one: '1 stvar za obaviti',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Otvori Vaelo i pogledaj svoj dan';

  @override
  String get lockTitle => 'Vaelo je zaključan';

  @override
  String get lockOpen => 'Otključaj';

  @override
  String get lockReason => 'Otključaj Vaelo';

  @override
  String get lockGone =>
      'Zaključavanje aplikacije je isključeno jer ovaj telefon više nema zaključavanje zaslona.';

  @override
  String get trashToast => 'Izbrisano';

  @override
  String get trashRestored => 'Vraćeno';

  @override
  String get trashTitle => 'Nedavno izbrisano';

  @override
  String trashNote(int days) {
    return 'Možeš vratiti tijekom $days dana u odjeljku Podaci i kopija.';
  }

  @override
  String get trashDayTaken => 'Za ovaj dan već postoji zapis. Najprije izbriši njega.';

  @override
  String get trashEventGone =>
      'Događaj kojem ovaj datum pripada više ne postoji. Najprije vrati njega.';

  @override
  String get trashEmptyAction => 'Isprazni';

  @override
  String get trashEmptyTitle => 'Ovdje nema ničega';

  @override
  String trashEmptyMessage(int days) {
    return 'Ono što izbrišeš ostaje ovdje $days dana prije nego što trajno nestane.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Izbrisano: $day';
  }

  @override
  String get csvDate => 'Datum';

  @override
  String get csvTitle => 'Naslov';

  @override
  String get csvDone => 'Gotovo';

  @override
  String get csvDue => 'Rok';

  @override
  String get csvPriority => 'Prioritet';

  @override
  String get csvCategory => 'Kategorija';

  @override
  String get csvTags => 'Oznake';

  @override
  String get csvHabit => 'Navika';

  @override
  String get csvCount => 'Broj';

  @override
  String get csvTarget => 'Cilj';

  @override
  String get csvProgress => 'Napredak u postocima';

  @override
  String get csvRating => 'Ocjena';

  @override
  String get csvText => 'Tekst';

  @override
  String get csvType => 'Vrsta';

  @override
  String get csvAmount => 'Iznos';

  @override
  String get csvCurrency => 'Valuta';

  @override
  String get csvDescription => 'Opis';

  @override
  String get csvStart => 'Početak';

  @override
  String get csvEnd => 'Kraj';

  @override
  String get csvMinutes => 'Minute';

  @override
  String get csvTask => 'Zadatak';

  @override
  String get csvYes => 'da';

  @override
  String get csvNo => 'ne';

  @override
  String get aboutTitle => 'O aplikaciji';

  @override
  String get aboutTagline => 'Tvoj dan, u pravom svjetlu.';

  @override
  String aboutVersion(String version, String build) {
    return 'Verzija $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo spaja zadatke, navike, ciljeve, bilješke, novac i fokus na jednom mirnom mjestu. Radi bez računa i bez interneta.';

  @override
  String get aboutPrivacy => 'Privatnost';

  @override
  String get aboutLicenses => 'Licence otvorenog koda';

  @override
  String get errorsTitle => 'Popis pogrešaka';

  @override
  String get errorsNote =>
      'Ovaj popis ostaje na tvojem telefonu. Navodi samo mjesto u aplikaciji na kojem je nešto pošlo po zlu i ne sadrži ništa što pišeš. Ako prijaviš problem, možeš ga spremiti i poslati uz prijavu.';

  @override
  String get errorsEmptyTitle => 'Nema pogrešaka';

  @override
  String get errorsEmptyMessage => 'Ako nešto pođe po zlu, zapisuje se ovdje.';

  @override
  String get errorsClear => 'Očisti popis';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licenci',
      few: '$count licence',
      one: '$count licenca',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Besplatno i otvorenog koda pod licencom MIT';

  @override
  String get creditsTitle => 'Zasluge';

  @override
  String get creditsRole => 'Razvoj';

  @override
  String creditsText(String name) {
    return 'Dizajn i razvoj aplikacije Vaelo: $name.';
  }

  @override
  String get creditsOpen => 'Otvori profil na GitHubu';

  @override
  String get creditsFailed => 'Nijedna aplikacija nije mogla otvoriti poveznicu.';

  @override
  String get privacyTitle => 'Privatnost';

  @override
  String get privacyIntro => 'Vaelo je napravljen tako da tvoj život ostane tvoj.';

  @override
  String get privacyLocalTitle => 'Sve ostaje ovdje';

  @override
  String get privacyLocal =>
      'Tvoji su podaci spremljeni samo na ovom uređaju. Nema računa, nema poslužitelja, nema oblaka.';

  @override
  String get privacyEncryptedTitle => 'Šifrirana pohrana';

  @override
  String get privacyEncrypted =>
      'Baza podataka šifrirana je nasumičnim ključem koji štiti Android Keystore.';

  @override
  String get privacyOfflineTitle => 'Bez pristupa internetu';

  @override
  String get privacyOffline =>
      'Vaelo ne može na internet. Bez analitike, bez oglasa, bez praćenja.';

  @override
  String get privacyRemindersTitle => 'Lokalni podsjetnici';

  @override
  String get privacyReminders =>
      'Obavijesti nastaju na tvom uređaju i skrivaju sadržaj na zaključanom zaslonu ako je Android tako postavljen. Za podsjetnike i widget prikazani se naslovi čuvaju i izvan šifrirane baze, u mapi koju druge aplikacije ne mogu čitati.';

  @override
  String get privacyBackupTitle => 'Ti odlučuješ o kopijama';

  @override
  String get privacyBackup =>
      'Podaci napuštaju Vaelo samo kad napraviš kopiju, odabereš mapu za automatske kopije ili nešto spremiš kao datoteku. Androidovo automatsko kopiranje u oblak isključeno je za ovu aplikaciju.';

  @override
  String get welcomeTitle => 'Vaelo ti želi dobrodošlicu';

  @override
  String get welcomeMessage =>
      'Zadaci, navike, ciljevi, bilješke, novac i fokus. Jedno mirno mjesto, u cijelosti na tvom telefonu.';

  @override
  String get welcomeStart => 'Kreni';

  @override
  String get welcomePointOffline => 'Radi bez interneta i bez računa';

  @override
  String get welcomePointPrivate => 'Šifrirano i samo na ovom uređaju';

  @override
  String get welcomePointTogether => 'Sve povezano u jednom prikazu';

  @override
  String get setupTitle => 'Prilagodi ga sebi';

  @override
  String get setupName => 'Kako da te Vaelo zove?';

  @override
  String get setupNameHint => 'Tvoje ime (nije obavezno)';

  @override
  String get setupTheme => 'Koje svjetlo više voliš?';

  @override
  String get setupCurrency => 'Tvoja valuta';

  @override
  String get setupContinue => 'Nastavi';

  @override
  String get readyTitle => 'Kreni kad ti odgovara';

  @override
  String get readyMessage => 'Počni s čistom stranicom ili prvo razgledaj s primjerima.';

  @override
  String get readyFresh => 'Počni od nule';

  @override
  String get readySample => 'Istraži s primjerima';

  @override
  String get readySampleNote =>
      'Primjere možeš izbrisati u bilo kojem trenutku: Postavke, Podaci i kopija.';

  @override
  String get readyRestore => 'Imam kopiju';

  @override
  String get readyLoading => 'Pripremam tvoj dan…';

  @override
  String get sampleHabitWalk => 'Jutarnja šetnja';

  @override
  String get sampleHabitRead => 'Pročitaj 20 stranica';

  @override
  String get sampleHabitWater => 'Pij vodu';

  @override
  String get sampleHabitStrength => 'Trening snage';

  @override
  String get sampleHabitMeditate => 'Meditacija';

  @override
  String get sampleHabitPlan => 'Isplaniraj sutra';

  @override
  String get sampleGoalRun => 'Istrči 10 kilometara';

  @override
  String get sampleGoalRunInfo => 'Polako povećavaj: dva lagana trčanja i jedno dugo tjedno.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Objavi moj portfolio';

  @override
  String get sampleGoalPortfolioInfo => 'Mala stranica s pet projekata do kojih mi je stalo.';

  @override
  String get sampleGoalPortfolioStep1 => 'Odaberi pet projekata';

  @override
  String get sampleGoalPortfolioStep2 => 'Napiši opise projekata';

  @override
  String get sampleGoalPortfolioStep3 => 'Osmisli početnu stranicu';

  @override
  String get sampleGoalPortfolioStep4 => 'Izradi i isprobaj na mobitelu';

  @override
  String get sampleGoalPortfolioStep5 => 'Objavi i podijeli';

  @override
  String get sampleGoalTrip => 'Uštedi za Japan';

  @override
  String get sampleGoalTripInfo => 'Dva tjedna u proljeće: Tokio, Kyoto i obala.';

  @override
  String get sampleGoalPhoto => 'Završi tečaj fotografije';

  @override
  String get sampleGoalPhotoStep1 => 'Svjetlo i kompozicija';

  @override
  String get sampleGoalPhotoStep2 => 'Ulična fotografija';

  @override
  String get sampleGoalPhotoStep3 => 'Završni projekt';

  @override
  String get sampleTaskSlides => 'Dovrši kvartalnu prezentaciju';

  @override
  String get sampleTaskSlidesInfo => 'Najviše deset slajdova. Počni s pričom kupca.';

  @override
  String get sampleTaskSlidesStep1 => 'Ažuriraj brojke';

  @override
  String get sampleTaskSlidesStep2 => 'Pojednostavi grafikone';

  @override
  String get sampleTaskSlidesStep3 => 'Jednom uvježbaj naglas';

  @override
  String get sampleTaskInbox => 'Odgovori na tri važna e-maila';

  @override
  String get sampleTaskStandup => 'Kratki sastanak tima';

  @override
  String get sampleTaskCase => 'Napiši drugi opis projekta';

  @override
  String get sampleTaskGroceries => 'Kupi namirnice za tjedan';

  @override
  String get sampleTaskPlants => 'Zalij biljke';

  @override
  String get sampleTaskCall => 'Nazovi baku';

  @override
  String get sampleTaskDentist => 'Naruči auto na tehnički pregled';

  @override
  String get sampleTaskBill => 'Pošalji račun';

  @override
  String get sampleTaskHero => 'Skiciraj početnu stranicu portfolija';

  @override
  String get sampleTaskShoes => 'Kupi nove tenisice za trčanje';

  @override
  String get sampleTaskHotel => 'Usporedi hotele u Kyotu';

  @override
  String get sampleTaskReport => 'Pregledaj izvještaj tima';

  @override
  String get sampleTaskPassport => 'Obnovi putovnicu';

  @override
  String get samplePast1 => 'Pripremi dnevni red sastanka';

  @override
  String get samplePast2 => 'Sredi radnu površinu';

  @override
  String get samplePast3 => 'Plati račun za struju';

  @override
  String get samplePast4 => 'Napravi nacrt članka';

  @override
  String get samplePast5 => 'Popravi lampu u kuhinji';

  @override
  String get samplePast6 => 'Napravi kopiju fotografija';

  @override
  String get samplePast7 => 'Pošalji mišljenje dizajnerima';

  @override
  String get samplePast8 => 'Podigni paket';

  @override
  String get samplePast9 => 'Isplaniraj izlet za vikend';

  @override
  String get samplePast10 => 'Ažuriraj plan projekta';

  @override
  String get samplePast11 => 'Pospremi radno mjesto';

  @override
  String get samplePast12 => 'Nauči deset novih riječi';

  @override
  String get samplePast13 => 'Pripremi ručak za sutra';

  @override
  String get samplePast14 => 'Napiši bilješke o izdanju';

  @override
  String get samplePast15 => 'Vrati knjige u knjižnicu';

  @override
  String get samplePast16 => 'Istegni se deset minuta';

  @override
  String get sampleTagDeep => 'dubok rad';

  @override
  String get sampleTagQuick => 'brzo';

  @override
  String get sampleTagTravel => 'putovanje';

  @override
  String get sampleTagKitchen => 'kuhinja';

  @override
  String get sampleNoteKyotoTitle => 'Kyoto u četiri dana';

  @override
  String get sampleNoteKyoto =>
      'Kreni rano\n• Fushimi Inari prije osam\n• Čaj u Ujiju drugog dana\n• Ostavi jedno popodne bez plana\nTihe ulice iza hramova su najljepši dio.';

  @override
  String get sampleNoteIdeasTitle => 'Ideje za portfolio';

  @override
  String get sampleNoteIdeas =>
      'Pokaži proces, a ne samo rezultat.\nJedna stranica po projektu, jedna rečenica o tome zašto je bio važan.';

  @override
  String get sampleNoteMarketTitle => 'Tržnica za vikend';

  @override
  String get sampleNoteMarket1 => 'Rajčice';

  @override
  String get sampleNoteMarket2 => 'Svježi bosiljak';

  @override
  String get sampleNoteMarket3 => 'Kruh s kiselim tijestom';

  @override
  String get sampleNoteMarket4 => 'Masline';

  @override
  String get sampleNotePastaTitle => 'Tjestenina s limunom';

  @override
  String get sampleNotePasta =>
      'Prvo korica, na kraju sok. Sačuvaj šalicu vode od tjestenine i sve dovrši u tavi.';

  @override
  String get sampleNoteBooksTitle => 'Knjige za čitanje';

  @override
  String get sampleNoteBooks1 => 'Roman uz more';

  @override
  String get sampleNoteBooks2 => 'Nešto o arhitekturi';

  @override
  String get sampleNoteBooks3 => 'Eseji za vlak';

  @override
  String get sampleNoteMeetingTitle => 'Radionica tima';

  @override
  String get sampleNoteMeeting =>
      'Odluke\n• Prvo objavi novu dobrodošlicu\n• Do kraja mjeseca isprobaj s petero ljudi';

  @override
  String get sampleNoteQuoteTitle => 'Vrijedi zapamtiti';

  @override
  String get sampleNoteQuote => 'Jasnoća dolazi od rada, a ne od razmišljanja o radu.';

  @override
  String get sampleMoneySalary => 'Plaća';

  @override
  String get sampleMoneyFreelance => 'Dizajn logotipa';

  @override
  String get sampleMoneyRent => 'Najamnina';

  @override
  String get sampleMoneyMarket => 'Tržnica';

  @override
  String get sampleMoneySupermarket => 'Supermarket';

  @override
  String get sampleMoneyTrain => 'Karta za vlak';

  @override
  String get sampleMoneyFuel => 'Gorivo';

  @override
  String get sampleMoneyCoffee => 'Kava s prijateljem';

  @override
  String get sampleMoneyDinner => 'Večera vani';

  @override
  String get sampleMoneyLunch => 'Ručak iza ugla';

  @override
  String get sampleMoneyCinema => 'Kino';

  @override
  String get sampleMoneyBooks => 'Knjižara';

  @override
  String get sampleMoneyPharmacy => 'Ljekarna';

  @override
  String get sampleMoneyShoes => 'Zimska jakna';

  @override
  String get sampleSubMusic => 'Glazbena usluga';

  @override
  String get sampleSubCloud => 'Pohrana u oblaku';

  @override
  String get sampleSubGym => 'Dvorana za penjanje';

  @override
  String get sampleSubMagazine => 'Časopis o dizajnu';

  @override
  String get sampleAccountBank => 'Tekući račun';

  @override
  String get sampleAccountCash => 'Gotovina';

  @override
  String get sampleAccountSavings => 'Ušteđevina';

  @override
  String get sampleEventDinner => 'Večera s Majom';

  @override
  String get sampleEventDinnerPlace => 'Mali vrt';

  @override
  String get sampleEventWorkshop => 'Radionica tima';

  @override
  String get sampleEventWorkshopPlace => 'Soba 4';

  @override
  String get sampleEventDentist => 'Zubar';

  @override
  String get sampleEventTrip => 'Vikend u planinama';

  @override
  String get sampleEventConcert => 'Koncert na otvorenom';

  @override
  String get sampleDay1 => 'Kava na suncu prije nego što se itko drugi probudio.';

  @override
  String get sampleDay2 => 'Prezentacija je prošla bolje od očekivanog.';

  @override
  String get sampleDay3 => 'Dug razgovor sa starim prijateljem.';

  @override
  String get sampleDay4 => 'Našla se greška koja nas je mučila cijeli tjedan.';

  @override
  String get sampleDay5 => 'Novo jelo, i uspjelo je.';

  @override
  String get sampleDay6 => 'Najdulje trčanje do sada.';

  @override
  String get sampleDay7 => 'Večer bez ijednog ekrana.';

  @override
  String get sampleDay8 => 'Netko mi je zahvalio za sitnicu koje se više nisam ni sjećao.';

  @override
  String get sampleDay9 => 'Prva stranica jako dobre knjige.';

  @override
  String get sampleDay10 => 'Kiša na prozoru i nikamo ne treba ići.';

  @override
  String get sampleReflection1 =>
      'Miran dan. Primjećujem da bolje radim kad je telefon u drugoj sobi.';

  @override
  String get sampleReflection2 =>
      'Previše sastanaka, ali šetnja do kuće sve je vratila na mjesto.';

  @override
  String get sampleReflection3 =>
      'Želim da jutra budu spora. Ona odlučuju kako će proći ostatak.';

  @override
  String get sampleAnswer1 => 'Na tome što je danas bilo dovoljno vremena.';

  @override
  String get sampleAnswer2 => 'Početi je veći dio posla.';

  @override
  String get sampleWin1 => 'Niz šetnji traje i prezentacija je gotova.';

  @override
  String get sampleWin2 => 'Tri večeri pravog fokusa na portfolio.';

  @override
  String get sampleLesson1 => 'Manje planova za ponedjeljak.';

  @override
  String get sampleLesson2 => 'Ujutro fokus, poslijepodne sastanci.';

  @override
  String get sampleIntention1 => 'Dovrši drugi opis projekta';

  @override
  String get sampleIntention2 => 'Dva trčanja i jedna duga šetnja';

  @override
  String get sampleIntention3 => 'Jedna večer izvan mreže';
}

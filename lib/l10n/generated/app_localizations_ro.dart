// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Închide';

  @override
  String get commonBack => 'Înapoi';

  @override
  String get commonCancel => 'Anulează';

  @override
  String get commonSave => 'Salvează';

  @override
  String get commonDone => 'Gata';

  @override
  String get commonDelete => 'Șterge';

  @override
  String get commonEdit => 'Editează';

  @override
  String get commonClear => 'Golește';

  @override
  String get commonUndo => 'Anulează';

  @override
  String get commonRedo => 'Refă';

  @override
  String get commonAdd => 'Adaugă';

  @override
  String get tasksDuplicate => 'Duplică';

  @override
  String get commonNone => 'Niciuna';

  @override
  String get commonAll => 'Toate';

  @override
  String get commonMore => 'Mai multe opțiuni';

  @override
  String get commonSearch => 'Caută';

  @override
  String get commonFilter => 'Filtrează';

  @override
  String get commonLoading => 'Se încarcă';

  @override
  String get commonSeeAll => 'Vezi tot';

  @override
  String get commonOff => 'Dezactivat';

  @override
  String get commonOn => 'Pornit';

  @override
  String get commonDecrease => 'Micșorează';

  @override
  String get commonIncrease => 'Mărește';

  @override
  String get commonRequired => 'Acest câmp este obligatoriu';

  @override
  String get commonDiscardTitle => 'Renunți la modificări?';

  @override
  String get commonDiscardMessage => 'Ce ai schimbat aici nu va fi salvat.';

  @override
  String get commonDiscard => 'Renunță la ele';

  @override
  String get commonNoResults => 'Nu s-a găsit nimic';

  @override
  String get commonNoResultsMessage => 'Încearcă alt cuvânt sau mai puține filtre.';

  @override
  String get errorTitle => 'Nu a mers';

  @override
  String get errorMessage =>
      'Datele tale sunt în siguranță pe acest dispozitiv. Încearcă din nou.';

  @override
  String get errorRetry => 'Încearcă din nou';

  @override
  String get vaultTitle => 'Vaelo nu poate deschide datele tale';

  @override
  String get vaultMessage =>
      'Cheia care îți protejează datele nu a putut fi citită. Nimic nu a fost șters. De multe ori ajută să repornești telefonul.';

  @override
  String get vaultMessageKeyGone =>
      'Cheia care îți protejează datele nu mai există, așa că nimeni nu le mai poate deschide. Doar o copie de rezervă le poate aduce înapoi.';

  @override
  String get vaultMessageFull =>
      'Nu mai este loc pe acest telefon. Nimic nu a fost șters. Eliberează puțin spațiu, apoi încearcă din nou.';

  @override
  String get vaultMessageUpgrade =>
      'Datele tale nu au putut fi pregătite pentru această versiune Vaelo. Sunt tot acolo, exact cum erau. Repornește telefonul, apoi încearcă din nou.';

  @override
  String get vaultMessageOther =>
      'Ceva nu a mers la deschiderea datelor tale. Nimic nu a fost șters. De multe ori ajută să repornești telefonul.';

  @override
  String get vaultRetry => 'Încearcă din nou';

  @override
  String get saveFailed => 'Nu s-a putut salva. Încearcă din nou.';

  @override
  String get saveRetrying => 'Încă nesalvat. Vaelo continuă să încerce.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de texte care nu fuseseră salvate sunt acum notițe.',
      few: '$count texte care nu fuseseră salvate sunt acum notițe.',
      one: 'Un text care nu fusese salvat este acum o notiță.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Datele care nu se pot deschide sunt șterse și înlocuite cu copia din $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Datele care nu se pot deschide sunt puse deoparte timp de $days de zile și înlocuite cu copia din $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'Datele care nu se pot deschide sunt șterse definitiv, iar Vaelo pornește de la zero.';

  @override
  String vaultResetAside(int days) {
    return 'Datele care nu se pot deschide sunt puse deoparte timp de $days de zile, iar Vaelo pornește de la zero. În Setări → Date și copie poți încerca să le deschizi din nou.';
  }

  @override
  String get dayToday => 'Astăzi';

  @override
  String get dayTomorrow => 'Mâine';

  @override
  String get dayYesterday => 'Ieri';

  @override
  String get dayNextWeek => 'Săptămâna viitoare';

  @override
  String get timeAllDay => 'Toată ziua';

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
  String get pickerDate => 'Alege o dată';

  @override
  String get pickerTime => 'Alege o oră';

  @override
  String get pickerHour => 'Oră';

  @override
  String get pickerMinute => 'Minut';

  @override
  String pickerUseTime(String time) {
    return 'Folosește $time';
  }

  @override
  String get pickerPreviousMonth => 'Luna precedentă';

  @override
  String get pickerNextMonth => 'Luna următoare';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Pictograma $_temp0';
  }

  @override
  String get hueDawn => 'Portocaliu de zori';

  @override
  String get hueTide => 'Verde de mare';

  @override
  String get hueGold => 'Auriu';

  @override
  String get hueSky => 'Albastru de cer';

  @override
  String get hueLeaf => 'Verde de frunză';

  @override
  String get hueRose => 'Roz';

  @override
  String get hueIris => 'Violet de iris';

  @override
  String get hueClay => 'Lut';

  @override
  String get navToday => 'Astăzi';

  @override
  String get navTasks => 'Sarcini';

  @override
  String get navHabits => 'Obiceiuri';

  @override
  String get navSpaces => 'Spații';

  @override
  String get navCreate => 'Creează ceva nou';

  @override
  String get moduleCalendar => 'Calendar';

  @override
  String get moduleGoals => 'Obiective';

  @override
  String get moduleNotes => 'Notițe';

  @override
  String get moduleFinance => 'Bani';

  @override
  String get moduleFocus => 'Focus';

  @override
  String get moduleJournal => 'Jurnal';

  @override
  String get moduleReview => 'Rezumatul săptămânii';

  @override
  String get moduleAchievements => 'Realizări';

  @override
  String get moduleTimeline => 'Linia vieții';

  @override
  String get moduleStatistics => 'Statistici';

  @override
  String get moduleSettings => 'Setări';

  @override
  String get categoryPersonal => 'Personal';

  @override
  String get categoryWork => 'Serviciu';

  @override
  String get categoryHome => 'Casă';

  @override
  String get categoryErrands => 'Drumuri';

  @override
  String get categoryStudy => 'Studiu';

  @override
  String get categoryHealth => 'Sănătate';

  @override
  String get categoryMind => 'Minte';

  @override
  String get categoryMovement => 'Mișcare';

  @override
  String get categoryGrowth => 'Dezvoltare';

  @override
  String get categoryCareer => 'Carieră';

  @override
  String get categoryWellbeing => 'Bunăstare';

  @override
  String get categoryLearning => 'Învățare';

  @override
  String get categoryFinances => 'Finanțe';

  @override
  String get categoryRelationships => 'Relații';

  @override
  String get categoryIdeas => 'Idei';

  @override
  String get categoryReference => 'Referințe';

  @override
  String get categoryGroceries => 'Alimente';

  @override
  String get categoryHousing => 'Locuință';

  @override
  String get categoryTransport => 'Transport';

  @override
  String get categoryDining => 'Mâncat în oraș';

  @override
  String get categoryLeisure => 'Timp liber';

  @override
  String get categoryShopping => 'Cumpărături';

  @override
  String get categorySubscriptions => 'Abonamente';

  @override
  String get categorySalary => 'Salariu';

  @override
  String get categoryFreelance => 'Freelance';

  @override
  String get categoryGifts => 'Cadouri';

  @override
  String get categoryOtherIncome => 'Alte venituri';

  @override
  String get categoryNone => 'Fără categorie';

  @override
  String get categoryField => 'Categorie';

  @override
  String get categoryNew => 'Categorie nouă';

  @override
  String get categoryEdit => 'Editează categoria';

  @override
  String get categoryName => 'Nume';

  @override
  String get categoryNameHint => 'De exemplu Grădină';

  @override
  String get categoryColor => 'Culoare';

  @override
  String get categoryIcon => 'Pictogramă';

  @override
  String get categoryDeleteTitle => 'Ștergi această categorie?';

  @override
  String get categoryDeleteMessage =>
      'Conținutul rămâne și își pierde doar categoria. Bugetul ei este eliminat.';

  @override
  String get categoriesTitle => 'Categorii';

  @override
  String get categoriesTasks => 'Sarcini';

  @override
  String get categoriesHabits => 'Obiceiuri';

  @override
  String get categoriesGoals => 'Obiective';

  @override
  String get categoriesNotes => 'Notițe';

  @override
  String get reminderField => 'Memento';

  @override
  String get reminderAdd => 'Adaugă o oră';

  @override
  String get reminderNone => 'Fără memento';

  @override
  String get reminderAtTime => 'La ora exactă';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Cu $minutes de minute înainte',
      few: 'Cu $minutes minute înainte',
      one: 'Cu $minutes minut înainte',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Cu $hours de ore înainte',
      few: 'Cu $hours ore înainte',
      one: 'Cu $hours oră înainte',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Cu $days de zile înainte',
      few: 'Cu $days zile înainte',
      one: 'Cu $days zi înainte',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Permiți notificările?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo are nevoie de permisiunea ta ca să îți amintească. Mementourile sunt create doar pe acest dispozitiv.';

  @override
  String get reminderPermissionAllow => 'Permite';

  @override
  String get reminderBlocked => 'Notificările Vaelo sunt blocate în setările Android.';

  @override
  String get reminderOpenSettings => 'Deschide setările';

  @override
  String get tagsField => 'Etichete';

  @override
  String get tagsHint => 'Adaugă o etichetă';

  @override
  String tagsRemove(String name) {
    return 'Elimină eticheta $name';
  }

  @override
  String get tagsEmptyTitle => 'Încă nu există etichete';

  @override
  String get tagsEmptyMessage =>
      'Etichetele pe care le dai sarcinilor și notițelor se adună aici.';

  @override
  String get tagsPageDetail => 'Redenumește, unește sau elimină';

  @override
  String get tagsEdit => 'Editează eticheta';

  @override
  String tagsMerge(String name) {
    return 'Unește cu #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Tot ce are #$tag primește în loc #$name.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Elimini #$name de peste tot?';
  }

  @override
  String get tagsRemoveMessage => 'Sarcinile și notițele rămân.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de sarcini',
      few: '$count sarcini',
      one: '$count sarcină',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Acesta nu mai este aici';

  @override
  String get commonMissingMessage => 'Poate a fost șters. Întoarce-te ca să vezi tot restul.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Termen: $when';
  }

  @override
  String get notifyHabitBody => 'Și un pas mic contează. Începe când vrei.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Seria ta de $days de zile așteaptă ziua de azi.',
      few: 'Seria ta de $days zile așteaptă ziua de azi.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name se reînnoiește curând';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Buget atins';

  @override
  String get notifyBudgetCloseTitle => 'Buget aproape epuizat';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: $spent din $budget cheltuiți luna aceasta.';
  }

  @override
  String get notifyFocusDoneTitle => 'Sesiunea de focus s-a încheiat';

  @override
  String get notifyFocusDoneBody => 'Bravo. E timpul pentru o pauză.';

  @override
  String get notifyBreakDoneTitle => 'Pauza s-a terminat';

  @override
  String get notifyBreakDoneBody => 'Gata de runda următoare?';

  @override
  String get notifyFocusRunning => 'Focus în curs';

  @override
  String get notifyBreakRunning => 'În pauză';

  @override
  String get notifyFocusLiveBody => 'Atinge ca să revii în Vaelo.';

  @override
  String get channelTasks => 'Mementouri pentru sarcini';

  @override
  String get channelHabits => 'Mementouri pentru obiceiuri';

  @override
  String get channelEvents => 'Mementouri pentru evenimente';

  @override
  String get channelSubscriptions => 'Reînnoiri de abonamente';

  @override
  String get channelFocus => 'Focus și pauze';

  @override
  String get channelFocusLive => 'Cronometru în curs';

  @override
  String get channelBudgets => 'Alerte de buget';

  @override
  String get channelJournal => 'Memento pentru jurnal';

  @override
  String get channelReview => 'Memento pentru rezumatul săptămânii';

  @override
  String get channelBackup => 'Memento pentru copie';

  @override
  String get channelGoals => 'Mementouri pentru obiective';

  @override
  String get channelSummary => 'Privire asupra zilei';

  @override
  String get notifyActionDone => 'Gata';

  @override
  String notifyActionSnooze(String time) {
    return 'Peste $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name vine în curând';
  }

  @override
  String get notifyJournalTitle => 'Cum a fost ziua ta?';

  @override
  String get notifyJournalBody => 'Câteva cuvinte în jurnal sunt de ajuns.';

  @override
  String get notifyReviewTitle => 'E timpul să privești înapoi';

  @override
  String get notifyReviewBody => 'Săptămâna ta e gata pentru rezumat.';

  @override
  String get notifyBackupTitle => 'E timpul pentru o copie';

  @override
  String get notifyBackupNever => 'Nu ai încă nicio copie.';

  @override
  String notifyBackupLast(String date) {
    return 'Ultima ta copie este din $date.';
  }

  @override
  String get notifySummaryTitle => 'Ziua ta';

  @override
  String get notifyHidden => 'Deschide Vaelo ca să vezi.';

  @override
  String get tasksTitle => 'Sarcini';

  @override
  String get tasksViewToday => 'Astăzi';

  @override
  String get tasksViewUpcoming => 'Urmează';

  @override
  String get tasksViewOverdue => 'Întârziate';

  @override
  String get tasksViewAll => 'Deschise';

  @override
  String get tasksViewDone => 'Gata';

  @override
  String get tasksSearchHint => 'Caută sarcini, etichete și pași';

  @override
  String get tasksQuickAdd => 'Adaugă o sarcină pentru azi';

  @override
  String get tasksQuickAddAny => 'Adaugă o sarcină';

  @override
  String tasksQuickHelp(String time) {
    return 'Scrie o zi ca „mâine”, un ritm ca „în fiecare luni”, o oră ca $time, #cuvânt pentru o etichetă sau !, !! și !!! pentru prioritate';
  }

  @override
  String get tasksQuickDays =>
      'fiecare, câteva, două, trei, patru, cinci, șase, multe, puține, ultimele, primele, următoarele, alte, de, pe | trecută, trecut, viitoare, viitor | azi, astăzi | mâine | poimâine | luni | marți | miercuri | joi | vineri | sâmbătă | duminică';

  @override
  String get tasksQuickRepeats =>
      'în fiecare zi, zilnic, fiecare zi | în fiecare săptămână, săptămânal, fiecare săptămână | în fiecare lună, lunar, fiecare lună | în fiecare an, anual, fiecare an | în fiecare zi lucrătoare, în zilele lucrătoare | în fiecare luni, fiecare luni | în fiecare marți, fiecare marți | în fiecare miercuri, fiecare miercuri | în fiecare joi, fiecare joi | în fiecare vineri, fiecare vineri | în fiecare sâmbătă, fiecare sâmbătă | în fiecare duminică, fiecare duminică | la fiecare # zile, la # zile | la fiecare # săptămâni, la # săptămâni | la fiecare # luni, la # luni';

  @override
  String tasksQuickAdded(String day) {
    return 'Sarcină adăugată: $day';
  }

  @override
  String get tasksNew => 'Sarcină nouă';

  @override
  String get tasksEdit => 'Editează sarcina';

  @override
  String get tasksFieldTitle => 'Titlu';

  @override
  String get tasksFieldTitleHint => 'Ce trebuie făcut?';

  @override
  String get tasksFieldDescription => 'Descriere';

  @override
  String get tasksFieldDescriptionHint => 'Detalii, linkuri, context';

  @override
  String get tasksFieldPriority => 'Prioritate';

  @override
  String get tasksFieldDue => 'Termen';

  @override
  String get tasksFieldTime => 'Oră';

  @override
  String get tasksFieldRepeat => 'Repetare';

  @override
  String get tasksFieldGoal => 'Obiectiv';

  @override
  String get tasksFieldSteps => 'Pași';

  @override
  String get tasksNoGoal => 'Fără legătură cu un obiectiv';

  @override
  String get tasksNoDate => 'Fără dată';

  @override
  String get tasksNoTime => 'La orice oră';

  @override
  String get tasksStepHint => 'Adaugă un pas';

  @override
  String get tasksStepRemove => 'Elimină pasul';

  @override
  String get tasksPriorityNone => 'Niciuna';

  @override
  String get tasksPriorityLow => 'Scăzută';

  @override
  String get tasksPriorityMedium => 'Medie';

  @override
  String get tasksPriorityHigh => 'Ridicată';

  @override
  String tasksPriorityLabel(String level) {
    return 'Prioritate: $level';
  }

  @override
  String get tasksRepeatNever => 'Nu se repetă';

  @override
  String get tasksRepeatDaily => 'În fiecare zi';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La fiecare $count de zile',
      few: 'La fiecare $count zile',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'În fiecare săptămână';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La fiecare $count de săptămâni',
      few: 'La fiecare $count săptămâni',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'În fiecare lună';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La fiecare $count de luni',
      few: 'La fiecare $count luni',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'În fiecare an';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La fiecare $count de ani',
      few: 'La fiecare $count ani',
    );
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule: $days';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(nth, {
      'first': 'prima $name',
      'second': 'a doua $name',
      'third': 'a treia $name',
      'fourth': 'a patra $name',
      'other': 'ultima $name',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return 'Ziua $day';
  }

  @override
  String get tasksRepeatFromDone => 'după finalizare';

  @override
  String get tasksRepeatUnitDay => 'Zi';

  @override
  String get tasksRepeatUnitWeek => 'Săptămână';

  @override
  String get tasksRepeatUnitMonth => 'Lună';

  @override
  String get tasksRepeatUnitYear => 'An';

  @override
  String get tasksRepeatEvery => 'La fiecare';

  @override
  String get tasksRepeatWeekdays => 'În aceste zile';

  @override
  String get tasksRepeatWhichDay => 'Care zi';

  @override
  String get tasksRepeatAfterDone => 'Numără de la finalizare';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'Următoarea dată depinde de ziua în care termini, nu de cea planificată.';

  @override
  String get tasksRepeatEndDate => 'Până la o dată';

  @override
  String get tasksRepeatEndTimes => 'De un număr de ori';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De $count de ori',
      few: 'De $count ori',
      one: 'O dată',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Nu repeta';

  @override
  String get tasksComplete => 'Marchează ca făcută';

  @override
  String get tasksReopen => 'Redeschide';

  @override
  String get tasksCompletedToast => 'Gata. Bună treabă.';

  @override
  String tasksCompletedNext(String day) {
    return 'Gata. Următoarea: $day';
  }

  @override
  String get tasksPostponedToast => 'Mutată pe mâine';

  @override
  String get tasksDeleteTitle => 'Ștergi această sarcină?';

  @override
  String tasksSkippedToast(String day) {
    return 'Sărită. Data următoare: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Nu a mai rămas nimic pe azi';

  @override
  String get tasksEmptyTodayMessage => 'Bucură-te de spațiu sau plănuiește ceva mic.';

  @override
  String get tasksEmptyUpcomingTitle => 'Drumul e liber';

  @override
  String get tasksEmptyUpcomingMessage => 'Sarcinile cu o dată mai târzie vor aștepta aici.';

  @override
  String get tasksEmptyOverdueTitle => 'Totul e la zi';

  @override
  String get tasksEmptyOverdueMessage => 'Nicio sarcină nu a depășit termenul.';

  @override
  String get tasksEmptyUndatedTitle => 'Fiecare sarcină are o dată';

  @override
  String get tasksEmptyUndatedMessage =>
      'Ideile și sarcinile pentru cândva așteaptă aici, fără dată.';

  @override
  String get tasksEmptyAllTitle => 'Începe cu o singură sarcină';

  @override
  String get tasksEmptyAllMessage => 'Notează ce ai în minte. Detaliile pot veni mai târziu.';

  @override
  String get tasksEmptyDoneTitle => 'Nimic terminat încă';

  @override
  String get tasksEmptyDoneMessage => 'Aici se adună sarcinile terminate.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done din $total pași';
  }

  @override
  String get tasksDetail => 'Sarcină';

  @override
  String tasksCompletedOn(String day) {
    return 'Terminată: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Creată: $day';
  }

  @override
  String get tasksStartFocus => 'Concentrează-te pe asta';

  @override
  String get tasksFilterTitle => 'Sortează și filtrează';

  @override
  String get tasksFilterReset => 'Resetează filtrele';

  @override
  String filterRemove(String name) {
    return 'Elimină filtrul: $name';
  }

  @override
  String get tasksSavedFilters => 'Filtre salvate';

  @override
  String get tasksFilterName => 'Salvează filtrul ca…';

  @override
  String get tasksChange => 'Modifică';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de sarcini modificate',
      few: '$count sarcini modificate',
      one: '$count sarcină modificată',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Timp estimat';

  @override
  String get tasksNoPlanned => 'Fără estimare';

  @override
  String get tasksSwipePostpone => 'Amână';

  @override
  String get tasksSwipeMove => 'Alege altă zi';

  @override
  String get tasksSort => 'Sortează după';

  @override
  String get tasksSortOwn => 'Ordinea mea';

  @override
  String get tasksSortDue => 'Termen';

  @override
  String get tasksSortPriority => 'Prioritate';

  @override
  String get tasksSortTitle => 'Titlu';

  @override
  String get tasksSortNewest => 'Cele mai noi întâi';

  @override
  String get tasksSelect => 'Selectează sarcini';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selectate',
      few: '$count selectate',
      one: '$count selectată',
    );
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Selectează tot';

  @override
  String get tasksMove => 'Mută';

  @override
  String tasksMovedTo(String day) {
    return 'Data nouă: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de sarcini gata',
      few: '$count sarcini gata',
      one: '$count sarcină gata',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ștergi $count de sarcini?',
      few: 'Ștergi $count sarcini?',
      one: 'Ștergi $count sarcină?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Întârziată';

  @override
  String get habitsTitle => 'Obiceiuri';

  @override
  String get habitsNew => 'Obicei nou';

  @override
  String get habitsEdit => 'Editează obiceiul';

  @override
  String get habitsDetail => 'Obicei';

  @override
  String habitsProgressToday(String done, String total) {
    return '$done din $total făcute';
  }

  @override
  String get habitsAllDone => 'Toate obiceiurile sunt făcute. Superb.';

  @override
  String get habitsKeepGoing => 'Câte un pas mic pe rând.';

  @override
  String get habitsNoneDue => 'Nimic programat pentru această zi.';

  @override
  String get habitsEmptyTitle => 'Crește-ți primul obicei';

  @override
  String get habitsEmptyMessage =>
      'Alege ceva atât de mic încât să reușești și în cea mai grea zi.';

  @override
  String get habitsFieldName => 'Nume';

  @override
  String get habitsFieldNameHint => 'De exemplu Citește 10 pagini';

  @override
  String get habitsFieldDescription => 'De ce contează';

  @override
  String get habitsFieldDescriptionHint => 'Un motiv la care să te întorci';

  @override
  String get habitsFieldSchedule => 'Cât de des';

  @override
  String get habitsFieldTarget => 'De câte ori pe zi';

  @override
  String get habitsFieldUnit => 'Unitate';

  @override
  String get habitsFieldUnitHint => 'pahare, minute, pagini…';

  @override
  String get habitsReachTarget => 'Completează până la țintă';

  @override
  String get habitsFocusMinutes => 'Focusul se numără în minute';

  @override
  String get habitsFocusMinutesDetail =>
      'O sesiune de focus își adaugă minutele. Altfel se numără o dată.';

  @override
  String get habitsFieldStart => 'Data de început';

  @override
  String get habitsFieldReminder => 'Memento zilnic';

  @override
  String get habitsFieldColor => 'Culoare';

  @override
  String get habitsFieldIcon => 'Pictogramă';

  @override
  String get habitsScheduleDaily => 'Zilnic';

  @override
  String get habitsScheduleWeekdays => 'Zile';

  @override
  String get habitsSchedulePerWeek => 'Săptămânal';

  @override
  String get habitsScheduleInterval => 'Altfel';

  @override
  String get habitsScheduleTimesPerWeek => 'De câte ori pe săptămână';

  @override
  String get habitsScheduleEveryDays => 'La câte zile';

  @override
  String get habitsLabelDaily => 'În fiecare zi';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De $count de ori pe săptămână',
      few: 'De $count ori pe săptămână',
      one: 'O dată pe săptămână',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La fiecare $count de zile',
      few: 'La fiecare $count zile',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'În weekend';

  @override
  String get habitsLabelWorkdays => 'În zilele lucrătoare';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de zile',
      few: '$count zile',
      one: '$count zi',
      zero: 'Încă nicio serie',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de săptămâni',
      few: '$count săptămâni',
      one: '$count săptămână',
      zero: 'Încă nicio serie',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Seria actuală';

  @override
  String get habitsStatBest => 'Cea mai bună serie';

  @override
  String get habitsStatMonth => 'Ultimele 30 de zile';

  @override
  String get habitsStatWeek => 'Săptămâna aceasta';

  @override
  String get habitsStatTotal => 'Total';

  @override
  String get habitsHistoryHint => 'Atinge o zi trecută ca să o schimbi.';

  @override
  String get habitsWeeklyChart => 'Reușită pe săptămâni';

  @override
  String get habitsWeeklyChartLabel =>
      'Rata de reușită pentru fiecare dintre ultimele săptămâni';

  @override
  String habitsMark(String name) {
    return 'Marchează ca făcut: $name';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: $done din $total azi. Adaugă unul';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: $done din $total azi. Schimbă numărul';
  }

  @override
  String habitsUnmark(String name) {
    return 'Golește pentru această zi: $name';
  }

  @override
  String get habitsArchive => 'Arhivează';

  @override
  String get habitsRestore => 'Restaurează';

  @override
  String get habitsArchived => 'Obiceiuri arhivate';

  @override
  String get habitsArchivedToast => 'Obicei arhivat';

  @override
  String get habitsRestoredToast => 'Obicei restaurat';

  @override
  String get habitsArchivedEmpty => 'Niciun obicei arhivat';

  @override
  String get habitsArchivedEmptyMessage =>
      'Obiceiurile arhivate se odihnesc aici, cu istoricul lor.';

  @override
  String get habitsDeleteTitle => 'Ștergi acest obicei?';

  @override
  String get habitsDeleteMessage =>
      'Se șterge și tot istoricul lui. Arhivează-l dacă vrei să păstrezi datele.';

  @override
  String get habitsDone => 'Făcut';

  @override
  String get habitsNotDone => 'Nefăcut';

  @override
  String habitsWeekOf(String day) {
    return 'Săptămâna din $day';
  }

  @override
  String get habitsReorder => 'Schimbă ordinea';

  @override
  String habitsPausedUntil(String day) {
    return 'Pe pauză până pe $day';
  }

  @override
  String get habitsPauseTitle => 'Cât timp vrei să iei pauză?';

  @override
  String get habitsPauseOpen => 'Până îl reiau';

  @override
  String get habitsPauseDetail => 'Seria ta rămâne așa cum este';

  @override
  String get goalsTitle => 'Obiective';

  @override
  String get goalsNew => 'Obiectiv nou';

  @override
  String get goalsEdit => 'Editează obiectivul';

  @override
  String get goalsDetail => 'Obiectiv';

  @override
  String get goalsActive => 'Active';

  @override
  String get goalsCompleted => 'Atinse';

  @override
  String get goalsShortTerm => 'Termen scurt';

  @override
  String get goalsLongTerm => 'Termen lung';

  @override
  String get goalsEmptyTitle => 'Dă un nume următorului tău vârf';

  @override
  String get goalsEmptyMessage =>
      'Stabilește un obiectiv, împarte-l în etape și privește cum avansează.';

  @override
  String get goalsEmptyCompletedTitle => 'Arhiva ta așteaptă';

  @override
  String get goalsEmptyCompletedMessage => 'Obiectivele atinse se păstrează aici.';

  @override
  String get goalsFieldTitle => 'Titlu';

  @override
  String get goalsFieldTitleHint => 'De exemplu Aleargă un semimaraton';

  @override
  String get goalsFieldDescription => 'Descriere';

  @override
  String get goalsFieldDescriptionHint => 'Ce va fi diferit când ajungi acolo?';

  @override
  String get goalsFieldHorizon => 'Orizont';

  @override
  String get goalsFieldStart => 'Început';

  @override
  String get goalsFieldEnd => 'Data țintă';

  @override
  String get goalsFieldNoEnd => 'Fără sfârșit';

  @override
  String get goalsFieldTracking => 'Măsoară progresul prin';

  @override
  String get goalsFieldTarget => 'Valoare țintă';

  @override
  String get goalsFieldUnit => 'Unitate';

  @override
  String get goalsFieldUnitHint => 'km, pagini, …';

  @override
  String get goalsFieldMilestones => 'Etape';

  @override
  String get goalsTrackMilestones => 'Etape';

  @override
  String get goalsTrackTasks => 'Sarcini';

  @override
  String get goalsTrackValue => 'Un număr';

  @override
  String get goalsMilestoneHint => 'Adaugă o etapă';

  @override
  String get goalsMilestoneRemove => 'Elimină etapa';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done din $total etape';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done din $total sarcini';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value din $target';
  }

  @override
  String get goalsTargetInvalid => 'Introdu un număr mai mare decât zero';

  @override
  String get goalsEndBeforeStart => 'Data țintă este înainte de început';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Au rămas $days de zile',
      few: 'Au rămas $days zile',
      one: 'A rămas $days zi',
      zero: 'Termenul e azi',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days de zile întârziere',
      few: '$days zile întârziere',
      one: '$days zi întârziere',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Actualizează valoarea';

  @override
  String get goalsCurrentValue => 'Valoare actuală';

  @override
  String get goalsComplete => 'Încheie obiectivul';

  @override
  String get goalsReopen => 'Redeschide obiectivul';

  @override
  String goalsCompletedOn(String day) {
    return 'Atins: $day';
  }

  @override
  String get goalsReadyTitle => 'Ai reușit';

  @override
  String get goalsReadyMessage => 'Totul e făcut. Încheie obiectivul ca să rămână în arhivă.';

  @override
  String get goalsLinkedTasks => 'Sarcini legate';

  @override
  String get goalsAddTask => 'Adaugă sarcină';

  @override
  String get goalsNoTasks => 'Încă nu sunt sarcini. Adaugă următorul pas.';

  @override
  String get goalsNoMilestones => 'Încă nu sunt etape. Editează obiectivul ca să adaugi.';

  @override
  String get goalsChart => 'Progres în timp';

  @override
  String get goalsDeleteTitle => 'Ștergi acest obiectiv?';

  @override
  String get goalsDeleteMessage => 'Etapele lui sunt șterse. Sarcinile legate rămân.';

  @override
  String get goalsCelebrate => 'Obiectiv atins. A fost nevoie de caracter.';

  @override
  String get goalsLinkedHabits => 'Obiceiuri legate';

  @override
  String get goalsNoHabits =>
      'Leagă obiceiuri când le editezi și fiecare zi încheiată se numără aici.';

  @override
  String get goalsTargetSame => 'Începutul și ținta nu pot fi la fel';

  @override
  String get goalsFieldTimes => 'Zile încheiate de atins';

  @override
  String get goalsHabitsHint => 'Fiecare zi în care închei un obicei legat se numără ca una.';

  @override
  String get goalsFieldStartValue => 'Valoare de pornire';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done din $total zile';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, de coborât la $target';
  }

  @override
  String get notesTitle => 'Notițe';

  @override
  String get notesNew => 'Notiță nouă';

  @override
  String get notesNewChecklist => 'Listă nouă';

  @override
  String get notesActive => 'Notițe';

  @override
  String get notesFavorites => 'Favorite';

  @override
  String get notesArchived => 'Arhivă';

  @override
  String get notesSearchHint => 'Caută notițe și etichete';

  @override
  String get notesPinned => 'Fixate';

  @override
  String get notesOthers => 'Tot restul';

  @override
  String get notesSortEdited => 'Ultima editare';

  @override
  String get notesEmptyTitle => 'O pagină liniștită';

  @override
  String get notesEmptyMessage =>
      'Idei, liste și lucruri care merită păstrate. Vaelo salvează în timp ce scrii.';

  @override
  String get notesEmptyFavorites => 'Încă nicio favorită';

  @override
  String get notesEmptyFavoritesMessage => 'Atinge steaua dintr-o notiță ca să o ai aproape.';

  @override
  String get notesEmptyArchive => 'Arhiva e goală';

  @override
  String get notesEmptyArchiveMessage => 'Notițele puse deoparte pot fi căutate aici.';

  @override
  String get notesTitleHint => 'Titlu';

  @override
  String get notesBodyHint => 'Începe să scrii…';

  @override
  String get notesItemHint => 'Adaugă un element';

  @override
  String get notesItemRemove => 'Elimină elementul';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elimină $count de elemente bifate',
      few: 'Elimină $count elemente bifate',
      one: 'Elimină $count element bifat',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de elemente eliminate',
      few: '$count elemente eliminate',
      one: '$count element eliminat',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Mută elementele bifate jos';

  @override
  String get notesToChecklist => 'Transformă în listă';

  @override
  String get notesToText => 'Transformă în text';

  @override
  String get notesNowChecklist => 'Notița este acum o listă';

  @override
  String get notesNowText => 'Lista este acum un text';

  @override
  String get notesMakeTask => 'Fă din ea o sarcină';

  @override
  String get notesMakeTasks => 'Fă sarcini din elemente';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de sarcini adăugate',
      few: '$count sarcini adăugate',
      one: '$count sarcină adăugată',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Nu există niciun element nebifat';

  @override
  String get notesUntitled => 'Fără titlu';

  @override
  String notesEditedAt(String when) {
    return 'Editată: $when';
  }

  @override
  String get notesSaving => 'Se salvează…';

  @override
  String get notesPin => 'Fixează';

  @override
  String get notesUnpin => 'Anulează fixarea';

  @override
  String get notesFavorite => 'Adaugă la favorite';

  @override
  String get notesUnfavorite => 'Elimină din favorite';

  @override
  String get notesArchive => 'Arhivează';

  @override
  String get notesUnarchive => 'Scoate din arhivă';

  @override
  String get notesArchivedToast => 'Notiță arhivată';

  @override
  String get notesRestoredToast => 'Notiță restaurată';

  @override
  String get notesDetails => 'Detalii';

  @override
  String get notesColor => 'Culoare';

  @override
  String get notesNoColor => 'Fără culoare';

  @override
  String get notesDeleteTitle => 'Ștergi această notiță?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done din $total';
  }

  @override
  String get notesFormatBold => 'Aldin';

  @override
  String get notesFormatItalic => 'Cursiv';

  @override
  String get notesFormatUnderline => 'Subliniat';

  @override
  String get notesFormatStrike => 'Tăiat';

  @override
  String get notesFormatHighlight => 'Evidențiat';

  @override
  String get notesFormatHeading => 'Titlu';

  @override
  String get notesFormatBullets => 'Listă cu puncte';

  @override
  String get notesSaveAs => 'Salvează ca fișier';

  @override
  String get notesPhotosAdd => 'Adaugă fotografii';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Fotografia $number din $count';
  }

  @override
  String get notesPhotoRemoved => 'Fotografie ștearsă';

  @override
  String photosFull(String count) {
    return 'Aici încap cel mult $count fotografii';
  }

  @override
  String get notesPhotosFailed => 'Fotografiile nu au putut fi adăugate';

  @override
  String get notesFormatQuote => 'Citat';

  @override
  String get financeTitle => 'Bani';

  @override
  String get financeAdd => 'Înregistrare nouă';

  @override
  String get financeEdit => 'Editează înregistrarea';

  @override
  String get financeNet => 'Rămași luna aceasta';

  @override
  String get financeNetPast => 'Rămași';

  @override
  String get financeIncome => 'Venit';

  @override
  String get financeExpense => 'Cheltuială';

  @override
  String get financeExpenses => 'Cheltuieli';

  @override
  String get financeIncomes => 'Venituri';

  @override
  String get financeOverallBudget => 'Toată luna';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$spent din $budget cheltuiți';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'Au rămas $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Include $amount rămași de luna trecută';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Include $amount rămași din lunile anterioare';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount peste buget';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name a depășit bugetul lunar cu $amount.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name e aproape epuizat. Au rămas $amount.';
  }

  @override
  String get financeBudgets => 'Bugete';

  @override
  String get financeBudgetsEdit => 'Editează';

  @override
  String get financeBudgetsEmpty =>
      'Pune o limită lunară, iar Vaelo îți spune când se apropie.';

  @override
  String get financeBudgetsSet => 'Stabilește bugete';

  @override
  String get financeBudgetsIntro =>
      'Limitele sunt valabile în fiecare lună. Lasă un câmp gol dacă nu vrei limită.';

  @override
  String get financeMonthStart => 'Luna începe în';

  @override
  String get financeMonthStartDetail =>
      'De exemplu în ziua de salariu. Toate sumele unei luni țin cont de ea.';

  @override
  String get financeCarryOver => 'Reportează ce rămâne';

  @override
  String get financeCarryOverDetail =>
      'Ce a rămas dintr-un buget luna trecută se adaugă la luna aceasta.';

  @override
  String get financeCarryLast => 'Doar din luna trecută';

  @override
  String get financeCarryAll => 'Se adună în fiecare lună';

  @override
  String financeBudgetField(String name) {
    return 'Limita lunară pentru $name';
  }

  @override
  String get financeBudgetRemove => 'Elimină limita';

  @override
  String get financeNoLimit => 'Fără limită';

  @override
  String get financeCategories => 'Unde s-au dus';

  @override
  String get financeOther => 'Altele';

  @override
  String get financeTrend => 'Cheltuieli pe luni';

  @override
  String get financeRecent => 'Înregistrări recente';

  @override
  String get financeHistory => 'Istoric';

  @override
  String get financeHistorySearch => 'Caută în descrieri';

  @override
  String get financeEmptyTitle => 'Un început curat';

  @override
  String get financeEmptyMessage => 'Adaugă ce intră și ce iese. Luna se adună singură.';

  @override
  String get financeFieldAmount => 'Sumă';

  @override
  String get financeAmountInvalid => 'Introdu o sumă mai mare decât zero';

  @override
  String get financeFieldDescription => 'Descriere';

  @override
  String get financeFieldDescriptionHint => 'Pentru ce a fost?';

  @override
  String get financeFieldDay => 'Dată';

  @override
  String get financeFieldStarred => 'Important';

  @override
  String get financeFieldStarredDetail => 'Apare și pe linia vieții tale';

  @override
  String get financeFromSubscription => 'Înregistrată dintr-un abonament';

  @override
  String get financeDeleteTitle => 'Ștergi această înregistrare?';

  @override
  String get financeDeleteMessage => 'Dispare din toate totalurile.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Reînnoiri care mai vin luna aceasta: $amount';
  }

  @override
  String get entryPartAdd => 'Desparte o parte';

  @override
  String get entryPartAddDetail => 'De exemplu săpunul dintre alimente';

  @override
  String get entryPartsTooMuch => 'Părțile depășesc suma';

  @override
  String get entryReceipt => 'Bon';

  @override
  String get rulesTitle => 'Reguli de categorii';

  @override
  String get rulesIntro =>
      'Plățile de la bancă cu aceste cuvinte își primesc singure categoria.';

  @override
  String get rulesNew => 'Regulă nouă';

  @override
  String get rulesWords => 'Cuvinte din plată';

  @override
  String get rulesWordsHint => 'De exemplu numele unui magazin';

  @override
  String get rangeAny => 'Oricând';

  @override
  String get rangeOwn => 'Alege zilele';

  @override
  String get rangeFirst => 'Prima zi';

  @override
  String get rangeLast => 'Ultima zi';

  @override
  String get accountsTitle => 'Conturi';

  @override
  String get accountsField => 'Cont';

  @override
  String get accountsNone => 'Fără cont';

  @override
  String get accountsNew => 'Cont nou';

  @override
  String get accountsEdit => 'Editează contul';

  @override
  String get accountsTotal => 'Toate conturile împreună';

  @override
  String get accountsBalance => 'Sold';

  @override
  String get accountsEmptyTitle => 'Unde sunt banii tăi';

  @override
  String get accountsEmptyMessage =>
      'Adaugă conturile bancare, cardurile și numerarul ca să vezi cât ai pe ele.';

  @override
  String get accountsNameHint => 'De exemplu Cont curent';

  @override
  String get accountsOpening => 'Cât era la început';

  @override
  String get accountsOpeningDetail =>
      'Înainte de prima înregistrare pe care o adaugi în Vaelo.';

  @override
  String get accountsHas => 'Bani';

  @override
  String get accountsOwes => 'Datorie';

  @override
  String get accountsGone => 'Cont șters';

  @override
  String get accountsNoMoves => 'Aici apare ce iese din acest cont sau intră în el.';

  @override
  String get accountsDeleteTitle => 'Ștergi acest cont?';

  @override
  String get accountsDeleteMessage =>
      'Înregistrările lui rămân, dar nu mai aparțin niciunui cont.';

  @override
  String get transfersTitle => 'Transferuri';

  @override
  String get transferNew => 'Transferă bani';

  @override
  String get transferEdit => 'Editează transferul';

  @override
  String get transferFrom => 'Din';

  @override
  String get transferTo => 'În';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return 'Din $name';
  }

  @override
  String transferToName(String name) {
    return 'În $name';
  }

  @override
  String get transferSame => 'Alege două conturi diferite';

  @override
  String get transferNote => 'Un transfer nu se numără nici ca venit, nici ca cheltuială.';

  @override
  String get transferDeleteTitle => 'Ștergi acest transfer?';

  @override
  String get statementTitle => 'Extras de cont';

  @override
  String get statementImport => 'Importă un extras de cont';

  @override
  String get statementImportDetail =>
      'Adaugă plățile dintr-un fișier de la banca ta: CSV, OFX, QIF, CAMT sau MT940';

  @override
  String get statementEmpty =>
      'Nu s-au găsit plăți. Alege un fișier CSV, OFX, QIF, CAMT sau MT940 de la banca ta.';

  @override
  String get statementNothing => 'Nicio plată cu aceste coloane';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de plăți noi',
      few: '$count plăți noi',
      one: '$count plată nouă',
      zero: 'Nicio plată nouă',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de plăți sunt deja în Vaelo și sunt omise.',
      few: '$count plăți sunt deja în Vaelo și sunt omise.',
      one: '$count plată este deja în Vaelo și este omisă.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de plăți adăugate',
      few: '$count plăți adăugate',
      one: '$count plată adăugată',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Coloanele din fișier';

  @override
  String statementColumn(String number) {
    return 'Coloana $number';
  }

  @override
  String get statementOrder => 'Ordinea în dată';

  @override
  String get statementDayFirst => 'Ziua, apoi luna';

  @override
  String get statementMonthFirst => 'Luna, apoi ziua';

  @override
  String get statementIncome => 'Coloană separată pentru venituri';

  @override
  String get statementPlus => 'Sume fără minus';

  @override
  String get subsTitle => 'Abonamente';

  @override
  String get subsNew => 'Abonament nou';

  @override
  String get subsEdit => 'Editează abonamentul';

  @override
  String get subsPerMonth => 'Pe lună';

  @override
  String get subsPerYear => 'Pe an';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de abonamente active',
      few: '$count abonamente active',
      one: '$count abonament activ',
      zero: 'Niciun abonament activ',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Următorul: $name, $day';
  }

  @override
  String get subsUpcoming => 'În curând';

  @override
  String get subsPaused => 'Pe pauză';

  @override
  String get subsOver => 'Încheiat';

  @override
  String subsInstalment(String number, String total) {
    return '$number din $total';
  }

  @override
  String get subsEmptyTitle => 'Încă nu se reînnoiește nimic';

  @override
  String get subsEmptyMessage =>
      'Adaugă ce plătești regulat. Fiecare reînnoire se înregistrează ca o singură cheltuială în ziua ei.';

  @override
  String get subsFieldName => 'Nume';

  @override
  String get subsFieldNameHint => 'De exemplu Muzică online';

  @override
  String get subsFieldCycle => 'Perioada de plată';

  @override
  String get subsWeekly => 'Săptămânal';

  @override
  String get subsMonthly => 'Lunar';

  @override
  String get subsQuarterly => 'Trimestrial';

  @override
  String get subsYearly => 'Anual';

  @override
  String get subsPerWeekShort => '/ săptămână';

  @override
  String get subsPerMonthShort => '/ lună';

  @override
  String get subsPerQuarterShort => '/ trimestru';

  @override
  String get subsPerYearShort => '/ an';

  @override
  String get subsFieldStart => 'Prima plată';

  @override
  String get subsFieldStartDetail => 'Reînnoirile dinainte de azi nu se înregistrează';

  @override
  String get subsFieldNote => 'Notiță';

  @override
  String get subsFieldNoteHint => 'Plan, cont sau cum anulezi';

  @override
  String get subsReminderDay => 'În aceeași zi';

  @override
  String get subsPause => 'Pune pe pauză';

  @override
  String get subsResume => 'Reia';

  @override
  String get subsPausedToast => 'Pe pauză. Nicio reînnoire până când îl reiei.';

  @override
  String get subsResumedToast => 'Reluat';

  @override
  String get subsDeleteTitle => 'Ștergi acest abonament?';

  @override
  String get subsDeleteMessage => 'Plățile deja înregistrate rămân în istoric.';

  @override
  String subsRenews(String day) {
    return 'Se reînnoiește: $day';
  }

  @override
  String get subsBookedOnce => 'Reînnoirile se adaugă singure la cheltuieli, exact o dată.';

  @override
  String get subsIncome => 'Venit regulat';

  @override
  String get subsIncomeNew => 'Venit regulat nou';

  @override
  String get subsIncomeEdit => 'Editează venitul regulat';

  @override
  String subsIncomeNext(String day) {
    return 'Următoarea plată: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Ștergi acest venit regulat?';

  @override
  String get calendarTitle => 'Calendar';

  @override
  String get calendarMonth => 'Lună';

  @override
  String get calendarWeek => 'Săptămână';

  @override
  String get calendarDay => 'Zi';

  @override
  String get calendarPreviousDay => 'Ziua precedentă';

  @override
  String get calendarNextDay => 'Ziua următoare';

  @override
  String get calendarNewEvent => 'Eveniment nou';

  @override
  String get calendarEditEvent => 'Editează evenimentul';

  @override
  String get calendarToday => 'Mergi la azi';

  @override
  String get calendarEvents => 'Evenimente';

  @override
  String get calendarFilterTasks => 'Sarcini';

  @override
  String get calendarFilterHabits => 'Obiceiuri';

  @override
  String get calendarFilterGoals => 'Obiective';

  @override
  String get calendarFilterMoney => 'Reînnoiri';

  @override
  String get calendarNothing => 'Nimic planificat';

  @override
  String get calendarNothingMessage => 'O zi liberă. Bucură-te de ea sau umple-o.';

  @override
  String get calendarUpcoming => 'Evenimente viitoare';

  @override
  String get calendarNoUpcoming => 'Niciun eveniment în următoarele 60 de zile.';

  @override
  String get calendarFieldTitle => 'Titlu';

  @override
  String get calendarFieldTitleHint => 'Ce se întâmplă?';

  @override
  String get calendarFieldAllDay => 'Toată ziua';

  @override
  String get calendarFieldStarts => 'Începe';

  @override
  String get calendarFieldEnds => 'Se termină';

  @override
  String get calendarFieldLocation => 'Loc';

  @override
  String get calendarFieldLocationHint => 'Unde?';

  @override
  String get calendarFieldNotes => 'Notițe';

  @override
  String get calendarFieldNotesHint => 'Ceva de ținut minte';

  @override
  String get calendarEndInvalid => 'Sfârșitul este înainte de început';

  @override
  String get calendarDeleteTitle => 'Ștergi acest eveniment?';

  @override
  String get calendarDeleteMessage => 'Evenimentul și mementoul lui sunt eliminate.';

  @override
  String get calendarGoalDue => 'Data țintă a obiectivului';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Etapă din $goal';
  }

  @override
  String get calendarHabitDone => 'Făcut';

  @override
  String get calendarRenewal => 'Reînnoire de abonament';

  @override
  String get calendarPreviousWeek => 'Săptămâna precedentă';

  @override
  String get calendarNextWeek => 'Săptămâna următoare';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de elemente',
      few: '$count elemente',
      one: '$count element',
      zero: 'nimic planificat',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'până la $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Doar $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day și după';
  }

  @override
  String get calendarDeleteAll => 'Toate datele';

  @override
  String get calendarFieldUntil => 'Repetă până la';

  @override
  String get calendarSaveTitle => 'Ce vrei să schimbi?';

  @override
  String get focusTitle => 'Focus';

  @override
  String get focusToday => 'Focus astăzi';

  @override
  String focusGoalOf(String goal) {
    return 'obiectiv: $goal';
  }

  @override
  String get focusStart => 'Începe';

  @override
  String get focusPhaseFocus => 'Focus';

  @override
  String get focusPhaseShortBreak => 'Pauză scurtă';

  @override
  String get focusPhaseLongBreak => 'Pauză lungă';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Runda $round din $rounds';
  }

  @override
  String get focusPause => 'Pauză';

  @override
  String get focusResume => 'Continuă';

  @override
  String get focusFinish => 'Încheie acum';

  @override
  String get focusSkipBreak => 'Sari peste pauză';

  @override
  String get focusFinishTitle => 'Închei această sesiune?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Timpul de până acum se păstrează: $minutes.';
  }

  @override
  String get focusFinishShortMessage =>
      'A trecut mai puțin de un minut, așa că nu se înregistrează nimic.';

  @override
  String get focusPausedState => 'Pe pauză';

  @override
  String get focusReturn => 'Deschide sesiunea';

  @override
  String focusEndsAt(String time) {
    return 'Se termină la $time';
  }

  @override
  String focusSince(String time) {
    return 'De la $time';
  }

  @override
  String get focusPlanTitle => 'Ritm';

  @override
  String get focusPlanEdit => 'Ajustează ritmul';

  @override
  String get focusFieldLength => 'Focus';

  @override
  String get focusFieldShortBreak => 'Pauză scurtă';

  @override
  String get focusFieldLongBreak => 'Pauză lungă';

  @override
  String get focusFieldRounds => 'Runde până la pauza lungă';

  @override
  String get focusFieldGoal => 'Obiectiv zilnic';

  @override
  String get focusOpenEnded => 'Cronometru';

  @override
  String get focusOpenEndedDetail => 'Numără în sus până termini';

  @override
  String get focusPresets => 'Ritmurile tale';

  @override
  String get focusPresetName => 'Salvează ritmul ca…';

  @override
  String get focusAutoStart => 'Continuă de la sine';

  @override
  String get focusAutoStartDetail =>
      'Pauzele și rundele se succed fără atingere cât timp Vaelo este deschis';

  @override
  String get focusKeepAwake => 'Ține ecranul aprins';

  @override
  String get focusKeepAwakeDetail => 'Cât timp cronometrul este pe ecran';

  @override
  String get focusTask => 'Lucrezi la';

  @override
  String get focusTaskNone => 'Nimic anume';

  @override
  String get focusTaskPick => 'La ce vei lucra?';

  @override
  String get focusDoneTitle => 'Bravo';

  @override
  String focusDoneMessage(String time) {
    return '$time de atenție deplină.';
  }

  @override
  String get focusBreakDoneTitle => 'E mai bine?';

  @override
  String get focusBreakDoneMessage => 'Pauza s-a terminat. Începe când vrei.';

  @override
  String get focusStartShortBreak => 'Începe pauza scurtă';

  @override
  String get focusStartLongBreak => 'Începe pauza lungă';

  @override
  String get focusStartNext => 'Începe runda următoare';

  @override
  String get focusLeave => 'Destul deocamdată';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Săptămâna aceasta';

  @override
  String get focusGoalLine => 'Obiectiv';

  @override
  String get focusHistory => 'Istoricul sesiunilor';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de sesiuni',
      few: '$count sesiuni',
      one: '$count sesiune',
      zero: 'Nicio sesiune',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Adaugă o sesiune';

  @override
  String get focusSessionEdit => 'Editează sesiunea';

  @override
  String get focusSessionLength => 'Timp de concentrare';

  @override
  String get focusSessionAhead => 'Această sesiune s-ar încheia în viitor';

  @override
  String get focusAverage => 'Media pe zi activă';

  @override
  String get focusBestDay => 'Cea mai bună zi';

  @override
  String get focusSessionFull => 'Completă';

  @override
  String get focusSessionPart => 'Încheiată mai devreme';

  @override
  String get focusDeleteTitle => 'Ștergi această sesiune?';

  @override
  String get focusDeleteMessage => 'Timpul și XP-ul ei sunt eliminate.';

  @override
  String get focusEmptyTitle => 'Loc de gândit';

  @override
  String get focusEmptyMessage =>
      'Alege un singur lucru, pornește cronometrul și lasă restul să aștepte.';

  @override
  String get focusExactTitle => 'Lasă cronometrul să sune la timp';

  @override
  String get focusExactMessage =>
      'Android poate întârzia semnalul de final dacă Vaelo nu are voie să seteze alarme exacte.';

  @override
  String get focusExactAllow => 'Permite';

  @override
  String get focusMinimize => 'Minimizează';

  @override
  String get journalTitle => 'Jurnal';

  @override
  String get journalToday => 'Cum a fost azi?';

  @override
  String get journalWrite => 'Scrie pagina de azi';

  @override
  String get journalContinue => 'Continuă pagina de azi';

  @override
  String get journalSearch => 'Caută în paginile tale';

  @override
  String get journalMoodQuestion => 'Cum te simți?';

  @override
  String get journalMoodRough => 'Greu';

  @override
  String get journalMoodLow => 'Trist';

  @override
  String get journalMoodSteady => 'Stabil';

  @override
  String get journalMoodGood => 'Bine';

  @override
  String get journalMoodRadiant => 'Radios';

  @override
  String get journalHighlight => 'Cel mai bun moment al zilei';

  @override
  String get journalHighlightHint => 'Și un lucru mic contează';

  @override
  String get journalRating => 'Cum a fost ziua în ansamblu?';

  @override
  String journalRatingValue(String rating) {
    return '$rating din 10';
  }

  @override
  String get journalQuestions => 'Trei întrebări';

  @override
  String get journalOwnQuestions => 'Întrebările tale';

  @override
  String get journalOwnIntro => 'Jurnalul le pune în fiecare zi.';

  @override
  String get journalQuestionNew => 'Întrebare nouă';

  @override
  String get journalQuestionEdit => 'Editează întrebarea';

  @override
  String get journalQuestionHint => 'De exemplu: Ce m-a făcut să râd?';

  @override
  String get journalQuestionDrop => 'Nu mai întreba';

  @override
  String get journalQuestionsAside => 'Nu se mai întreabă';

  @override
  String get journalQuestionAgain => 'Întreabă din nou';

  @override
  String get journalVaeloQuestions => 'Întrebări de la Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Trei în fiecare zi, mereu altele';

  @override
  String get journalAnswerHint => 'Răspunsul tău';

  @override
  String get journalReflection => 'Mai ai ceva pe suflet?';

  @override
  String get journalReflectionHint => 'Scrie liber. Rămâne pe dispozitivul tău.';

  @override
  String get journalPromptGrateful => 'Pentru ce simți recunoștință azi?';

  @override
  String get journalPromptLearned => 'Ce ai învățat azi?';

  @override
  String get journalPromptProud => 'Cu ce te mândrești azi?';

  @override
  String get journalPromptChallenge => 'Ce a fost greu și cum ai făcut față?';

  @override
  String get journalPromptEnergy => 'Ce ți-a dat energie și ce ți-a luat-o?';

  @override
  String get journalPromptKindness => 'Cine a fost bun cu tine sau pe cine ai ajutat?';

  @override
  String get journalPromptDifferently => 'Ce ai face altfel?';

  @override
  String get journalPromptLookingForward => 'Ce aștepți cu bucurie?';

  @override
  String get journalPromptLetGo => 'Ce poți lăsa în urmă în seara asta?';

  @override
  String get journalEmptyTitle => 'Povestea ta începe aici';

  @override
  String get journalEmptyMessage =>
      'Câteva rânduri sincere pe zi. Criptate și doar pe acest dispozitiv.';

  @override
  String get journalEntries => 'Pagini';

  @override
  String get journalMonthEmpty => 'Nicio pagină în această lună.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days de zile la rând',
      few: '$days zile la rând',
      one: '$days zi la rând',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Ștergi această pagină?';

  @override
  String get journalNoWords => 'Doar starea';

  @override
  String get journalPrivate => 'Privat. Nu părăsește niciodată acest dispozitiv.';

  @override
  String get journalFuture => 'Ziua aceasta nu a venit încă.';

  @override
  String get reviewTitle => 'Rezumatul săptămânii';

  @override
  String get reviewScore => 'Scorul săptămânii';

  @override
  String reviewScoreUp(String points) {
    return 'Cu $points puncte mai mult decât săptămâna dinainte';
  }

  @override
  String reviewScoreDown(String points) {
    return 'Cu $points puncte mai puțin decât săptămâna dinainte';
  }

  @override
  String get reviewScoreSame => 'La fel ca săptămâna dinainte';

  @override
  String get reviewScoreNone =>
      'Încă nu sunt destule date. Scorul apare când planifici, bifezi sau te concentrezi.';

  @override
  String get reviewCompleted => 'Terminate';

  @override
  String get reviewPostponed => 'Amânate';

  @override
  String get reviewHabitRate => 'Obiceiuri ținute';

  @override
  String get reviewFocusTime => 'Timp de focus';

  @override
  String get reviewCompletedTasks => 'Ce ai terminat';

  @override
  String get reviewPostponedTasks => 'Ce s-a mutat mai departe';

  @override
  String get reviewNoCompleted => 'Nicio sarcină terminată săptămâna aceasta.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'și încă $count');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Obiceiuri';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done din $expected';
  }

  @override
  String get reviewGoals => 'Obiective în mișcare';

  @override
  String reviewGoalChange(String before, String after) {
    return 'De la $before la $after';
  }

  @override
  String get reviewNoGoals => 'Niciun obiectiv nu s-a mișcat săptămâna aceasta.';

  @override
  String get reviewMoney => 'Bani';

  @override
  String get reviewMoneyNet => 'Rămași';

  @override
  String get reviewMood => 'Starea medie';

  @override
  String get reviewNotes => 'Notițele tale';

  @override
  String get reviewWins => 'Ce a mers bine?';

  @override
  String get reviewWinsHint => 'Reușite, mari și mici';

  @override
  String get reviewLessons => 'Ce iei cu tine?';

  @override
  String get reviewLessonsHint => 'Ceva de păstrat, de schimbat sau de oprit';

  @override
  String get reviewIntentions => 'Intențiile săptămânii';

  @override
  String get reviewNextIntentions => 'Stabilește pentru săptămâna viitoare';

  @override
  String get reviewIntentionHint => 'Un singur lucru care contează';

  @override
  String get reviewIntentionRemove => 'Elimină intenția';

  @override
  String get reviewIntention => 'Intenție';

  @override
  String get reviewNoIntentions => 'Nimic stabilit pentru săptămâna aceasta.';

  @override
  String get achTitle => 'Realizări';

  @override
  String achLevel(String level) {
    return 'Nivelul $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP până la nivelul $level';
  }

  @override
  String get achBadges => 'Insigne';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked din $total';
  }

  @override
  String get achGroupTasks => 'Lucruri făcute';

  @override
  String get achGroupHabits => 'Obiceiuri';

  @override
  String get achGroupFocus => 'Focus';

  @override
  String get achGroupGoals => 'Obiective';

  @override
  String get achGroupReflection => 'Reflecție';

  @override
  String get achGroupConsistency => 'Constanță';

  @override
  String achProgress(String value, String target) {
    return '$value din $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Câștigată: $day';
  }

  @override
  String get achLocked => 'Încă necâștigată';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Lumi de culoare';

  @override
  String get achRewardsMessage =>
      'Nivelurile noi deblochează culori noi pentru toată aplicația.';

  @override
  String achRewardLocked(String level) {
    return 'De la nivelul $level';
  }

  @override
  String get achRewardApplied => 'În uz';

  @override
  String get achHistory => 'Istoric XP';

  @override
  String get achHistoryEmpty => 'XP apare aici imediat ce termini ceva.';

  @override
  String get achXpWeek => 'XP în ultimele 7 zile';

  @override
  String get achSourceTask => 'Sarcină terminată';

  @override
  String get achSourceHabit => 'Obicei ținut';

  @override
  String get achSourceFocus => 'Sesiune de focus';

  @override
  String get achSourceGoal => 'Obiectiv atins';

  @override
  String get achSourceMilestone => 'Etapă atinsă';

  @override
  String get achSourceJournal => 'Pagină de jurnal';

  @override
  String get achSourceReview => 'Rezumatul săptămânii';

  @override
  String get achSourceAchievement => 'Insignă câștigată';

  @override
  String get achUnlockedTitle => 'Insignă câștigată';

  @override
  String achLevelUpTitle(String level) {
    return 'Nivelul $level';
  }

  @override
  String get achLevelUpMessage => 'Munca ta constantă se vede.';

  @override
  String achLevelUpReward(String name) {
    return '$name este acum disponibil în Lumi de culoare.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de insigne câștigate',
      few: '$count insigne câștigate',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Nu ai stat degeaba. Le găsești pe toate în Realizări.';

  @override
  String get achContinue => 'Continuă';

  @override
  String get achView => 'Vezi tot';

  @override
  String get auraDawn => 'Zori';

  @override
  String get auraTide => 'Maree';

  @override
  String get auraPolar => 'Polar';

  @override
  String get auraRosewood => 'Palisandru';

  @override
  String get auraMeadow => 'Pajiște';

  @override
  String get auraTwilight => 'Amurg';

  @override
  String get auraSolar => 'Solar';

  @override
  String get badgeFirstStep => 'Primul pas';

  @override
  String get badgeFirstStepInfo => 'Termină prima sarcină';

  @override
  String get badgeSteadyHands => 'Mână sigură';

  @override
  String get badgeSteadyHandsInfo => 'Termină 25 de sarcini';

  @override
  String get badgeCentury => 'Suta';

  @override
  String get badgeCenturyInfo => 'Termină 100 de sarcini';

  @override
  String get badgeUnstoppable => 'De neoprit';

  @override
  String get badgeUnstoppableInfo => 'Termină 500 de sarcini';

  @override
  String get badgeEyeOnTheBall => 'Cu ochii pe țintă';

  @override
  String get badgeEyeOnTheBallInfo => 'Termină 20 de sarcini cu prioritate ridicată';

  @override
  String get badgeThreeInARow => 'Trei la rând';

  @override
  String get badgeThreeInARowInfo => 'Termină o sarcină 3 zile la rând';

  @override
  String get badgeWeekOfWins => 'Săptămâna victoriilor';

  @override
  String get badgeWeekOfWinsInfo => 'Termină o sarcină 7 zile la rând';

  @override
  String get badgeMonthOfWins => 'Luna victoriilor';

  @override
  String get badgeMonthOfWinsInfo => 'Termină o sarcină 30 de zile la rând';

  @override
  String get badgeSeedPlanted => 'Sămânță plantată';

  @override
  String get badgeSeedPlantedInfo => 'Bifează un obicei pentru prima dată';

  @override
  String get badgeWeekStreak => 'Ritm';

  @override
  String get badgeWeekStreakInfo => 'Atinge o serie de 7 la un obicei';

  @override
  String get badgeTakingRoot => 'Prinde rădăcini';

  @override
  String get badgeTakingRootInfo => 'Atinge o serie de 21 la un obicei';

  @override
  String get badgeSecondNature => 'A doua natură';

  @override
  String get badgeSecondNatureInfo => 'Atinge o serie de 66 la un obicei';

  @override
  String get badgeHundredCheckIns => 'De o sută de ori';

  @override
  String get badgeHundredCheckInsInfo => 'Bifează obiceiuri de 100 de ori';

  @override
  String get badgeDeepBreath => 'Respirație adâncă';

  @override
  String get badgeDeepBreathInfo => 'Termină prima sesiune de focus';

  @override
  String get badgeInTheZone => 'În elementul tău';

  @override
  String get badgeInTheZoneInfo => 'Concentrează-te 2 ore într-o zi';

  @override
  String get badgeTenHours => 'Zece ore în adânc';

  @override
  String get badgeTenHoursInfo => 'Concentrează-te 10 ore în total';

  @override
  String get badgeFiftyHours => 'Maestrul liniștii';

  @override
  String get badgeFiftyHoursInfo => 'Concentrează-te 50 de ore în total';

  @override
  String get badgeFirstMilestone => 'Pe hartă';

  @override
  String get badgeFirstMilestoneInfo => 'Atinge prima etapă';

  @override
  String get badgeSummit => 'Vârful';

  @override
  String get badgeSummitInfo => 'Atinge un obiectiv';

  @override
  String get badgeMountainRange => 'Lanț muntos';

  @override
  String get badgeMountainRangeInfo => 'Atinge 5 obiective';

  @override
  String get badgeDearDiary => 'Dragă jurnalule';

  @override
  String get badgeDearDiaryInfo => 'Scrie prima pagină de jurnal';

  @override
  String get badgeHonestWeek => 'Săptămână sinceră';

  @override
  String get badgeHonestWeekInfo => 'Scrie în jurnal 7 zile la rând';

  @override
  String get badgePenInHand => 'Cu pixul în mână';

  @override
  String get badgePenInHandInfo => 'Scrie 25 de notițe';

  @override
  String get badgeLookingBack => 'Privire înapoi';

  @override
  String get badgeLookingBackInfo => 'Scrie primul rezumat al săptămânii';

  @override
  String get badgeFourSundays => 'Patru duminici';

  @override
  String get badgeFourSundaysInfo => 'Scrie 4 rezumate ale săptămânii';

  @override
  String get badgeLevelFive => 'În ascensiune';

  @override
  String get badgeLevelFiveInfo => 'Atinge nivelul 5';

  @override
  String get badgeLevelTen => 'Miezul zilei';

  @override
  String get badgeLevelTenInfo => 'Atinge nivelul 10';

  @override
  String get badgeSaveTheDate => 'Dată notată';

  @override
  String get badgeSaveTheDateInfo => 'Adaugă primul eveniment în calendar';

  @override
  String get badgeWellPlanned => 'Bine planificat';

  @override
  String get badgeWellPlannedInfo => 'Adaugă 25 de evenimente în calendar';

  @override
  String get badgeEveryCoin => 'Fiecare ban contează';

  @override
  String get badgeEveryCoinInfo => 'Notează primul venit sau prima cheltuială';

  @override
  String get badgeClearView => 'Imagine clară';

  @override
  String get badgeClearViewInfo => 'Notează venituri sau cheltuieli în 30 de zile diferite';

  @override
  String get badgeInThePlus => 'Pe plus';

  @override
  String get badgeInThePlusInfo => 'Încheie o lună cu venituri mai mari decât cheltuielile';

  @override
  String get timelineTitle => 'Linia vieții';

  @override
  String get timelineTasks => 'Sarcini';

  @override
  String get timelineHabits => 'Obiceiuri';

  @override
  String get timelineGoals => 'Obiective';

  @override
  String get timelineFocus => 'Focus';

  @override
  String get timelineJournal => 'Jurnal';

  @override
  String get timelineNotes => 'Notițe';

  @override
  String get timelineMoney => 'Bani';

  @override
  String get timelineBadges => 'Insigne';

  @override
  String get timelineTaskDone => 'Sarcină terminată';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Serie de $days de zile atinsă',
      few: 'Serie de $days zile atinsă',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Etapă atinsă';

  @override
  String get timelineGoal => 'Obiectiv atins';

  @override
  String timelineFocused(String time) {
    return 'Focus timp de $time';
  }

  @override
  String get timelineJournalWritten => 'Pagină de jurnal scrisă';

  @override
  String get timelineNoteWritten => 'Notiță scrisă';

  @override
  String get timelineEvent => 'Eveniment';

  @override
  String get timelineReview => 'Privire înapoi asupra unei săptămâni';

  @override
  String timelineMoneyIn(String amount) {
    return 'Primit: $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Cheltuit: $amount';
  }

  @override
  String get timelineBadge => 'Insignă câștigată';

  @override
  String get timelineEmptyTitle => 'Linia ta începe azi';

  @override
  String get timelineEmptyMessage => 'Sarcini terminate, serii, notițe și etape se adună aici.';

  @override
  String get timelineAllTime => 'Tot timpul';

  @override
  String get statsTitle => 'Statistici';

  @override
  String get statsDay => 'Zi';

  @override
  String get statsWeek => 'Săptămână';

  @override
  String get statsMonth => 'Lună';

  @override
  String get statsYear => 'An';

  @override
  String statsYearTitle(String year) {
    return 'Anul tău $year';
  }

  @override
  String get statsYearBest => 'Cea mai bună lună';

  @override
  String get statsYearHabit => 'Cel mai respectat obicei';

  @override
  String get statsScore => 'Productivitate';

  @override
  String get statsScoreInfo => 'Cum funcționează scorul';

  @override
  String get statsScoreExplain =>
      'Scorul ține cont de sarcinile terminate (40), obiceiurile ținute (30), focusul față de obiectivul tău (20) și zilele de jurnal (10). Ce nu folosești nu se pune la socoteală, așa că nu scade niciodată scorul.';

  @override
  String get statsNoData => 'Nimic înregistrat în această perioadă';

  @override
  String get statsNoDataMessage =>
      'Planifică o sarcină, bifează un obicei sau concentrează-te puțin.';

  @override
  String get statsGrowth => 'Creștere în timp';

  @override
  String get statsTasks => 'Sarcini';

  @override
  String get statsTaskRate => 'Rata de finalizare';

  @override
  String get statsTasksDone => 'Terminate pe zi';

  @override
  String get statsTasksDoneMonth => 'Terminate pe lună';

  @override
  String statsDoneOf(String done, String total) {
    return '$done din $total făcute';
  }

  @override
  String get statsHabits => 'Obiceiuri';

  @override
  String get statsHabitRate => 'Rata de reușită';

  @override
  String statsHabitDone(String done, String expected) {
    return '$done din $expected ținute';
  }

  @override
  String get statsFocus => 'Focus';

  @override
  String get statsFocusPerDay => 'Focus pe zi';

  @override
  String get statsFocusPerMonth => 'Focus pe lună';

  @override
  String get statsGoals => 'Progresul obiectivelor';

  @override
  String get statsMoney => 'Bani';

  @override
  String get statsMoneyPerDay => 'Cheltuit pe zi';

  @override
  String get statsMood => 'Stare';

  @override
  String get statsPrevious => 'Perioada precedentă';

  @override
  String get statsNext => 'Perioada următoare';

  @override
  String statsPoints(String points) {
    return '$points pct.';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points față de perioada precedentă';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points față de perioada precedentă';
  }

  @override
  String get statsVersusSame => 'Nicio schimbare față de perioada precedentă';

  @override
  String get dashMorning => 'Bună dimineața';

  @override
  String get dashAfternoon => 'Bună ziua';

  @override
  String get dashEvening => 'Bună seara';

  @override
  String get dashNight => 'Noapte bună';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'din ziua de azi e gata';

  @override
  String get dashNothingPlanned => 'Încă nimic planificat';

  @override
  String get dashClear => 'Totul e gata pe azi';

  @override
  String get dashArcLabel => 'Progresul de azi';

  @override
  String get dashAgenda => 'Urmează';

  @override
  String get dashAgendaEmpty => 'Ziua ta e liberă. Adaugă ce contează cel mai mult.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de priorități',
      few: '$count priorități',
      one: '$count prioritate',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'În curând';

  @override
  String get dashOverdue => 'Întârziate';

  @override
  String get dashOverdueMove => 'Mută-le pe toate pe azi';

  @override
  String get dashOverdueMoved => 'Mutate pe azi';

  @override
  String get dashHabits => 'Obiceiuri';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done din $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de obiceiuri ratate ieri',
      few: '$count obiceiuri ratate ieri',
      one: '$count obicei ratat ieri',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Începe cu un obicei mic.';

  @override
  String get dashGoals => 'Obiective';

  @override
  String get dashGoalsEmpty => 'Ce ai vrea să atingi?';

  @override
  String get dashFocus => 'Focus astăzi';

  @override
  String get dashFocusStart => 'Începe';

  @override
  String get dashMoney => 'Bani luna aceasta';

  @override
  String dashMoneySpent(String month) {
    return 'cheltuiți în $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Notează prima cheltuială din $month.';
  }

  @override
  String get dashMood => 'Ce mai faci?';

  @override
  String get dashReviewReady => 'Rezumatul săptămânii e gata';

  @override
  String get dashReviewReadyMessage =>
      'Vezi cum a fost săptămâna și pregătește-o pe următoarea.';

  @override
  String get dashIntentions => 'Intențiile săptămânii';

  @override
  String get dashIntentionsEmpty => 'Alege ce contează săptămâna aceasta.';

  @override
  String get dashSpark => 'Un gând pentru azi';

  @override
  String get dashMemories => 'În această zi';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Acum $count de luni',
      few: 'Acum $count luni',
      one: 'Acum 1 lună',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Acum $count de ani',
      few: 'Acum $count ani',
      one: 'Acum 1 an',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Personalizează Astăzi';

  @override
  String get dashCustomizeMessage =>
      'Trage ca să schimbi ordinea. Dezactivează ce nu îți trebuie.';

  @override
  String get dashQuickTask => 'Sarcină';

  @override
  String get dashQuickHabit => 'Obicei';

  @override
  String get dashQuickGoal => 'Obiectiv';

  @override
  String get dashQuickNote => 'Notiță';

  @override
  String get dashQuickExpense => 'Cheltuială';

  @override
  String get dashQuickIncome => 'Venit';

  @override
  String get dashQuickEvent => 'Eveniment';

  @override
  String get dashQuickFocus => 'Focus';

  @override
  String get dashQuickJournal => 'Jurnal';

  @override
  String get dashCreateTitle => 'Ce ai în minte?';

  @override
  String get shareTitle => 'Ce vrei să devină?';

  @override
  String get shareUnknown => 'Vaelo nu poate deschide acest fișier.';

  @override
  String get spark1 => 'Un lucru terminat face cât cinci începute.';

  @override
  String get spark2 => 'Pașii mici, făcuți zilnic, devin distanță.';

  @override
  String get spark3 => 'Începe înainte să te simți gata.';

  @override
  String get spark4 => 'Odihna face parte din muncă, nu e o pauză de la ea.';

  @override
  String get spark5 => 'Fă lucrul greu cât ziua e tânără.';

  @override
  String get spark6 => 'Ce repeți, aceea devii.';

  @override
  String get spark7 => 'Lasă în zi puțin loc pentru noroc.';

  @override
  String get spark8 => 'Progresul iubește compania. Leagă un obicei de ceva ce faci deja.';

  @override
  String get spark9 => 'Un plan clar e un fel de liniște.';

  @override
  String get spark10 => 'Nu trebuie să faci totul. Doar lucrul următor.';

  @override
  String get spark11 => 'Atenția e cel mai rar dar. Dă-o unui singur lucru.';

  @override
  String get spark12 => 'Ziua de ieri e o lecție, nu o sentință.';

  @override
  String get spark13 => 'Fă să fie ușor de început și greu de sărit.';

  @override
  String get spark14 => 'Spune o dată nu și vei spune da la ceva mai bun.';

  @override
  String get spark15 => 'Încet înseamnă lin, iar lin ajunge la capăt.';

  @override
  String get spark16 => 'Sărbătorește zilele obișnuite. Ele le duc pe celelalte.';

  @override
  String get spark17 => 'Dacă durează două minute, să fie două minute acum.';

  @override
  String get spark18 => 'Soarele răsare în liniște. La fel și munca bună.';

  @override
  String get spark19 => 'Încheie ziua și las-o să plece.';

  @override
  String get spark20 => 'Curiozitatea te duce mai departe decât presiunea.';

  @override
  String get spark21 => 'Scrie-o, iar mintea ta o poate lăsa.';

  @override
  String get hubTitle => 'Spații';

  @override
  String get hubPlan => 'Planifică';

  @override
  String get hubReflect => 'Reflectează';

  @override
  String get hubGrow => 'Crește';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de evenimente azi',
      few: '$count evenimente azi',
      one: '$count eveniment azi',
      zero: 'Niciun eveniment azi',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de obiective active',
      few: '$count obiective active',
      one: '$count obiectiv activ',
      zero: 'Niciun obiectiv activ',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de notițe',
      few: '$count notițe',
      one: '$count notiță',
      zero: 'Încă nicio notiță',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '$amount cheltuiți luna aceasta';
  }

  @override
  String hubFocus(String time) {
    return '$time azi';
  }

  @override
  String get hubFocusRunning => 'Sesiune în curs';

  @override
  String get hubJournalToday => 'Scris azi';

  @override
  String get hubJournalOpen => 'Nimic scris azi';

  @override
  String hubReview(String day) {
    return 'Săptămâna din $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Nivelul $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Din $date';
  }

  @override
  String get hubStatistics => 'Rapoarte și creștere';

  @override
  String get hubSettings => 'Aspect, mementouri, copie';

  @override
  String get settingsTitle => 'Setări';

  @override
  String get settingsName => 'Numele tău';

  @override
  String get settingsNameHint => 'Cum te salută Vaelo';

  @override
  String get settingsNameNone => 'Nesetat';

  @override
  String get settingsAppearance => 'Aspect';

  @override
  String get settingsThemeSystem => 'Sistem';

  @override
  String get settingsThemeLight => 'Luminos';

  @override
  String get settingsThemeDark => 'Întunecat';

  @override
  String get settingsPureBlack => 'Negru complet';

  @override
  String get settingsPureBlackDetail => 'Economisește bateria pe ecrane OLED';

  @override
  String get settingsReducedEffects => 'Redu efectele';

  @override
  String get settingsReducedEffectsDetail =>
      'Mai puțină estompare și mișcare, mai fluid pe telefoane vechi';

  @override
  String get settingsCelebrations => 'Felicitări';

  @override
  String get settingsCelebrationsDetail =>
      'Arată un mesaj la fiecare nivel nou și insignă nouă';

  @override
  String get settingsRegion => 'Limbă și regiune';

  @override
  String get settingsLanguage => 'Limbă';

  @override
  String get settingsLanguageName => 'Română';

  @override
  String get settingsLanguageSystem => 'Ca pe dispozitiv';

  @override
  String get settingsCurrency => 'Monedă';

  @override
  String get settingsCurrencyDetail => 'Schimbă simbolul, sumele rămân aceleași';

  @override
  String get settingsOrganize => 'Organizează';

  @override
  String get settingsNotifications => 'Notificări';

  @override
  String get settingsNotificationsOn => 'Activate';

  @override
  String get settingsNotificationsOff => 'Dezactivate';

  @override
  String get settingsData => 'Date și copie';

  @override
  String get settingsAbout => 'Despre Vaelo';

  @override
  String get settingsMore => 'Mai multe';

  @override
  String get settingsFirstWeekday => 'Săptămâna începe';

  @override
  String get settingsDayHours => 'Ziua mea';

  @override
  String get settingsDayHoursDetail => 'Arcul din Astăzi merge de la prima la a doua oră.';

  @override
  String get settingsSwipeRight => 'Glisarea sarcinilor spre dreapta';

  @override
  String get settingsSwipeLeft => 'Glisarea sarcinilor spre stânga';

  @override
  String get settingsDayStart => 'Ziua mea începe la';

  @override
  String get settingsDayEnd => 'Ziua mea se termină la';

  @override
  String get settingsLock => 'Blocarea aplicației';

  @override
  String get settingsLockDetail => 'Se deschide cu amprenta, fața sau codul PIN al telefonului';

  @override
  String get settingsLockMissing => 'Setează mai întâi o blocare a ecranului pe telefon.';

  @override
  String get settingsLockAfter => 'Blochează după';

  @override
  String get settingsHideButtons => 'Mementouri fără butoane';

  @override
  String get settingsHideButtonsDetail =>
      'Cine nu deschide aplicația nu poate bifa și nu poate amâna nimic.';

  @override
  String get settingsLockAtOnce => 'Imediat';

  @override
  String get settingsHide => 'Ascunde în aplicațiile recente';

  @override
  String get settingsHideDetail =>
      'Acolo apare un card gol. Pe Android 12 și mai vechi blochează și capturile de ecran.';

  @override
  String get settingsHideTitles => 'Ascunde titlurile în mementouri și widgeturi';

  @override
  String get settingsHideTitlesDetail => 'Spun doar că e ceva de făcut, nu ce anume.';

  @override
  String get settingsPromise => 'Cum sunt protejate datele tale';

  @override
  String get notifTitle => 'Notificări';

  @override
  String get notifBlockedTitle => 'Notificările sunt dezactivate';

  @override
  String get notifBlockedMessage => 'Momentan, Android nu îi permite lui Vaelo să te anunțe.';

  @override
  String get notifAllow => 'Permite';

  @override
  String get notifTopics => 'Amintește-mi de';

  @override
  String get notifTopicTasks => 'Sarcini';

  @override
  String get notifTopicHabits => 'Obiceiuri';

  @override
  String get notifTopicEvents => 'Evenimente';

  @override
  String get notifTopicSubscriptions => 'Reînnoiri de abonamente';

  @override
  String get notifTopicFocus => 'Sesiuni de focus și pauze';

  @override
  String get notifTopicBudgets => 'Bugete pe terminate';

  @override
  String get notifTopicGoals => 'Obiective și etape';

  @override
  String get notifSummary => 'Privire asupra zilei';

  @override
  String get notifSummaryDetail => 'Ce este planificat, în fiecare zi la această oră';

  @override
  String get notifSnooze => 'Durata amânării';

  @override
  String get notifSnoozeDetail => 'Când amâni un memento';

  @override
  String get notifAllDay => 'Ora pentru cele de toată ziua';

  @override
  String get notifAllDayDetail => 'Sarcini și evenimente fără oră, plus reînnoiri';

  @override
  String get notifExact => 'Ora exactă';

  @override
  String get notifExactOn => 'Mementourile sună la minut';

  @override
  String get notifExactOff => 'Android poate întârzia mementourile cu câteva minute';

  @override
  String get notifLocal =>
      'Fiecare memento este creat pe acest dispozitiv. Nimic nu se trimite prin internet.';

  @override
  String get notifJournalDetail => 'În fiecare zi, dacă nu ai scris deja';

  @override
  String get notifReviewDetail => 'În ultima zi a săptămânii';

  @override
  String get notifBackupDetail => 'La 30 de zile după ultima';

  @override
  String get dataTitle => 'Date și copie';

  @override
  String get dataBackup => 'Copie de rezervă';

  @override
  String get dataBackupCreate => 'Creează o copie';

  @override
  String get dataBackupPlain => 'Fără parolă, oricine are fișierul îl poate citi.';

  @override
  String get dataBackupSaved => 'Copie salvată';

  @override
  String get dataRestore => 'Restaurează o copie';

  @override
  String get dataRestoreDetail => 'Înlocuiește ce se află pe acest dispozitiv';

  @override
  String get dataRestoreParts => 'Ce vrei să revină?';

  @override
  String get dataRestoreTitle => 'Restaurezi această copie?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Copie din $date ($rows). Tot ce se află acum în Vaelo este înlocuit.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Ce are copia din $date pentru aceste părți înlocuiește ce este acolo acum: $parts. Restul rămâne neschimbat.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de înregistrări',
      few: '$count înregistrări',
      one: '$count înregistrare',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Restaurează';

  @override
  String get dataRestored => 'Copie restaurată';

  @override
  String get dataExport => 'Exportă';

  @override
  String get dataExportDetail => 'Fișiere CSV pentru foi de calcul';

  @override
  String get dataExportTasks => 'Sarcini';

  @override
  String get dataExportHabits => 'Evidența obiceiurilor';

  @override
  String get dataExportMoney => 'Înregistrări de bani';

  @override
  String get dataExportFocus => 'Sesiuni de focus';

  @override
  String get dataExportSaved => 'Fișier salvat';

  @override
  String get dataExportPages => 'Fișiere PDF sau text';

  @override
  String get dataExportNotesPhotos =>
      'Fără fotografii. O singură notiță poate fi salvată împreună cu fotografiile ei.';

  @override
  String get exportFormat => 'Salvează ca';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Arată bine pe hârtie și pe orice ecran';

  @override
  String get exportText => 'Fișier text';

  @override
  String get exportTextDetail => 'Doar cuvintele, se deschide oriunde';

  @override
  String get exportNothing => 'Încă nu este nimic de salvat.';

  @override
  String get calendarFileExport => 'Exportă calendarul';

  @override
  String get calendarFileExportDetail =>
      'Evenimente și sarcini deschise pentru alte aplicații de calendar (.ics)';

  @override
  String get calendarFileImport => 'Importă un calendar';

  @override
  String get calendarFileImportDetail =>
      'Adaugă evenimentele și sarcinile dintr-un fișier .ics';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Adaugi $count de elemente?',
      few: 'Adaugi $count elemente?',
      one: 'Adaugi $count element?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Ce este deja în Vaelo rămâne neschimbat.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de elemente există deja și sunt omise.',
      few: '$count elemente există deja și sunt omise.',
      one: '$count element există deja și este omis.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count de elemente se repetă într-un mod pe care Vaelo nu îl cunoaște. Se adaugă doar primele lor date.',
      few:
          '$count elemente se repetă într-un mod pe care Vaelo nu îl cunoaște. Se adaugă doar primele lor date.',
      one:
          '$count element se repetă într-un mod pe care Vaelo nu îl cunoaște. Se adaugă doar prima dată.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de elemente adăugate',
      few: '$count elemente adăugate',
      one: '$count element adăugat',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'Nu este nimic nou în acest fișier.';

  @override
  String get calendarFileError => 'Acest fișier nu este un calendar.';

  @override
  String get dataReset => 'Ia-o de la capăt';

  @override
  String get dataResetAction => 'Șterge toate datele';

  @override
  String get dataResetDetail => 'Golește toate sarcinile, notițele, înregistrările și setările';

  @override
  String get dataResetTitle => 'Ștergi totul?';

  @override
  String get dataResetMessage =>
      'Toate datele din Vaelo sunt eliminate definitiv de pe acest dispozitiv. Creează mai întâi o copie dacă ai putea avea nevoie de ele.';

  @override
  String get dataResetAgainTitle => 'Sigur?';

  @override
  String get dataResetAgainMessage => 'Acesta este ultimul pas. Nu poate fi anulat.';

  @override
  String get dataResetConfirm => 'Șterge tot';

  @override
  String get dataErrorNotJson => 'Acest fișier nu este o copie Vaelo.';

  @override
  String get dataErrorNewer =>
      'Această copie vine dintr-o versiune mai nouă de Vaelo. Actualizează mai întâi aplicația.';

  @override
  String get dataErrorCorrupted =>
      'Această copie este deteriorată. Datele tale actuale nu s-au schimbat.';

  @override
  String get dataErrorSave => 'Fișierul nu a putut fi salvat.';

  @override
  String get dataErrorRead => 'Fișierul nu a putut fi citit.';

  @override
  String get dataErrorPassword => 'Această parolă nu deschide copia.';

  @override
  String get dataErrorTooLarge => 'Acest fișier este prea mare pentru Vaelo.';

  @override
  String get passwordField => 'Parolă';

  @override
  String get passwordRepeat => 'Repetă parola';

  @override
  String get passwordShow => 'Arată parola';

  @override
  String get passwordHide => 'Ascunde parola';

  @override
  String passwordShort(int count) {
    return 'Folosește cel puțin $count caractere';
  }

  @override
  String get passwordDiffers => 'Cele două parole sunt diferite';

  @override
  String get dataBackupWithPassword => 'Salvează cu parolă';

  @override
  String get dataBackupWithout => 'Salvează fără parolă';

  @override
  String get dataBackupPasswordNote =>
      'Copia se deschide doar cu această parolă. Nimeni nu o poate recupera, așa că păstreaz-o într-un loc sigur.';

  @override
  String get dataBackupNone => 'Încă nicio copie';

  @override
  String dataBackupLast(String date) {
    return 'Ultima copie: $date';
  }

  @override
  String get autoBackup => 'Copie automată';

  @override
  String get autoBackupOff => 'Salvează zilnic o copie într-un dosar ales de tine';

  @override
  String autoBackupOn(String folder) {
    return 'În fiecare zi în „$folder”. Se păstrează copii din ultimele zile, săptămâni și luni.';
  }

  @override
  String get autoBackupFailed => 'Ultima copie nu a putut fi salvată';

  @override
  String get autoBackupNow => 'Salvează o copie acum';

  @override
  String get autoBackupChange => 'Schimbă dosarul sau parola';

  @override
  String get autoBackupStop => 'Dezactivează';

  @override
  String get autoBackupStarted => 'Copia automată este activată';

  @override
  String get autoBackupFolderError => 'Vaelo nu poate salva nimic în acest dosar. Alege altul.';

  @override
  String get autoBackupToast => 'Copia automată nu a putut fi salvată. Verifică dosarul.';

  @override
  String get autoBackupLost => 'Copia automată s-a oprit. Configureaz-o din nou.';

  @override
  String get dataPasswordTitle => 'Această copie are parolă';

  @override
  String get dataPasswordOpen => 'Deschide';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Poți anula acest lucru timp de $days de zile.';
  }

  @override
  String get dataUndoRestore => 'Anulează ultima restaurare';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Restaurată: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Ce era în Vaelo înainte de restaurare revine și înlocuiește ce este acum.';

  @override
  String get vaultAside => 'Date care nu s-au putut deschide';

  @override
  String vaultAsideDetail(String day) {
    return 'Puse deoparte: $day. Atinge ca să încerci din nou.';
  }

  @override
  String get vaultAsideTitle => 'Aduci înapoi aceste date?';

  @override
  String get vaultAsideMessage => 'Ele înlocuiesc tot ce este acum în Vaelo.';

  @override
  String get vaultAsideFailed => 'Aceste date tot nu se pot deschide.';

  @override
  String get dataSamples => 'Șterge exemplele';

  @override
  String get dataSamplesDetail => 'Ce ai adăugat sau ai editat tu rămâne';

  @override
  String get dataSamplesTitle => 'Ștergi exemplele?';

  @override
  String get dataSamplesMessage =>
      'Toate exemplele pe care nu le-ai editat sunt șterse definitiv, cu XP-ul și insignele aduse de ele. Lucrurile tale rămân.';

  @override
  String get dataSamplesDone => 'Exemplele au fost șterse';

  @override
  String get searchHint => 'Caută peste tot';

  @override
  String get searchIdleTitle => 'Ce cauți?';

  @override
  String get searchIdleMessage =>
      'Sarcini, obiceiuri, obiective, notițe, evenimente, bani și jurnal într-un singur loc.';

  @override
  String get searchNothingMessage => 'Încearcă alt cuvânt sau unul mai scurt.';

  @override
  String get searchRecent => 'Căutări recente';

  @override
  String get searchForget => 'Șterge';

  @override
  String get widgetAllDone => 'Totul e gata pentru azi';

  @override
  String get widgetFree => 'Nimic planificat';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de lucruri de făcut',
      few: '$count lucruri de făcut',
      one: '1 lucru de făcut',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Deschide Vaelo ca să-ți vezi ziua';

  @override
  String get lockTitle => 'Vaelo este blocat';

  @override
  String get lockOpen => 'Deblochează';

  @override
  String get lockReason => 'Deblochează Vaelo';

  @override
  String get lockGone =>
      'Blocarea aplicației este oprită, deoarece telefonul nu mai are blocarea ecranului.';

  @override
  String get trashToast => 'Șters';

  @override
  String get trashRestored => 'Recuperat';

  @override
  String get trashTitle => 'Șterse recent';

  @override
  String trashNote(int days) {
    return 'Îl poți recupera timp de $days de zile din Date și copie.';
  }

  @override
  String get trashDayTaken =>
      'Există deja o pagină pentru această zi. Șterge-o mai întâi pe aceea.';

  @override
  String get trashEventGone =>
      'Evenimentul de care ține această dată nu mai există. Adu-l înapoi mai întâi.';

  @override
  String get trashEmptyAction => 'Golește';

  @override
  String get trashEmptyTitle => 'Nu e nimic aici';

  @override
  String trashEmptyMessage(int days) {
    return 'Ce ștergi rămâne aici $days de zile înainte să dispară definitiv.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Șters: $day';
  }

  @override
  String get csvDate => 'Dată';

  @override
  String get csvTitle => 'Titlu';

  @override
  String get csvDone => 'Gata';

  @override
  String get csvDue => 'Termen';

  @override
  String get csvPriority => 'Prioritate';

  @override
  String get csvCategory => 'Categorie';

  @override
  String get csvTags => 'Etichete';

  @override
  String get csvHabit => 'Obicei';

  @override
  String get csvCount => 'Număr';

  @override
  String get csvTarget => 'Țintă';

  @override
  String get csvProgress => 'Progres în procente';

  @override
  String get csvRating => 'Evaluare';

  @override
  String get csvText => 'Text';

  @override
  String get csvType => 'Tip';

  @override
  String get csvAmount => 'Sumă';

  @override
  String get csvCurrency => 'Monedă';

  @override
  String get csvDescription => 'Descriere';

  @override
  String get csvStart => 'Început';

  @override
  String get csvEnd => 'Sfârșit';

  @override
  String get csvMinutes => 'Minute';

  @override
  String get csvTask => 'Sarcină';

  @override
  String get csvYes => 'da';

  @override
  String get csvNo => 'nu';

  @override
  String get aboutTitle => 'Despre';

  @override
  String get aboutTagline => 'Ziua ta, în lumina potrivită.';

  @override
  String aboutVersion(String version, String build) {
    return 'Versiunea $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo adună sarcini, obiceiuri, obiective, notițe, bani și focus într-un singur loc liniștit. Funcționează fără cont și fără internet.';

  @override
  String get aboutPrivacy => 'Confidențialitate';

  @override
  String get aboutLicenses => 'Licențe open source';

  @override
  String get errorsTitle => 'Lista erorilor';

  @override
  String get errorsNote =>
      'Această listă rămâne pe telefonul tău. Arată doar locul din aplicație în care ceva nu a mers și nu conține nimic din ce ai scris. Dacă raportezi o problemă, o poți salva și trimite împreună cu raportul.';

  @override
  String get errorsEmptyTitle => 'Nicio eroare';

  @override
  String get errorsEmptyMessage => 'Dacă ceva nu merge, se notează aici.';

  @override
  String get errorsClear => 'Golește lista';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de licențe',
      few: '$count licențe',
      one: '$count licență',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Gratuit și open source sub licența MIT';

  @override
  String get creditsTitle => 'Mulțumiri';

  @override
  String get creditsRole => 'Dezvoltare';

  @override
  String creditsText(String name) {
    return 'Vaelo a fost creat și dezvoltat de $name.';
  }

  @override
  String get creditsOpen => 'Deschide profilul GitHub';

  @override
  String get creditsFailed => 'Nicio aplicație nu a putut deschide linkul.';

  @override
  String get privacyTitle => 'Confidențialitate';

  @override
  String get privacyIntro => 'Vaelo este făcut astfel încât viața ta să rămână a ta.';

  @override
  String get privacyLocalTitle => 'Totul rămâne aici';

  @override
  String get privacyLocal =>
      'Datele tale sunt păstrate doar pe acest dispozitiv. Fără cont, fără server, fără cloud.';

  @override
  String get privacyEncryptedTitle => 'Stocare criptată';

  @override
  String get privacyEncrypted =>
      'Baza de date este criptată cu o cheie aleatorie protejată de Android Keystore.';

  @override
  String get privacyOfflineTitle => 'Fără acces la internet';

  @override
  String get privacyOffline =>
      'Vaelo nu poate intra online. Fără analize, fără reclame, fără urmărire.';

  @override
  String get privacyRemindersTitle => 'Mementouri locale';

  @override
  String get privacyReminders =>
      'Notificările sunt create pe dispozitivul tău și își ascund conținutul pe ecranul de blocare dacă Android este setat așa. Pentru mementouri și widget, titlurile afișate sunt păstrate și în afara bazei de date criptate, într-un dosar pe care alte aplicații nu îl pot citi.';

  @override
  String get privacyBackupTitle => 'Tu decizi asupra copiilor';

  @override
  String get privacyBackup =>
      'Datele părăsesc Vaelo doar când creezi o copie, alegi un dosar pentru copii automate sau salvezi ceva ca fișier. Copia automată în cloud a Android este dezactivată pentru această aplicație.';

  @override
  String get welcomeTitle => 'Bun venit în Vaelo';

  @override
  String get welcomeMessage =>
      'Sarcini, obiceiuri, obiective, notițe, bani și focus. Un singur loc liniștit, în întregime pe telefonul tău.';

  @override
  String get welcomeStart => 'Să începem';

  @override
  String get welcomePointOffline => 'Funcționează fără internet și fără cont';

  @override
  String get welcomePointPrivate => 'Criptat și doar pe acest dispozitiv';

  @override
  String get welcomePointTogether => 'Totul legat într-o singură vedere';

  @override
  String get setupTitle => 'Fă-l al tău';

  @override
  String get setupName => 'Cum să îți spună Vaelo?';

  @override
  String get setupNameHint => 'Numele tău (opțional)';

  @override
  String get setupTheme => 'Ce lumină preferi?';

  @override
  String get setupCurrency => 'Moneda ta';

  @override
  String get setupContinue => 'Continuă';

  @override
  String get readyTitle => 'Începe când vrei';

  @override
  String get readyMessage =>
      'Începe cu o pagină goală sau aruncă mai întâi o privire cu date de exemplu.';

  @override
  String get readyFresh => 'Începe de la zero';

  @override
  String get readySample => 'Explorează cu exemple';

  @override
  String get readySampleNote => 'Poți șterge exemplele oricând din Setări, Date și copie.';

  @override
  String get readyRestore => 'Am o copie';

  @override
  String get readyLoading => 'Îți pregătim ziua…';

  @override
  String get sampleHabitWalk => 'Plimbare de dimineață';

  @override
  String get sampleHabitRead => 'Citește 20 de pagini';

  @override
  String get sampleHabitWater => 'Bea apă';

  @override
  String get sampleHabitStrength => 'Antrenament de forță';

  @override
  String get sampleHabitMeditate => 'Meditează';

  @override
  String get sampleHabitPlan => 'Planifică ziua de mâine';

  @override
  String get sampleGoalRun => 'Aleargă 10 kilometri';

  @override
  String get sampleGoalRunInfo =>
      'Crește încet: două alergări ușoare și una lungă pe săptămână.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Lansează portofoliul meu';

  @override
  String get sampleGoalPortfolioInfo => 'Un site mic cu cinci proiecte la care țin.';

  @override
  String get sampleGoalPortfolioStep1 => 'Alege cinci proiecte';

  @override
  String get sampleGoalPortfolioStep2 => 'Scrie studiile de caz';

  @override
  String get sampleGoalPortfolioStep3 => 'Desenează pagina principală';

  @override
  String get sampleGoalPortfolioStep4 => 'Construiește și testează pe mobil';

  @override
  String get sampleGoalPortfolioStep5 => 'Publică și distribuie';

  @override
  String get sampleGoalTrip => 'Economisește pentru Japonia';

  @override
  String get sampleGoalTripInfo => 'Două săptămâni primăvara: Tokyo, Kyoto și coasta.';

  @override
  String get sampleGoalPhoto => 'Termină cursul de fotografie';

  @override
  String get sampleGoalPhotoStep1 => 'Lumină și compoziție';

  @override
  String get sampleGoalPhotoStep2 => 'Fotografie de stradă';

  @override
  String get sampleGoalPhotoStep3 => 'Proiect final';

  @override
  String get sampleTaskSlides => 'Termină prezentarea trimestrială';

  @override
  String get sampleTaskSlidesInfo => 'Cel mult zece slide-uri. Începe cu povestea clientului.';

  @override
  String get sampleTaskSlidesStep1 => 'Actualizează cifrele';

  @override
  String get sampleTaskSlidesStep2 => 'Simplifică graficele';

  @override
  String get sampleTaskSlidesStep3 => 'Repetă o dată cu voce tare';

  @override
  String get sampleTaskInbox => 'Răspunde la trei e-mailuri importante';

  @override
  String get sampleTaskStandup => 'Întâlnire scurtă cu echipa';

  @override
  String get sampleTaskCase => 'Scrie al doilea studiu de caz';

  @override
  String get sampleTaskGroceries => 'Fă cumpărăturile săptămânii';

  @override
  String get sampleTaskPlants => 'Udă plantele';

  @override
  String get sampleTaskCall => 'Sun-o pe bunica';

  @override
  String get sampleTaskDentist => 'Programează inspecția mașinii';

  @override
  String get sampleTaskBill => 'Trimite factura';

  @override
  String get sampleTaskHero => 'Schițează pagina portofoliului';

  @override
  String get sampleTaskShoes => 'Cumpără pantofi de alergare';

  @override
  String get sampleTaskHotel => 'Compară hoteluri în Kyoto';

  @override
  String get sampleTaskReport => 'Verifică raportul echipei';

  @override
  String get sampleTaskPassport => 'Reînnoiește pașaportul';

  @override
  String get samplePast1 => 'Pregătește ordinea de zi';

  @override
  String get samplePast2 => 'Fă ordine pe desktop';

  @override
  String get samplePast3 => 'Plătește factura la curent';

  @override
  String get samplePast4 => 'Schițează articolul de blog';

  @override
  String get samplePast5 => 'Repară lampa din bucătărie';

  @override
  String get samplePast6 => 'Fă o copie a pozelor';

  @override
  String get samplePast7 => 'Trimite feedback echipei de design';

  @override
  String get samplePast8 => 'Ridică pachetul';

  @override
  String get samplePast9 => 'Planifică excursia de weekend';

  @override
  String get samplePast10 => 'Actualizează calendarul proiectului';

  @override
  String get samplePast11 => 'Fă ordine la birou';

  @override
  String get samplePast12 => 'Învață zece cuvinte noi';

  @override
  String get samplePast13 => 'Pregătește prânzul pentru mâine';

  @override
  String get samplePast14 => 'Scrie notele versiunii';

  @override
  String get samplePast15 => 'Returnează cărțile la bibliotecă';

  @override
  String get samplePast16 => 'Fă stretching zece minute';

  @override
  String get sampleTagDeep => 'muncă profundă';

  @override
  String get sampleTagQuick => 'rapid';

  @override
  String get sampleTagTravel => 'călătorii';

  @override
  String get sampleTagKitchen => 'bucătărie';

  @override
  String get sampleNoteKyotoTitle => 'Kyoto în patru zile';

  @override
  String get sampleNoteKyoto =>
      'Pornește devreme\n• Fushimi Inari înainte de opt\n• Ceai la Uji în ziua a doua\n• Lasă o după-amiază fără plan\nStrăzile liniștite din spatele templelor sunt partea cea mai frumoasă.';

  @override
  String get sampleNoteIdeasTitle => 'Idei pentru portofoliu';

  @override
  String get sampleNoteIdeas =>
      'Arată procesul, nu doar rezultatul.\nO pagină pe proiect, o propoziție despre de ce a contat.';

  @override
  String get sampleNoteMarketTitle => 'Piața de weekend';

  @override
  String get sampleNoteMarket1 => 'Roșii';

  @override
  String get sampleNoteMarket2 => 'Busuioc proaspăt';

  @override
  String get sampleNoteMarket3 => 'Pâine cu maia';

  @override
  String get sampleNoteMarket4 => 'Măsline';

  @override
  String get sampleNotePastaTitle => 'Paste cu lămâie';

  @override
  String get sampleNotePasta =>
      'Întâi coaja, la sfârșit zeama. Păstrează o cană din apa pastelor și termină totul în tigaie.';

  @override
  String get sampleNoteBooksTitle => 'Cărți de citit';

  @override
  String get sampleNoteBooks1 => 'Un roman la malul mării';

  @override
  String get sampleNoteBooks2 => 'Ceva despre arhitectură';

  @override
  String get sampleNoteBooks3 => 'Eseuri pentru tren';

  @override
  String get sampleNoteMeetingTitle => 'Atelierul echipei';

  @override
  String get sampleNoteMeeting =>
      'Decizii\n• Lansează întâi noul ecran de bun venit\n• Testează cu cinci oameni până la sfârșitul lunii';

  @override
  String get sampleNoteQuoteTitle => 'De ținut minte';

  @override
  String get sampleNoteQuote => 'Claritatea vine din a face, nu din a te gândi să faci.';

  @override
  String get sampleMoneySalary => 'Salariu';

  @override
  String get sampleMoneyFreelance => 'Design de logo';

  @override
  String get sampleMoneyRent => 'Chirie';

  @override
  String get sampleMoneyMarket => 'Piața țărănească';

  @override
  String get sampleMoneySupermarket => 'Supermarket';

  @override
  String get sampleMoneyTrain => 'Bilet de tren';

  @override
  String get sampleMoneyFuel => 'Combustibil';

  @override
  String get sampleMoneyCoffee => 'Cafea cu un prieten';

  @override
  String get sampleMoneyDinner => 'Cină în oraș';

  @override
  String get sampleMoneyLunch => 'Prânz la colț';

  @override
  String get sampleMoneyCinema => 'Cinema';

  @override
  String get sampleMoneyBooks => 'Librărie';

  @override
  String get sampleMoneyPharmacy => 'Farmacie';

  @override
  String get sampleMoneyShoes => 'Geacă de iarnă';

  @override
  String get sampleSubMusic => 'Muzică online';

  @override
  String get sampleSubCloud => 'Stocare în cloud';

  @override
  String get sampleSubGym => 'Sală de cățărat';

  @override
  String get sampleSubMagazine => 'Revistă de design';

  @override
  String get sampleAccountBank => 'Cont curent';

  @override
  String get sampleAccountCash => 'Numerar';

  @override
  String get sampleAccountSavings => 'Economii';

  @override
  String get sampleEventDinner => 'Cină cu Maya';

  @override
  String get sampleEventDinnerPlace => 'Grădinița';

  @override
  String get sampleEventWorkshop => 'Atelierul echipei';

  @override
  String get sampleEventWorkshopPlace => 'Camera 4';

  @override
  String get sampleEventDentist => 'Dentist';

  @override
  String get sampleEventTrip => 'Weekend la munte';

  @override
  String get sampleEventConcert => 'Concert în aer liber';

  @override
  String get sampleDay1 => 'Cafea la soare înainte să se trezească altcineva.';

  @override
  String get sampleDay2 => 'Prezentarea a mers mai bine decât mă așteptam.';

  @override
  String get sampleDay3 => 'O convorbire lungă cu un prieten vechi.';

  @override
  String get sampleDay4 => 'Am găsit greșeala care ne chinuia de o săptămână.';

  @override
  String get sampleDay5 => 'Am gătit ceva nou și a ieșit bine.';

  @override
  String get sampleDay6 => 'Am alergat mai departe ca niciodată.';

  @override
  String get sampleDay7 => 'O seară fără niciun ecran.';

  @override
  String get sampleDay8 => 'Cineva mi-a mulțumit pentru un lucru mic pe care îl uitasem.';

  @override
  String get sampleDay9 => 'Prima pagină dintr-o carte foarte bună.';

  @override
  String get sampleDay10 => 'Ploaie la geam și nicăieri de mers.';

  @override
  String get sampleReflection1 =>
      'Zi liniștită. Am observat că lucrez mai bine când telefonul e în altă cameră.';

  @override
  String get sampleReflection2 =>
      'Prea multe ședințe, dar drumul spre casă pe jos a pus totul la loc.';

  @override
  String get sampleReflection3 => 'Vreau dimineți lente. Ele hotărăsc cum merge restul.';

  @override
  String get sampleAnswer1 => 'Că azi a fost destul timp.';

  @override
  String get sampleAnswer2 => 'Începutul e cea mai mare parte din muncă.';

  @override
  String get sampleWin1 => 'Seria de plimbări ținută și prezentarea terminată.';

  @override
  String get sampleWin2 => 'Trei seri de focus adevărat pe portofoliu.';

  @override
  String get sampleLesson1 => 'Mai puține planuri lunea.';

  @override
  String get sampleLesson2 => 'Focus dimineața, ședințe după-amiaza.';

  @override
  String get sampleIntention1 => 'Termină al doilea studiu de caz';

  @override
  String get sampleIntention2 => 'Două alergări și o plimbare lungă';

  @override
  String get sampleIntention3 => 'O seară fără internet';
}

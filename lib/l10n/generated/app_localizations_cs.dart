// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Zavřít';

  @override
  String get commonBack => 'Zpět';

  @override
  String get commonCancel => 'Zrušit';

  @override
  String get commonSave => 'Uložit';

  @override
  String get commonDone => 'Hotovo';

  @override
  String get commonDelete => 'Smazat';

  @override
  String get commonEdit => 'Upravit';

  @override
  String get commonClear => 'Vymazat';

  @override
  String get commonUndo => 'Vrátit zpět';

  @override
  String get commonRedo => 'Znovu';

  @override
  String get commonAdd => 'Přidat';

  @override
  String get tasksDuplicate => 'Duplikovat';

  @override
  String get commonNone => 'Žádné';

  @override
  String get commonAll => 'Vše';

  @override
  String get commonMore => 'Další možnosti';

  @override
  String get commonSearch => 'Hledat';

  @override
  String get commonFilter => 'Filtrovat';

  @override
  String get commonLoading => 'Načítání';

  @override
  String get commonSeeAll => 'Zobrazit vše';

  @override
  String get commonOff => 'Vypnuto';

  @override
  String get commonOn => 'Zapnuto';

  @override
  String get commonDecrease => 'Snížit';

  @override
  String get commonIncrease => 'Zvýšit';

  @override
  String get commonRequired => 'Toto pole je povinné';

  @override
  String get commonDiscardTitle => 'Zahodit změny?';

  @override
  String get commonDiscardMessage => 'Co jste tu změnili, se neuloží.';

  @override
  String get commonDiscard => 'Zahodit';

  @override
  String get commonNoResults => 'Nic nenalezeno';

  @override
  String get commonNoResultsMessage => 'Zkuste jiné slovo nebo méně filtrů.';

  @override
  String get errorTitle => 'To se nepovedlo';

  @override
  String get errorMessage => 'Vaše data jsou v tomto zařízení v bezpečí. Zkuste to znovu.';

  @override
  String get errorRetry => 'Zkusit znovu';

  @override
  String get vaultTitle => 'Vaelo nemůže otevřít vaše data';

  @override
  String get vaultMessage =>
      'Klíč, který chrání vaše data, se nepodařilo přečíst. Nic nebylo smazáno. Často pomůže restartovat telefon.';

  @override
  String get vaultMessageKeyGone =>
      'Klíč, který chrání vaše data, už neexistuje, takže je nikdo nemůže otevřít. Vrátit je může jen záloha.';

  @override
  String get vaultMessageFull =>
      'V telefonu už není místo. Nic nebylo smazáno. Uvolněte trochu místa a zkuste to znovu.';

  @override
  String get vaultMessageUpgrade =>
      'Vaše data se nepodařilo připravit pro tuto verzi Vaelo. Pořád tam jsou, přesně jako předtím. Restartujte telefon a zkuste to znovu.';

  @override
  String get vaultMessageOther =>
      'Při otevírání vašich dat se něco pokazilo. Nic nebylo smazáno. Často pomůže restartovat telefon.';

  @override
  String get vaultRetry => 'Zkusit znovu';

  @override
  String get saveFailed => 'Nepodařilo se uložit. Zkuste to znovu.';

  @override
  String get saveRetrying => 'Zatím neuloženo. Vaelo to zkouší dál.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count textů, které se neuložily, je teď v poznámkách.',
      many: '$count textu, které se neuložily, je teď v poznámkách.',
      few: '$count texty, které se neuložily, jsou teď poznámky.',
      one: 'Text, který se neuložil, je teď poznámka.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Data, která nelze otevřít, se smažou a nahradí zálohou z $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Data, která nelze otevřít, se na $days dní odloží stranou a nahradí zálohou z $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'Data, která nelze otevřít, se natrvalo smažou a Vaelo začne prázdné.';

  @override
  String vaultResetAside(int days) {
    return 'Data, která nelze otevřít, se na $days dní odloží stranou a Vaelo začne prázdné. V části Nastavení → Data a záloha je můžete zkusit znovu otevřít.';
  }

  @override
  String get dayToday => 'Dnes';

  @override
  String get dayTomorrow => 'Zítra';

  @override
  String get dayYesterday => 'Včera';

  @override
  String get dayNextWeek => 'Příští týden';

  @override
  String get timeAllDay => 'Celý den';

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
  String get pickerDate => 'Vyberte datum';

  @override
  String get pickerTime => 'Vyberte čas';

  @override
  String get pickerHour => 'Hodina';

  @override
  String get pickerMinute => 'Minuta';

  @override
  String pickerUseTime(String time) {
    return 'Použít $time';
  }

  @override
  String get pickerPreviousMonth => 'Předchozí měsíc';

  @override
  String get pickerNextMonth => 'Další měsíc';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Ikona $_temp0';
  }

  @override
  String get hueDawn => 'Oranžová úsvitu';

  @override
  String get hueTide => 'Mořská zelená';

  @override
  String get hueGold => 'Zlatá';

  @override
  String get hueSky => 'Nebeská modrá';

  @override
  String get hueLeaf => 'Listová zelená';

  @override
  String get hueRose => 'Růžová';

  @override
  String get hueIris => 'Kosatcová fialová';

  @override
  String get hueClay => 'Hliněná';

  @override
  String get navToday => 'Dnes';

  @override
  String get navTasks => 'Úkoly';

  @override
  String get navHabits => 'Návyky';

  @override
  String get navSpaces => 'Prostory';

  @override
  String get navCreate => 'Vytvořit něco nového';

  @override
  String get moduleCalendar => 'Kalendář';

  @override
  String get moduleGoals => 'Cíle';

  @override
  String get moduleNotes => 'Poznámky';

  @override
  String get moduleFinance => 'Peníze';

  @override
  String get moduleFocus => 'Soustředění';

  @override
  String get moduleJournal => 'Deník';

  @override
  String get moduleReview => 'Ohlédnutí za týdnem';

  @override
  String get moduleAchievements => 'Úspěchy';

  @override
  String get moduleTimeline => 'Linie života';

  @override
  String get moduleStatistics => 'Statistiky';

  @override
  String get moduleSettings => 'Nastavení';

  @override
  String get categoryPersonal => 'Osobní';

  @override
  String get categoryWork => 'Práce';

  @override
  String get categoryHome => 'Domov';

  @override
  String get categoryErrands => 'Pochůzky';

  @override
  String get categoryStudy => 'Studium';

  @override
  String get categoryHealth => 'Zdraví';

  @override
  String get categoryMind => 'Mysl';

  @override
  String get categoryMovement => 'Pohyb';

  @override
  String get categoryGrowth => 'Růst';

  @override
  String get categoryCareer => 'Kariéra';

  @override
  String get categoryWellbeing => 'Pohoda';

  @override
  String get categoryLearning => 'Učení';

  @override
  String get categoryFinances => 'Finance';

  @override
  String get categoryRelationships => 'Vztahy';

  @override
  String get categoryIdeas => 'Nápady';

  @override
  String get categoryReference => 'Podklady';

  @override
  String get categoryGroceries => 'Potraviny';

  @override
  String get categoryHousing => 'Bydlení';

  @override
  String get categoryTransport => 'Doprava';

  @override
  String get categoryDining => 'Jídlo venku';

  @override
  String get categoryLeisure => 'Volný čas';

  @override
  String get categoryShopping => 'Nákupy';

  @override
  String get categorySubscriptions => 'Předplatné';

  @override
  String get categorySalary => 'Plat';

  @override
  String get categoryFreelance => 'Volná noha';

  @override
  String get categoryGifts => 'Dárky';

  @override
  String get categoryOtherIncome => 'Jiné příjmy';

  @override
  String get categoryNone => 'Bez kategorie';

  @override
  String get categoryField => 'Kategorie';

  @override
  String get categoryNew => 'Nová kategorie';

  @override
  String get categoryEdit => 'Upravit kategorii';

  @override
  String get categoryName => 'Název';

  @override
  String get categoryNameHint => 'Například Zahrada';

  @override
  String get categoryColor => 'Barva';

  @override
  String get categoryIcon => 'Ikona';

  @override
  String get categoryDeleteTitle => 'Smazat tuto kategorii?';

  @override
  String get categoryDeleteMessage =>
      'Obsah zůstane a přijde jen o kategorii. Rozpočet kategorie se odstraní.';

  @override
  String get categoriesTitle => 'Kategorie';

  @override
  String get categoriesTasks => 'Úkoly';

  @override
  String get categoriesHabits => 'Návyky';

  @override
  String get categoriesGoals => 'Cíle';

  @override
  String get categoriesNotes => 'Poznámky';

  @override
  String get reminderField => 'Připomínka';

  @override
  String get reminderAdd => 'Přidat čas';

  @override
  String get reminderNone => 'Bez připomínky';

  @override
  String get reminderAtTime => 'Přesně včas';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minut předem',
      many: '$minutes minuty předem',
      few: '$minutes minuty předem',
      one: '$minutes minutu předem',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hodin předem',
      many: '$hours hodiny předem',
      few: '$hours hodiny předem',
      one: '$hours hodinu předem',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dní předem',
      many: '$days dne předem',
      few: '$days dny předem',
      one: '$days den předem',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Povolit oznámení?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo potřebuje vaše svolení, aby vám mohlo připomínat. Připomínky vznikají jen v tomto zařízení.';

  @override
  String get reminderPermissionAllow => 'Povolit';

  @override
  String get reminderBlocked =>
      'Oznámení aplikace Vaelo jsou v nastavení Androidu zablokovaná.';

  @override
  String get reminderOpenSettings => 'Otevřít nastavení';

  @override
  String get tagsField => 'Štítky';

  @override
  String get tagsHint => 'Přidat štítek';

  @override
  String tagsRemove(String name) {
    return 'Odebrat štítek $name';
  }

  @override
  String get tagsEmptyTitle => 'Zatím žádné štítky';

  @override
  String get tagsEmptyMessage => 'Štítky, které dáte úkolům a poznámkám, najdete tady.';

  @override
  String get tagsPageDetail => 'Přejmenovat, sloučit nebo odebrat';

  @override
  String get tagsEdit => 'Upravit štítek';

  @override
  String tagsMerge(String name) {
    return 'Sloučit s #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Vše se štítkem #$tag dostane místo něj #$name.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Odebrat #$name všude?';
  }

  @override
  String get tagsRemoveMessage => 'Samotné úkoly a poznámky zůstanou.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count úkolů',
      many: '$count úkolu',
      few: '$count úkoly',
      one: '$count úkol',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Tohle už tu není';

  @override
  String get commonMissingMessage =>
      'Možná to bylo smazáno. Vraťte se zpět a uvidíte všechno ostatní.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Termín: $when';
  }

  @override
  String get notifyHabitBody => 'I malý krok se počítá. Začněte, až budete chtít.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Vaše série $days dní čeká na dnešek.',
      many: 'Vaše série $days dne čeká na dnešek.',
      few: 'Vaše série $days dnů čeká na dnešek.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name: brzy se obnoví';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Rozpočet vyčerpán';

  @override
  String get notifyBudgetCloseTitle => 'Rozpočet je skoro vyčerpaný';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: tento měsíc utraceno $spent z $budget.';
  }

  @override
  String get notifyFocusDoneTitle => 'Blok soustředění dokončen';

  @override
  String get notifyFocusDoneBody => 'Výborně. Je čas na přestávku.';

  @override
  String get notifyBreakDoneTitle => 'Přestávka skončila';

  @override
  String get notifyBreakDoneBody => 'Připraveni na další kolo?';

  @override
  String get notifyFocusRunning => 'Soustředění běží';

  @override
  String get notifyBreakRunning => 'Přestávka běží';

  @override
  String get notifyFocusLiveBody => 'Klepnutím se vrátíte do Vaelo.';

  @override
  String get channelTasks => 'Připomínky úkolů';

  @override
  String get channelHabits => 'Připomínky návyků';

  @override
  String get channelEvents => 'Připomínky událostí';

  @override
  String get channelSubscriptions => 'Obnovení předplatného';

  @override
  String get channelFocus => 'Soustředění a přestávky';

  @override
  String get channelFocusLive => 'Běžící časovač';

  @override
  String get channelBudgets => 'Upozornění na rozpočet';

  @override
  String get channelJournal => 'Připomínka deníku';

  @override
  String get channelReview => 'Připomínka ohlédnutí za týdnem';

  @override
  String get channelBackup => 'Připomínka zálohy';

  @override
  String get channelGoals => 'Připomínky cílů';

  @override
  String get channelSummary => 'Přehled dne';

  @override
  String get notifyActionDone => 'Hotovo';

  @override
  String notifyActionSnooze(String time) {
    return 'Za $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name: brzy přijde';
  }

  @override
  String get notifyJournalTitle => 'Jaký byl váš den?';

  @override
  String get notifyJournalBody => 'Stačí pár slov do deníku.';

  @override
  String get notifyReviewTitle => 'Čas ohlédnout se';

  @override
  String get notifyReviewBody => 'Váš týden čeká na ohlédnutí.';

  @override
  String get notifyBackupTitle => 'Čas na zálohu';

  @override
  String get notifyBackupNever => 'Zatím nemáte žádnou zálohu.';

  @override
  String notifyBackupLast(String date) {
    return 'Vaše poslední záloha je z $date.';
  }

  @override
  String get notifySummaryTitle => 'Váš den';

  @override
  String get notifyHidden => 'Otevřete Vaelo a uvidíte.';

  @override
  String get tasksTitle => 'Úkoly';

  @override
  String get tasksViewToday => 'Dnes';

  @override
  String get tasksViewUpcoming => 'Nadcházející';

  @override
  String get tasksViewOverdue => 'Po termínu';

  @override
  String get tasksViewAll => 'Otevřené';

  @override
  String get tasksViewDone => 'Hotové';

  @override
  String get tasksSearchHint => 'Hledat úkoly, štítky a kroky';

  @override
  String get tasksQuickAdd => 'Přidat úkol na dnešek';

  @override
  String get tasksQuickAddAny => 'Přidat úkol';

  @override
  String tasksQuickHelp(String time) {
    return 'Napište den jako „zítra“, rytmus jako „každé pondělí“, čas jako $time, #slovo pro štítek nebo !, !! a !!! pro prioritu';
  }

  @override
  String get tasksQuickDays =>
      'každý, každé, každou, každá, minulý, minulé, minulou, příští, další, velikonoční, velký, černý |  | dnes | zítra | pozítří | pondělí, v pondělí | úterý, v úterý | středa, ve středu, středu | čtvrtek, ve čtvrtek | pátek, v pátek | sobota, v sobotu, sobotu | neděle, v neděli, neděli';

  @override
  String get tasksQuickRepeats =>
      'každý den, denně | každý týden, týdně | každý měsíc, měsíčně | každý rok, ročně | každý pracovní den, v pracovní dny | každé pondělí | každé úterý | každou středu | každý čtvrtek | každý pátek | každou sobotu | každou neděli | každé # dny, každých # dní, každých # dnů | každé # týdny, každých # týdnů | každé # měsíce, každých # měsíců';

  @override
  String tasksQuickAdded(String day) {
    return 'Úkol přidán: $day';
  }

  @override
  String get tasksNew => 'Nový úkol';

  @override
  String get tasksEdit => 'Upravit úkol';

  @override
  String get tasksFieldTitle => 'Název';

  @override
  String get tasksFieldTitleHint => 'Co je potřeba udělat?';

  @override
  String get tasksFieldDescription => 'Popis';

  @override
  String get tasksFieldDescriptionHint => 'Podrobnosti, odkazy, souvislosti';

  @override
  String get tasksFieldPriority => 'Priorita';

  @override
  String get tasksFieldDue => 'Termín';

  @override
  String get tasksFieldTime => 'Čas';

  @override
  String get tasksFieldRepeat => 'Opakování';

  @override
  String get tasksFieldGoal => 'Cíl';

  @override
  String get tasksFieldSteps => 'Kroky';

  @override
  String get tasksNoGoal => 'Bez vazby na cíl';

  @override
  String get tasksNoDate => 'Bez data';

  @override
  String get tasksNoTime => 'Kdykoli';

  @override
  String get tasksStepHint => 'Přidat krok';

  @override
  String get tasksStepRemove => 'Odebrat krok';

  @override
  String get tasksPriorityNone => 'Žádná';

  @override
  String get tasksPriorityLow => 'Nízká';

  @override
  String get tasksPriorityMedium => 'Střední';

  @override
  String get tasksPriorityHigh => 'Vysoká';

  @override
  String tasksPriorityLabel(String level) {
    return 'Priorita: $level';
  }

  @override
  String get tasksRepeatNever => 'Neopakuje se';

  @override
  String get tasksRepeatDaily => 'Každý den';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count dní',
      many: 'Každých $count dne',
      few: 'Každé $count dny',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Každý týden';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count týdnů',
      many: 'Každých $count týdne',
      few: 'Každé $count týdny',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Každý měsíc';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count měsíců',
      many: 'Každých $count měsíce',
      few: 'Každé $count měsíce',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Každý rok';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count let',
      many: 'Každých $count roku',
      few: 'Každé $count roky',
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
      'mon': 'první',
      'tue': 'první',
      'wed': 'první',
      'sat': 'první',
      'sun': 'první',
      'other': 'první',
    });
    String _temp1 = intl.Intl.selectLogic(day, {
      'mon': 'druhé',
      'tue': 'druhé',
      'wed': 'druhá',
      'sat': 'druhá',
      'sun': 'druhá',
      'other': 'druhý',
    });
    String _temp2 = intl.Intl.selectLogic(day, {
      'mon': 'třetí',
      'tue': 'třetí',
      'wed': 'třetí',
      'sat': 'třetí',
      'sun': 'třetí',
      'other': 'třetí',
    });
    String _temp3 = intl.Intl.selectLogic(day, {
      'mon': 'čtvrté',
      'tue': 'čtvrté',
      'wed': 'čtvrtá',
      'sat': 'čtvrtá',
      'sun': 'čtvrtá',
      'other': 'čtvrtý',
    });
    String _temp4 = intl.Intl.selectLogic(day, {
      'mon': 'poslední',
      'tue': 'poslední',
      'wed': 'poslední',
      'sat': 'poslední',
      'sun': 'poslední',
      'other': 'poslední',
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
    return '$day. den';
  }

  @override
  String get tasksRepeatFromDone => 'po dokončení';

  @override
  String get tasksRepeatUnitDay => 'Den';

  @override
  String get tasksRepeatUnitWeek => 'Týden';

  @override
  String get tasksRepeatUnitMonth => 'Měsíc';

  @override
  String get tasksRepeatUnitYear => 'Rok';

  @override
  String get tasksRepeatEvery => 'Po kolika';

  @override
  String get tasksRepeatWeekdays => 'V tyto dny';

  @override
  String get tasksRepeatWhichDay => 'Který den';

  @override
  String get tasksRepeatAfterDone => 'Počítat od dokončení';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'Další termín se řídí dnem dokončení, ne plánovaným dnem.';

  @override
  String get tasksRepeatEndDate => 'Do určitého data';

  @override
  String get tasksRepeatEndTimes => 'Určitý počet';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}krát',
      many: '${count}krát',
      few: '${count}krát',
      one: 'Jednou',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Neopakovat';

  @override
  String get tasksComplete => 'Označit jako hotové';

  @override
  String get tasksReopen => 'Znovu otevřít';

  @override
  String get tasksCompletedToast => 'Hotovo. Dobrá práce.';

  @override
  String tasksCompletedNext(String day) {
    return 'Hotovo. Další: $day';
  }

  @override
  String get tasksPostponedToast => 'Přesunuto na zítřek';

  @override
  String get tasksDeleteTitle => 'Smazat tento úkol?';

  @override
  String tasksSkippedToast(String day) {
    return 'Přeskočeno. Příště: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Na dnešek už nic nezbývá';

  @override
  String get tasksEmptyTodayMessage => 'Užijte si volno, nebo si naplánujte něco malého.';

  @override
  String get tasksEmptyUpcomingTitle => 'Cesta je volná';

  @override
  String get tasksEmptyUpcomingMessage => 'Tady počkají úkoly s pozdějším datem.';

  @override
  String get tasksEmptyOverdueTitle => 'Všechno stíháte';

  @override
  String get tasksEmptyOverdueMessage => 'Žádný úkol není po termínu.';

  @override
  String get tasksEmptyUndatedTitle => 'Každý úkol má datum';

  @override
  String get tasksEmptyUndatedMessage => 'Nápady a úkoly na někdy počkají tady bez data.';

  @override
  String get tasksEmptyAllTitle => 'Začněte jedním úkolem';

  @override
  String get tasksEmptyAllMessage =>
      'Zapište si, co máte v hlavě. Podrobnosti doplníte později.';

  @override
  String get tasksEmptyDoneTitle => 'Zatím nic dokončeného';

  @override
  String get tasksEmptyDoneMessage => 'Tady se scházejí hotové úkoly.';

  @override
  String tasksStepsProgress(String done, String total) {
    return 'Kroky: $done z $total';
  }

  @override
  String get tasksDetail => 'Úkol';

  @override
  String tasksCompletedOn(String day) {
    return 'Dokončeno: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Vytvořeno: $day';
  }

  @override
  String get tasksStartFocus => 'Soustředit se na tohle';

  @override
  String get tasksFilterTitle => 'Řadit a filtrovat';

  @override
  String get tasksFilterReset => 'Zrušit filtry';

  @override
  String filterRemove(String name) {
    return 'Odebrat filtr: $name';
  }

  @override
  String get tasksSavedFilters => 'Uložené filtry';

  @override
  String get tasksFilterName => 'Uložit tento filtr jako…';

  @override
  String get tasksChange => 'Změnit';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count úkolů změněno',
      many: '$count úkolu změněno',
      few: '$count úkoly změněny',
      one: '$count úkol změněn',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Odhadovaný čas';

  @override
  String get tasksNoPlanned => 'Bez odhadu';

  @override
  String get tasksSwipePostpone => 'Odložit';

  @override
  String get tasksSwipeMove => 'Vybrat jiný den';

  @override
  String get tasksSort => 'Řadit podle';

  @override
  String get tasksSortOwn => 'Vlastní pořadí';

  @override
  String get tasksSortDue => 'Termín';

  @override
  String get tasksSortPriority => 'Priorita';

  @override
  String get tasksSortTitle => 'Název';

  @override
  String get tasksSortNewest => 'Od nejnovějších';

  @override
  String get tasksSelect => 'Vybrat úkoly';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Vybráno: $count');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Vybrat vše';

  @override
  String get tasksMove => 'Přesunout';

  @override
  String tasksMovedTo(String day) {
    return 'Nový termín: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count úkolů hotových',
      many: '$count úkolu hotového',
      few: '$count úkoly hotové',
      one: '$count úkol hotový',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Smazat $count úkolů?',
      many: 'Smazat $count úkolu?',
      few: 'Smazat $count úkoly?',
      one: 'Smazat $count úkol?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Po termínu';

  @override
  String get habitsTitle => 'Návyky';

  @override
  String get habitsNew => 'Nový návyk';

  @override
  String get habitsEdit => 'Upravit návyk';

  @override
  String get habitsDetail => 'Návyk';

  @override
  String habitsProgressToday(String done, String total) {
    return 'Hotovo $done z $total';
  }

  @override
  String get habitsAllDone => 'Všechny návyky hotové. Nádhera.';

  @override
  String get habitsKeepGoing => 'Jeden malý krok za druhým.';

  @override
  String get habitsNoneDue => 'Na tento den nic není.';

  @override
  String get habitsEmptyTitle => 'Vypěstujte si první návyk';

  @override
  String get habitsEmptyMessage =>
      'Vyberte něco tak malého, že to zvládnete i ve svůj nejhorší den.';

  @override
  String get habitsFieldName => 'Název';

  @override
  String get habitsFieldNameHint => 'Například Přečíst 10 stran';

  @override
  String get habitsFieldDescription => 'Proč na tom záleží';

  @override
  String get habitsFieldDescriptionHint => 'Důvod, ke kterému se vracet';

  @override
  String get habitsFieldSchedule => 'Jak často';

  @override
  String get habitsFieldTarget => 'Kolikrát denně';

  @override
  String get habitsFieldUnit => 'Jednotka';

  @override
  String get habitsFieldUnitHint => 'sklenice, minuty, stránky…';

  @override
  String get habitsReachTarget => 'Doplnit do cíle';

  @override
  String get habitsFocusMinutes => 'Soustředění se počítá v minutách';

  @override
  String get habitsFocusMinutesDetail =>
      'Blok soustředění přičte své minuty. Jinak se počítá jednou.';

  @override
  String get habitsFieldStart => 'Datum začátku';

  @override
  String get habitsFieldReminder => 'Denní připomínka';

  @override
  String get habitsFieldColor => 'Barva';

  @override
  String get habitsFieldIcon => 'Ikona';

  @override
  String get habitsScheduleDaily => 'Denně';

  @override
  String get habitsScheduleWeekdays => 'Dny';

  @override
  String get habitsSchedulePerWeek => 'Týdně';

  @override
  String get habitsScheduleInterval => 'Vlastní';

  @override
  String get habitsScheduleTimesPerWeek => 'Kolikrát týdně';

  @override
  String get habitsScheduleEveryDays => 'Po kolika dnech';

  @override
  String get habitsLabelDaily => 'Každý den';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}krát týdně',
      many: '${count}krát týdně',
      few: '${count}krát týdně',
      one: 'Jednou týdně',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count dní',
      many: 'Každých $count dne',
      few: 'Každé $count dny',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'O víkendech';

  @override
  String get habitsLabelWorkdays => 'Ve všední dny';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dní',
      many: '$count dne',
      few: '$count dny',
      one: '$count den',
      zero: 'Zatím bez série',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count týdnů',
      many: '$count týdne',
      few: '$count týdny',
      one: '$count týden',
      zero: 'Zatím bez série',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Aktuální série';

  @override
  String get habitsStatBest => 'Nejlepší série';

  @override
  String get habitsStatMonth => 'Posledních 30 dní';

  @override
  String get habitsStatWeek => 'Tento týden';

  @override
  String get habitsStatTotal => 'Celkem';

  @override
  String get habitsHistoryHint => 'Klepnutím na minulý den ho změníte.';

  @override
  String get habitsWeeklyChart => 'Úspěšnost po týdnech';

  @override
  String get habitsWeeklyChartLabel => 'Úspěšnost v každém z posledních týdnů';

  @override
  String habitsMark(String name) {
    return 'Označit jako hotové: $name';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: dnes $done z $total. Přidat jedno';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: dnes $done z $total. Změnit počet';
  }

  @override
  String habitsUnmark(String name) {
    return 'Vymazat tento den: $name';
  }

  @override
  String get habitsArchive => 'Archivovat';

  @override
  String get habitsRestore => 'Obnovit';

  @override
  String get habitsArchived => 'Archivované návyky';

  @override
  String get habitsArchivedToast => 'Návyk archivován';

  @override
  String get habitsRestoredToast => 'Návyk obnoven';

  @override
  String get habitsArchivedEmpty => 'Žádné archivované návyky';

  @override
  String get habitsArchivedEmptyMessage =>
      'Archivované návyky tu odpočívají i se svou historií.';

  @override
  String get habitsDeleteTitle => 'Smazat tento návyk?';

  @override
  String get habitsDeleteMessage =>
      'Smaže se i celá jeho historie. Pokud ji chcete zachovat, návyk raději archivujte.';

  @override
  String get habitsDone => 'Splněno';

  @override
  String get habitsNotDone => 'Nesplněno';

  @override
  String habitsWeekOf(String day) {
    return 'Týden od $day';
  }

  @override
  String get habitsReorder => 'Změnit pořadí';

  @override
  String habitsPausedUntil(String day) {
    return 'Pozastaveno do $day';
  }

  @override
  String get habitsPauseTitle => 'Na jak dlouho chcete návyk pozastavit?';

  @override
  String get habitsPauseOpen => 'Dokud ho neobnovím';

  @override
  String get habitsPauseDetail => 'Vaše série zůstane, jaká je';

  @override
  String get goalsTitle => 'Cíle';

  @override
  String get goalsNew => 'Nový cíl';

  @override
  String get goalsEdit => 'Upravit cíl';

  @override
  String get goalsDetail => 'Cíl';

  @override
  String get goalsActive => 'Aktivní';

  @override
  String get goalsCompleted => 'Splněné';

  @override
  String get goalsShortTerm => 'Krátkodobý';

  @override
  String get goalsLongTerm => 'Dlouhodobý';

  @override
  String get goalsEmptyTitle => 'Pojmenujte svůj další vrchol';

  @override
  String get goalsEmptyMessage =>
      'Stanovte si cíl, rozdělte ho na etapy a sledujte, jak se hýbe.';

  @override
  String get goalsEmptyCompletedTitle => 'Váš archiv čeká';

  @override
  String get goalsEmptyCompletedMessage => 'Splněné cíle zůstávají tady.';

  @override
  String get goalsFieldTitle => 'Název';

  @override
  String get goalsFieldTitleHint => 'Například Uběhnout půlmaraton';

  @override
  String get goalsFieldDescription => 'Popis';

  @override
  String get goalsFieldDescriptionHint => 'Co bude jinak, až tam dojdete?';

  @override
  String get goalsFieldHorizon => 'Horizont';

  @override
  String get goalsFieldStart => 'Začátek';

  @override
  String get goalsFieldEnd => 'Cílové datum';

  @override
  String get goalsFieldNoEnd => 'Bez konce';

  @override
  String get goalsFieldTracking => 'Měřit pokrok podle';

  @override
  String get goalsFieldTarget => 'Cílová hodnota';

  @override
  String get goalsFieldUnit => 'Jednotka';

  @override
  String get goalsFieldUnitHint => 'km, strany, …';

  @override
  String get goalsFieldMilestones => 'Etapy';

  @override
  String get goalsTrackMilestones => 'Etapy';

  @override
  String get goalsTrackTasks => 'Úkoly';

  @override
  String get goalsTrackValue => 'Číslo';

  @override
  String get goalsMilestoneHint => 'Přidat etapu';

  @override
  String get goalsMilestoneRemove => 'Odebrat etapu';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return 'Etapy: $done z $total';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return 'Úkoly: $done z $total';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value z $target';
  }

  @override
  String get goalsTargetInvalid => 'Zadejte číslo větší než nula';

  @override
  String get goalsEndBeforeStart => 'Cílové datum je před začátkem';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Zbývá $days dní',
      many: 'Zbývá $days dne',
      few: 'Zbývají $days dny',
      one: 'Zbývá $days den',
      zero: 'Termín je dnes',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dní po termínu',
      many: '$days dne po termínu',
      few: '$days dny po termínu',
      one: '$days den po termínu',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Aktualizovat hodnotu';

  @override
  String get goalsCurrentValue => 'Aktuální hodnota';

  @override
  String get goalsComplete => 'Dokončit cíl';

  @override
  String get goalsReopen => 'Znovu otevřít cíl';

  @override
  String goalsCompletedOn(String day) {
    return 'Splněno: $day';
  }

  @override
  String get goalsReadyTitle => 'Dokázali jste to';

  @override
  String get goalsReadyMessage =>
      'Všechno je hotové. Dokončete cíl, ať zůstane ve vašem archivu.';

  @override
  String get goalsLinkedTasks => 'Propojené úkoly';

  @override
  String get goalsAddTask => 'Přidat úkol';

  @override
  String get goalsNoTasks => 'Zatím žádné úkoly. Přidejte další krok.';

  @override
  String get goalsNoMilestones => 'Zatím žádné etapy. Přidáte je úpravou cíle.';

  @override
  String get goalsChart => 'Pokrok v čase';

  @override
  String get goalsDeleteTitle => 'Smazat tento cíl?';

  @override
  String get goalsDeleteMessage => 'Jeho etapy se smažou. Propojené úkoly zůstanou.';

  @override
  String get goalsCelebrate => 'Cíl splněn. Chtělo to charakter.';

  @override
  String get goalsLinkedHabits => 'Propojené návyky';

  @override
  String get goalsNoHabits =>
      'Propojte návyky při jejich úpravě a každý splněný den se tu započítá.';

  @override
  String get goalsTargetSame => 'Začátek a cíl nesmí být stejné';

  @override
  String get goalsFieldTimes => 'Splněné dny k dosažení';

  @override
  String get goalsHabitsHint => 'Každý den, kdy splníte propojený návyk, se počítá jako jeden.';

  @override
  String get goalsFieldStartValue => 'Počáteční hodnota';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done z $total dnů';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, snížit na $target';
  }

  @override
  String get notesTitle => 'Poznámky';

  @override
  String get notesNew => 'Nová poznámka';

  @override
  String get notesNewChecklist => 'Nový seznam';

  @override
  String get notesActive => 'Poznámky';

  @override
  String get notesFavorites => 'Oblíbené';

  @override
  String get notesArchived => 'Archiv';

  @override
  String get notesSearchHint => 'Hledat poznámky a štítky';

  @override
  String get notesPinned => 'Připnuté';

  @override
  String get notesOthers => 'Všechno ostatní';

  @override
  String get notesSortEdited => 'Naposledy upravené';

  @override
  String get notesEmptyTitle => 'Tichá stránka';

  @override
  String get notesEmptyMessage =>
      'Nápady, seznamy a věci, které stojí za uchování. Vaelo ukládá, zatímco píšete.';

  @override
  String get notesEmptyFavorites => 'Zatím nic oblíbeného';

  @override
  String get notesEmptyFavoritesMessage =>
      'Klepněte v poznámce na hvězdičku a budete ji mít po ruce.';

  @override
  String get notesEmptyArchive => 'Archiv je prázdný';

  @override
  String get notesEmptyArchiveMessage => 'Odložené poznámky tu půjde dál najít.';

  @override
  String get notesTitleHint => 'Název';

  @override
  String get notesBodyHint => 'Začněte psát…';

  @override
  String get notesItemHint => 'Přidat položku';

  @override
  String get notesItemRemove => 'Odebrat položku';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odebrat $count hotových položek',
      many: 'Odebrat $count hotové položky',
      few: 'Odebrat $count hotové položky',
      one: 'Odebrat $count hotovou položku',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položek odebráno',
      many: '$count položky odebráno',
      few: '$count položky odebrány',
      one: '$count položka odebrána',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Přesouvat hotové položky dolů';

  @override
  String get notesToChecklist => 'Změnit na seznam';

  @override
  String get notesToText => 'Změnit na text';

  @override
  String get notesNowChecklist => 'Poznámka je teď seznam';

  @override
  String get notesNowText => 'Seznam je teď text';

  @override
  String get notesMakeTask => 'Udělat z ní úkol';

  @override
  String get notesMakeTasks => 'Udělat z položek úkoly';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count úkolů přidáno',
      many: '$count úkolu přidáno',
      few: '$count úkoly přidány',
      one: '$count úkol přidán',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Není tu žádná otevřená položka';

  @override
  String get notesUntitled => 'Bez názvu';

  @override
  String notesEditedAt(String when) {
    return 'Upraveno: $when';
  }

  @override
  String get notesSaving => 'Ukládání…';

  @override
  String get notesPin => 'Připnout';

  @override
  String get notesUnpin => 'Odepnout';

  @override
  String get notesFavorite => 'Přidat k oblíbeným';

  @override
  String get notesUnfavorite => 'Odebrat z oblíbených';

  @override
  String get notesArchive => 'Archivovat';

  @override
  String get notesUnarchive => 'Vrátit z archivu';

  @override
  String get notesArchivedToast => 'Poznámka archivována';

  @override
  String get notesRestoredToast => 'Poznámka obnovena';

  @override
  String get notesDetails => 'Podrobnosti';

  @override
  String get notesColor => 'Barva';

  @override
  String get notesNoColor => 'Bez barvy';

  @override
  String get notesDeleteTitle => 'Smazat tuto poznámku?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done z $total';
  }

  @override
  String get notesFormatBold => 'Tučně';

  @override
  String get notesFormatItalic => 'Kurzíva';

  @override
  String get notesFormatUnderline => 'Podtržení';

  @override
  String get notesFormatStrike => 'Přeškrtnutí';

  @override
  String get notesFormatHighlight => 'Zvýraznění';

  @override
  String get notesFormatHeading => 'Nadpis';

  @override
  String get notesFormatBullets => 'Odrážky';

  @override
  String get notesSaveAs => 'Uložit jako soubor';

  @override
  String get notesPhotosAdd => 'Přidat fotky';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Fotka $number z $count';
  }

  @override
  String get notesPhotoRemoved => 'Fotka smazána';

  @override
  String photosFull(String count) {
    return 'Víc než $count fotek se sem nevejde';
  }

  @override
  String get notesPhotosFailed => 'Fotky se nepodařilo přidat';

  @override
  String get notesFormatQuote => 'Citace';

  @override
  String get financeTitle => 'Peníze';

  @override
  String get financeAdd => 'Nový záznam';

  @override
  String get financeEdit => 'Upravit záznam';

  @override
  String get financeNet => 'Zbývá tento měsíc';

  @override
  String get financeNetPast => 'Zbylo';

  @override
  String get financeIncome => 'Příjem';

  @override
  String get financeExpense => 'Výdaj';

  @override
  String get financeExpenses => 'Výdaje';

  @override
  String get financeIncomes => 'Příjmy';

  @override
  String get financeOverallBudget => 'Celý měsíc';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return 'Utraceno $spent z $budget';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'Zbývá $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Včetně $amount z minulého měsíce';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Včetně $amount z dřívějších měsíců';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount nad rozpočet';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name: měsíční rozpočet překročen o $amount.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name: rozpočet je skoro vyčerpán. Zbývá $amount.';
  }

  @override
  String get financeBudgets => 'Rozpočty';

  @override
  String get financeBudgetsEdit => 'Upravit';

  @override
  String get financeBudgetsEmpty =>
      'Nastavte měsíční limit a Vaelo dá vědět, až to bude těsné.';

  @override
  String get financeBudgetsSet => 'Nastavit rozpočty';

  @override
  String get financeBudgetsIntro =>
      'Limity platí pro každý měsíc. Pokud limit nechcete, nechte pole prázdné.';

  @override
  String get financeMonthStart => 'Měsíc začíná';

  @override
  String get financeMonthStartDetail =>
      'Třeba v den výplaty. Řídí se tím všechny částky měsíce.';

  @override
  String get financeCarryOver => 'Převádět zbytek';

  @override
  String get financeCarryOverDetail =>
      'Co z rozpočtu minulý měsíc zbylo, přičte se k tomuto měsíci.';

  @override
  String get financeCarryLast => 'Jen z minulého měsíce';

  @override
  String get financeCarryAll => 'Sčítá se každý měsíc';

  @override
  String financeBudgetField(String name) {
    return 'Měsíční limit: $name';
  }

  @override
  String get financeBudgetRemove => 'Odebrat limit';

  @override
  String get financeNoLimit => 'Bez limitu';

  @override
  String get financeCategories => 'Kam odešly';

  @override
  String get financeOther => 'Ostatní';

  @override
  String get financeTrend => 'Výdaje po měsících';

  @override
  String get financeRecent => 'Poslední záznamy';

  @override
  String get financeHistory => 'Historie';

  @override
  String get financeHistorySearch => 'Hledat v popisech';

  @override
  String get financeEmptyTitle => 'Čistý začátek';

  @override
  String get financeEmptyMessage => 'Přidávejte, co přichází a odchází. Měsíc se sečte sám.';

  @override
  String get financeFieldAmount => 'Částka';

  @override
  String get financeAmountInvalid => 'Zadejte částku větší než nula';

  @override
  String get financeFieldDescription => 'Popis';

  @override
  String get financeFieldDescriptionHint => 'Za co to bylo?';

  @override
  String get financeFieldDay => 'Datum';

  @override
  String get financeFieldStarred => 'Důležité';

  @override
  String get financeFieldStarredDetail => 'Zobrazí se i na linii života';

  @override
  String get financeFromSubscription => 'Zapsáno z předplatného';

  @override
  String get financeDeleteTitle => 'Smazat tento záznam?';

  @override
  String get financeDeleteMessage => 'Zmizí ze všech součtů.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Obnovení, která tento měsíc ještě přijdou: $amount';
  }

  @override
  String get entryPartAdd => 'Oddělit část';

  @override
  String get entryPartAddDetail => 'Například mýdlo mezi potravinami';

  @override
  String get entryPartsTooMuch => 'Části dávají víc než celková částka';

  @override
  String get entryReceipt => 'Účtenka';

  @override
  String get rulesTitle => 'Pravidla kategorií';

  @override
  String get rulesIntro => 'Platby z vaší banky s těmito slovy dostanou kategorii samy.';

  @override
  String get rulesNew => 'Nové pravidlo';

  @override
  String get rulesWords => 'Slova v platbě';

  @override
  String get rulesWordsHint => 'Například název obchodu';

  @override
  String get rangeAny => 'Kdykoli';

  @override
  String get rangeOwn => 'Vybrat dny';

  @override
  String get rangeFirst => 'První den';

  @override
  String get rangeLast => 'Poslední den';

  @override
  String get accountsTitle => 'Účty';

  @override
  String get accountsField => 'Účet';

  @override
  String get accountsNone => 'Bez účtu';

  @override
  String get accountsNew => 'Nový účet';

  @override
  String get accountsEdit => 'Upravit účet';

  @override
  String get accountsTotal => 'Všechny účty dohromady';

  @override
  String get accountsBalance => 'Zůstatek';

  @override
  String get accountsEmptyTitle => 'Kde leží vaše peníze';

  @override
  String get accountsEmptyMessage =>
      'Přidejte bankovní účty, karty a hotovost a uvidíte, kolik na nich je.';

  @override
  String get accountsNameHint => 'Například Běžný účet';

  @override
  String get accountsOpening => 'Kolik na něm bylo na začátku';

  @override
  String get accountsOpeningDetail => 'Před prvním záznamem, který ve Vaelo přidáte.';

  @override
  String get accountsHas => 'Peníze';

  @override
  String get accountsOwes => 'Dluh';

  @override
  String get accountsGone => 'Smazaný účet';

  @override
  String get accountsNoMoves => 'Zde se objeví, co z tohoto účtu odejde nebo na něj přijde.';

  @override
  String get accountsDeleteTitle => 'Smazat tento účet?';

  @override
  String get accountsDeleteMessage =>
      'Jeho záznamy zůstanou, ale nebudou patřit k žádnému účtu.';

  @override
  String get transfersTitle => 'Převody';

  @override
  String get transferNew => 'Převést peníze';

  @override
  String get transferEdit => 'Upravit převod';

  @override
  String get transferFrom => 'Odkud';

  @override
  String get transferTo => 'Kam';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return 'Z účtu $name';
  }

  @override
  String transferToName(String name) {
    return 'Na účet $name';
  }

  @override
  String get transferSame => 'Vyberte dva různé účty';

  @override
  String get transferNote => 'Převod se nepočítá jako příjem ani jako výdaj.';

  @override
  String get transferDeleteTitle => 'Smazat tento převod?';

  @override
  String get statementTitle => 'Výpis z účtu';

  @override
  String get statementImport => 'Importovat výpis z účtu';

  @override
  String get statementImportDetail =>
      'Přidá platby ze souboru z vaší banky: CSV, OFX, QIF, CAMT nebo MT940';

  @override
  String get statementEmpty =>
      'Žádné platby nenalezeny. Vyberte soubor CSV, OFX, QIF, CAMT nebo MT940 z vaší banky.';

  @override
  String get statementNothing => 'S těmito sloupci žádné platby nejsou';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nových plateb',
      many: '$count nové platby',
      few: '$count nové platby',
      one: '$count nová platba',
      zero: 'Žádné nové platby',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plateb už ve Vaelo je a vynechá se.',
      many: '$count platby už ve Vaelo je a vynechá se.',
      few: '$count platby už ve Vaelo jsou a vynechají se.',
      one: '$count platba už ve Vaelo je a vynechá se.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plateb přidáno',
      many: '$count platby přidáno',
      few: '$count platby přidány',
      one: '$count platba přidána',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Sloupce v souboru';

  @override
  String statementColumn(String number) {
    return 'Sloupec $number';
  }

  @override
  String get statementOrder => 'Pořadí v datu';

  @override
  String get statementDayFirst => 'Den, pak měsíc';

  @override
  String get statementMonthFirst => 'Měsíc, pak den';

  @override
  String get statementIncome => 'Zvláštní sloupec pro příjmy';

  @override
  String get statementPlus => 'Částky bez mínusu';

  @override
  String get subsTitle => 'Předplatné';

  @override
  String get subsNew => 'Nové předplatné';

  @override
  String get subsEdit => 'Upravit předplatné';

  @override
  String get subsPerMonth => 'Měsíčně';

  @override
  String get subsPerYear => 'Ročně';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktivních předplatných',
      many: '$count aktivního předplatného',
      few: '$count aktivní předplatná',
      one: '$count aktivní předplatné',
      zero: 'Žádné aktivní předplatné',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Další: $name, $day';
  }

  @override
  String get subsUpcoming => 'Brzy';

  @override
  String get subsPaused => 'Pozastavené';

  @override
  String get subsOver => 'Ukončeno';

  @override
  String subsInstalment(String number, String total) {
    return '$number z $total';
  }

  @override
  String get subsEmptyTitle => 'Zatím se nic neobnovuje';

  @override
  String get subsEmptyMessage =>
      'Přidejte, co platíte pravidelně. Každé obnovení se v den splatnosti zapíše jako jeden výdaj.';

  @override
  String get subsFieldName => 'Název';

  @override
  String get subsFieldNameHint => 'Například Streamování hudby';

  @override
  String get subsFieldCycle => 'Období platby';

  @override
  String get subsWeekly => 'Týdně';

  @override
  String get subsMonthly => 'Měsíčně';

  @override
  String get subsQuarterly => 'Čtvrtletně';

  @override
  String get subsYearly => 'Ročně';

  @override
  String get subsPerWeekShort => '/ týden';

  @override
  String get subsPerMonthShort => '/ měsíc';

  @override
  String get subsPerQuarterShort => '/ čtvrtletí';

  @override
  String get subsPerYearShort => '/ rok';

  @override
  String get subsFieldStart => 'První platba';

  @override
  String get subsFieldStartDetail => 'Obnovení před dneškem se nezapisují';

  @override
  String get subsFieldNote => 'Poznámka';

  @override
  String get subsFieldNoteHint => 'Tarif, účet nebo jak ho zrušit';

  @override
  String get subsReminderDay => 'V daný den';

  @override
  String get subsPause => 'Pozastavit';

  @override
  String get subsResume => 'Pokračovat';

  @override
  String get subsPausedToast => 'Pozastaveno. Dokud ho neobnovíte, nic se neplatí.';

  @override
  String get subsResumedToast => 'Pokračuje';

  @override
  String get subsDeleteTitle => 'Smazat toto předplatné?';

  @override
  String get subsDeleteMessage => 'Už zapsané platby zůstanou v historii.';

  @override
  String subsRenews(String day) {
    return 'Obnoví se: $day';
  }

  @override
  String get subsBookedOnce => 'Obnovení se do výdajů přidávají sama, přesně jednou.';

  @override
  String get subsIncome => 'Pravidelný příjem';

  @override
  String get subsIncomeNew => 'Nový pravidelný příjem';

  @override
  String get subsIncomeEdit => 'Upravit pravidelný příjem';

  @override
  String subsIncomeNext(String day) {
    return 'Další platba: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Smazat tento pravidelný příjem?';

  @override
  String get calendarTitle => 'Kalendář';

  @override
  String get calendarMonth => 'Měsíc';

  @override
  String get calendarWeek => 'Týden';

  @override
  String get calendarDay => 'Den';

  @override
  String get calendarPreviousDay => 'Předchozí den';

  @override
  String get calendarNextDay => 'Další den';

  @override
  String get calendarNewEvent => 'Nová událost';

  @override
  String get calendarEditEvent => 'Upravit událost';

  @override
  String get calendarToday => 'Přejít na dnešek';

  @override
  String get calendarEvents => 'Události';

  @override
  String get calendarFilterTasks => 'Úkoly';

  @override
  String get calendarFilterHabits => 'Návyky';

  @override
  String get calendarFilterGoals => 'Cíle';

  @override
  String get calendarFilterMoney => 'Obnovení';

  @override
  String get calendarNothing => 'Nic v plánu';

  @override
  String get calendarNothingMessage => 'Volný den. Užijte si ho, nebo ho naplňte.';

  @override
  String get calendarUpcoming => 'Nadcházející události';

  @override
  String get calendarNoUpcoming => 'V příštích 60 dnech nejsou žádné události.';

  @override
  String get calendarFieldTitle => 'Název';

  @override
  String get calendarFieldTitleHint => 'Co se děje?';

  @override
  String get calendarFieldAllDay => 'Celý den';

  @override
  String get calendarFieldStarts => 'Začátek';

  @override
  String get calendarFieldEnds => 'Konec';

  @override
  String get calendarFieldLocation => 'Místo';

  @override
  String get calendarFieldLocationHint => 'Kde?';

  @override
  String get calendarFieldNotes => 'Poznámky';

  @override
  String get calendarFieldNotesHint => 'Co si zapamatovat';

  @override
  String get calendarEndInvalid => 'Konec je před začátkem';

  @override
  String get calendarDeleteTitle => 'Smazat tuto událost?';

  @override
  String get calendarDeleteMessage => 'Událost i její připomínka se odstraní.';

  @override
  String get calendarGoalDue => 'Cílové datum';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Etapa cíle $goal';
  }

  @override
  String get calendarHabitDone => 'Splněno';

  @override
  String get calendarRenewal => 'Obnovení předplatného';

  @override
  String get calendarPreviousWeek => 'Předchozí týden';

  @override
  String get calendarNextWeek => 'Další týden';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položek',
      many: '$count položky',
      few: '$count položky',
      one: '$count položka',
      zero: 'nic v plánu',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'do $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Jen $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day a později';
  }

  @override
  String get calendarDeleteAll => 'Všechny termíny';

  @override
  String get calendarFieldUntil => 'Opakovat do';

  @override
  String get calendarSaveTitle => 'Co se má změnit?';

  @override
  String get focusTitle => 'Soustředění';

  @override
  String get focusToday => 'Dnešní soustředění';

  @override
  String focusGoalOf(String goal) {
    return 'cíl: $goal';
  }

  @override
  String get focusStart => 'Začít';

  @override
  String get focusPhaseFocus => 'Soustředění';

  @override
  String get focusPhaseShortBreak => 'Krátká přestávka';

  @override
  String get focusPhaseLongBreak => 'Dlouhá přestávka';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Kolo $round z $rounds';
  }

  @override
  String get focusPause => 'Pozastavit';

  @override
  String get focusResume => 'Pokračovat';

  @override
  String get focusFinish => 'Ukončit teď';

  @override
  String get focusSkipBreak => 'Přeskočit přestávku';

  @override
  String get focusFinishTitle => 'Ukončit tento blok?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Dosavadní čas soustředění se zachová: $minutes.';
  }

  @override
  String get focusFinishShortMessage => 'Uběhla méně než minuta, takže se nic nezapíše.';

  @override
  String get focusPausedState => 'Pozastaveno';

  @override
  String get focusReturn => 'Otevřít blok';

  @override
  String focusEndsAt(String time) {
    return 'Konec v $time';
  }

  @override
  String focusSince(String time) {
    return 'Od $time';
  }

  @override
  String get focusPlanTitle => 'Rytmus';

  @override
  String get focusPlanEdit => 'Upravit rytmus';

  @override
  String get focusFieldLength => 'Soustředění';

  @override
  String get focusFieldShortBreak => 'Krátká přestávka';

  @override
  String get focusFieldLongBreak => 'Dlouhá přestávka';

  @override
  String get focusFieldRounds => 'Kola před dlouhou přestávkou';

  @override
  String get focusFieldGoal => 'Denní cíl';

  @override
  String get focusOpenEnded => 'Stopky';

  @override
  String get focusOpenEndedDetail => 'Počítají nahoru, dokud neskončíte';

  @override
  String get focusPresets => 'Vaše rytmy';

  @override
  String get focusPresetName => 'Uložit tento rytmus jako…';

  @override
  String get focusAutoStart => 'Pokračovat samo';

  @override
  String get focusAutoStartDetail =>
      'Přestávky a kola na sebe navazují bez klepnutí, dokud je Vaelo otevřené';

  @override
  String get focusKeepAwake => 'Nechat obrazovku zapnutou';

  @override
  String get focusKeepAwakeDetail => 'Když časovač běží na obrazovce';

  @override
  String get focusTask => 'Pracujete na';

  @override
  String get focusTaskNone => 'Nic konkrétního';

  @override
  String get focusTaskPick => 'Na čem budete pracovat?';

  @override
  String get focusDoneTitle => 'Výborně';

  @override
  String focusDoneMessage(String time) {
    return '$time plné pozornosti.';
  }

  @override
  String get focusBreakDoneTitle => 'Je to lepší?';

  @override
  String get focusBreakDoneMessage => 'Přestávka skončila. Začněte, až budete chtít.';

  @override
  String get focusStartShortBreak => 'Začít krátkou přestávku';

  @override
  String get focusStartLongBreak => 'Začít dlouhou přestávku';

  @override
  String get focusStartNext => 'Začít další kolo';

  @override
  String get focusLeave => 'Pro teď stačí';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Tento týden';

  @override
  String get focusGoalLine => 'Cíl';

  @override
  String get focusHistory => 'Historie bloků';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bloků',
      many: '$count bloku',
      few: '$count bloky',
      one: '$count blok',
      zero: 'Žádné bloky',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Přidat blok';

  @override
  String get focusSessionEdit => 'Upravit blok';

  @override
  String get focusSessionLength => 'Doba soustředění';

  @override
  String get focusSessionAhead => 'Tento blok by skončil v budoucnosti';

  @override
  String get focusAverage => 'Průměr na aktivní den';

  @override
  String get focusBestDay => 'Nejlepší den';

  @override
  String get focusSessionFull => 'Dokončeno';

  @override
  String get focusSessionPart => 'Ukončeno dříve';

  @override
  String get focusDeleteTitle => 'Smazat tento blok?';

  @override
  String get focusDeleteMessage => 'Jeho čas a XP se odstraní.';

  @override
  String get focusEmptyTitle => 'Prostor pro myšlenky';

  @override
  String get focusEmptyMessage => 'Vyberte jednu věc, spusťte časovač a zbytek ať počká.';

  @override
  String get focusExactTitle => 'Ať časovač zazvoní včas';

  @override
  String get focusExactMessage =>
      'Android může konečný signál zpozdit, pokud Vaelo nesmí nastavovat přesné budíky.';

  @override
  String get focusExactAllow => 'Povolit';

  @override
  String get focusMinimize => 'Minimalizovat';

  @override
  String get journalTitle => 'Deník';

  @override
  String get journalToday => 'Jaký byl dnešek?';

  @override
  String get journalWrite => 'Napsat dnešní zápis';

  @override
  String get journalContinue => 'Pokračovat v dnešním zápisu';

  @override
  String get journalSearch => 'Hledat v zápisech';

  @override
  String get journalMoodQuestion => 'Jak se cítíte?';

  @override
  String get journalMoodRough => 'Mizerně';

  @override
  String get journalMoodLow => 'Smutně';

  @override
  String get journalMoodSteady => 'Klidně';

  @override
  String get journalMoodGood => 'Dobře';

  @override
  String get journalMoodRadiant => 'Skvěle';

  @override
  String get journalHighlight => 'Nejhezčí chvíle dne';

  @override
  String get journalHighlightHint => 'I maličkost se počítá';

  @override
  String get journalRating => 'Jaký byl den celkově?';

  @override
  String journalRatingValue(String rating) {
    return '$rating z 10';
  }

  @override
  String get journalQuestions => 'Tři otázky';

  @override
  String get journalOwnQuestions => 'Vaše vlastní otázky';

  @override
  String get journalOwnIntro => 'Deník se na ně ptá každý den.';

  @override
  String get journalQuestionNew => 'Nová otázka';

  @override
  String get journalQuestionEdit => 'Upravit otázku';

  @override
  String get journalQuestionHint => 'Například: Co mě rozesmálo?';

  @override
  String get journalQuestionDrop => 'Přestat se ptát';

  @override
  String get journalQuestionsAside => 'Už se neptá';

  @override
  String get journalQuestionAgain => 'Ptát se znovu';

  @override
  String get journalVaeloQuestions => 'Otázky od Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Tři každý den, vždy jiné';

  @override
  String get journalAnswerHint => 'Vaše odpověď';

  @override
  String get journalReflection => 'Máte na srdci ještě něco?';

  @override
  String get journalReflectionHint => 'Pište volně. Zůstane to ve vašem zařízení.';

  @override
  String get journalPromptGrateful => 'Za co jste dnes vděční?';

  @override
  String get journalPromptLearned => 'Co jste se dnes naučili?';

  @override
  String get journalPromptProud => 'Na co jste dnes hrdí?';

  @override
  String get journalPromptChallenge => 'Co bylo těžké a jak jste si s tím poradili?';

  @override
  String get journalPromptEnergy => 'Co vám dodalo energii a co vám ji vzalo?';

  @override
  String get journalPromptKindness => 'Kdo k vám byl laskavý nebo komu jste pomohli?';

  @override
  String get journalPromptDifferently => 'Co byste udělali jinak?';

  @override
  String get journalPromptLookingForward => 'Na co se těšíte?';

  @override
  String get journalPromptLetGo => 'Co můžete dnes večer pustit z hlavy?';

  @override
  String get journalEmptyTitle => 'Váš příběh začíná tady';

  @override
  String get journalEmptyMessage =>
      'Pár upřímných řádků denně. Zašifrované a jen v tomto zařízení.';

  @override
  String get journalEntries => 'Zápisy';

  @override
  String get journalMonthEmpty => 'V tomto měsíci nejsou zápisy.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dní v řadě',
      many: '$days dne v řadě',
      few: '$days dny v řadě',
      one: '$days den v řadě',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Smazat tento zápis?';

  @override
  String get journalNoWords => 'Jen nálada';

  @override
  String get journalPrivate => 'Soukromé. Nikdy neopustí toto zařízení.';

  @override
  String get journalFuture => 'Tento den ještě nepřišel.';

  @override
  String get reviewTitle => 'Ohlédnutí za týdnem';

  @override
  String get reviewScore => 'Skóre týdne';

  @override
  String reviewScoreUp(String points) {
    return 'O $points bodů víc než týden předtím';
  }

  @override
  String reviewScoreDown(String points) {
    return 'O $points bodů míň než týden předtím';
  }

  @override
  String get reviewScoreSame => 'Stejně jako týden předtím';

  @override
  String get reviewScoreNone =>
      'Zatím málo dat. Skóre se objeví, až začnete plánovat, odškrtávat nebo se soustředit.';

  @override
  String get reviewCompleted => 'Hotové';

  @override
  String get reviewPostponed => 'Odložené';

  @override
  String get reviewHabitRate => 'Návyky';

  @override
  String get reviewFocusTime => 'Čas soustředění';

  @override
  String get reviewCompletedTasks => 'Co se podařilo';

  @override
  String get reviewPostponedTasks => 'Co se posunulo';

  @override
  String get reviewNoCompleted => 'Tento týden nebyl dokončen žádný úkol.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'a $count dalších',
      many: 'a $count dalšího',
      few: 'a $count další',
      one: 'a $count další',
    );
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Návyky';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done z $expected';
  }

  @override
  String get reviewGoals => 'Cíle v pohybu';

  @override
  String reviewGoalChange(String before, String after) {
    return 'Z $before na $after';
  }

  @override
  String get reviewNoGoals => 'Tento týden se žádný cíl nepohnul.';

  @override
  String get reviewMoney => 'Peníze';

  @override
  String get reviewMoneyNet => 'Zbylo';

  @override
  String get reviewMood => 'Průměrná nálada';

  @override
  String get reviewNotes => 'Vaše poznámky';

  @override
  String get reviewWins => 'Co se povedlo?';

  @override
  String get reviewWinsHint => 'Úspěchy, velké i malé';

  @override
  String get reviewLessons => 'Co si odnášíte?';

  @override
  String get reviewLessonsHint => 'Co zachovat, změnit nebo přestat dělat';

  @override
  String get reviewIntentions => 'Předsevzetí na tento týden';

  @override
  String get reviewNextIntentions => 'Nastavit na příští týden';

  @override
  String get reviewIntentionHint => 'Jedna věc, na které záleží';

  @override
  String get reviewIntentionRemove => 'Odebrat předsevzetí';

  @override
  String get reviewIntention => 'Předsevzetí';

  @override
  String get reviewNoIntentions => 'Na tento týden nic není.';

  @override
  String get achTitle => 'Úspěchy';

  @override
  String achLevel(String level) {
    return 'Úroveň $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP do úrovně $level';
  }

  @override
  String get achBadges => 'Odznaky';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked z $total';
  }

  @override
  String get achGroupTasks => 'Hotové věci';

  @override
  String get achGroupHabits => 'Návyky';

  @override
  String get achGroupFocus => 'Soustředění';

  @override
  String get achGroupGoals => 'Cíle';

  @override
  String get achGroupReflection => 'Zamyšlení';

  @override
  String get achGroupConsistency => 'Vytrvalost';

  @override
  String achProgress(String value, String target) {
    return '$value z $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Získáno: $day';
  }

  @override
  String get achLocked => 'Zatím nezískáno';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Světy barev';

  @override
  String get achRewardsMessage => 'Nové úrovně odemykají nové barvy pro celou aplikaci.';

  @override
  String achRewardLocked(String level) {
    return 'Od úrovně $level';
  }

  @override
  String get achRewardApplied => 'Používá se';

  @override
  String get achHistory => 'Historie XP';

  @override
  String get achHistoryEmpty => 'XP se tu objeví, jakmile něco dokončíte.';

  @override
  String get achXpWeek => 'XP za posledních 7 dní';

  @override
  String get achSourceTask => 'Úkol dokončen';

  @override
  String get achSourceHabit => 'Návyk splněn';

  @override
  String get achSourceFocus => 'Blok soustředění';

  @override
  String get achSourceGoal => 'Cíl splněn';

  @override
  String get achSourceMilestone => 'Etapa splněna';

  @override
  String get achSourceJournal => 'Zápis v deníku';

  @override
  String get achSourceReview => 'Ohlédnutí za týdnem';

  @override
  String get achSourceAchievement => 'Odznak získán';

  @override
  String get achUnlockedTitle => 'Odznak získán';

  @override
  String achLevelUpTitle(String level) {
    return 'Úroveň $level';
  }

  @override
  String get achLevelUpMessage => 'Vaše vytrvalá práce je vidět.';

  @override
  String achLevelUpReward(String name) {
    return '$name: nově ve Světech barev.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Získali jste $count odznaků',
      many: 'Získali jste $count odznaku',
      few: 'Získali jste $count odznaky',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Nezaháleli jste. Všechny najdete v Úspěších.';

  @override
  String get achContinue => 'Pokračovat';

  @override
  String get achView => 'Zobrazit vše';

  @override
  String get auraDawn => 'Úsvit';

  @override
  String get auraTide => 'Příliv';

  @override
  String get auraPolar => 'Polární záře';

  @override
  String get auraRosewood => 'Palisandr';

  @override
  String get auraMeadow => 'Louka';

  @override
  String get auraTwilight => 'Soumrak';

  @override
  String get auraSolar => 'Slunce';

  @override
  String get badgeFirstStep => 'První krok';

  @override
  String get badgeFirstStepInfo => 'Dokončete první úkol';

  @override
  String get badgeSteadyHands => 'Pevná ruka';

  @override
  String get badgeSteadyHandsInfo => 'Dokončete 25 úkolů';

  @override
  String get badgeCentury => 'Stovka';

  @override
  String get badgeCenturyInfo => 'Dokončete 100 úkolů';

  @override
  String get badgeUnstoppable => 'K nezastavení';

  @override
  String get badgeUnstoppableInfo => 'Dokončete 500 úkolů';

  @override
  String get badgeEyeOnTheBall => 'Oči na cíli';

  @override
  String get badgeEyeOnTheBallInfo => 'Dokončete 20 úkolů s vysokou prioritou';

  @override
  String get badgeThreeInARow => 'Tři v řadě';

  @override
  String get badgeThreeInARowInfo => 'Dokončete úkol 3 dny v řadě';

  @override
  String get badgeWeekOfWins => 'Týden výher';

  @override
  String get badgeWeekOfWinsInfo => 'Dokončete úkol 7 dní v řadě';

  @override
  String get badgeMonthOfWins => 'Měsíc výher';

  @override
  String get badgeMonthOfWinsInfo => 'Dokončete úkol 30 dní v řadě';

  @override
  String get badgeSeedPlanted => 'Zaseté semínko';

  @override
  String get badgeSeedPlantedInfo => 'Poprvé odškrtněte návyk';

  @override
  String get badgeWeekStreak => 'Rytmus';

  @override
  String get badgeWeekStreakInfo => 'Dosáhněte u návyku série 7';

  @override
  String get badgeTakingRoot => 'Zapouští kořeny';

  @override
  String get badgeTakingRootInfo => 'Dosáhněte u návyku série 21';

  @override
  String get badgeSecondNature => 'Druhá přirozenost';

  @override
  String get badgeSecondNatureInfo => 'Dosáhněte u návyku série 66';

  @override
  String get badgeHundredCheckIns => 'Stokrát';

  @override
  String get badgeHundredCheckInsInfo => 'Odškrtněte návyky 100krát';

  @override
  String get badgeDeepBreath => 'Hluboký nádech';

  @override
  String get badgeDeepBreathInfo => 'Dokončete první blok soustředění';

  @override
  String get badgeInTheZone => 'Ve svém živlu';

  @override
  String get badgeInTheZoneInfo => 'Soustřeďte se 2 hodiny během jednoho dne';

  @override
  String get badgeTenHours => 'Deset hodin v hloubce';

  @override
  String get badgeTenHoursInfo => 'Soustřeďte se celkem 10 hodin';

  @override
  String get badgeFiftyHours => 'Mistrovství ticha';

  @override
  String get badgeFiftyHoursInfo => 'Soustřeďte se celkem 50 hodin';

  @override
  String get badgeFirstMilestone => 'Na mapě';

  @override
  String get badgeFirstMilestoneInfo => 'Dosáhněte první etapy';

  @override
  String get badgeSummit => 'Vrchol';

  @override
  String get badgeSummitInfo => 'Splňte cíl';

  @override
  String get badgeMountainRange => 'Pohoří';

  @override
  String get badgeMountainRangeInfo => 'Splňte 5 cílů';

  @override
  String get badgeDearDiary => 'Milý deníčku';

  @override
  String get badgeDearDiaryInfo => 'Napište první zápis do deníku';

  @override
  String get badgeHonestWeek => 'Upřímný týden';

  @override
  String get badgeHonestWeekInfo => 'Pište si deník 7 dní v řadě';

  @override
  String get badgePenInHand => 'S perem v ruce';

  @override
  String get badgePenInHandInfo => 'Napište 25 poznámek';

  @override
  String get badgeLookingBack => 'Pohled zpět';

  @override
  String get badgeLookingBackInfo => 'Napište první ohlédnutí za týdnem';

  @override
  String get badgeFourSundays => 'Čtyři neděle';

  @override
  String get badgeFourSundaysInfo => 'Napište 4 ohlédnutí za týdnem';

  @override
  String get badgeLevelFive => 'Na vzestupu';

  @override
  String get badgeLevelFiveInfo => 'Dosáhněte úrovně 5';

  @override
  String get badgeLevelTen => 'Pravé poledne';

  @override
  String get badgeLevelTenInfo => 'Dosáhněte úrovně 10';

  @override
  String get badgeSaveTheDate => 'Datum v diáři';

  @override
  String get badgeSaveTheDateInfo => 'Přidejte do kalendáře první událost';

  @override
  String get badgeWellPlanned => 'Dobře naplánováno';

  @override
  String get badgeWellPlannedInfo => 'Přidejte do kalendáře 25 událostí';

  @override
  String get badgeEveryCoin => 'Počítá se každá koruna';

  @override
  String get badgeEveryCoinInfo => 'Zapište první příjem nebo výdaj';

  @override
  String get badgeClearView => 'Jasný přehled';

  @override
  String get badgeClearViewInfo => 'Zapište příjmy nebo výdaje ve 30 různých dnech';

  @override
  String get badgeInThePlus => 'V plusu';

  @override
  String get badgeInThePlusInfo => 'Zakončete měsíc s vyššími příjmy než výdaji';

  @override
  String get timelineTitle => 'Linie života';

  @override
  String get timelineTasks => 'Úkoly';

  @override
  String get timelineHabits => 'Návyky';

  @override
  String get timelineGoals => 'Cíle';

  @override
  String get timelineFocus => 'Soustředění';

  @override
  String get timelineJournal => 'Deník';

  @override
  String get timelineNotes => 'Poznámky';

  @override
  String get timelineMoney => 'Peníze';

  @override
  String get timelineBadges => 'Odznaky';

  @override
  String get timelineTaskDone => 'Dokončený úkol';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Dosažena série $days dní',
      many: 'Dosažena série $days dne',
      few: 'Dosažena série $days dnů',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Dosažená etapa';

  @override
  String get timelineGoal => 'Splněný cíl';

  @override
  String timelineFocused(String time) {
    return 'Soustředění: $time';
  }

  @override
  String get timelineJournalWritten => 'Zápis v deníku';

  @override
  String get timelineNoteWritten => 'Napsaná poznámka';

  @override
  String get timelineEvent => 'Událost';

  @override
  String get timelineReview => 'Ohlédnutí za týdnem';

  @override
  String timelineMoneyIn(String amount) {
    return 'Přijato $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Utraceno $amount';
  }

  @override
  String get timelineBadge => 'Získaný odznak';

  @override
  String get timelineEmptyTitle => 'Vaše linie začíná dnes';

  @override
  String get timelineEmptyMessage => 'Tady se scházejí hotové úkoly, série, poznámky a etapy.';

  @override
  String get timelineAllTime => 'Celá doba';

  @override
  String get statsTitle => 'Statistiky';

  @override
  String get statsDay => 'Den';

  @override
  String get statsWeek => 'Týden';

  @override
  String get statsMonth => 'Měsíc';

  @override
  String get statsYear => 'Rok';

  @override
  String statsYearTitle(String year) {
    return 'Váš rok $year';
  }

  @override
  String get statsYearBest => 'Nejsilnější měsíc';

  @override
  String get statsYearHabit => 'Nejvěrnější návyk';

  @override
  String get statsScore => 'Produktivita';

  @override
  String get statsScoreInfo => 'Jak skóre funguje';

  @override
  String get statsScoreExplain =>
      'Skóre váží dokončené úkoly (40), splněné návyky (30), soustředění vůči vašemu cíli (20) a dny s deníkem (10). Co nepoužíváte, se nepočítá, takže skóre nikdy nesnižuje.';

  @override
  String get statsNoData => 'V tomto období nic není';

  @override
  String get statsNoDataMessage =>
      'Naplánujte úkol, odškrtněte návyk nebo se chvíli soustřeďte.';

  @override
  String get statsGrowth => 'Růst v čase';

  @override
  String get statsTasks => 'Úkoly';

  @override
  String get statsTaskRate => 'Podíl dokončených';

  @override
  String get statsTasksDone => 'Dokončeno za den';

  @override
  String get statsTasksDoneMonth => 'Dokončeno za měsíc';

  @override
  String statsDoneOf(String done, String total) {
    return 'Hotovo $done z $total';
  }

  @override
  String get statsHabits => 'Návyky';

  @override
  String get statsHabitRate => 'Úspěšnost';

  @override
  String statsHabitDone(String done, String expected) {
    return 'Splněno $done z $expected';
  }

  @override
  String get statsFocus => 'Soustředění';

  @override
  String get statsFocusPerDay => 'Soustředění za den';

  @override
  String get statsFocusPerMonth => 'Soustředění za měsíc';

  @override
  String get statsGoals => 'Pokrok cílů';

  @override
  String get statsMoney => 'Peníze';

  @override
  String get statsMoneyPerDay => 'Výdaje za den';

  @override
  String get statsMood => 'Nálada';

  @override
  String get statsPrevious => 'Předchozí období';

  @override
  String get statsNext => 'Další období';

  @override
  String statsPoints(String points) {
    return '$points b.';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points oproti předchozímu období';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points oproti předchozímu období';
  }

  @override
  String get statsVersusSame => 'Beze změny oproti předchozímu období';

  @override
  String get dashMorning => 'Dobré ráno';

  @override
  String get dashAfternoon => 'Dobré odpoledne';

  @override
  String get dashEvening => 'Dobrý večer';

  @override
  String get dashNight => 'Dobrou noc';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'dneška hotovo';

  @override
  String get dashNothingPlanned => 'Zatím nic v plánu';

  @override
  String get dashClear => 'Na dnešek je vše hotové';

  @override
  String get dashArcLabel => 'Dnešní pokrok';

  @override
  String get dashAgenda => 'Co bude dál';

  @override
  String get dashAgendaEmpty => 'Váš den je volný. Přidejte to nejdůležitější.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count priorit',
      many: '$count priority',
      few: '$count priority',
      one: '$count priorita',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Brzy';

  @override
  String get dashOverdue => 'Po termínu';

  @override
  String get dashOverdueMove => 'Přesunout vše na dnešek';

  @override
  String get dashOverdueMoved => 'Přesunuto na dnešek';

  @override
  String get dashHabits => 'Návyky';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done z $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Včera vynecháno $count návyků',
      many: 'Včera vynecháno $count návyku',
      few: 'Včera vynechány $count návyky',
      one: 'Včera vynechán $count návyk',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Začněte jedním malým návykem.';

  @override
  String get dashGoals => 'Cíle';

  @override
  String get dashGoalsEmpty => 'Čeho byste chtěli dosáhnout?';

  @override
  String get dashFocus => 'Soustředění dnes';

  @override
  String get dashFocusStart => 'Začít';

  @override
  String get dashMoney => 'Peníze tento měsíc';

  @override
  String dashMoneySpent(String month) {
    return 'výdaje $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Zapište první výdaj $month.';
  }

  @override
  String get dashMood => 'Jak se máte?';

  @override
  String get dashReviewReady => 'Ohlédnutí za týdnem je připravené';

  @override
  String get dashReviewReadyMessage => 'Podívejte se, jaký byl týden, a připravte ten další.';

  @override
  String get dashIntentions => 'Předsevzetí na tento týden';

  @override
  String get dashIntentionsEmpty => 'Vyberte, na čem tento týden záleží.';

  @override
  String get dashSpark => 'Myšlenka na dnešek';

  @override
  String get dashMemories => 'V tento den';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Před $count měsíci',
      many: 'Před $count měsíci',
      few: 'Před $count měsíci',
      one: 'Před 1 měsícem',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Před $count lety',
      many: 'Před $count lety',
      few: 'Před $count lety',
      one: 'Před 1 rokem',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Přizpůsobit Dnes';

  @override
  String get dashCustomizeMessage => 'Tažením změníte pořadí. Co nepotřebujete, vypněte.';

  @override
  String get dashQuickTask => 'Úkol';

  @override
  String get dashQuickHabit => 'Návyk';

  @override
  String get dashQuickGoal => 'Cíl';

  @override
  String get dashQuickNote => 'Poznámka';

  @override
  String get dashQuickExpense => 'Výdaj';

  @override
  String get dashQuickIncome => 'Příjem';

  @override
  String get dashQuickEvent => 'Událost';

  @override
  String get dashQuickFocus => 'Soustředění';

  @override
  String get dashQuickJournal => 'Deník';

  @override
  String get dashCreateTitle => 'Co máte na mysli?';

  @override
  String get shareTitle => 'Co z toho má být?';

  @override
  String get shareUnknown => 'Vaelo tento soubor neumí otevřít.';

  @override
  String get spark1 => 'Jedna dokončená věc je víc než pět začatých.';

  @override
  String get spark2 => 'Malé kroky, dělané každý den, se změní ve vzdálenost.';

  @override
  String get spark3 => 'Začněte dřív, než se budete cítit připravení.';

  @override
  String get spark4 => 'Odpočinek je součást práce, ne pauza od ní.';

  @override
  String get spark5 => 'To těžké udělejte, dokud je den mladý.';

  @override
  String get spark6 => 'Čím se zabýváte každý den, tím se stáváte.';

  @override
  String get spark7 => 'Nechte ve dni trochu místa pro štěstí.';

  @override
  String get spark8 => 'Pokrok má rád společnost. Spojte návyk s něčím, co už děláte.';

  @override
  String get spark9 => 'Jasný plán je druh klidu.';

  @override
  String get spark10 => 'Nemusíte udělat všechno. Stačí ta další věc.';

  @override
  String get spark11 => 'Pozornost je nejvzácnější dar. Věnujte ji jedné věci.';

  @override
  String get spark12 => 'Včerejšek je lekce, ne rozsudek.';

  @override
  String get spark13 => 'Ať je snadné začít a těžké vynechat.';

  @override
  String get spark14 => 'Řekněte jednou ne a řeknete ano něčemu lepšímu.';

  @override
  String get spark15 => 'Pomalu znamená plynule a plynule dojde do cíle.';

  @override
  String get spark16 => 'Slavte obyčejné dny. Nesou všechny ostatní.';

  @override
  String get spark17 => 'Pokud to trvá dvě minuty, ať jsou to dvě minuty teď.';

  @override
  String get spark18 => 'Slunce vychází potichu. Dobrá práce také.';

  @override
  String get spark19 => 'Dokončete den a nechte ho být.';

  @override
  String get spark20 => 'Zvědavost vás dovede dál než tlak.';

  @override
  String get spark21 => 'Zapište si to a hlava to bude moct pustit.';

  @override
  String get hubTitle => 'Prostory';

  @override
  String get hubPlan => 'Plánovat';

  @override
  String get hubReflect => 'Přemýšlet';

  @override
  String get hubGrow => 'Růst';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count událostí dnes',
      many: '$count události dnes',
      few: '$count události dnes',
      one: '$count událost dnes',
      zero: 'Dnes žádné události',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktivních cílů',
      many: '$count aktivního cíle',
      few: '$count aktivní cíle',
      one: '$count aktivní cíl',
      zero: 'Žádné aktivní cíle',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poznámek',
      many: '$count poznámky',
      few: '$count poznámky',
      one: '$count poznámka',
      zero: 'Zatím bez poznámek',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return 'Tento měsíc utraceno $amount';
  }

  @override
  String hubFocus(String time) {
    return 'Dnes $time';
  }

  @override
  String get hubFocusRunning => 'Blok běží';

  @override
  String get hubJournalToday => 'Dnes zapsáno';

  @override
  String get hubJournalOpen => 'Dnes zatím nic';

  @override
  String hubReview(String day) {
    return 'Týden od $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Úroveň $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Od $date';
  }

  @override
  String get hubStatistics => 'Přehledy a růst';

  @override
  String get hubSettings => 'Vzhled, připomínky, záloha';

  @override
  String get settingsTitle => 'Nastavení';

  @override
  String get settingsName => 'Vaše jméno';

  @override
  String get settingsNameHint => 'Jak vás Vaelo zdraví';

  @override
  String get settingsNameNone => 'Nenastaveno';

  @override
  String get settingsAppearance => 'Vzhled';

  @override
  String get settingsThemeSystem => 'Systém';

  @override
  String get settingsThemeLight => 'Světlý';

  @override
  String get settingsThemeDark => 'Tmavý';

  @override
  String get settingsPureBlack => 'Čistě černá';

  @override
  String get settingsPureBlackDetail => 'Šetří baterii na displejích OLED';

  @override
  String get settingsReducedEffects => 'Omezit efekty';

  @override
  String get settingsReducedEffectsDetail =>
      'Méně rozostření a pohybu, plynulejší na starších telefonech';

  @override
  String get settingsCelebrations => 'Oslavy';

  @override
  String get settingsCelebrationsDetail => 'Ukáže zprávu při každé nové úrovni a odznaku';

  @override
  String get settingsRegion => 'Jazyk a oblast';

  @override
  String get settingsLanguage => 'Jazyk';

  @override
  String get settingsLanguageName => 'Čeština';

  @override
  String get settingsLanguageSystem => 'Podle zařízení';

  @override
  String get settingsCurrency => 'Měna';

  @override
  String get settingsCurrencyDetail => 'Změní symbol, částky zůstanou stejné';

  @override
  String get settingsOrganize => 'Uspořádání';

  @override
  String get settingsNotifications => 'Oznámení';

  @override
  String get settingsNotificationsOn => 'Zapnuto';

  @override
  String get settingsNotificationsOff => 'Vypnuto';

  @override
  String get settingsData => 'Data a záloha';

  @override
  String get settingsAbout => 'O aplikaci Vaelo';

  @override
  String get settingsMore => 'Další';

  @override
  String get settingsFirstWeekday => 'Týden začíná';

  @override
  String get settingsDayHours => 'Můj den';

  @override
  String get settingsDayHoursDetail =>
      'Oblouk na stránce Dnes vede od prvního času ke druhému.';

  @override
  String get settingsSwipeRight => 'Přejetí po úkolu doprava';

  @override
  String get settingsSwipeLeft => 'Přejetí po úkolu doleva';

  @override
  String get settingsDayStart => 'Můj den začíná v';

  @override
  String get settingsDayEnd => 'Můj den končí v';

  @override
  String get settingsLock => 'Zámek aplikace';

  @override
  String get settingsLockDetail => 'Otevře se otiskem prstu, obličejem nebo PINem telefonu';

  @override
  String get settingsLockMissing => 'Nejdřív si v telefonu nastavte zámek obrazovky.';

  @override
  String get settingsLockAfter => 'Zamknout po';

  @override
  String get settingsHideButtons => 'Připomínky bez tlačítek';

  @override
  String get settingsHideButtonsDetail =>
      'Kdo neotevře aplikaci, nemůže nic odškrtnout ani odložit.';

  @override
  String get settingsLockAtOnce => 'Okamžitě';

  @override
  String get settingsHide => 'Skrýt v nedávných aplikacích';

  @override
  String get settingsHideDetail =>
      'Ukáže tam prázdnou kartu. V Androidu 12 a starším to blokuje i snímky obrazovky.';

  @override
  String get settingsHideTitles => 'Skrýt názvy v připomínkách a widgetech';

  @override
  String get settingsHideTitlesDetail => 'Řeknou jen, že na něco přišel čas, ne na co.';

  @override
  String get settingsPromise => 'Jak jsou vaše data chráněná';

  @override
  String get notifTitle => 'Oznámení';

  @override
  String get notifBlockedTitle => 'Oznámení jsou vypnutá';

  @override
  String get notifBlockedMessage => 'Android teď aplikaci Vaelo nedovoluje posílat oznámení.';

  @override
  String get notifAllow => 'Povolit';

  @override
  String get notifTopics => 'Připomínat mi';

  @override
  String get notifTopicTasks => 'Úkoly';

  @override
  String get notifTopicHabits => 'Návyky';

  @override
  String get notifTopicEvents => 'Události';

  @override
  String get notifTopicSubscriptions => 'Obnovení předplatného';

  @override
  String get notifTopicFocus => 'Bloky soustředění a přestávky';

  @override
  String get notifTopicBudgets => 'Rozpočty, které docházejí';

  @override
  String get notifTopicGoals => 'Cíle a etapy';

  @override
  String get notifSummary => 'Přehled dne';

  @override
  String get notifSummaryDetail => 'Co je v plánu, každý den v tuto dobu';

  @override
  String get notifSnooze => 'Odložit o';

  @override
  String get notifSnoozeDetail => 'Když odložíte připomínku';

  @override
  String get notifAllDay => 'Čas pro celodenní položky';

  @override
  String get notifAllDayDetail => 'Úkoly a události bez času a obnovení';

  @override
  String get notifExact => 'Přesný čas';

  @override
  String get notifExactOn => 'Připomínky zvoní na minutu přesně';

  @override
  String get notifExactOff => 'Android může připomínky o pár minut zpozdit';

  @override
  String get notifLocal =>
      'Každá připomínka vzniká v tomto zařízení. Přes internet se nic neposílá.';

  @override
  String get notifJournalDetail => 'Každý den, pokud jste ještě nepsali';

  @override
  String get notifReviewDetail => 'Poslední den v týdnu';

  @override
  String get notifBackupDetail => '30 dnů po poslední';

  @override
  String get dataTitle => 'Data a záloha';

  @override
  String get dataBackup => 'Záloha';

  @override
  String get dataBackupCreate => 'Vytvořit zálohu';

  @override
  String get dataBackupPlain => 'Bez hesla může soubor přečíst každý, kdo ho má.';

  @override
  String get dataBackupSaved => 'Záloha uložena';

  @override
  String get dataRestore => 'Obnovit zálohu';

  @override
  String get dataRestoreDetail => 'Nahradí to, co je v tomto zařízení';

  @override
  String get dataRestoreParts => 'Co se má vrátit?';

  @override
  String get dataRestoreTitle => 'Obnovit tuto zálohu?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Záloha z $date ($rows). Všechno, co teď ve Vaelo je, se nahradí.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Co má záloha z $date pro tyto části, nahradí to, co tam je teď: $parts. Všechno ostatní zůstane, jak je.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count záznamů',
      many: '$count záznamu',
      few: '$count záznamy',
      one: '$count záznam',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Obnovit';

  @override
  String get dataRestored => 'Záloha obnovena';

  @override
  String get dataExport => 'Export';

  @override
  String get dataExportDetail => 'Soubory CSV pro tabulky';

  @override
  String get dataExportTasks => 'Úkoly';

  @override
  String get dataExportHabits => 'Záznamy návyků';

  @override
  String get dataExportMoney => 'Peněžní záznamy';

  @override
  String get dataExportFocus => 'Bloky soustředění';

  @override
  String get dataExportSaved => 'Soubor uložen';

  @override
  String get dataExportPages => 'Soubory PDF nebo textové';

  @override
  String get dataExportNotesPhotos =>
      'Bez fotek. Jednotlivou poznámku lze uložit i s jejími fotkami.';

  @override
  String get exportFormat => 'Uložit jako';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Vypadá dobře na papíře i na každé obrazovce';

  @override
  String get exportText => 'Textový soubor';

  @override
  String get exportTextDetail => 'Jen slova, otevře se všude';

  @override
  String get exportNothing => 'Zatím není co uložit.';

  @override
  String get calendarFileExport => 'Exportovat kalendář';

  @override
  String get calendarFileExportDetail => 'Události a otevřené úkoly pro jiné kalendáře (.ics)';

  @override
  String get calendarFileImport => 'Importovat kalendář';

  @override
  String get calendarFileImportDetail => 'Přidá události a úkoly ze souboru .ics';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Přidat $count položek?',
      many: 'Přidat $count položky?',
      few: 'Přidat $count položky?',
      one: 'Přidat $count položku?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Co už ve Vaelo je, zůstane, jak je.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položek už tu je a vynechá se.',
      many: '$count položky už tu je a vynechá se.',
      few: '$count položky už tu jsou a vynechají se.',
      one: '$count položka už tu je a vynechá se.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count položek se opakuje způsobem, který Vaelo nezná. Přidají se jen jejich první data.',
      many: '$count položky se opakuje způsobem, který Vaelo nezná. Přidají se jen první data.',
      few:
          '$count položky se opakují způsobem, který Vaelo nezná. Přidají se jen jejich první data.',
      one:
          '$count položka se opakuje způsobem, který Vaelo nezná. Přidá se jen její první datum.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položek přidáno',
      many: '$count položky přidáno',
      few: '$count položky přidány',
      one: '$count položka přidána',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'V tomto souboru není nic nového.';

  @override
  String get calendarFileError => 'Tento soubor není kalendář.';

  @override
  String get dataReset => 'Začít znovu';

  @override
  String get dataResetAction => 'Smazat všechna data';

  @override
  String get dataResetDetail => 'Vymaže všechny úkoly, poznámky, záznamy i nastavení';

  @override
  String get dataResetTitle => 'Smazat všechno?';

  @override
  String get dataResetMessage =>
      'Všechna data ve Vaelo se z tohoto zařízení natrvalo odstraní. Pokud je můžete ještě potřebovat, nejdřív vytvořte zálohu.';

  @override
  String get dataResetAgainTitle => 'Opravdu?';

  @override
  String get dataResetAgainMessage => 'Toto je poslední krok. Nejde ho vrátit zpět.';

  @override
  String get dataResetConfirm => 'Smazat vše';

  @override
  String get dataErrorNotJson => 'Tento soubor není záloha Vaelo.';

  @override
  String get dataErrorNewer =>
      'Tato záloha je z novější verze Vaelo. Nejdřív aplikaci aktualizujte.';

  @override
  String get dataErrorCorrupted => 'Tato záloha je poškozená. Vaše současná data se nezměnila.';

  @override
  String get dataErrorSave => 'Soubor se nepodařilo uložit.';

  @override
  String get dataErrorRead => 'Soubor se nepodařilo přečíst.';

  @override
  String get dataErrorPassword => 'Toto heslo zálohu neotevře.';

  @override
  String get dataErrorTooLarge => 'Tento soubor je pro Vaelo příliš velký.';

  @override
  String get passwordField => 'Heslo';

  @override
  String get passwordRepeat => 'Zopakujte heslo';

  @override
  String get passwordShow => 'Zobrazit heslo';

  @override
  String get passwordHide => 'Skrýt heslo';

  @override
  String passwordShort(int count) {
    return 'Použijte alespoň $count znaků';
  }

  @override
  String get passwordDiffers => 'Hesla se neshodují';

  @override
  String get dataBackupWithPassword => 'Uložit s heslem';

  @override
  String get dataBackupWithout => 'Uložit bez hesla';

  @override
  String get dataBackupPasswordNote =>
      'Záloha se otevře jen tímto heslem. Nikdo ho nedokáže obnovit, proto si ho dobře uschovejte.';

  @override
  String get dataBackupNone => 'Zatím žádná záloha';

  @override
  String dataBackupLast(String date) {
    return 'Poslední záloha: $date';
  }

  @override
  String get autoBackup => 'Automatická záloha';

  @override
  String get autoBackupOff => 'Každý den uloží kopii do složky, kterou vyberete';

  @override
  String autoBackupOn(String folder) {
    return 'Každý den do „$folder“. Uchovávají se kopie z posledních dnů, týdnů a měsíců.';
  }

  @override
  String get autoBackupFailed => 'Poslední kopii se nepodařilo uložit';

  @override
  String get autoBackupNow => 'Uložit kopii teď';

  @override
  String get autoBackupChange => 'Změnit složku nebo heslo';

  @override
  String get autoBackupStop => 'Vypnout';

  @override
  String get autoBackupStarted => 'Automatická záloha je zapnutá';

  @override
  String get autoBackupFolderError =>
      'Do této složky Vaelo nemůže nic uložit. Vyberte prosím jinou.';

  @override
  String get autoBackupToast =>
      'Automatickou zálohu se nepodařilo uložit. Zkontrolujte prosím složku.';

  @override
  String get autoBackupLost => 'Automatické zálohování se zastavilo. Nastavte ho prosím znovu.';

  @override
  String get dataPasswordTitle => 'Tato záloha má heslo';

  @override
  String get dataPasswordOpen => 'Otevřít';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Můžete to vrátit zpět po dobu $days dnů.';
  }

  @override
  String get dataUndoRestore => 'Vrátit poslední obnovení';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Obnoveno: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'To, co bylo ve Vaelo před obnovením, se vrátí a nahradí to, co tam je teď.';

  @override
  String get vaultAside => 'Data, která se nepodařilo otevřít';

  @override
  String vaultAsideDetail(String day) {
    return 'Odloženo: $day. Klepnutím to zkusíte znovu.';
  }

  @override
  String get vaultAsideTitle => 'Vrátit tato data?';

  @override
  String get vaultAsideMessage => 'Nahradí vše, co je teď ve Vaelo.';

  @override
  String get vaultAsideFailed => 'Tato data stále nejdou otevřít.';

  @override
  String get dataSamples => 'Smazat ukázky';

  @override
  String get dataSamplesDetail => 'Co jste sami přidali nebo upravili, zůstane';

  @override
  String get dataSamplesTitle => 'Smazat ukázky?';

  @override
  String get dataSamplesMessage =>
      'Všechny ukázky, které jste neupravili, se natrvalo smažou i s XP a odznaky, které přinesly. Vaše vlastní věci zůstanou.';

  @override
  String get dataSamplesDone => 'Ukázky smazány';

  @override
  String get searchHint => 'Hledat všude';

  @override
  String get searchIdleTitle => 'Co hledáte?';

  @override
  String get searchIdleMessage =>
      'Úkoly, návyky, cíle, poznámky, události, peníze a deník na jednom místě.';

  @override
  String get searchNothingMessage => 'Zkuste jiné nebo kratší slovo.';

  @override
  String get searchRecent => 'Poslední hledání';

  @override
  String get searchForget => 'Vymazat';

  @override
  String get widgetAllDone => 'Na dnešek je vše hotovo';

  @override
  String get widgetFree => 'Nic v plánu';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count věcí k udělání',
      many: '$count věci k udělání',
      few: '$count věci k udělání',
      one: '1 věc k udělání',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Otevřete Vaelo a podívejte se na svůj den';

  @override
  String get lockTitle => 'Vaelo je zamčené';

  @override
  String get lockOpen => 'Odemknout';

  @override
  String get lockReason => 'Odemknout Vaelo';

  @override
  String get lockGone =>
      'Zámek aplikace je vypnutý, protože tento telefon už nemá zámek obrazovky.';

  @override
  String get trashToast => 'Smazáno';

  @override
  String get trashRestored => 'Obnoveno';

  @override
  String get trashTitle => 'Nedávno smazané';

  @override
  String trashNote(int days) {
    return 'Můžete to obnovit po dobu $days dnů v části Data a záloha.';
  }

  @override
  String get trashDayTaken => 'Pro tento den už záznam existuje. Nejdřív smažte ten.';

  @override
  String get trashEventGone =>
      'Událost, ke které tento termín patří, už neexistuje. Nejdřív obnovte ji.';

  @override
  String get trashEmptyAction => 'Vysypat';

  @override
  String get trashEmptyTitle => 'Nic tu není';

  @override
  String trashEmptyMessage(int days) {
    return 'Co smažete, zůstane tu $days dnů, než to zmizí natrvalo.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Smazáno: $day';
  }

  @override
  String get csvDate => 'Datum';

  @override
  String get csvTitle => 'Název';

  @override
  String get csvDone => 'Hotovo';

  @override
  String get csvDue => 'Termín';

  @override
  String get csvPriority => 'Priorita';

  @override
  String get csvCategory => 'Kategorie';

  @override
  String get csvTags => 'Štítky';

  @override
  String get csvHabit => 'Návyk';

  @override
  String get csvCount => 'Počet';

  @override
  String get csvTarget => 'Cíl';

  @override
  String get csvProgress => 'Pokrok v procentech';

  @override
  String get csvRating => 'Hodnocení';

  @override
  String get csvText => 'Text';

  @override
  String get csvType => 'Typ';

  @override
  String get csvAmount => 'Částka';

  @override
  String get csvCurrency => 'Měna';

  @override
  String get csvDescription => 'Popis';

  @override
  String get csvStart => 'Začátek';

  @override
  String get csvEnd => 'Konec';

  @override
  String get csvMinutes => 'Minuty';

  @override
  String get csvTask => 'Úkol';

  @override
  String get csvYes => 'ano';

  @override
  String get csvNo => 'ne';

  @override
  String get aboutTitle => 'O aplikaci';

  @override
  String get aboutTagline => 'Váš den ve správném světle.';

  @override
  String aboutVersion(String version, String build) {
    return 'Verze $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo spojuje úkoly, návyky, cíle, poznámky, peníze a soustředění na jednom klidném místě. Funguje bez účtu a bez internetu.';

  @override
  String get aboutPrivacy => 'Soukromí';

  @override
  String get aboutLicenses => 'Licence open source';

  @override
  String get errorsTitle => 'Seznam chyb';

  @override
  String get errorsNote =>
      'Tento seznam zůstává v telefonu. Uvádí jen místo v aplikaci, kde se něco pokazilo, a neobsahuje nic, co jste napsali. Když nahlásíte problém, můžete ho uložit a poslat s sebou.';

  @override
  String get errorsEmptyTitle => 'Žádné chyby';

  @override
  String get errorsEmptyMessage => 'Když se něco pokazí, zapíše se to sem.';

  @override
  String get errorsClear => 'Vymazat seznam';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licencí',
      many: '$count licence',
      few: '$count licence',
      one: '$count licence',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Zdarma a s otevřeným kódem pod licencí MIT';

  @override
  String get creditsTitle => 'Autoři';

  @override
  String get creditsRole => 'Vývoj';

  @override
  String creditsText(String name) {
    return 'Návrh a vývoj aplikace Vaelo: $name.';
  }

  @override
  String get creditsOpen => 'Otevřít profil na GitHubu';

  @override
  String get creditsFailed => 'Odkaz nedokázala otevřít žádná aplikace.';

  @override
  String get privacyTitle => 'Soukromí';

  @override
  String get privacyIntro => 'Vaelo je postavené tak, aby váš život zůstal váš.';

  @override
  String get privacyLocalTitle => 'Všechno zůstává tady';

  @override
  String get privacyLocal =>
      'Vaše data jsou uložená jen v tomto zařízení. Žádný účet, žádný server, žádný cloud.';

  @override
  String get privacyEncryptedTitle => 'Zašifrované uložení';

  @override
  String get privacyEncrypted =>
      'Databáze je zašifrovaná náhodným klíčem, který chrání Android Keystore.';

  @override
  String get privacyOfflineTitle => 'Bez přístupu k internetu';

  @override
  String get privacyOffline =>
      'Vaelo se nemůže připojit. Žádná analytika, žádné reklamy, žádné sledování.';

  @override
  String get privacyRemindersTitle => 'Místní připomínky';

  @override
  String get privacyReminders =>
      'Oznámení vznikají ve vašem zařízení a na zamčené obrazovce skryjí obsah, pokud to tak v Androidu nastavíte. Pro připomínky a widget jsou zobrazované názvy uložené také mimo šifrovanou databázi, ve složce, kterou jiné aplikace nemohou číst.';

  @override
  String get privacyBackupTitle => 'O kopiích rozhodujete vy';

  @override
  String get privacyBackup =>
      'Data opustí Vaelo jen tehdy, když vytvoříte zálohu, vyberete složku pro automatické zálohy nebo něco uložíte jako soubor. Automatická cloudová záloha Androidu je pro tuto aplikaci vypnutá.';

  @override
  String get welcomeTitle => 'Vítejte ve Vaelo';

  @override
  String get welcomeMessage =>
      'Úkoly, návyky, cíle, poznámky, peníze a soustředění. Jedno klidné místo, celé ve vašem telefonu.';

  @override
  String get welcomeStart => 'Začít';

  @override
  String get welcomePointOffline => 'Funguje bez internetu a bez účtu';

  @override
  String get welcomePointPrivate => 'Zašifrované a jen v tomto zařízení';

  @override
  String get welcomePointTogether => 'Všechno propojené v jednom pohledu';

  @override
  String get setupTitle => 'Udělejte si ho po svém';

  @override
  String get setupName => 'Jak vám má Vaelo říkat?';

  @override
  String get setupNameHint => 'Vaše jméno (nepovinné)';

  @override
  String get setupTheme => 'Jaké světlo máte raději?';

  @override
  String get setupCurrency => 'Vaše měna';

  @override
  String get setupContinue => 'Pokračovat';

  @override
  String get readyTitle => 'Začněte, až budete chtít';

  @override
  String get readyMessage =>
      'Začněte s čistou stránkou, nebo se nejdřív rozhlédněte s ukázkovými daty.';

  @override
  String get readyFresh => 'Začít načisto';

  @override
  String get readySample => 'Prozkoumat s ukázkami';

  @override
  String get readySampleNote =>
      'Ukázková data můžete kdykoli smazat v Nastavení, Data a záloha.';

  @override
  String get readyRestore => 'Mám zálohu';

  @override
  String get readyLoading => 'Připravuji váš den…';

  @override
  String get sampleHabitWalk => 'Ranní procházka';

  @override
  String get sampleHabitRead => 'Přečíst 20 stran';

  @override
  String get sampleHabitWater => 'Pít vodu';

  @override
  String get sampleHabitStrength => 'Silový trénink';

  @override
  String get sampleHabitMeditate => 'Meditovat';

  @override
  String get sampleHabitPlan => 'Naplánovat zítřek';

  @override
  String get sampleGoalRun => 'Uběhnout 10 kilometrů';

  @override
  String get sampleGoalRunInfo => 'Přidávat pomalu: dva lehké běhy a jeden dlouhý týdně.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Spustit své portfolio';

  @override
  String get sampleGoalPortfolioInfo => 'Malý web s pěti projekty, na kterých mi záleží.';

  @override
  String get sampleGoalPortfolioStep1 => 'Vybrat pět projektů';

  @override
  String get sampleGoalPortfolioStep2 => 'Napsat popisy projektů';

  @override
  String get sampleGoalPortfolioStep3 => 'Navrhnout úvodní stránku';

  @override
  String get sampleGoalPortfolioStep4 => 'Postavit a vyzkoušet na mobilu';

  @override
  String get sampleGoalPortfolioStep5 => 'Zveřejnit a sdílet';

  @override
  String get sampleGoalTrip => 'Našetřit na Japonsko';

  @override
  String get sampleGoalTripInfo => 'Dva týdny na jaře: Tokio, Kjóto a pobřeží.';

  @override
  String get sampleGoalPhoto => 'Dokončit kurz fotografie';

  @override
  String get sampleGoalPhotoStep1 => 'Světlo a kompozice';

  @override
  String get sampleGoalPhotoStep2 => 'Pouliční fotografie';

  @override
  String get sampleGoalPhotoStep3 => 'Závěrečný projekt';

  @override
  String get sampleTaskSlides => 'Dokončit čtvrtletní prezentaci';

  @override
  String get sampleTaskSlidesInfo => 'Nejvýš deset snímků. Začít příběhem zákazníka.';

  @override
  String get sampleTaskSlidesStep1 => 'Aktualizovat čísla';

  @override
  String get sampleTaskSlidesStep2 => 'Zjednodušit grafy';

  @override
  String get sampleTaskSlidesStep3 => 'Jednou nahlas nacvičit';

  @override
  String get sampleTaskInbox => 'Odpovědět na tři důležité e-maily';

  @override
  String get sampleTaskStandup => 'Krátká porada týmu';

  @override
  String get sampleTaskCase => 'Napsat druhý popis projektu';

  @override
  String get sampleTaskGroceries => 'Nakoupit na celý týden';

  @override
  String get sampleTaskPlants => 'Zalít kytky';

  @override
  String get sampleTaskCall => 'Zavolat babičce';

  @override
  String get sampleTaskDentist => 'Objednat auto na technickou';

  @override
  String get sampleTaskBill => 'Odeslat fakturu';

  @override
  String get sampleTaskHero => 'Načrtnout úvodní stránku portfolia';

  @override
  String get sampleTaskShoes => 'Koupit nové běžecké boty';

  @override
  String get sampleTaskHotel => 'Porovnat hotely v Kjótu';

  @override
  String get sampleTaskReport => 'Projít zprávu týmu';

  @override
  String get sampleTaskPassport => 'Vyřídit nový pas';

  @override
  String get samplePast1 => 'Připravit program schůzky';

  @override
  String get samplePast2 => 'Uklidit plochu počítače';

  @override
  String get samplePast3 => 'Zaplatit účet za elektřinu';

  @override
  String get samplePast4 => 'Sepsat osnovu článku';

  @override
  String get samplePast5 => 'Opravit lampu v kuchyni';

  @override
  String get samplePast6 => 'Zálohovat fotky';

  @override
  String get samplePast7 => 'Poslat zpětnou vazbu designérům';

  @override
  String get samplePast8 => 'Vyzvednout balík';

  @override
  String get samplePast9 => 'Naplánovat víkendový výlet';

  @override
  String get samplePast10 => 'Aktualizovat harmonogram projektu';

  @override
  String get samplePast11 => 'Uklidit pracovní místo';

  @override
  String get samplePast12 => 'Naučit se deset nových slov';

  @override
  String get samplePast13 => 'Připravit oběd na zítřek';

  @override
  String get samplePast14 => 'Napsat poznámky k vydání';

  @override
  String get samplePast15 => 'Vrátit knihy do knihovny';

  @override
  String get samplePast16 => 'Deset minut se protahovat';

  @override
  String get sampleTagDeep => 'hluboká práce';

  @override
  String get sampleTagQuick => 'rychlé';

  @override
  String get sampleTagTravel => 'cestování';

  @override
  String get sampleTagKitchen => 'kuchyně';

  @override
  String get sampleNoteKyotoTitle => 'Kjóto za čtyři dny';

  @override
  String get sampleNoteKyoto =>
      'Vyrazit brzy\n• Fušimi Inari před osmou\n• Čaj v Udži druhý den\n• Nechat jedno odpoledne bez plánu\nNejlepší jsou tiché ulice za chrámy.';

  @override
  String get sampleNoteIdeasTitle => 'Nápady na portfolio';

  @override
  String get sampleNoteIdeas =>
      'Ukázat postup, nejen výsledek.\nJedna stránka na projekt, jedna věta o tom, proč na něm záleželo.';

  @override
  String get sampleNoteMarketTitle => 'Víkendový trh';

  @override
  String get sampleNoteMarket1 => 'Rajčata';

  @override
  String get sampleNoteMarket2 => 'Čerstvá bazalka';

  @override
  String get sampleNoteMarket3 => 'Kváskový chléb';

  @override
  String get sampleNoteMarket4 => 'Olivy';

  @override
  String get sampleNotePastaTitle => 'Citronové těstoviny';

  @override
  String get sampleNotePasta =>
      'Nejdřív kůra, nakonec šťáva. Odložit hrnek vody z těstovin a všechno dokončit na pánvi.';

  @override
  String get sampleNoteBooksTitle => 'Knihy k přečtení';

  @override
  String get sampleNoteBooks1 => 'Román u moře';

  @override
  String get sampleNoteBooks2 => 'Něco o architektuře';

  @override
  String get sampleNoteBooks3 => 'Eseje do vlaku';

  @override
  String get sampleNoteMeetingTitle => 'Týmový workshop';

  @override
  String get sampleNoteMeeting =>
      'Rozhodnutí\n• Nejdřív vydat nové uvítání\n• Do konce měsíce vyzkoušet s pěti lidmi';

  @override
  String get sampleNoteQuoteTitle => 'Stojí za zapamatování';

  @override
  String get sampleNoteQuote => 'Jasno přichází z dělání, ne z přemýšlení o dělání.';

  @override
  String get sampleMoneySalary => 'Plat';

  @override
  String get sampleMoneyFreelance => 'Návrh loga';

  @override
  String get sampleMoneyRent => 'Nájem';

  @override
  String get sampleMoneyMarket => 'Farmářský trh';

  @override
  String get sampleMoneySupermarket => 'Supermarket';

  @override
  String get sampleMoneyTrain => 'Jízdenka na vlak';

  @override
  String get sampleMoneyFuel => 'Palivo';

  @override
  String get sampleMoneyCoffee => 'Káva s kamarádem';

  @override
  String get sampleMoneyDinner => 'Večeře venku';

  @override
  String get sampleMoneyLunch => 'Oběd za rohem';

  @override
  String get sampleMoneyCinema => 'Kino';

  @override
  String get sampleMoneyBooks => 'Knihkupectví';

  @override
  String get sampleMoneyPharmacy => 'Lékárna';

  @override
  String get sampleMoneyShoes => 'Zimní bunda';

  @override
  String get sampleSubMusic => 'Streamování hudby';

  @override
  String get sampleSubCloud => 'Cloudové úložiště';

  @override
  String get sampleSubGym => 'Lezecká stěna';

  @override
  String get sampleSubMagazine => 'Časopis o designu';

  @override
  String get sampleAccountBank => 'Běžný účet';

  @override
  String get sampleAccountCash => 'Hotovost';

  @override
  String get sampleAccountSavings => 'Úspory';

  @override
  String get sampleEventDinner => 'Večeře s Majou';

  @override
  String get sampleEventDinnerPlace => 'Malá zahrada';

  @override
  String get sampleEventWorkshop => 'Týmový workshop';

  @override
  String get sampleEventWorkshopPlace => 'Místnost 4';

  @override
  String get sampleEventDentist => 'Zubař';

  @override
  String get sampleEventTrip => 'Víkend na horách';

  @override
  String get sampleEventConcert => 'Koncert pod širým nebem';

  @override
  String get sampleDay1 => 'Káva na slunci, než se kdokoli jiný probudil.';

  @override
  String get sampleDay2 => 'Prezentace dopadla líp, než se čekalo.';

  @override
  String get sampleDay3 => 'Dlouhý hovor se starým přítelem.';

  @override
  String get sampleDay4 => 'Našla se chyba, která nás trápila celý týden.';

  @override
  String get sampleDay5 => 'Nové jídlo, a povedlo se.';

  @override
  String get sampleDay6 => 'Zatím nejdelší běh.';

  @override
  String get sampleDay7 => 'Večer bez jediné obrazovky.';

  @override
  String get sampleDay8 => 'Někdo mi poděkoval za maličkost, která mi už vypadla z hlavy.';

  @override
  String get sampleDay9 => 'První stránka moc dobré knihy.';

  @override
  String get sampleDay10 => 'Déšť na okně a nikam se nemusí.';

  @override
  String get sampleReflection1 =>
      'Klidný den. Je znát, že se mi pracuje líp, když je telefon v jiné místnosti.';

  @override
  String get sampleReflection2 =>
      'Moc schůzek, ale cesta domů pěšky dala všechno zase do pořádku.';

  @override
  String get sampleReflection3 =>
      'Chci, aby rána byla pomalá. Rozhodují o tom, jaký bude zbytek.';

  @override
  String get sampleAnswer1 => 'Za to, že dnes bylo dost času.';

  @override
  String get sampleAnswer2 => 'Začít je většina práce.';

  @override
  String get sampleWin1 => 'Série procházek drží a prezentace je hotová.';

  @override
  String get sampleWin2 => 'Tři večery opravdového soustředění na portfolio.';

  @override
  String get sampleLesson1 => 'Na pondělí plánovat méně věcí.';

  @override
  String get sampleLesson2 => 'Ráno soustředění, odpoledne schůzky.';

  @override
  String get sampleIntention1 => 'Dokončit druhý popis projektu';

  @override
  String get sampleIntention2 => 'Dva běhy a jedna dlouhá procházka';

  @override
  String get sampleIntention3 => 'Jeden večer offline';
}

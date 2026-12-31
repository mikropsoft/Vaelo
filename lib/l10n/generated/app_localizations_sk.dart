// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Zavrieť';

  @override
  String get commonBack => 'Späť';

  @override
  String get commonCancel => 'Zrušiť';

  @override
  String get commonSave => 'Uložiť';

  @override
  String get commonDone => 'Hotovo';

  @override
  String get commonDelete => 'Odstrániť';

  @override
  String get commonEdit => 'Upraviť';

  @override
  String get commonClear => 'Vymazať';

  @override
  String get commonUndo => 'Vrátiť späť';

  @override
  String get commonRedo => 'Znova';

  @override
  String get commonAdd => 'Pridať';

  @override
  String get tasksDuplicate => 'Duplikovať';

  @override
  String get commonNone => 'Žiadne';

  @override
  String get commonAll => 'Všetko';

  @override
  String get commonMore => 'Ďalšie možnosti';

  @override
  String get commonSearch => 'Hľadať';

  @override
  String get commonFilter => 'Filtrovať';

  @override
  String get commonLoading => 'Načítava sa';

  @override
  String get commonSeeAll => 'Zobraziť všetko';

  @override
  String get commonOff => 'Vypnuté';

  @override
  String get commonOn => 'Zapnuté';

  @override
  String get commonDecrease => 'Znížiť';

  @override
  String get commonIncrease => 'Zvýšiť';

  @override
  String get commonRequired => 'Toto pole je povinné';

  @override
  String get commonDiscardTitle => 'Zahodiť zmeny?';

  @override
  String get commonDiscardMessage => 'Čo ste tu zmenili, sa neuloží.';

  @override
  String get commonDiscard => 'Zahodiť';

  @override
  String get commonNoResults => 'Nič sa nenašlo';

  @override
  String get commonNoResultsMessage => 'Skúste iné slovo alebo menej filtrov.';

  @override
  String get errorTitle => 'To sa nepodarilo';

  @override
  String get errorMessage => 'Vaše dáta sú v tomto zariadení v bezpečí. Skúste to znova.';

  @override
  String get errorRetry => 'Skúsiť znova';

  @override
  String get vaultTitle => 'Vaelo nemôže otvoriť vaše dáta';

  @override
  String get vaultMessage =>
      'Kľúč, ktorý chráni vaše dáta, sa nepodarilo prečítať. Nič nebolo odstránené. Často pomôže reštartovať telefón.';

  @override
  String get vaultMessageKeyGone =>
      'Kľúč, ktorý chráni vaše dáta, už neexistuje, takže ich nikto nemôže otvoriť. Vrátiť ich môže len záloha.';

  @override
  String get vaultMessageFull =>
      'V telefóne už nie je miesto. Nič nebolo odstránené. Uvoľnite trochu miesta a skúste to znova.';

  @override
  String get vaultMessageUpgrade =>
      'Vaše dáta sa nepodarilo pripraviť pre túto verziu Vaelo. Stále tam sú, presne ako predtým. Reštartujte telefón a skúste to znova.';

  @override
  String get vaultMessageOther =>
      'Pri otváraní vašich dát sa niečo pokazilo. Nič nebolo odstránené. Často pomôže reštartovať telefón.';

  @override
  String get vaultRetry => 'Skúsiť znova';

  @override
  String get saveFailed => 'Nepodarilo sa uložiť. Skúste to znova.';

  @override
  String get saveRetrying => 'Zatiaľ neuložené. Vaelo to skúša ďalej.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count textov, ktoré sa neuložili, je teraz v poznámkach.',
      many: '$count textu, ktoré sa neuložili, je teraz v poznámkach.',
      few: '$count texty, ktoré sa neuložili, sú teraz poznámky.',
      one: 'Text, ktorý sa neuložil, je teraz poznámka.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Dáta, ktoré sa nedajú otvoriť, sa odstránia a nahradia zálohou z $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Dáta, ktoré sa nedajú otvoriť, sa na $days dní odložia bokom a nahradia zálohou z $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'Dáta, ktoré sa nedajú otvoriť, sa natrvalo odstránia a Vaelo začne prázdne.';

  @override
  String vaultResetAside(int days) {
    return 'Dáta, ktoré sa nedajú otvoriť, sa na $days dní odložia bokom a Vaelo začne prázdne. V časti Nastavenia → Dáta a záloha ich môžete skúsiť znova otvoriť.';
  }

  @override
  String get dayToday => 'Dnes';

  @override
  String get dayTomorrow => 'Zajtra';

  @override
  String get dayYesterday => 'Včera';

  @override
  String get dayNextWeek => 'Budúci týždeň';

  @override
  String get timeAllDay => 'Celý deň';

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
  String get pickerDate => 'Vyberte dátum';

  @override
  String get pickerTime => 'Vyberte čas';

  @override
  String get pickerHour => 'Hodina';

  @override
  String get pickerMinute => 'Minúta';

  @override
  String pickerUseTime(String time) {
    return 'Použiť $time';
  }

  @override
  String get pickerPreviousMonth => 'Predchádzajúci mesiac';

  @override
  String get pickerNextMonth => 'Ďalší mesiac';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Ikona $_temp0';
  }

  @override
  String get hueDawn => 'Oranžová úsvitu';

  @override
  String get hueTide => 'Morská zelená';

  @override
  String get hueGold => 'Zlatá';

  @override
  String get hueSky => 'Nebeská modrá';

  @override
  String get hueLeaf => 'Listová zelená';

  @override
  String get hueRose => 'Ružová';

  @override
  String get hueIris => 'Kosatcová fialová';

  @override
  String get hueClay => 'Hlinená';

  @override
  String get navToday => 'Dnes';

  @override
  String get navTasks => 'Úlohy';

  @override
  String get navHabits => 'Návyky';

  @override
  String get navSpaces => 'Priestory';

  @override
  String get navCreate => 'Vytvoriť niečo nové';

  @override
  String get moduleCalendar => 'Kalendár';

  @override
  String get moduleGoals => 'Ciele';

  @override
  String get moduleNotes => 'Poznámky';

  @override
  String get moduleFinance => 'Peniaze';

  @override
  String get moduleFocus => 'Sústredenie';

  @override
  String get moduleJournal => 'Denník';

  @override
  String get moduleReview => 'Obzretie za týždňom';

  @override
  String get moduleAchievements => 'Úspechy';

  @override
  String get moduleTimeline => 'Línia života';

  @override
  String get moduleStatistics => 'Štatistiky';

  @override
  String get moduleSettings => 'Nastavenia';

  @override
  String get categoryPersonal => 'Osobné';

  @override
  String get categoryWork => 'Práca';

  @override
  String get categoryHome => 'Domov';

  @override
  String get categoryErrands => 'Vybavovačky';

  @override
  String get categoryStudy => 'Štúdium';

  @override
  String get categoryHealth => 'Zdravie';

  @override
  String get categoryMind => 'Myseľ';

  @override
  String get categoryMovement => 'Pohyb';

  @override
  String get categoryGrowth => 'Rast';

  @override
  String get categoryCareer => 'Kariéra';

  @override
  String get categoryWellbeing => 'Pohoda';

  @override
  String get categoryLearning => 'Učenie';

  @override
  String get categoryFinances => 'Financie';

  @override
  String get categoryRelationships => 'Vzťahy';

  @override
  String get categoryIdeas => 'Nápady';

  @override
  String get categoryReference => 'Podklady';

  @override
  String get categoryGroceries => 'Potraviny';

  @override
  String get categoryHousing => 'Bývanie';

  @override
  String get categoryTransport => 'Doprava';

  @override
  String get categoryDining => 'Jedlo vonku';

  @override
  String get categoryLeisure => 'Voľný čas';

  @override
  String get categoryShopping => 'Nákupy';

  @override
  String get categorySubscriptions => 'Predplatné';

  @override
  String get categorySalary => 'Plat';

  @override
  String get categoryFreelance => 'Voľná noha';

  @override
  String get categoryGifts => 'Darčeky';

  @override
  String get categoryOtherIncome => 'Iné príjmy';

  @override
  String get categoryNone => 'Bez kategórie';

  @override
  String get categoryField => 'Kategória';

  @override
  String get categoryNew => 'Nová kategória';

  @override
  String get categoryEdit => 'Upraviť kategóriu';

  @override
  String get categoryName => 'Názov';

  @override
  String get categoryNameHint => 'Napríklad Záhrada';

  @override
  String get categoryColor => 'Farba';

  @override
  String get categoryIcon => 'Ikona';

  @override
  String get categoryDeleteTitle => 'Odstrániť túto kategóriu?';

  @override
  String get categoryDeleteMessage =>
      'Obsah zostane a príde len o kategóriu. Rozpočet kategórie sa odstráni.';

  @override
  String get categoriesTitle => 'Kategórie';

  @override
  String get categoriesTasks => 'Úlohy';

  @override
  String get categoriesHabits => 'Návyky';

  @override
  String get categoriesGoals => 'Ciele';

  @override
  String get categoriesNotes => 'Poznámky';

  @override
  String get reminderField => 'Pripomienka';

  @override
  String get reminderAdd => 'Pridať čas';

  @override
  String get reminderNone => 'Bez pripomienky';

  @override
  String get reminderAtTime => 'Presne načas';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minút vopred',
      many: '$minutes minúty vopred',
      few: '$minutes minúty vopred',
      one: '$minutes minútu vopred',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hodín vopred',
      many: '$hours hodiny vopred',
      few: '$hours hodiny vopred',
      one: '$hours hodinu vopred',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dní vopred',
      many: '$days dňa vopred',
      few: '$days dni vopred',
      one: '$days deň vopred',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Povoliť upozornenia?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo potrebuje vaše povolenie, aby vám mohlo pripomínať. Pripomienky vznikajú iba v tomto zariadení.';

  @override
  String get reminderPermissionAllow => 'Povoliť';

  @override
  String get reminderBlocked =>
      'Upozornenia aplikácie Vaelo sú v nastaveniach Androidu zablokované.';

  @override
  String get reminderOpenSettings => 'Otvoriť nastavenia';

  @override
  String get tagsField => 'Štítky';

  @override
  String get tagsHint => 'Pridať štítok';

  @override
  String tagsRemove(String name) {
    return 'Odobrať štítok $name';
  }

  @override
  String get tagsEmptyTitle => 'Zatiaľ žiadne štítky';

  @override
  String get tagsEmptyMessage => 'Štítky, ktoré dáte úlohám a poznámkam, nájdete tu.';

  @override
  String get tagsPageDetail => 'Premenovať, zlúčiť alebo odobrať';

  @override
  String get tagsEdit => 'Upraviť štítok';

  @override
  String tagsMerge(String name) {
    return 'Zlúčiť s #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Všetko so štítkom #$tag dostane namiesto neho #$name.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Odobrať #$name všade?';
  }

  @override
  String get tagsRemoveMessage => 'Samotné úlohy a poznámky zostanú.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count úloh',
      many: '$count úlohy',
      few: '$count úlohy',
      one: '$count úloha',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Toto tu už nie je';

  @override
  String get commonMissingMessage =>
      'Možno to bolo odstránené. Vráťte sa späť a uvidíte všetko ostatné.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Termín: $when';
  }

  @override
  String get notifyHabitBody => 'Aj malý krok sa počíta. Začnite, keď budete chcieť.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Vaša séria $days dní čaká na dnešok.',
      many: 'Vaša séria $days dňa čaká na dnešok.',
      few: 'Vaša séria $days dní čaká na dnešok.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name: čoskoro sa obnoví';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Rozpočet vyčerpaný';

  @override
  String get notifyBudgetCloseTitle => 'Rozpočet je takmer vyčerpaný';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: tento mesiac minuté $spent z $budget.';
  }

  @override
  String get notifyFocusDoneTitle => 'Blok sústredenia dokončený';

  @override
  String get notifyFocusDoneBody => 'Výborne. Je čas na prestávku.';

  @override
  String get notifyBreakDoneTitle => 'Prestávka sa skončila';

  @override
  String get notifyBreakDoneBody => 'Pripravení na ďalšie kolo?';

  @override
  String get notifyFocusRunning => 'Sústredenie beží';

  @override
  String get notifyBreakRunning => 'Prestávka beží';

  @override
  String get notifyFocusLiveBody => 'Ťuknutím sa vrátite do Vaelo.';

  @override
  String get channelTasks => 'Pripomienky úloh';

  @override
  String get channelHabits => 'Pripomienky návykov';

  @override
  String get channelEvents => 'Pripomienky udalostí';

  @override
  String get channelSubscriptions => 'Obnovenia predplatného';

  @override
  String get channelFocus => 'Sústredenie a prestávky';

  @override
  String get channelFocusLive => 'Bežiaci časovač';

  @override
  String get channelBudgets => 'Upozornenia na rozpočet';

  @override
  String get channelJournal => 'Pripomienka denníka';

  @override
  String get channelReview => 'Pripomienka obzretia za týždňom';

  @override
  String get channelBackup => 'Pripomienka zálohy';

  @override
  String get channelGoals => 'Pripomienky cieľov';

  @override
  String get channelSummary => 'Prehľad dňa';

  @override
  String get notifyActionDone => 'Hotovo';

  @override
  String notifyActionSnooze(String time) {
    return 'O $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name: čoskoro príde';
  }

  @override
  String get notifyJournalTitle => 'Aký bol váš deň?';

  @override
  String get notifyJournalBody => 'Stačí pár slov do denníka.';

  @override
  String get notifyReviewTitle => 'Čas obzrieť sa';

  @override
  String get notifyReviewBody => 'Váš týždeň čaká na obzretie.';

  @override
  String get notifyBackupTitle => 'Čas na zálohu';

  @override
  String get notifyBackupNever => 'Zatiaľ nemáte žiadnu zálohu.';

  @override
  String notifyBackupLast(String date) {
    return 'Vaša posledná záloha je z $date.';
  }

  @override
  String get notifySummaryTitle => 'Váš deň';

  @override
  String get notifyHidden => 'Otvorte Vaelo a uvidíte.';

  @override
  String get tasksTitle => 'Úlohy';

  @override
  String get tasksViewToday => 'Dnes';

  @override
  String get tasksViewUpcoming => 'Nadchádzajúce';

  @override
  String get tasksViewOverdue => 'Po termíne';

  @override
  String get tasksViewAll => 'Otvorené';

  @override
  String get tasksViewDone => 'Hotové';

  @override
  String get tasksSearchHint => 'Hľadať úlohy, štítky a kroky';

  @override
  String get tasksQuickAdd => 'Pridať úlohu na dnes';

  @override
  String get tasksQuickAddAny => 'Pridať úlohu';

  @override
  String tasksQuickHelp(String time) {
    return 'Napíšte deň ako „zajtra“, rytmus ako „každý pondelok“, čas ako $time, #slovo pre štítok alebo !, !! a !!! pre prioritu';
  }

  @override
  String get tasksQuickDays =>
      'každý, každú, každá, minulý, minulú, budúci, budúcu, ďalší, ďalšiu, veľkonočný, veľký, čierny |  | dnes | zajtra | pozajtra | pondelok, v pondelok | utorok, v utorok | streda, v stredu, stredu | štvrtok, vo štvrtok | piatok, v piatok | sobota, v sobotu, sobotu | nedeľa, v nedeľu, nedeľu';

  @override
  String get tasksQuickRepeats =>
      'každý deň, denne | každý týždeň, týždenne | každý mesiac, mesačne | každý rok, ročne | každý pracovný deň, v pracovné dni | každý pondelok | každý utorok | každú stredu | každý štvrtok | každý piatok | každú sobotu | každú nedeľu | každé # dni, každých # dní | každé # týždne, každých # týždňov | každé # mesiace, každých # mesiacov';

  @override
  String tasksQuickAdded(String day) {
    return 'Úloha pridaná: $day';
  }

  @override
  String get tasksNew => 'Nová úloha';

  @override
  String get tasksEdit => 'Upraviť úlohu';

  @override
  String get tasksFieldTitle => 'Názov';

  @override
  String get tasksFieldTitleHint => 'Čo treba urobiť?';

  @override
  String get tasksFieldDescription => 'Popis';

  @override
  String get tasksFieldDescriptionHint => 'Podrobnosti, odkazy, súvislosti';

  @override
  String get tasksFieldPriority => 'Priorita';

  @override
  String get tasksFieldDue => 'Termín';

  @override
  String get tasksFieldTime => 'Čas';

  @override
  String get tasksFieldRepeat => 'Opakovanie';

  @override
  String get tasksFieldGoal => 'Cieľ';

  @override
  String get tasksFieldSteps => 'Kroky';

  @override
  String get tasksNoGoal => 'Bez väzby na cieľ';

  @override
  String get tasksNoDate => 'Bez dátumu';

  @override
  String get tasksNoTime => 'Kedykoľvek';

  @override
  String get tasksStepHint => 'Pridať krok';

  @override
  String get tasksStepRemove => 'Odobrať krok';

  @override
  String get tasksPriorityNone => 'Žiadna';

  @override
  String get tasksPriorityLow => 'Nízka';

  @override
  String get tasksPriorityMedium => 'Stredná';

  @override
  String get tasksPriorityHigh => 'Vysoká';

  @override
  String tasksPriorityLabel(String level) {
    return 'Priorita: $level';
  }

  @override
  String get tasksRepeatNever => 'Neopakuje sa';

  @override
  String get tasksRepeatDaily => 'Každý deň';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count dní',
      many: 'Každých $count dňa',
      few: 'Každé $count dni',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Každý týždeň';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count týždňov',
      many: 'Každých $count týždňa',
      few: 'Každé $count týždne',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Každý mesiac';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count mesiacov',
      many: 'Každých $count mesiaca',
      few: 'Každé $count mesiace',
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
      other: 'Každých $count rokov',
      many: 'Každých $count roka',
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
      'wed': 'prvá',
      'sat': 'prvá',
      'sun': 'prvá',
      'other': 'prvý',
    });
    String _temp1 = intl.Intl.selectLogic(day, {
      'wed': 'druhá',
      'sat': 'druhá',
      'sun': 'druhá',
      'other': 'druhý',
    });
    String _temp2 = intl.Intl.selectLogic(day, {
      'wed': 'tretia',
      'sat': 'tretia',
      'sun': 'tretia',
      'other': 'tretí',
    });
    String _temp3 = intl.Intl.selectLogic(day, {
      'wed': 'štvrtá',
      'sat': 'štvrtá',
      'sun': 'štvrtá',
      'other': 'štvrtý',
    });
    String _temp4 = intl.Intl.selectLogic(day, {
      'wed': 'posledná',
      'sat': 'posledná',
      'sun': 'posledná',
      'other': 'posledný',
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
    return '$day. deň';
  }

  @override
  String get tasksRepeatFromDone => 'po dokončení';

  @override
  String get tasksRepeatUnitDay => 'Deň';

  @override
  String get tasksRepeatUnitWeek => 'Týždeň';

  @override
  String get tasksRepeatUnitMonth => 'Mesiac';

  @override
  String get tasksRepeatUnitYear => 'Rok';

  @override
  String get tasksRepeatEvery => 'Po koľkých';

  @override
  String get tasksRepeatWeekdays => 'V tieto dni';

  @override
  String get tasksRepeatWhichDay => 'Ktorý deň';

  @override
  String get tasksRepeatAfterDone => 'Počítať od dokončenia';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'Ďalší termín sa riadi dňom dokončenia, nie plánovaným dňom.';

  @override
  String get tasksRepeatEndDate => 'Do určitého dátumu';

  @override
  String get tasksRepeatEndTimes => 'Určitý počet';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-krát',
      many: '$count-krát',
      few: '$count-krát',
      one: 'Raz',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Neopakovať';

  @override
  String get tasksComplete => 'Označiť ako hotové';

  @override
  String get tasksReopen => 'Znova otvoriť';

  @override
  String get tasksCompletedToast => 'Hotovo. Dobrá práca.';

  @override
  String tasksCompletedNext(String day) {
    return 'Hotovo. Ďalšia: $day';
  }

  @override
  String get tasksPostponedToast => 'Presunuté na zajtra';

  @override
  String get tasksDeleteTitle => 'Odstrániť túto úlohu?';

  @override
  String tasksSkippedToast(String day) {
    return 'Preskočené. Nabudúce: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Na dnes už nič nezostáva';

  @override
  String get tasksEmptyTodayMessage => 'Užite si voľno alebo si naplánujte niečo malé.';

  @override
  String get tasksEmptyUpcomingTitle => 'Cesta je voľná';

  @override
  String get tasksEmptyUpcomingMessage => 'Tu počkajú úlohy s neskorším dátumom.';

  @override
  String get tasksEmptyOverdueTitle => 'Všetko stíhate';

  @override
  String get tasksEmptyOverdueMessage => 'Žiadna úloha nie je po termíne.';

  @override
  String get tasksEmptyUndatedTitle => 'Každá úloha má dátum';

  @override
  String get tasksEmptyUndatedMessage => 'Nápady a úlohy na niekedy počkajú tu bez dátumu.';

  @override
  String get tasksEmptyAllTitle => 'Začnite jednou úlohou';

  @override
  String get tasksEmptyAllMessage =>
      'Zapíšte si, čo máte v hlave. Podrobnosti doplníte neskôr.';

  @override
  String get tasksEmptyDoneTitle => 'Zatiaľ nič dokončené';

  @override
  String get tasksEmptyDoneMessage => 'Tu sa stretávajú hotové úlohy.';

  @override
  String tasksStepsProgress(String done, String total) {
    return 'Kroky: $done z $total';
  }

  @override
  String get tasksDetail => 'Úloha';

  @override
  String tasksCompletedOn(String day) {
    return 'Dokončené: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Vytvorené: $day';
  }

  @override
  String get tasksStartFocus => 'Sústrediť sa na toto';

  @override
  String get tasksFilterTitle => 'Zoradiť a filtrovať';

  @override
  String get tasksFilterReset => 'Zrušiť filtre';

  @override
  String filterRemove(String name) {
    return 'Odobrať filter: $name';
  }

  @override
  String get tasksSavedFilters => 'Uložené filtre';

  @override
  String get tasksFilterName => 'Uložiť tento filter ako…';

  @override
  String get tasksChange => 'Zmeniť';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count úloh zmenených',
      many: '$count úlohy zmenené',
      few: '$count úlohy zmenené',
      one: '$count úloha zmenená',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Odhadovaný čas';

  @override
  String get tasksNoPlanned => 'Bez odhadu';

  @override
  String get tasksSwipePostpone => 'Odložiť';

  @override
  String get tasksSwipeMove => 'Vybrať iný deň';

  @override
  String get tasksSort => 'Zoradiť podľa';

  @override
  String get tasksSortOwn => 'Vlastné poradie';

  @override
  String get tasksSortDue => 'Termín';

  @override
  String get tasksSortPriority => 'Priorita';

  @override
  String get tasksSortTitle => 'Názov';

  @override
  String get tasksSortNewest => 'Od najnovších';

  @override
  String get tasksSelect => 'Vybrať úlohy';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Vybrané: $count');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Vybrať všetko';

  @override
  String get tasksMove => 'Presunúť';

  @override
  String tasksMovedTo(String day) {
    return 'Nový termín: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count úloh hotových',
      many: '$count úlohy hotovej',
      few: '$count úlohy hotové',
      one: '$count úloha hotová',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odstrániť $count úloh?',
      many: 'Odstrániť $count úlohy?',
      few: 'Odstrániť $count úlohy?',
      one: 'Odstrániť $count úlohu?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Po termíne';

  @override
  String get habitsTitle => 'Návyky';

  @override
  String get habitsNew => 'Nový návyk';

  @override
  String get habitsEdit => 'Upraviť návyk';

  @override
  String get habitsDetail => 'Návyk';

  @override
  String habitsProgressToday(String done, String total) {
    return 'Hotovo $done z $total';
  }

  @override
  String get habitsAllDone => 'Všetky návyky hotové. Nádhera.';

  @override
  String get habitsKeepGoing => 'Jeden malý krok za druhým.';

  @override
  String get habitsNoneDue => 'Na tento deň nič nie je.';

  @override
  String get habitsEmptyTitle => 'Vypestujte si prvý návyk';

  @override
  String get habitsEmptyMessage =>
      'Vyberte niečo také malé, že to zvládnete aj vo svoj najhorší deň.';

  @override
  String get habitsFieldName => 'Názov';

  @override
  String get habitsFieldNameHint => 'Napríklad Prečítať 10 strán';

  @override
  String get habitsFieldDescription => 'Prečo na tom záleží';

  @override
  String get habitsFieldDescriptionHint => 'Dôvod, ku ktorému sa vracať';

  @override
  String get habitsFieldSchedule => 'Ako často';

  @override
  String get habitsFieldTarget => 'Koľkokrát denne';

  @override
  String get habitsFieldUnit => 'Jednotka';

  @override
  String get habitsFieldUnitHint => 'poháre, minúty, strany…';

  @override
  String get habitsReachTarget => 'Doplniť do cieľa';

  @override
  String get habitsFocusMinutes => 'Sústredenie sa počíta v minútach';

  @override
  String get habitsFocusMinutesDetail =>
      'Blok sústredenia pripočíta svoje minúty. Inak sa počíta raz.';

  @override
  String get habitsFieldStart => 'Dátum začiatku';

  @override
  String get habitsFieldReminder => 'Denná pripomienka';

  @override
  String get habitsFieldColor => 'Farba';

  @override
  String get habitsFieldIcon => 'Ikona';

  @override
  String get habitsScheduleDaily => 'Denne';

  @override
  String get habitsScheduleWeekdays => 'Dni';

  @override
  String get habitsSchedulePerWeek => 'Týždenne';

  @override
  String get habitsScheduleInterval => 'Vlastné';

  @override
  String get habitsScheduleTimesPerWeek => 'Koľkokrát týždenne';

  @override
  String get habitsScheduleEveryDays => 'Po koľkých dňoch';

  @override
  String get habitsLabelDaily => 'Každý deň';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-krát týždenne',
      many: '$count-krát týždenne',
      few: '$count-krát týždenne',
      one: 'Raz týždenne',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Každých $count dní',
      many: 'Každých $count dňa',
      few: 'Každé $count dni',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'Cez víkendy';

  @override
  String get habitsLabelWorkdays => 'V pracovné dni';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dní',
      many: '$count dňa',
      few: '$count dni',
      one: '$count deň',
      zero: 'Zatiaľ bez série',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count týždňov',
      many: '$count týždňa',
      few: '$count týždne',
      one: '$count týždeň',
      zero: 'Zatiaľ bez série',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Aktuálna séria';

  @override
  String get habitsStatBest => 'Najlepšia séria';

  @override
  String get habitsStatMonth => 'Posledných 30 dní';

  @override
  String get habitsStatWeek => 'Tento týždeň';

  @override
  String get habitsStatTotal => 'Spolu';

  @override
  String get habitsHistoryHint => 'Ťuknutím na minulý deň ho zmeníte.';

  @override
  String get habitsWeeklyChart => 'Úspešnosť po týždňoch';

  @override
  String get habitsWeeklyChartLabel => 'Úspešnosť v každom z posledných týždňov';

  @override
  String habitsMark(String name) {
    return 'Označiť ako hotové: $name';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: dnes $done z $total. Pridať jedno';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: dnes $done z $total. Zmeniť počet';
  }

  @override
  String habitsUnmark(String name) {
    return 'Vymazať tento deň: $name';
  }

  @override
  String get habitsArchive => 'Archivovať';

  @override
  String get habitsRestore => 'Obnoviť';

  @override
  String get habitsArchived => 'Archivované návyky';

  @override
  String get habitsArchivedToast => 'Návyk archivovaný';

  @override
  String get habitsRestoredToast => 'Návyk obnovený';

  @override
  String get habitsArchivedEmpty => 'Žiadne archivované návyky';

  @override
  String get habitsArchivedEmptyMessage =>
      'Archivované návyky tu oddychujú aj so svojou históriou.';

  @override
  String get habitsDeleteTitle => 'Odstrániť tento návyk?';

  @override
  String get habitsDeleteMessage =>
      'Odstráni sa aj celá jeho história. Ak ju chcete zachovať, návyk radšej archivujte.';

  @override
  String get habitsDone => 'Splnené';

  @override
  String get habitsNotDone => 'Nesplnené';

  @override
  String habitsWeekOf(String day) {
    return 'Týždeň od $day';
  }

  @override
  String get habitsReorder => 'Zmeniť poradie';

  @override
  String habitsPausedUntil(String day) {
    return 'Pozastavené do $day';
  }

  @override
  String get habitsPauseTitle => 'Na ako dlho chcete návyk pozastaviť?';

  @override
  String get habitsPauseOpen => 'Kým ho neobnovím';

  @override
  String get habitsPauseDetail => 'Vaša séria zostane, aká je';

  @override
  String get goalsTitle => 'Ciele';

  @override
  String get goalsNew => 'Nový cieľ';

  @override
  String get goalsEdit => 'Upraviť cieľ';

  @override
  String get goalsDetail => 'Cieľ';

  @override
  String get goalsActive => 'Aktívne';

  @override
  String get goalsCompleted => 'Splnené';

  @override
  String get goalsShortTerm => 'Krátkodobý';

  @override
  String get goalsLongTerm => 'Dlhodobý';

  @override
  String get goalsEmptyTitle => 'Pomenujte svoj ďalší vrchol';

  @override
  String get goalsEmptyMessage =>
      'Stanovte si cieľ, rozdeľte ho na etapy a sledujte, ako sa hýbe.';

  @override
  String get goalsEmptyCompletedTitle => 'Váš archív čaká';

  @override
  String get goalsEmptyCompletedMessage => 'Splnené ciele zostávajú tu.';

  @override
  String get goalsFieldTitle => 'Názov';

  @override
  String get goalsFieldTitleHint => 'Napríklad Zabehnúť polmaratón';

  @override
  String get goalsFieldDescription => 'Popis';

  @override
  String get goalsFieldDescriptionHint => 'Čo bude inak, keď tam prídete?';

  @override
  String get goalsFieldHorizon => 'Horizont';

  @override
  String get goalsFieldStart => 'Začiatok';

  @override
  String get goalsFieldEnd => 'Cieľový dátum';

  @override
  String get goalsFieldNoEnd => 'Bez konca';

  @override
  String get goalsFieldTracking => 'Merať pokrok podľa';

  @override
  String get goalsFieldTarget => 'Cieľová hodnota';

  @override
  String get goalsFieldUnit => 'Jednotka';

  @override
  String get goalsFieldUnitHint => 'km, strany, …';

  @override
  String get goalsFieldMilestones => 'Etapy';

  @override
  String get goalsTrackMilestones => 'Etapy';

  @override
  String get goalsTrackTasks => 'Úlohy';

  @override
  String get goalsTrackValue => 'Číslo';

  @override
  String get goalsMilestoneHint => 'Pridať etapu';

  @override
  String get goalsMilestoneRemove => 'Odobrať etapu';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return 'Etapy: $done z $total';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return 'Úlohy: $done z $total';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value z $target';
  }

  @override
  String get goalsTargetInvalid => 'Zadajte číslo väčšie ako nula';

  @override
  String get goalsEndBeforeStart => 'Cieľový dátum je pred začiatkom';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Zostáva $days dní',
      many: 'Zostáva $days dňa',
      few: 'Zostávajú $days dni',
      one: 'Zostáva $days deň',
      zero: 'Termín je dnes',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dní po termíne',
      many: '$days dňa po termíne',
      few: '$days dni po termíne',
      one: '$days deň po termíne',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Aktualizovať hodnotu';

  @override
  String get goalsCurrentValue => 'Aktuálna hodnota';

  @override
  String get goalsComplete => 'Dokončiť cieľ';

  @override
  String get goalsReopen => 'Znova otvoriť cieľ';

  @override
  String goalsCompletedOn(String day) {
    return 'Splnené: $day';
  }

  @override
  String get goalsReadyTitle => 'Dokázali ste to';

  @override
  String get goalsReadyMessage =>
      'Všetko je hotové. Dokončite cieľ, aby zostal vo vašom archíve.';

  @override
  String get goalsLinkedTasks => 'Prepojené úlohy';

  @override
  String get goalsAddTask => 'Pridať úlohu';

  @override
  String get goalsNoTasks => 'Zatiaľ žiadne úlohy. Pridajte ďalší krok.';

  @override
  String get goalsNoMilestones => 'Zatiaľ žiadne etapy. Pridáte ich úpravou cieľa.';

  @override
  String get goalsChart => 'Pokrok v čase';

  @override
  String get goalsDeleteTitle => 'Odstrániť tento cieľ?';

  @override
  String get goalsDeleteMessage => 'Jeho etapy sa odstránia. Prepojené úlohy zostanú.';

  @override
  String get goalsCelebrate => 'Cieľ splnený. Chcelo to charakter.';

  @override
  String get goalsLinkedHabits => 'Prepojené návyky';

  @override
  String get goalsNoHabits =>
      'Prepojte návyky pri ich úprave a každý splnený deň sa tu započíta.';

  @override
  String get goalsTargetSame => 'Začiatok a cieľ nesmú byť rovnaké';

  @override
  String get goalsFieldTimes => 'Splnené dni na dosiahnutie';

  @override
  String get goalsHabitsHint => 'Každý deň, keď splníte prepojený návyk, sa počíta ako jeden.';

  @override
  String get goalsFieldStartValue => 'Počiatočná hodnota';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done z $total dní';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, znížiť na $target';
  }

  @override
  String get notesTitle => 'Poznámky';

  @override
  String get notesNew => 'Nová poznámka';

  @override
  String get notesNewChecklist => 'Nový zoznam';

  @override
  String get notesActive => 'Poznámky';

  @override
  String get notesFavorites => 'Obľúbené';

  @override
  String get notesArchived => 'Archív';

  @override
  String get notesSearchHint => 'Hľadať poznámky a štítky';

  @override
  String get notesPinned => 'Pripnuté';

  @override
  String get notesOthers => 'Všetko ostatné';

  @override
  String get notesSortEdited => 'Naposledy upravené';

  @override
  String get notesEmptyTitle => 'Tichá stránka';

  @override
  String get notesEmptyMessage =>
      'Nápady, zoznamy a veci, ktoré sa oplatí uchovať. Vaelo ukladá, kým píšete.';

  @override
  String get notesEmptyFavorites => 'Zatiaľ nič obľúbené';

  @override
  String get notesEmptyFavoritesMessage =>
      'Ťuknite v poznámke na hviezdičku a budete ju mať poruke.';

  @override
  String get notesEmptyArchive => 'Archív je prázdny';

  @override
  String get notesEmptyArchiveMessage => 'Odložené poznámky tu budete môcť ďalej nájsť.';

  @override
  String get notesTitleHint => 'Názov';

  @override
  String get notesBodyHint => 'Začnite písať…';

  @override
  String get notesItemHint => 'Pridať položku';

  @override
  String get notesItemRemove => 'Odobrať položku';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odobrať $count hotových položiek',
      many: 'Odobrať $count hotovej položky',
      few: 'Odobrať $count hotové položky',
      one: 'Odobrať $count hotovú položku',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položiek odobratých',
      many: '$count položky odobraté',
      few: '$count položky odobraté',
      one: '$count položka odobratá',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Presúvať hotové položky nadol';

  @override
  String get notesToChecklist => 'Zmeniť na zoznam';

  @override
  String get notesToText => 'Zmeniť na text';

  @override
  String get notesNowChecklist => 'Poznámka je teraz zoznam';

  @override
  String get notesNowText => 'Zoznam je teraz text';

  @override
  String get notesMakeTask => 'Urobiť z nej úlohu';

  @override
  String get notesMakeTasks => 'Urobiť z položiek úlohy';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count úloh pridaných',
      many: '$count úlohy pridané',
      few: '$count úlohy pridané',
      one: '$count úloha pridaná',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Nie je tu žiadna otvorená položka';

  @override
  String get notesUntitled => 'Bez názvu';

  @override
  String notesEditedAt(String when) {
    return 'Upravené: $when';
  }

  @override
  String get notesSaving => 'Ukladá sa…';

  @override
  String get notesPin => 'Pripnúť';

  @override
  String get notesUnpin => 'Odopnúť';

  @override
  String get notesFavorite => 'Pridať k obľúbeným';

  @override
  String get notesUnfavorite => 'Odobrať z obľúbených';

  @override
  String get notesArchive => 'Archivovať';

  @override
  String get notesUnarchive => 'Vrátiť z archívu';

  @override
  String get notesArchivedToast => 'Poznámka archivovaná';

  @override
  String get notesRestoredToast => 'Poznámka obnovená';

  @override
  String get notesDetails => 'Podrobnosti';

  @override
  String get notesColor => 'Farba';

  @override
  String get notesNoColor => 'Bez farby';

  @override
  String get notesDeleteTitle => 'Odstrániť túto poznámku?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done z $total';
  }

  @override
  String get notesFormatBold => 'Tučné';

  @override
  String get notesFormatItalic => 'Kurzíva';

  @override
  String get notesFormatUnderline => 'Podčiarknuté';

  @override
  String get notesFormatStrike => 'Prečiarknuté';

  @override
  String get notesFormatHighlight => 'Zvýraznené';

  @override
  String get notesFormatHeading => 'Nadpis';

  @override
  String get notesFormatBullets => 'Odrážky';

  @override
  String get notesSaveAs => 'Uložiť ako súbor';

  @override
  String get notesPhotosAdd => 'Pridať fotky';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Fotka $number z $count';
  }

  @override
  String get notesPhotoRemoved => 'Fotka odstránená';

  @override
  String photosFull(String count) {
    return 'Viac ako $count fotiek sa sem nezmestí';
  }

  @override
  String get notesPhotosFailed => 'Fotky sa nepodarilo pridať';

  @override
  String get notesFormatQuote => 'Citát';

  @override
  String get financeTitle => 'Peniaze';

  @override
  String get financeAdd => 'Nový záznam';

  @override
  String get financeEdit => 'Upraviť záznam';

  @override
  String get financeNet => 'Zostáva tento mesiac';

  @override
  String get financeNetPast => 'Zostalo';

  @override
  String get financeIncome => 'Príjem';

  @override
  String get financeExpense => 'Výdavok';

  @override
  String get financeExpenses => 'Výdavky';

  @override
  String get financeIncomes => 'Príjmy';

  @override
  String get financeOverallBudget => 'Celý mesiac';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return 'Minuté $spent z $budget';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'Zostáva $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Vrátane $amount z minulého mesiaca';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Vrátane $amount zo skorších mesiacov';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount nad rozpočet';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name: mesačný rozpočet prekročený o $amount.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name: rozpočet je takmer vyčerpaný. Zostáva $amount.';
  }

  @override
  String get financeBudgets => 'Rozpočty';

  @override
  String get financeBudgetsEdit => 'Upraviť';

  @override
  String get financeBudgetsEmpty =>
      'Nastavte mesačný limit a Vaelo dá vedieť, keď to bude tesné.';

  @override
  String get financeBudgetsSet => 'Nastaviť rozpočty';

  @override
  String get financeBudgetsIntro =>
      'Limity platia pre každý mesiac. Ak limit nechcete, nechajte pole prázdne.';

  @override
  String get financeMonthStart => 'Mesiac sa začína';

  @override
  String get financeMonthStartDetail =>
      'Napríklad v deň výplaty. Riadia sa tým všetky sumy mesiaca.';

  @override
  String get financeCarryOver => 'Prenášať zvyšok';

  @override
  String get financeCarryOverDetail =>
      'Čo z rozpočtu minulý mesiac zostalo, pripočíta sa k tomuto mesiacu.';

  @override
  String get financeCarryLast => 'Len z minulého mesiaca';

  @override
  String get financeCarryAll => 'Sčítava sa každý mesiac';

  @override
  String financeBudgetField(String name) {
    return 'Mesačný limit: $name';
  }

  @override
  String get financeBudgetRemove => 'Odobrať limit';

  @override
  String get financeNoLimit => 'Bez limitu';

  @override
  String get financeCategories => 'Kam odišli';

  @override
  String get financeOther => 'Ostatné';

  @override
  String get financeTrend => 'Výdavky po mesiacoch';

  @override
  String get financeRecent => 'Posledné záznamy';

  @override
  String get financeHistory => 'História';

  @override
  String get financeHistorySearch => 'Hľadať v popisoch';

  @override
  String get financeEmptyTitle => 'Čistý začiatok';

  @override
  String get financeEmptyMessage =>
      'Pridávajte, čo prichádza a odchádza. Mesiac sa spočíta sám.';

  @override
  String get financeFieldAmount => 'Suma';

  @override
  String get financeAmountInvalid => 'Zadajte sumu väčšiu ako nula';

  @override
  String get financeFieldDescription => 'Popis';

  @override
  String get financeFieldDescriptionHint => 'Za čo to bolo?';

  @override
  String get financeFieldDay => 'Dátum';

  @override
  String get financeFieldStarred => 'Dôležité';

  @override
  String get financeFieldStarredDetail => 'Zobrazí sa aj na línii života';

  @override
  String get financeFromSubscription => 'Zapísané z predplatného';

  @override
  String get financeDeleteTitle => 'Odstrániť tento záznam?';

  @override
  String get financeDeleteMessage => 'Zmizne zo všetkých súčtov.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Obnovenia, ktoré tento mesiac ešte prídu: $amount';
  }

  @override
  String get entryPartAdd => 'Oddeliť časť';

  @override
  String get entryPartAddDetail => 'Napríklad mydlo medzi potravinami';

  @override
  String get entryPartsTooMuch => 'Časti sú viac než celková suma';

  @override
  String get entryReceipt => 'Doklad';

  @override
  String get rulesTitle => 'Pravidlá kategórií';

  @override
  String get rulesIntro => 'Platby z vašej banky s týmito slovami dostanú kategóriu samy.';

  @override
  String get rulesNew => 'Nové pravidlo';

  @override
  String get rulesWords => 'Slová v platbe';

  @override
  String get rulesWordsHint => 'Napríklad názov obchodu';

  @override
  String get rangeAny => 'Kedykoľvek';

  @override
  String get rangeOwn => 'Vybrať dni';

  @override
  String get rangeFirst => 'Prvý deň';

  @override
  String get rangeLast => 'Posledný deň';

  @override
  String get accountsTitle => 'Účty';

  @override
  String get accountsField => 'Účet';

  @override
  String get accountsNone => 'Bez účtu';

  @override
  String get accountsNew => 'Nový účet';

  @override
  String get accountsEdit => 'Upraviť účet';

  @override
  String get accountsTotal => 'Všetky účty spolu';

  @override
  String get accountsBalance => 'Zostatok';

  @override
  String get accountsEmptyTitle => 'Kde ležia vaše peniaze';

  @override
  String get accountsEmptyMessage =>
      'Pridajte bankové účty, karty a hotovosť a uvidíte, koľko na nich je.';

  @override
  String get accountsNameHint => 'Napríklad Bežný účet';

  @override
  String get accountsOpening => 'Koľko na ňom bolo na začiatku';

  @override
  String get accountsOpeningDetail => 'Pred prvým záznamom, ktorý vo Vaelo pridáte.';

  @override
  String get accountsHas => 'Peniaze';

  @override
  String get accountsOwes => 'Dlh';

  @override
  String get accountsGone => 'Odstránený účet';

  @override
  String get accountsNoMoves => 'Tu sa objaví, čo z tohto účtu odíde alebo naň príde.';

  @override
  String get accountsDeleteTitle => 'Odstrániť tento účet?';

  @override
  String get accountsDeleteMessage =>
      'Jeho záznamy zostanú, ale nebudú patriť k žiadnemu účtu.';

  @override
  String get transfersTitle => 'Prevody';

  @override
  String get transferNew => 'Previesť peniaze';

  @override
  String get transferEdit => 'Upraviť prevod';

  @override
  String get transferFrom => 'Odkiaľ';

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
  String get transferSame => 'Vyberte dva rôzne účty';

  @override
  String get transferNote => 'Prevod sa nepočíta ako príjem ani ako výdavok.';

  @override
  String get transferDeleteTitle => 'Odstrániť tento prevod?';

  @override
  String get statementTitle => 'Výpis z účtu';

  @override
  String get statementImport => 'Importovať výpis z účtu';

  @override
  String get statementImportDetail =>
      'Pridá platby zo súboru z vašej banky: CSV, OFX, QIF, CAMT alebo MT940';

  @override
  String get statementEmpty =>
      'Nenašli sa žiadne platby. Vyberte súbor CSV, OFX, QIF, CAMT alebo MT940 z vašej banky.';

  @override
  String get statementNothing => 'S týmito stĺpcami nie sú žiadne platby';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nových platieb',
      many: '$count novej platby',
      few: '$count nové platby',
      one: '$count nová platba',
      zero: 'Žiadne nové platby',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count platieb už vo Vaelo je a vynechá sa.',
      many: '$count platby už vo Vaelo je a vynechá sa.',
      few: '$count platby už vo Vaelo sú a vynechajú sa.',
      one: '$count platba už vo Vaelo je a vynechá sa.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count platieb pridaných',
      many: '$count platby pridané',
      few: '$count platby pridané',
      one: '$count platba pridaná',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Stĺpce v súbore';

  @override
  String statementColumn(String number) {
    return 'Stĺpec $number';
  }

  @override
  String get statementOrder => 'Poradie v dátume';

  @override
  String get statementDayFirst => 'Deň, potom mesiac';

  @override
  String get statementMonthFirst => 'Mesiac, potom deň';

  @override
  String get statementIncome => 'Osobitný stĺpec pre príjmy';

  @override
  String get statementPlus => 'Sumy bez mínusu';

  @override
  String get subsTitle => 'Predplatné';

  @override
  String get subsNew => 'Nové predplatné';

  @override
  String get subsEdit => 'Upraviť predplatné';

  @override
  String get subsPerMonth => 'Mesačne';

  @override
  String get subsPerYear => 'Ročne';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktívnych predplatných',
      many: '$count aktívneho predplatného',
      few: '$count aktívne predplatné',
      one: '$count aktívne predplatné',
      zero: 'Žiadne aktívne predplatné',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Ďalšie: $name, $day';
  }

  @override
  String get subsUpcoming => 'Čoskoro';

  @override
  String get subsPaused => 'Pozastavené';

  @override
  String get subsOver => 'Ukončené';

  @override
  String subsInstalment(String number, String total) {
    return '$number z $total';
  }

  @override
  String get subsEmptyTitle => 'Zatiaľ sa nič neobnovuje';

  @override
  String get subsEmptyMessage =>
      'Pridajte, čo platíte pravidelne. Každé obnovenie sa v deň splatnosti zapíše ako jeden výdavok.';

  @override
  String get subsFieldName => 'Názov';

  @override
  String get subsFieldNameHint => 'Napríklad Streamovanie hudby';

  @override
  String get subsFieldCycle => 'Obdobie platby';

  @override
  String get subsWeekly => 'Týždenne';

  @override
  String get subsMonthly => 'Mesačne';

  @override
  String get subsQuarterly => 'Štvrťročne';

  @override
  String get subsYearly => 'Ročne';

  @override
  String get subsPerWeekShort => '/ týždeň';

  @override
  String get subsPerMonthShort => '/ mesiac';

  @override
  String get subsPerQuarterShort => '/ štvrťrok';

  @override
  String get subsPerYearShort => '/ rok';

  @override
  String get subsFieldStart => 'Prvá platba';

  @override
  String get subsFieldStartDetail => 'Obnovenia pred dneškom sa nezapisujú';

  @override
  String get subsFieldNote => 'Poznámka';

  @override
  String get subsFieldNoteHint => 'Program, účet alebo ako ho zrušiť';

  @override
  String get subsReminderDay => 'V daný deň';

  @override
  String get subsPause => 'Pozastaviť';

  @override
  String get subsResume => 'Pokračovať';

  @override
  String get subsPausedToast => 'Pozastavené. Kým ho neobnovíte, nič sa neplatí.';

  @override
  String get subsResumedToast => 'Pokračuje';

  @override
  String get subsDeleteTitle => 'Odstrániť toto predplatné?';

  @override
  String get subsDeleteMessage => 'Už zapísané platby zostanú v histórii.';

  @override
  String subsRenews(String day) {
    return 'Obnoví sa: $day';
  }

  @override
  String get subsBookedOnce => 'Obnovenia sa do výdavkov pridávajú samy, presne raz.';

  @override
  String get subsIncome => 'Pravidelný príjem';

  @override
  String get subsIncomeNew => 'Nový pravidelný príjem';

  @override
  String get subsIncomeEdit => 'Upraviť pravidelný príjem';

  @override
  String subsIncomeNext(String day) {
    return 'Ďalšia platba: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Odstrániť tento pravidelný príjem?';

  @override
  String get calendarTitle => 'Kalendár';

  @override
  String get calendarMonth => 'Mesiac';

  @override
  String get calendarWeek => 'Týždeň';

  @override
  String get calendarDay => 'Deň';

  @override
  String get calendarPreviousDay => 'Predchádzajúci deň';

  @override
  String get calendarNextDay => 'Ďalší deň';

  @override
  String get calendarNewEvent => 'Nová udalosť';

  @override
  String get calendarEditEvent => 'Upraviť udalosť';

  @override
  String get calendarToday => 'Prejsť na dnešok';

  @override
  String get calendarEvents => 'Udalosti';

  @override
  String get calendarFilterTasks => 'Úlohy';

  @override
  String get calendarFilterHabits => 'Návyky';

  @override
  String get calendarFilterGoals => 'Ciele';

  @override
  String get calendarFilterMoney => 'Obnovenia';

  @override
  String get calendarNothing => 'Nič v pláne';

  @override
  String get calendarNothingMessage => 'Voľný deň. Užite si ho alebo ho naplňte.';

  @override
  String get calendarUpcoming => 'Nadchádzajúce udalosti';

  @override
  String get calendarNoUpcoming => 'V najbližších 60 dňoch nie sú žiadne udalosti.';

  @override
  String get calendarFieldTitle => 'Názov';

  @override
  String get calendarFieldTitleHint => 'Čo sa deje?';

  @override
  String get calendarFieldAllDay => 'Celý deň';

  @override
  String get calendarFieldStarts => 'Začiatok';

  @override
  String get calendarFieldEnds => 'Koniec';

  @override
  String get calendarFieldLocation => 'Miesto';

  @override
  String get calendarFieldLocationHint => 'Kde?';

  @override
  String get calendarFieldNotes => 'Poznámky';

  @override
  String get calendarFieldNotesHint => 'Čo si zapamätať';

  @override
  String get calendarEndInvalid => 'Koniec je pred začiatkom';

  @override
  String get calendarDeleteTitle => 'Odstrániť túto udalosť?';

  @override
  String get calendarDeleteMessage => 'Udalosť aj jej pripomienka sa odstránia.';

  @override
  String get calendarGoalDue => 'Cieľový dátum';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Etapa cieľa $goal';
  }

  @override
  String get calendarHabitDone => 'Splnené';

  @override
  String get calendarRenewal => 'Obnovenie predplatného';

  @override
  String get calendarPreviousWeek => 'Predchádzajúci týždeň';

  @override
  String get calendarNextWeek => 'Ďalší týždeň';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položiek',
      many: '$count položky',
      few: '$count položky',
      one: '$count položka',
      zero: 'nič v pláne',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'do $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Len $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day a neskôr';
  }

  @override
  String get calendarDeleteAll => 'Všetky termíny';

  @override
  String get calendarFieldUntil => 'Opakovať do';

  @override
  String get calendarSaveTitle => 'Čo sa má zmeniť?';

  @override
  String get focusTitle => 'Sústredenie';

  @override
  String get focusToday => 'Dnešné sústredenie';

  @override
  String focusGoalOf(String goal) {
    return 'cieľ: $goal';
  }

  @override
  String get focusStart => 'Začať';

  @override
  String get focusPhaseFocus => 'Sústredenie';

  @override
  String get focusPhaseShortBreak => 'Krátka prestávka';

  @override
  String get focusPhaseLongBreak => 'Dlhá prestávka';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Kolo $round z $rounds';
  }

  @override
  String get focusPause => 'Pozastaviť';

  @override
  String get focusResume => 'Pokračovať';

  @override
  String get focusFinish => 'Ukončiť teraz';

  @override
  String get focusSkipBreak => 'Preskočiť prestávku';

  @override
  String get focusFinishTitle => 'Ukončiť tento blok?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Doterajší čas sústredenia sa zachová: $minutes.';
  }

  @override
  String get focusFinishShortMessage => 'Prešla menej ako minúta, takže sa nič nezapíše.';

  @override
  String get focusPausedState => 'Pozastavené';

  @override
  String get focusReturn => 'Otvoriť blok';

  @override
  String focusEndsAt(String time) {
    return 'Koniec o $time';
  }

  @override
  String focusSince(String time) {
    return 'Od $time';
  }

  @override
  String get focusPlanTitle => 'Rytmus';

  @override
  String get focusPlanEdit => 'Upraviť rytmus';

  @override
  String get focusFieldLength => 'Sústredenie';

  @override
  String get focusFieldShortBreak => 'Krátka prestávka';

  @override
  String get focusFieldLongBreak => 'Dlhá prestávka';

  @override
  String get focusFieldRounds => 'Kolá pred dlhou prestávkou';

  @override
  String get focusFieldGoal => 'Denný cieľ';

  @override
  String get focusOpenEnded => 'Stopky';

  @override
  String get focusOpenEndedDetail => 'Počítajú nahor, kým neskončíte';

  @override
  String get focusPresets => 'Vaše rytmy';

  @override
  String get focusPresetName => 'Uložiť tento rytmus ako…';

  @override
  String get focusAutoStart => 'Pokračovať samo';

  @override
  String get focusAutoStartDetail =>
      'Prestávky a kolá na seba nadväzujú bez ťuknutia, kým je Vaelo otvorené';

  @override
  String get focusKeepAwake => 'Nechať obrazovku zapnutú';

  @override
  String get focusKeepAwakeDetail => 'Kým časovač beží na obrazovke';

  @override
  String get focusTask => 'Pracujete na';

  @override
  String get focusTaskNone => 'Nič konkrétne';

  @override
  String get focusTaskPick => 'Na čom budete pracovať?';

  @override
  String get focusDoneTitle => 'Výborne';

  @override
  String focusDoneMessage(String time) {
    return '$time plnej pozornosti.';
  }

  @override
  String get focusBreakDoneTitle => 'Je to lepšie?';

  @override
  String get focusBreakDoneMessage => 'Prestávka sa skončila. Začnite, keď budete chcieť.';

  @override
  String get focusStartShortBreak => 'Začať krátku prestávku';

  @override
  String get focusStartLongBreak => 'Začať dlhú prestávku';

  @override
  String get focusStartNext => 'Začať ďalšie kolo';

  @override
  String get focusLeave => 'Zatiaľ stačí';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Tento týždeň';

  @override
  String get focusGoalLine => 'Cieľ';

  @override
  String get focusHistory => 'História blokov';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blokov',
      many: '$count bloku',
      few: '$count bloky',
      one: '$count blok',
      zero: 'Žiadne bloky',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Pridať blok';

  @override
  String get focusSessionEdit => 'Upraviť blok';

  @override
  String get focusSessionLength => 'Čas sústredenia';

  @override
  String get focusSessionAhead => 'Tento blok by sa skončil v budúcnosti';

  @override
  String get focusAverage => 'Priemer na aktívny deň';

  @override
  String get focusBestDay => 'Najlepší deň';

  @override
  String get focusSessionFull => 'Dokončené';

  @override
  String get focusSessionPart => 'Ukončené skôr';

  @override
  String get focusDeleteTitle => 'Odstrániť tento blok?';

  @override
  String get focusDeleteMessage => 'Jeho čas a XP sa odstránia.';

  @override
  String get focusEmptyTitle => 'Priestor na myšlienky';

  @override
  String get focusEmptyMessage => 'Vyberte jednu vec, spustite časovač a zvyšok nech počká.';

  @override
  String get focusExactTitle => 'Nech časovač zazvoní načas';

  @override
  String get focusExactMessage =>
      'Android môže záverečný signál oneskoriť, ak Vaelo nesmie nastavovať presné budíky.';

  @override
  String get focusExactAllow => 'Povoliť';

  @override
  String get focusMinimize => 'Minimalizovať';

  @override
  String get journalTitle => 'Denník';

  @override
  String get journalToday => 'Aký bol dnešok?';

  @override
  String get journalWrite => 'Napísať dnešný zápis';

  @override
  String get journalContinue => 'Pokračovať v dnešnom zápise';

  @override
  String get journalSearch => 'Hľadať v zápisoch';

  @override
  String get journalMoodQuestion => 'Ako sa cítite?';

  @override
  String get journalMoodRough => 'Mizerne';

  @override
  String get journalMoodLow => 'Smutne';

  @override
  String get journalMoodSteady => 'Pokojne';

  @override
  String get journalMoodGood => 'Dobre';

  @override
  String get journalMoodRadiant => 'Skvele';

  @override
  String get journalHighlight => 'Najkrajšia chvíľa dňa';

  @override
  String get journalHighlightHint => 'Aj maličkosť sa počíta';

  @override
  String get journalRating => 'Aký bol deň celkovo?';

  @override
  String journalRatingValue(String rating) {
    return '$rating z 10';
  }

  @override
  String get journalQuestions => 'Tri otázky';

  @override
  String get journalOwnQuestions => 'Vaše vlastné otázky';

  @override
  String get journalOwnIntro => 'Denník sa ich pýta každý deň.';

  @override
  String get journalQuestionNew => 'Nová otázka';

  @override
  String get journalQuestionEdit => 'Upraviť otázku';

  @override
  String get journalQuestionHint => 'Napríklad: Čo ma rozosmialo?';

  @override
  String get journalQuestionDrop => 'Prestať sa pýtať';

  @override
  String get journalQuestionsAside => 'Už sa nepýta';

  @override
  String get journalQuestionAgain => 'Pýtať sa znova';

  @override
  String get journalVaeloQuestions => 'Otázky od Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Tri každý deň, vždy iné';

  @override
  String get journalAnswerHint => 'Vaša odpoveď';

  @override
  String get journalReflection => 'Máte na srdci ešte niečo?';

  @override
  String get journalReflectionHint => 'Píšte voľne. Zostane to vo vašom zariadení.';

  @override
  String get journalPromptGrateful => 'Za čo ste dnes vďační?';

  @override
  String get journalPromptLearned => 'Čo ste sa dnes naučili?';

  @override
  String get journalPromptProud => 'Na čo ste dnes hrdí?';

  @override
  String get journalPromptChallenge => 'Čo bolo ťažké a ako ste si s tým poradili?';

  @override
  String get journalPromptEnergy => 'Čo vám dodalo energiu a čo vám ju vzalo?';

  @override
  String get journalPromptKindness => 'Kto bol k vám láskavý alebo komu ste pomohli?';

  @override
  String get journalPromptDifferently => 'Čo by ste urobili inak?';

  @override
  String get journalPromptLookingForward => 'Na čo sa tešíte?';

  @override
  String get journalPromptLetGo => 'Čo môžete dnes večer pustiť z hlavy?';

  @override
  String get journalEmptyTitle => 'Váš príbeh sa začína tu';

  @override
  String get journalEmptyMessage =>
      'Pár úprimných riadkov denne. Zašifrované a iba v tomto zariadení.';

  @override
  String get journalEntries => 'Zápisy';

  @override
  String get journalMonthEmpty => 'V tomto mesiaci nie sú zápisy.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dní v rade',
      many: '$days dňa v rade',
      few: '$days dni v rade',
      one: '$days deň v rade',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Odstrániť tento zápis?';

  @override
  String get journalNoWords => 'Iba nálada';

  @override
  String get journalPrivate => 'Súkromné. Nikdy neopustí toto zariadenie.';

  @override
  String get journalFuture => 'Tento deň ešte neprišiel.';

  @override
  String get reviewTitle => 'Obzretie za týždňom';

  @override
  String get reviewScore => 'Skóre týždňa';

  @override
  String reviewScoreUp(String points) {
    return 'O $points bodov viac ako týždeň predtým';
  }

  @override
  String reviewScoreDown(String points) {
    return 'O $points bodov menej ako týždeň predtým';
  }

  @override
  String get reviewScoreSame => 'Rovnako ako týždeň predtým';

  @override
  String get reviewScoreNone =>
      'Zatiaľ málo dát. Skóre sa objaví, keď začnete plánovať, odškrtávať alebo sa sústrediť.';

  @override
  String get reviewCompleted => 'Hotové';

  @override
  String get reviewPostponed => 'Odložené';

  @override
  String get reviewHabitRate => 'Návyky';

  @override
  String get reviewFocusTime => 'Čas sústredenia';

  @override
  String get reviewCompletedTasks => 'Čo sa podarilo';

  @override
  String get reviewPostponedTasks => 'Čo sa posunulo';

  @override
  String get reviewNoCompleted => 'Tento týždeň nebola dokončená žiadna úloha.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'a $count ďalších',
      many: 'a $count ďalšieho',
      few: 'a $count ďalšie',
      one: 'a $count ďalšia',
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
  String get reviewGoals => 'Ciele v pohybe';

  @override
  String reviewGoalChange(String before, String after) {
    return 'Z $before na $after';
  }

  @override
  String get reviewNoGoals => 'Tento týždeň sa žiadny cieľ nepohol.';

  @override
  String get reviewMoney => 'Peniaze';

  @override
  String get reviewMoneyNet => 'Zostalo';

  @override
  String get reviewMood => 'Priemerná nálada';

  @override
  String get reviewNotes => 'Vaše poznámky';

  @override
  String get reviewWins => 'Čo sa podarilo?';

  @override
  String get reviewWinsHint => 'Úspechy, veľké aj malé';

  @override
  String get reviewLessons => 'Čo si odnášate?';

  @override
  String get reviewLessonsHint => 'Čo zachovať, zmeniť alebo prestať robiť';

  @override
  String get reviewIntentions => 'Predsavzatia na tento týždeň';

  @override
  String get reviewNextIntentions => 'Nastaviť na budúci týždeň';

  @override
  String get reviewIntentionHint => 'Jedna vec, na ktorej záleží';

  @override
  String get reviewIntentionRemove => 'Odobrať predsavzatie';

  @override
  String get reviewIntention => 'Predsavzatie';

  @override
  String get reviewNoIntentions => 'Na tento týždeň nič nie je.';

  @override
  String get achTitle => 'Úspechy';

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
    return '$xp XP do úrovne $level';
  }

  @override
  String get achBadges => 'Odznaky';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked z $total';
  }

  @override
  String get achGroupTasks => 'Hotové veci';

  @override
  String get achGroupHabits => 'Návyky';

  @override
  String get achGroupFocus => 'Sústredenie';

  @override
  String get achGroupGoals => 'Ciele';

  @override
  String get achGroupReflection => 'Zamyslenie';

  @override
  String get achGroupConsistency => 'Vytrvalosť';

  @override
  String achProgress(String value, String target) {
    return '$value z $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Získané: $day';
  }

  @override
  String get achLocked => 'Zatiaľ nezískané';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Svety farieb';

  @override
  String get achRewardsMessage => 'Nové úrovne odomykajú nové farby pre celú aplikáciu.';

  @override
  String achRewardLocked(String level) {
    return 'Od úrovne $level';
  }

  @override
  String get achRewardApplied => 'Používa sa';

  @override
  String get achHistory => 'História XP';

  @override
  String get achHistoryEmpty => 'XP sa tu objaví, hneď ako niečo dokončíte.';

  @override
  String get achXpWeek => 'XP za posledných 7 dní';

  @override
  String get achSourceTask => 'Úloha dokončená';

  @override
  String get achSourceHabit => 'Návyk splnený';

  @override
  String get achSourceFocus => 'Blok sústredenia';

  @override
  String get achSourceGoal => 'Cieľ splnený';

  @override
  String get achSourceMilestone => 'Etapa splnená';

  @override
  String get achSourceJournal => 'Zápis v denníku';

  @override
  String get achSourceReview => 'Obzretie za týždňom';

  @override
  String get achSourceAchievement => 'Odznak získaný';

  @override
  String get achUnlockedTitle => 'Odznak získaný';

  @override
  String achLevelUpTitle(String level) {
    return 'Úroveň $level';
  }

  @override
  String get achLevelUpMessage => 'Vašu vytrvalú prácu je vidieť.';

  @override
  String achLevelUpReward(String name) {
    return '$name: nové vo Svetoch farieb.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Získali ste $count odznakov',
      many: 'Získali ste $count odznaku',
      few: 'Získali ste $count odznaky',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Nezaháľali ste. Všetky nájdete v Úspechoch.';

  @override
  String get achContinue => 'Pokračovať';

  @override
  String get achView => 'Zobraziť všetko';

  @override
  String get auraDawn => 'Úsvit';

  @override
  String get auraTide => 'Príliv';

  @override
  String get auraPolar => 'Polárna žiara';

  @override
  String get auraRosewood => 'Palisander';

  @override
  String get auraMeadow => 'Lúka';

  @override
  String get auraTwilight => 'Súmrak';

  @override
  String get auraSolar => 'Slnko';

  @override
  String get badgeFirstStep => 'Prvý krok';

  @override
  String get badgeFirstStepInfo => 'Dokončite prvú úlohu';

  @override
  String get badgeSteadyHands => 'Pevná ruka';

  @override
  String get badgeSteadyHandsInfo => 'Dokončite 25 úloh';

  @override
  String get badgeCentury => 'Stovka';

  @override
  String get badgeCenturyInfo => 'Dokončite 100 úloh';

  @override
  String get badgeUnstoppable => 'Na nezastavenie';

  @override
  String get badgeUnstoppableInfo => 'Dokončite 500 úloh';

  @override
  String get badgeEyeOnTheBall => 'Oči na cieli';

  @override
  String get badgeEyeOnTheBallInfo => 'Dokončite 20 úloh s vysokou prioritou';

  @override
  String get badgeThreeInARow => 'Tri v rade';

  @override
  String get badgeThreeInARowInfo => 'Dokončite úlohu 3 dni v rade';

  @override
  String get badgeWeekOfWins => 'Týždeň výhier';

  @override
  String get badgeWeekOfWinsInfo => 'Dokončite úlohu 7 dní v rade';

  @override
  String get badgeMonthOfWins => 'Mesiac výhier';

  @override
  String get badgeMonthOfWinsInfo => 'Dokončite úlohu 30 dní v rade';

  @override
  String get badgeSeedPlanted => 'Zasiate semienko';

  @override
  String get badgeSeedPlantedInfo => 'Prvýkrát odškrtnite návyk';

  @override
  String get badgeWeekStreak => 'Rytmus';

  @override
  String get badgeWeekStreakInfo => 'Dosiahnite pri návyku sériu 7';

  @override
  String get badgeTakingRoot => 'Zapúšťa korene';

  @override
  String get badgeTakingRootInfo => 'Dosiahnite pri návyku sériu 21';

  @override
  String get badgeSecondNature => 'Druhá prirodzenosť';

  @override
  String get badgeSecondNatureInfo => 'Dosiahnite pri návyku sériu 66';

  @override
  String get badgeHundredCheckIns => 'Stokrát';

  @override
  String get badgeHundredCheckInsInfo => 'Odškrtnite návyky 100-krát';

  @override
  String get badgeDeepBreath => 'Hlboký nádych';

  @override
  String get badgeDeepBreathInfo => 'Dokončite prvý blok sústredenia';

  @override
  String get badgeInTheZone => 'Vo svojom živle';

  @override
  String get badgeInTheZoneInfo => 'Sústreďte sa 2 hodiny počas jedného dňa';

  @override
  String get badgeTenHours => 'Desať hodín v hĺbke';

  @override
  String get badgeTenHoursInfo => 'Sústreďte sa spolu 10 hodín';

  @override
  String get badgeFiftyHours => 'Majstrovstvo ticha';

  @override
  String get badgeFiftyHoursInfo => 'Sústreďte sa spolu 50 hodín';

  @override
  String get badgeFirstMilestone => 'Na mape';

  @override
  String get badgeFirstMilestoneInfo => 'Dosiahnite prvú etapu';

  @override
  String get badgeSummit => 'Vrchol';

  @override
  String get badgeSummitInfo => 'Splňte cieľ';

  @override
  String get badgeMountainRange => 'Pohorie';

  @override
  String get badgeMountainRangeInfo => 'Splňte 5 cieľov';

  @override
  String get badgeDearDiary => 'Milý denníček';

  @override
  String get badgeDearDiaryInfo => 'Napíšte prvý zápis do denníka';

  @override
  String get badgeHonestWeek => 'Úprimný týždeň';

  @override
  String get badgeHonestWeekInfo => 'Píšte si denník 7 dní v rade';

  @override
  String get badgePenInHand => 'S perom v ruke';

  @override
  String get badgePenInHandInfo => 'Napíšte 25 poznámok';

  @override
  String get badgeLookingBack => 'Pohľad späť';

  @override
  String get badgeLookingBackInfo => 'Napíšte prvé obzretie za týždňom';

  @override
  String get badgeFourSundays => 'Štyri nedele';

  @override
  String get badgeFourSundaysInfo => 'Napíšte 4 obzretia za týždňom';

  @override
  String get badgeLevelFive => 'Na vzostupe';

  @override
  String get badgeLevelFiveInfo => 'Dosiahnite úroveň 5';

  @override
  String get badgeLevelTen => 'Pravé poludnie';

  @override
  String get badgeLevelTenInfo => 'Dosiahnite úroveň 10';

  @override
  String get badgeSaveTheDate => 'Dátum v diári';

  @override
  String get badgeSaveTheDateInfo => 'Pridajte do kalendára prvú udalosť';

  @override
  String get badgeWellPlanned => 'Dobre naplánované';

  @override
  String get badgeWellPlannedInfo => 'Pridajte do kalendára 25 udalostí';

  @override
  String get badgeEveryCoin => 'Každý cent sa počíta';

  @override
  String get badgeEveryCoinInfo => 'Zapíšte prvý príjem alebo výdavok';

  @override
  String get badgeClearView => 'Jasný prehľad';

  @override
  String get badgeClearViewInfo => 'Zapíšte príjmy alebo výdavky v 30 rôznych dňoch';

  @override
  String get badgeInThePlus => 'V pluse';

  @override
  String get badgeInThePlusInfo => 'Ukončite mesiac s vyššími príjmami ako výdavkami';

  @override
  String get timelineTitle => 'Línia života';

  @override
  String get timelineTasks => 'Úlohy';

  @override
  String get timelineHabits => 'Návyky';

  @override
  String get timelineGoals => 'Ciele';

  @override
  String get timelineFocus => 'Sústredenie';

  @override
  String get timelineJournal => 'Denník';

  @override
  String get timelineNotes => 'Poznámky';

  @override
  String get timelineMoney => 'Peniaze';

  @override
  String get timelineBadges => 'Odznaky';

  @override
  String get timelineTaskDone => 'Dokončená úloha';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Dosiahnutá séria $days dní',
      many: 'Dosiahnutá séria $days dňa',
      few: 'Dosiahnutá séria $days dní',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Dosiahnutá etapa';

  @override
  String get timelineGoal => 'Splnený cieľ';

  @override
  String timelineFocused(String time) {
    return 'Sústredenie: $time';
  }

  @override
  String get timelineJournalWritten => 'Zápis v denníku';

  @override
  String get timelineNoteWritten => 'Napísaná poznámka';

  @override
  String get timelineEvent => 'Udalosť';

  @override
  String get timelineReview => 'Obzretie za týždňom';

  @override
  String timelineMoneyIn(String amount) {
    return 'Prijaté $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Minuté $amount';
  }

  @override
  String get timelineBadge => 'Získaný odznak';

  @override
  String get timelineEmptyTitle => 'Vaša línia sa začína dnes';

  @override
  String get timelineEmptyMessage => 'Tu sa stretávajú hotové úlohy, série, poznámky a etapy.';

  @override
  String get timelineAllTime => 'Celý čas';

  @override
  String get statsTitle => 'Štatistiky';

  @override
  String get statsDay => 'Deň';

  @override
  String get statsWeek => 'Týždeň';

  @override
  String get statsMonth => 'Mesiac';

  @override
  String get statsYear => 'Rok';

  @override
  String statsYearTitle(String year) {
    return 'Váš rok $year';
  }

  @override
  String get statsYearBest => 'Najsilnejší mesiac';

  @override
  String get statsYearHabit => 'Najvernejší návyk';

  @override
  String get statsScore => 'Produktivita';

  @override
  String get statsScoreInfo => 'Ako skóre funguje';

  @override
  String get statsScoreExplain =>
      'Skóre váži dokončené úlohy (40), splnené návyky (30), sústredenie voči vášmu cieľu (20) a dni s denníkom (10). Čo nepoužívate, sa nepočíta, takže skóre nikdy neznižuje.';

  @override
  String get statsNoData => 'V tomto období nič nie je';

  @override
  String get statsNoDataMessage =>
      'Naplánujte úlohu, odškrtnite návyk alebo sa chvíľu sústreďte.';

  @override
  String get statsGrowth => 'Rast v čase';

  @override
  String get statsTasks => 'Úlohy';

  @override
  String get statsTaskRate => 'Podiel dokončených';

  @override
  String get statsTasksDone => 'Dokončené za deň';

  @override
  String get statsTasksDoneMonth => 'Dokončené za mesiac';

  @override
  String statsDoneOf(String done, String total) {
    return 'Hotovo $done z $total';
  }

  @override
  String get statsHabits => 'Návyky';

  @override
  String get statsHabitRate => 'Úspešnosť';

  @override
  String statsHabitDone(String done, String expected) {
    return 'Splnené $done z $expected';
  }

  @override
  String get statsFocus => 'Sústredenie';

  @override
  String get statsFocusPerDay => 'Sústredenie za deň';

  @override
  String get statsFocusPerMonth => 'Sústredenie za mesiac';

  @override
  String get statsGoals => 'Pokrok cieľov';

  @override
  String get statsMoney => 'Peniaze';

  @override
  String get statsMoneyPerDay => 'Výdavky za deň';

  @override
  String get statsMood => 'Nálada';

  @override
  String get statsPrevious => 'Predchádzajúce obdobie';

  @override
  String get statsNext => 'Ďalšie obdobie';

  @override
  String statsPoints(String points) {
    return '$points b.';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points oproti predchádzajúcemu obdobiu';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points oproti predchádzajúcemu obdobiu';
  }

  @override
  String get statsVersusSame => 'Bez zmeny oproti predchádzajúcemu obdobiu';

  @override
  String get dashMorning => 'Dobré ráno';

  @override
  String get dashAfternoon => 'Dobré popoludnie';

  @override
  String get dashEvening => 'Dobrý večer';

  @override
  String get dashNight => 'Dobrú noc';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'z dneška hotovo';

  @override
  String get dashNothingPlanned => 'Zatiaľ nič v pláne';

  @override
  String get dashClear => 'Na dnes je všetko hotové';

  @override
  String get dashArcLabel => 'Dnešný pokrok';

  @override
  String get dashAgenda => 'Čo bude ďalej';

  @override
  String get dashAgendaEmpty => 'Váš deň je voľný. Pridajte to najdôležitejšie.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count priorít',
      many: '$count priority',
      few: '$count priority',
      one: '$count priorita',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Čoskoro';

  @override
  String get dashOverdue => 'Po termíne';

  @override
  String get dashOverdueMove => 'Presunúť všetko na dnes';

  @override
  String get dashOverdueMoved => 'Presunuté na dnes';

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
      other: 'Včera vynechaných $count návykov',
      many: 'Včera vynechané $count návyku',
      few: 'Včera vynechané $count návyky',
      one: 'Včera vynechaný $count návyk',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Začnite jedným malým návykom.';

  @override
  String get dashGoals => 'Ciele';

  @override
  String get dashGoalsEmpty => 'Čo by ste chceli dosiahnuť?';

  @override
  String get dashFocus => 'Sústredenie dnes';

  @override
  String get dashFocusStart => 'Začať';

  @override
  String get dashMoney => 'Peniaze tento mesiac';

  @override
  String dashMoneySpent(String month) {
    return 'výdavky $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Zapíšte prvý výdavok $month.';
  }

  @override
  String get dashMood => 'Ako sa máte?';

  @override
  String get dashReviewReady => 'Obzretie za týždňom je pripravené';

  @override
  String get dashReviewReadyMessage => 'Pozrite sa, aký bol týždeň, a pripravte ďalší.';

  @override
  String get dashIntentions => 'Predsavzatia na tento týždeň';

  @override
  String get dashIntentionsEmpty => 'Vyberte, na čom tento týždeň záleží.';

  @override
  String get dashSpark => 'Myšlienka na dnes';

  @override
  String get dashMemories => 'V tento deň';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pred $count mesiacmi',
      many: 'Pred $count mesiacmi',
      few: 'Pred $count mesiacmi',
      one: 'Pred 1 mesiacom',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pred $count rokmi',
      many: 'Pred $count rokmi',
      few: 'Pred $count rokmi',
      one: 'Pred 1 rokom',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Prispôsobiť Dnes';

  @override
  String get dashCustomizeMessage => 'Potiahnutím zmeníte poradie. Čo nepotrebujete, vypnite.';

  @override
  String get dashQuickTask => 'Úloha';

  @override
  String get dashQuickHabit => 'Návyk';

  @override
  String get dashQuickGoal => 'Cieľ';

  @override
  String get dashQuickNote => 'Poznámka';

  @override
  String get dashQuickExpense => 'Výdavok';

  @override
  String get dashQuickIncome => 'Príjem';

  @override
  String get dashQuickEvent => 'Udalosť';

  @override
  String get dashQuickFocus => 'Sústredenie';

  @override
  String get dashQuickJournal => 'Denník';

  @override
  String get dashCreateTitle => 'Čo máte na mysli?';

  @override
  String get shareTitle => 'Čo z toho má byť?';

  @override
  String get shareUnknown => 'Vaelo nevie otvoriť tento súbor.';

  @override
  String get spark1 => 'Jedna dokončená vec je viac ako päť začatých.';

  @override
  String get spark2 => 'Malé kroky, robené každý deň, sa zmenia na vzdialenosť.';

  @override
  String get spark3 => 'Začnite skôr, než sa budete cítiť pripravení.';

  @override
  String get spark4 => 'Oddych je súčasť práce, nie prestávka od nej.';

  @override
  String get spark5 => 'To ťažké urobte, kým je deň mladý.';

  @override
  String get spark6 => 'Čo opakujete, tým sa stávate.';

  @override
  String get spark7 => 'Nechajte v dni trochu miesta pre šťastie.';

  @override
  String get spark8 => 'Pokrok má rád spoločnosť. Spojte návyk s niečím, čo už robíte.';

  @override
  String get spark9 => 'Jasný plán je druh pokoja.';

  @override
  String get spark10 => 'Nemusíte urobiť všetko. Stačí tá ďalšia vec.';

  @override
  String get spark11 => 'Pozornosť je najvzácnejší dar. Venujte ju jednej veci.';

  @override
  String get spark12 => 'Včerajšok je lekcia, nie rozsudok.';

  @override
  String get spark13 => 'Nech je ľahké začať a ťažké vynechať.';

  @override
  String get spark14 => 'Povedzte raz nie a poviete áno niečomu lepšiemu.';

  @override
  String get spark15 => 'Pomaly znamená plynulo a plynulo príde do cieľa.';

  @override
  String get spark16 => 'Oslavujte obyčajné dni. Nesú všetky ostatné.';

  @override
  String get spark17 => 'Ak to trvá dve minúty, nech sú to dve minúty teraz.';

  @override
  String get spark18 => 'Slnko vychádza potichu. Dobrá práca tiež.';

  @override
  String get spark19 => 'Dokončite deň a nechajte ho tak.';

  @override
  String get spark20 => 'Zvedavosť vás dovedie ďalej ako tlak.';

  @override
  String get spark21 => 'Zapíšte si to a hlava to bude môcť pustiť.';

  @override
  String get hubTitle => 'Priestory';

  @override
  String get hubPlan => 'Plánovať';

  @override
  String get hubReflect => 'Premýšľať';

  @override
  String get hubGrow => 'Rásť';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count udalostí dnes',
      many: '$count udalosti dnes',
      few: '$count udalosti dnes',
      one: '$count udalosť dnes',
      zero: 'Dnes žiadne udalosti',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktívnych cieľov',
      many: '$count aktívneho cieľa',
      few: '$count aktívne ciele',
      one: '$count aktívny cieľ',
      zero: 'Žiadne aktívne ciele',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poznámok',
      many: '$count poznámky',
      few: '$count poznámky',
      one: '$count poznámka',
      zero: 'Zatiaľ bez poznámok',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return 'Tento mesiac minuté $amount';
  }

  @override
  String hubFocus(String time) {
    return 'Dnes $time';
  }

  @override
  String get hubFocusRunning => 'Blok beží';

  @override
  String get hubJournalToday => 'Dnes zapísané';

  @override
  String get hubJournalOpen => 'Dnes zatiaľ nič';

  @override
  String hubReview(String day) {
    return 'Týždeň od $day';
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
  String get hubStatistics => 'Prehľady a rast';

  @override
  String get hubSettings => 'Vzhľad, pripomienky, záloha';

  @override
  String get settingsTitle => 'Nastavenia';

  @override
  String get settingsName => 'Vaše meno';

  @override
  String get settingsNameHint => 'Ako vás Vaelo pozdraví';

  @override
  String get settingsNameNone => 'Nenastavené';

  @override
  String get settingsAppearance => 'Vzhľad';

  @override
  String get settingsThemeSystem => 'Systém';

  @override
  String get settingsThemeLight => 'Svetlý';

  @override
  String get settingsThemeDark => 'Tmavý';

  @override
  String get settingsPureBlack => 'Čisto čierna';

  @override
  String get settingsPureBlackDetail => 'Šetrí batériu na displejoch OLED';

  @override
  String get settingsReducedEffects => 'Obmedziť efekty';

  @override
  String get settingsReducedEffectsDetail =>
      'Menej rozostrenia a pohybu, plynulejšie na starších telefónoch';

  @override
  String get settingsCelebrations => 'Oslavy';

  @override
  String get settingsCelebrationsDetail => 'Ukáže správu pri každej novej úrovni a odznaku';

  @override
  String get settingsRegion => 'Jazyk a oblasť';

  @override
  String get settingsLanguage => 'Jazyk';

  @override
  String get settingsLanguageName => 'Slovenčina';

  @override
  String get settingsLanguageSystem => 'Podľa zariadenia';

  @override
  String get settingsCurrency => 'Mena';

  @override
  String get settingsCurrencyDetail => 'Zmení symbol, sumy zostanú rovnaké';

  @override
  String get settingsOrganize => 'Usporiadanie';

  @override
  String get settingsNotifications => 'Upozornenia';

  @override
  String get settingsNotificationsOn => 'Zapnuté';

  @override
  String get settingsNotificationsOff => 'Vypnuté';

  @override
  String get settingsData => 'Dáta a záloha';

  @override
  String get settingsAbout => 'O aplikácii Vaelo';

  @override
  String get settingsMore => 'Ďalšie';

  @override
  String get settingsFirstWeekday => 'Týždeň sa začína';

  @override
  String get settingsDayHours => 'Môj deň';

  @override
  String get settingsDayHoursDetail => 'Oblúk na stránke Dnes vedie od prvého času k druhému.';

  @override
  String get settingsSwipeRight => 'Potiahnutie úlohy doprava';

  @override
  String get settingsSwipeLeft => 'Potiahnutie úlohy doľava';

  @override
  String get settingsDayStart => 'Môj deň sa začína o';

  @override
  String get settingsDayEnd => 'Môj deň sa končí o';

  @override
  String get settingsLock => 'Zámok aplikácie';

  @override
  String get settingsLockDetail => 'Otvorí sa odtlačkom prsta, tvárou alebo PIN-om telefónu';

  @override
  String get settingsLockMissing => 'Najprv si v telefóne nastavte zámku obrazovky.';

  @override
  String get settingsLockAfter => 'Zamknúť po';

  @override
  String get settingsHideButtons => 'Pripomienky bez tlačidiel';

  @override
  String get settingsHideButtonsDetail =>
      'Kto neotvorí aplikáciu, nemôže nič odškrtnúť ani odložiť.';

  @override
  String get settingsLockAtOnce => 'Okamžite';

  @override
  String get settingsHide => 'Skryť v nedávnych aplikáciách';

  @override
  String get settingsHideDetail =>
      'Ukáže tam prázdnu kartu. V Androide 12 a staršom to blokuje aj snímky obrazovky.';

  @override
  String get settingsHideTitles => 'Skryť názvy v pripomienkach a widgetoch';

  @override
  String get settingsHideTitlesDetail => 'Povedia len, že na niečo prišiel čas, nie na čo.';

  @override
  String get settingsPromise => 'Ako sú vaše dáta chránené';

  @override
  String get notifTitle => 'Upozornenia';

  @override
  String get notifBlockedTitle => 'Upozornenia sú vypnuté';

  @override
  String get notifBlockedMessage =>
      'Android teraz aplikácii Vaelo nedovoľuje posielať upozornenia.';

  @override
  String get notifAllow => 'Povoliť';

  @override
  String get notifTopics => 'Pripomínať mi';

  @override
  String get notifTopicTasks => 'Úlohy';

  @override
  String get notifTopicHabits => 'Návyky';

  @override
  String get notifTopicEvents => 'Udalosti';

  @override
  String get notifTopicSubscriptions => 'Obnovenia predplatného';

  @override
  String get notifTopicFocus => 'Bloky sústredenia a prestávky';

  @override
  String get notifTopicBudgets => 'Rozpočty, ktoré sa míňajú';

  @override
  String get notifTopicGoals => 'Ciele a etapy';

  @override
  String get notifSummary => 'Prehľad dňa';

  @override
  String get notifSummaryDetail => 'Čo je v pláne, každý deň v tomto čase';

  @override
  String get notifSnooze => 'Odložiť o';

  @override
  String get notifSnoozeDetail => 'Keď odložíte pripomienku';

  @override
  String get notifAllDay => 'Čas pre celodenné položky';

  @override
  String get notifAllDayDetail => 'Úlohy a udalosti bez času a obnovenia';

  @override
  String get notifExact => 'Presný čas';

  @override
  String get notifExactOn => 'Pripomienky zvonia na minútu presne';

  @override
  String get notifExactOff => 'Android môže pripomienky o pár minút oneskoriť';

  @override
  String get notifLocal =>
      'Každá pripomienka vzniká v tomto zariadení. Cez internet sa nič neposiela.';

  @override
  String get notifJournalDetail => 'Každý deň, ak ste ešte nepísali';

  @override
  String get notifReviewDetail => 'V posledný deň týždňa';

  @override
  String get notifBackupDetail => '30 dní po poslednej';

  @override
  String get dataTitle => 'Dáta a záloha';

  @override
  String get dataBackup => 'Záloha';

  @override
  String get dataBackupCreate => 'Vytvoriť zálohu';

  @override
  String get dataBackupPlain => 'Bez hesla môže súbor prečítať každý, kto ho má.';

  @override
  String get dataBackupSaved => 'Záloha uložená';

  @override
  String get dataRestore => 'Obnoviť zálohu';

  @override
  String get dataRestoreDetail => 'Nahradí to, čo je v tomto zariadení';

  @override
  String get dataRestoreParts => 'Čo sa má vrátiť?';

  @override
  String get dataRestoreTitle => 'Obnoviť túto zálohu?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Záloha z $date ($rows). Všetko, čo je teraz vo Vaelo, sa nahradí.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Čo má záloha z $date pre tieto časti, nahradí to, čo tam je teraz: $parts. Všetko ostatné zostane, ako je.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count záznamov',
      many: '$count záznamu',
      few: '$count záznamy',
      one: '$count záznam',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Obnoviť';

  @override
  String get dataRestored => 'Záloha obnovená';

  @override
  String get dataExport => 'Export';

  @override
  String get dataExportDetail => 'Súbory CSV pre tabuľky';

  @override
  String get dataExportTasks => 'Úlohy';

  @override
  String get dataExportHabits => 'Záznamy návykov';

  @override
  String get dataExportMoney => 'Peňažné záznamy';

  @override
  String get dataExportFocus => 'Bloky sústredenia';

  @override
  String get dataExportSaved => 'Súbor uložený';

  @override
  String get dataExportPages => 'Súbory PDF alebo textové';

  @override
  String get dataExportNotesPhotos =>
      'Bez fotiek. Jednotlivú poznámku možno uložiť aj s jej fotkami.';

  @override
  String get exportFormat => 'Uložiť ako';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Vyzerá dobre na papieri aj na každej obrazovke';

  @override
  String get exportText => 'Textový súbor';

  @override
  String get exportTextDetail => 'Iba slová, otvorí sa všade';

  @override
  String get exportNothing => 'Zatiaľ nie je čo uložiť.';

  @override
  String get calendarFileExport => 'Exportovať kalendár';

  @override
  String get calendarFileExportDetail => 'Udalosti a otvorené úlohy pre iné kalendáre (.ics)';

  @override
  String get calendarFileImport => 'Importovať kalendár';

  @override
  String get calendarFileImportDetail => 'Pridá udalosti a úlohy zo súboru .ics';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pridať $count položiek?',
      many: 'Pridať $count položky?',
      few: 'Pridať $count položky?',
      one: 'Pridať $count položku?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Čo už vo Vaelo je, zostane, ako je.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položiek tu už je a vynechá sa.',
      many: '$count položky tu už je a vynechá sa.',
      few: '$count položky tu už sú a vynechajú sa.',
      one: '$count položka tu už je a vynechá sa.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count položiek sa opakuje spôsobom, ktorý Vaelo nepozná. Pridajú sa iba ich prvé dátumy.',
      many:
          '$count položky sa opakuje spôsobom, ktorý Vaelo nepozná. Pridajú sa iba prvé dátumy.',
      few:
          '$count položky sa opakujú spôsobom, ktorý Vaelo nepozná. Pridajú sa iba ich prvé dátumy.',
      one:
          '$count položka sa opakuje spôsobom, ktorý Vaelo nepozná. Pridá sa iba jej prvý dátum.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položiek pridaných',
      many: '$count položky pridané',
      few: '$count položky pridané',
      one: '$count položka pridaná',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'V tomto súbore nie je nič nové.';

  @override
  String get calendarFileError => 'Tento súbor nie je kalendár.';

  @override
  String get dataReset => 'Začať odznova';

  @override
  String get dataResetAction => 'Odstrániť všetky dáta';

  @override
  String get dataResetDetail => 'Vymaže všetky úlohy, poznámky, záznamy aj nastavenia';

  @override
  String get dataResetTitle => 'Odstrániť všetko?';

  @override
  String get dataResetMessage =>
      'Všetky dáta vo Vaelo sa z tohto zariadenia natrvalo odstránia. Ak ich ešte môžete potrebovať, najprv vytvorte zálohu.';

  @override
  String get dataResetAgainTitle => 'Naozaj?';

  @override
  String get dataResetAgainMessage => 'Toto je posledný krok. Nedá sa vrátiť späť.';

  @override
  String get dataResetConfirm => 'Odstrániť všetko';

  @override
  String get dataErrorNotJson => 'Tento súbor nie je záloha Vaelo.';

  @override
  String get dataErrorNewer =>
      'Táto záloha je z novšej verzie Vaelo. Najprv aplikáciu aktualizujte.';

  @override
  String get dataErrorCorrupted => 'Táto záloha je poškodená. Vaše súčasné dáta sa nezmenili.';

  @override
  String get dataErrorSave => 'Súbor sa nepodarilo uložiť.';

  @override
  String get dataErrorRead => 'Súbor sa nepodarilo prečítať.';

  @override
  String get dataErrorPassword => 'Toto heslo zálohu neotvorí.';

  @override
  String get dataErrorTooLarge => 'Tento súbor je pre Vaelo príliš veľký.';

  @override
  String get passwordField => 'Heslo';

  @override
  String get passwordRepeat => 'Zopakujte heslo';

  @override
  String get passwordShow => 'Zobraziť heslo';

  @override
  String get passwordHide => 'Skryť heslo';

  @override
  String passwordShort(int count) {
    return 'Použite aspoň $count znakov';
  }

  @override
  String get passwordDiffers => 'Heslá sa nezhodujú';

  @override
  String get dataBackupWithPassword => 'Uložiť s heslom';

  @override
  String get dataBackupWithout => 'Uložiť bez hesla';

  @override
  String get dataBackupPasswordNote =>
      'Záloha sa otvorí len týmto heslom. Nikto ho nedokáže obnoviť, preto si ho dobre uschovajte.';

  @override
  String get dataBackupNone => 'Zatiaľ žiadna záloha';

  @override
  String dataBackupLast(String date) {
    return 'Posledná záloha: $date';
  }

  @override
  String get autoBackup => 'Automatická záloha';

  @override
  String get autoBackupOff => 'Každý deň uloží kópiu do priečinka, ktorý vyberiete';

  @override
  String autoBackupOn(String folder) {
    return 'Každý deň do „$folder“. Uchovávajú sa kópie z posledných dní, týždňov a mesiacov.';
  }

  @override
  String get autoBackupFailed => 'Poslednú kópiu sa nepodarilo uložiť';

  @override
  String get autoBackupNow => 'Uložiť kópiu teraz';

  @override
  String get autoBackupChange => 'Zmeniť priečinok alebo heslo';

  @override
  String get autoBackupStop => 'Vypnúť';

  @override
  String get autoBackupStarted => 'Automatická záloha je zapnutá';

  @override
  String get autoBackupFolderError =>
      'Do tohto priečinka Vaelo nemôže nič uložiť. Vyberte prosím iný.';

  @override
  String get autoBackupToast =>
      'Automatickú zálohu sa nepodarilo uložiť. Skontrolujte prosím priečinok.';

  @override
  String get autoBackupLost =>
      'Automatické zálohovanie sa zastavilo. Nastavte ho prosím znova.';

  @override
  String get dataPasswordTitle => 'Táto záloha má heslo';

  @override
  String get dataPasswordOpen => 'Otvoriť';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Môžete to vrátiť späť počas $days dní.';
  }

  @override
  String get dataUndoRestore => 'Vrátiť posledné obnovenie';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Obnovené: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'To, čo bolo vo Vaelo pred obnovením, sa vráti a nahradí to, čo je tam teraz.';

  @override
  String get vaultAside => 'Dáta, ktoré sa nepodarilo otvoriť';

  @override
  String vaultAsideDetail(String day) {
    return 'Odložené: $day. Ťuknutím to skúsite znova.';
  }

  @override
  String get vaultAsideTitle => 'Vrátiť tieto dáta?';

  @override
  String get vaultAsideMessage => 'Nahradia všetko, čo je teraz vo Vaelo.';

  @override
  String get vaultAsideFailed => 'Tieto dáta sa stále nedajú otvoriť.';

  @override
  String get dataSamples => 'Odstrániť ukážky';

  @override
  String get dataSamplesDetail => 'Čo ste sami pridali alebo upravili, zostane';

  @override
  String get dataSamplesTitle => 'Odstrániť ukážky?';

  @override
  String get dataSamplesMessage =>
      'Všetky ukážky, ktoré ste neupravili, sa natrvalo odstránia aj s XP a odznakmi, ktoré priniesli. Vaše vlastné veci zostanú.';

  @override
  String get dataSamplesDone => 'Ukážky odstránené';

  @override
  String get searchHint => 'Hľadať všade';

  @override
  String get searchIdleTitle => 'Čo hľadáte?';

  @override
  String get searchIdleMessage =>
      'Úlohy, návyky, ciele, poznámky, udalosti, peniaze a denník na jednom mieste.';

  @override
  String get searchNothingMessage => 'Skúste iné alebo kratšie slovo.';

  @override
  String get searchRecent => 'Posledné hľadania';

  @override
  String get searchForget => 'Vymazať';

  @override
  String get widgetAllDone => 'Na dnes je všetko hotové';

  @override
  String get widgetFree => 'Nič v pláne';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vecí na spravenie',
      many: '$count veci na spravenie',
      few: '$count veci na spravenie',
      one: '1 vec na spravenie',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Otvorte Vaelo a pozrite si svoj deň';

  @override
  String get lockTitle => 'Vaelo je zamknuté';

  @override
  String get lockOpen => 'Odomknúť';

  @override
  String get lockReason => 'Odomknúť Vaelo';

  @override
  String get lockGone =>
      'Zámok aplikácie je vypnutý, pretože tento telefón už nemá zámku obrazovky.';

  @override
  String get trashToast => 'Odstránené';

  @override
  String get trashRestored => 'Obnovené';

  @override
  String get trashTitle => 'Nedávno odstránené';

  @override
  String trashNote(int days) {
    return 'Môžete to obnoviť počas $days dní v časti Dáta a záloha.';
  }

  @override
  String get trashDayTaken => 'Pre tento deň už záznam existuje. Najprv odstráňte ten.';

  @override
  String get trashEventGone =>
      'Udalosť, ku ktorej tento termín patrí, už neexistuje. Najprv obnovte ju.';

  @override
  String get trashEmptyAction => 'Vysypať';

  @override
  String get trashEmptyTitle => 'Nič tu nie je';

  @override
  String trashEmptyMessage(int days) {
    return 'Čo odstránite, zostane tu $days dní, kým to nezmizne natrvalo.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Odstránené: $day';
  }

  @override
  String get csvDate => 'Dátum';

  @override
  String get csvTitle => 'Názov';

  @override
  String get csvDone => 'Hotovo';

  @override
  String get csvDue => 'Termín';

  @override
  String get csvPriority => 'Priorita';

  @override
  String get csvCategory => 'Kategória';

  @override
  String get csvTags => 'Štítky';

  @override
  String get csvHabit => 'Návyk';

  @override
  String get csvCount => 'Počet';

  @override
  String get csvTarget => 'Cieľ';

  @override
  String get csvProgress => 'Pokrok v percentách';

  @override
  String get csvRating => 'Hodnotenie';

  @override
  String get csvText => 'Text';

  @override
  String get csvType => 'Typ';

  @override
  String get csvAmount => 'Suma';

  @override
  String get csvCurrency => 'Mena';

  @override
  String get csvDescription => 'Popis';

  @override
  String get csvStart => 'Začiatok';

  @override
  String get csvEnd => 'Koniec';

  @override
  String get csvMinutes => 'Minúty';

  @override
  String get csvTask => 'Úloha';

  @override
  String get csvYes => 'áno';

  @override
  String get csvNo => 'nie';

  @override
  String get aboutTitle => 'O aplikácii';

  @override
  String get aboutTagline => 'Váš deň v správnom svetle.';

  @override
  String aboutVersion(String version, String build) {
    return 'Verzia $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo spája úlohy, návyky, ciele, poznámky, peniaze a sústredenie na jednom pokojnom mieste. Funguje bez účtu a bez internetu.';

  @override
  String get aboutPrivacy => 'Súkromie';

  @override
  String get aboutLicenses => 'Licencie open source';

  @override
  String get errorsTitle => 'Zoznam chýb';

  @override
  String get errorsNote =>
      'Tento zoznam zostáva v telefóne. Uvádza len miesto v aplikácii, kde sa niečo pokazilo, a neobsahuje nič, čo ste napísali. Keď nahlásite problém, môžete ho uložiť a poslať spolu s ním.';

  @override
  String get errorsEmptyTitle => 'Žiadne chyby';

  @override
  String get errorsEmptyMessage => 'Keď sa niečo pokazí, zapíše sa to sem.';

  @override
  String get errorsClear => 'Vymazať zoznam';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licencií',
      many: '$count licencie',
      few: '$count licencie',
      one: '$count licencia',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Zadarmo a s otvoreným kódom pod licenciou MIT';

  @override
  String get creditsTitle => 'Autori';

  @override
  String get creditsRole => 'Vývoj';

  @override
  String creditsText(String name) {
    return 'Návrh a vývoj aplikácie Vaelo: $name.';
  }

  @override
  String get creditsOpen => 'Otvoriť profil na GitHube';

  @override
  String get creditsFailed => 'Odkaz nedokázala otvoriť žiadna aplikácia.';

  @override
  String get privacyTitle => 'Súkromie';

  @override
  String get privacyIntro => 'Vaelo je postavené tak, aby váš život zostal váš.';

  @override
  String get privacyLocalTitle => 'Všetko zostáva tu';

  @override
  String get privacyLocal =>
      'Vaše dáta sú uložené iba v tomto zariadení. Žiadny účet, žiadny server, žiadny cloud.';

  @override
  String get privacyEncryptedTitle => 'Zašifrované uloženie';

  @override
  String get privacyEncrypted =>
      'Databáza je zašifrovaná náhodným kľúčom, ktorý chráni Android Keystore.';

  @override
  String get privacyOfflineTitle => 'Bez prístupu na internet';

  @override
  String get privacyOffline =>
      'Vaelo sa nemôže pripojiť. Žiadna analytika, žiadne reklamy, žiadne sledovanie.';

  @override
  String get privacyRemindersTitle => 'Miestne pripomienky';

  @override
  String get privacyReminders =>
      'Upozornenia vznikajú vo vašom zariadení a na zamknutej obrazovke skryjú obsah, ak to tak v Androide nastavíte. Pre pripomienky a widget sú zobrazované názvy uložené aj mimo šifrovanej databázy, v priečinku, ktorý iné aplikácie nemôžu čítať.';

  @override
  String get privacyBackupTitle => 'O kópiách rozhodujete vy';

  @override
  String get privacyBackup =>
      'Dáta opustia Vaelo iba vtedy, keď vytvoríte zálohu, vyberiete priečinok pre automatické zálohy alebo niečo uložíte ako súbor. Automatická cloudová záloha Androidu je pre túto aplikáciu vypnutá.';

  @override
  String get welcomeTitle => 'Vitajte vo Vaelo';

  @override
  String get welcomeMessage =>
      'Úlohy, návyky, ciele, poznámky, peniaze a sústredenie. Jedno pokojné miesto, celé vo vašom telefóne.';

  @override
  String get welcomeStart => 'Začať';

  @override
  String get welcomePointOffline => 'Funguje bez internetu a bez účtu';

  @override
  String get welcomePointPrivate => 'Zašifrované a iba v tomto zariadení';

  @override
  String get welcomePointTogether => 'Všetko prepojené v jednom pohľade';

  @override
  String get setupTitle => 'Urobte si ho po svojom';

  @override
  String get setupName => 'Ako vás má Vaelo volať?';

  @override
  String get setupNameHint => 'Vaše meno (nepovinné)';

  @override
  String get setupTheme => 'Aké svetlo máte radšej?';

  @override
  String get setupCurrency => 'Vaša mena';

  @override
  String get setupContinue => 'Pokračovať';

  @override
  String get readyTitle => 'Začnite, keď budete chcieť';

  @override
  String get readyMessage =>
      'Začnite s čistou stránkou alebo sa najprv poobzerajte s ukážkovými dátami.';

  @override
  String get readyFresh => 'Začať načisto';

  @override
  String get readySample => 'Preskúmať s ukážkami';

  @override
  String get readySampleNote =>
      'Ukážkové dáta môžete kedykoľvek odstrániť v Nastaveniach, Dáta a záloha.';

  @override
  String get readyRestore => 'Mám zálohu';

  @override
  String get readyLoading => 'Pripravujem váš deň…';

  @override
  String get sampleHabitWalk => 'Ranná prechádzka';

  @override
  String get sampleHabitRead => 'Prečítať 20 strán';

  @override
  String get sampleHabitWater => 'Piť vodu';

  @override
  String get sampleHabitStrength => 'Silový tréning';

  @override
  String get sampleHabitMeditate => 'Meditovať';

  @override
  String get sampleHabitPlan => 'Naplánovať zajtrajšok';

  @override
  String get sampleGoalRun => 'Zabehnúť 10 kilometrov';

  @override
  String get sampleGoalRunInfo => 'Pridávať pomaly: dva ľahké behy a jeden dlhý týždenne.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Spustiť svoje portfólio';

  @override
  String get sampleGoalPortfolioInfo => 'Malý web s piatimi projektmi, na ktorých mi záleží.';

  @override
  String get sampleGoalPortfolioStep1 => 'Vybrať päť projektov';

  @override
  String get sampleGoalPortfolioStep2 => 'Napísať popisy projektov';

  @override
  String get sampleGoalPortfolioStep3 => 'Navrhnúť úvodnú stránku';

  @override
  String get sampleGoalPortfolioStep4 => 'Postaviť a vyskúšať na mobile';

  @override
  String get sampleGoalPortfolioStep5 => 'Zverejniť a zdieľať';

  @override
  String get sampleGoalTrip => 'Našetriť na Japonsko';

  @override
  String get sampleGoalTripInfo => 'Dva týždne na jar: Tokio, Kjóto a pobrežie.';

  @override
  String get sampleGoalPhoto => 'Dokončiť kurz fotografie';

  @override
  String get sampleGoalPhotoStep1 => 'Svetlo a kompozícia';

  @override
  String get sampleGoalPhotoStep2 => 'Pouličná fotografia';

  @override
  String get sampleGoalPhotoStep3 => 'Záverečný projekt';

  @override
  String get sampleTaskSlides => 'Dokončiť štvrťročnú prezentáciu';

  @override
  String get sampleTaskSlidesInfo => 'Najviac desať snímok. Začať príbehom zákazníka.';

  @override
  String get sampleTaskSlidesStep1 => 'Aktualizovať čísla';

  @override
  String get sampleTaskSlidesStep2 => 'Zjednodušiť grafy';

  @override
  String get sampleTaskSlidesStep3 => 'Raz nahlas nacvičiť';

  @override
  String get sampleTaskInbox => 'Odpovedať na tri dôležité e-maily';

  @override
  String get sampleTaskStandup => 'Krátka porada tímu';

  @override
  String get sampleTaskCase => 'Napísať druhý popis projektu';

  @override
  String get sampleTaskGroceries => 'Nakúpiť na celý týždeň';

  @override
  String get sampleTaskPlants => 'Poliať kvety';

  @override
  String get sampleTaskCall => 'Zavolať babke';

  @override
  String get sampleTaskDentist => 'Objednať auto na technickú';

  @override
  String get sampleTaskBill => 'Odoslať faktúru';

  @override
  String get sampleTaskHero => 'Načrtnúť úvodnú stránku portfólia';

  @override
  String get sampleTaskShoes => 'Kúpiť nové bežecké topánky';

  @override
  String get sampleTaskHotel => 'Porovnať hotely v Kjóte';

  @override
  String get sampleTaskReport => 'Prejsť správu tímu';

  @override
  String get sampleTaskPassport => 'Vybaviť nový pas';

  @override
  String get samplePast1 => 'Pripraviť program stretnutia';

  @override
  String get samplePast2 => 'Upratať plochu počítača';

  @override
  String get samplePast3 => 'Zaplatiť účet za elektrinu';

  @override
  String get samplePast4 => 'Spísať osnovu článku';

  @override
  String get samplePast5 => 'Opraviť lampu v kuchyni';

  @override
  String get samplePast6 => 'Zálohovať fotky';

  @override
  String get samplePast7 => 'Poslať spätnú väzbu dizajnérom';

  @override
  String get samplePast8 => 'Vyzdvihnúť balík';

  @override
  String get samplePast9 => 'Naplánovať víkendový výlet';

  @override
  String get samplePast10 => 'Aktualizovať harmonogram projektu';

  @override
  String get samplePast11 => 'Upratať pracovné miesto';

  @override
  String get samplePast12 => 'Naučiť sa desať nových slov';

  @override
  String get samplePast13 => 'Pripraviť obed na zajtra';

  @override
  String get samplePast14 => 'Napísať poznámky k vydaniu';

  @override
  String get samplePast15 => 'Vrátiť knihy do knižnice';

  @override
  String get samplePast16 => 'Desať minút sa naťahovať';

  @override
  String get sampleTagDeep => 'hlboká práca';

  @override
  String get sampleTagQuick => 'rýchle';

  @override
  String get sampleTagTravel => 'cestovanie';

  @override
  String get sampleTagKitchen => 'kuchyňa';

  @override
  String get sampleNoteKyotoTitle => 'Kjóto za štyri dni';

  @override
  String get sampleNoteKyoto =>
      'Vyraziť skoro\n• Fušimi Inari pred ôsmou\n• Čaj v Udži druhý deň\n• Nechať jedno popoludnie bez plánu\nNajlepšie sú tiché ulice za chrámami.';

  @override
  String get sampleNoteIdeasTitle => 'Nápady na portfólio';

  @override
  String get sampleNoteIdeas =>
      'Ukázať postup, nielen výsledok.\nJedna stránka na projekt, jedna veta o tom, prečo na ňom záležalo.';

  @override
  String get sampleNoteMarketTitle => 'Víkendový trh';

  @override
  String get sampleNoteMarket1 => 'Paradajky';

  @override
  String get sampleNoteMarket2 => 'Čerstvá bazalka';

  @override
  String get sampleNoteMarket3 => 'Kváskový chlieb';

  @override
  String get sampleNoteMarket4 => 'Olivy';

  @override
  String get sampleNotePastaTitle => 'Citrónové cestoviny';

  @override
  String get sampleNotePasta =>
      'Najprv kôra, nakoniec šťava. Odložiť hrnček vody z cestovín a všetko dokončiť na panvici.';

  @override
  String get sampleNoteBooksTitle => 'Knihy na prečítanie';

  @override
  String get sampleNoteBooks1 => 'Román pri mori';

  @override
  String get sampleNoteBooks2 => 'Niečo o architektúre';

  @override
  String get sampleNoteBooks3 => 'Eseje do vlaku';

  @override
  String get sampleNoteMeetingTitle => 'Tímový workshop';

  @override
  String get sampleNoteMeeting =>
      'Rozhodnutia\n• Najprv vydať nové privítanie\n• Do konca mesiaca vyskúšať s piatimi ľuďmi';

  @override
  String get sampleNoteQuoteTitle => 'Oplatí sa zapamätať';

  @override
  String get sampleNoteQuote => 'Jasno prichádza z robenia, nie z premýšľania o robení.';

  @override
  String get sampleMoneySalary => 'Plat';

  @override
  String get sampleMoneyFreelance => 'Návrh loga';

  @override
  String get sampleMoneyRent => 'Nájom';

  @override
  String get sampleMoneyMarket => 'Farmársky trh';

  @override
  String get sampleMoneySupermarket => 'Supermarket';

  @override
  String get sampleMoneyTrain => 'Lístok na vlak';

  @override
  String get sampleMoneyFuel => 'Palivo';

  @override
  String get sampleMoneyCoffee => 'Káva s kamarátom';

  @override
  String get sampleMoneyDinner => 'Večera vonku';

  @override
  String get sampleMoneyLunch => 'Obed za rohom';

  @override
  String get sampleMoneyCinema => 'Kino';

  @override
  String get sampleMoneyBooks => 'Kníhkupectvo';

  @override
  String get sampleMoneyPharmacy => 'Lekáreň';

  @override
  String get sampleMoneyShoes => 'Zimná bunda';

  @override
  String get sampleSubMusic => 'Streamovanie hudby';

  @override
  String get sampleSubCloud => 'Cloudové úložisko';

  @override
  String get sampleSubGym => 'Lezecká stena';

  @override
  String get sampleSubMagazine => 'Časopis o dizajne';

  @override
  String get sampleAccountBank => 'Bežný účet';

  @override
  String get sampleAccountCash => 'Hotovosť';

  @override
  String get sampleAccountSavings => 'Úspory';

  @override
  String get sampleEventDinner => 'Večera s Majou';

  @override
  String get sampleEventDinnerPlace => 'Malá záhrada';

  @override
  String get sampleEventWorkshop => 'Tímový workshop';

  @override
  String get sampleEventWorkshopPlace => 'Miestnosť 4';

  @override
  String get sampleEventDentist => 'Zubár';

  @override
  String get sampleEventTrip => 'Víkend na horách';

  @override
  String get sampleEventConcert => 'Koncert pod holým nebom';

  @override
  String get sampleDay1 => 'Káva na slnku, kým sa ktokoľvek iný zobudil.';

  @override
  String get sampleDay2 => 'Prezentácia dopadla lepšie, než sa čakalo.';

  @override
  String get sampleDay3 => 'Dlhý rozhovor so starým priateľom.';

  @override
  String get sampleDay4 => 'Našla sa chyba, ktorá nás trápila celý týždeň.';

  @override
  String get sampleDay5 => 'Nové jedlo, a podarilo sa.';

  @override
  String get sampleDay6 => 'Zatiaľ najdlhší beh.';

  @override
  String get sampleDay7 => 'Večer bez jedinej obrazovky.';

  @override
  String get sampleDay8 => 'Niekto mi poďakoval za maličkosť, ktorá mi už vypadla z hlavy.';

  @override
  String get sampleDay9 => 'Prvá strana veľmi dobrej knihy.';

  @override
  String get sampleDay10 => 'Dážď na okne a nikam sa nemusí.';

  @override
  String get sampleReflection1 =>
      'Pokojný deň. Vidno, že sa mi pracuje lepšie, keď je telefón v inej miestnosti.';

  @override
  String get sampleReflection2 =>
      'Priveľa stretnutí, ale cesta domov pešo dala všetko zase do poriadku.';

  @override
  String get sampleReflection3 =>
      'Chcem, aby rána boli pomalé. Rozhodujú o tom, aký bude zvyšok.';

  @override
  String get sampleAnswer1 => 'Za to, že dnes bolo dosť času.';

  @override
  String get sampleAnswer2 => 'Začať je väčšina práce.';

  @override
  String get sampleWin1 => 'Séria prechádzok drží a prezentácia je hotová.';

  @override
  String get sampleWin2 => 'Tri večery naozajstného sústredenia na portfólio.';

  @override
  String get sampleLesson1 => 'Na pondelok plánovať menej vecí.';

  @override
  String get sampleLesson2 => 'Ráno sústredenie, popoludní stretnutia.';

  @override
  String get sampleIntention1 => 'Dokončiť druhý popis projektu';

  @override
  String get sampleIntention2 => 'Dva behy a jedna dlhá prechádzka';

  @override
  String get sampleIntention3 => 'Jeden večer offline';
}

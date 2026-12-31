// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Bezárás';

  @override
  String get commonBack => 'Vissza';

  @override
  String get commonCancel => 'Mégse';

  @override
  String get commonSave => 'Mentés';

  @override
  String get commonDone => 'Kész';

  @override
  String get commonDelete => 'Törlés';

  @override
  String get commonEdit => 'Szerkesztés';

  @override
  String get commonClear => 'Kiürítés';

  @override
  String get commonUndo => 'Visszavonás';

  @override
  String get commonRedo => 'Újra';

  @override
  String get commonAdd => 'Hozzáadás';

  @override
  String get tasksDuplicate => 'Másolat készítése';

  @override
  String get commonNone => 'Nincs';

  @override
  String get commonAll => 'Összes';

  @override
  String get commonMore => 'További lehetőségek';

  @override
  String get commonSearch => 'Keresés';

  @override
  String get commonFilter => 'Szűrés';

  @override
  String get commonLoading => 'Betöltés';

  @override
  String get commonSeeAll => 'Összes megtekintése';

  @override
  String get commonOff => 'Ki';

  @override
  String get commonOn => 'Be';

  @override
  String get commonDecrease => 'Csökkentés';

  @override
  String get commonIncrease => 'Növelés';

  @override
  String get commonRequired => 'Ezt a mezőt ki kell tölteni';

  @override
  String get commonDiscardTitle => 'Elveted a változtatásokat?';

  @override
  String get commonDiscardMessage => 'Az itt módosított dolgok nem lesznek elmentve.';

  @override
  String get commonDiscard => 'Elvetés';

  @override
  String get commonNoResults => 'Nincs találat';

  @override
  String get commonNoResultsMessage => 'Próbálj másik szót vagy kevesebb szűrőt.';

  @override
  String get errorTitle => 'Ez nem sikerült';

  @override
  String get errorMessage => 'Az adataid biztonságban vannak ezen az eszközön. Próbáld újra.';

  @override
  String get errorRetry => 'Újra';

  @override
  String get vaultTitle => 'A Vaelo nem tudja megnyitni az adataidat';

  @override
  String get vaultMessage =>
      'Az adataidat védő kulcsot nem sikerült beolvasni. Semmi sem törlődött. Sokszor segít, ha újraindítod a telefont.';

  @override
  String get vaultMessageKeyGone =>
      'Az adataidat védő kulcs már nem létezik, ezért ezeket az adatokat senki sem tudja megnyitni. Csak egy biztonsági mentés hozhatja vissza őket.';

  @override
  String get vaultMessageFull =>
      'Nincs több hely ezen a telefonon. Semmi sem törlődött. Szabadíts fel egy kis helyet, majd próbáld újra.';

  @override
  String get vaultMessageUpgrade =>
      'Az adataidat nem sikerült előkészíteni a Vaelo ezen verziójához. Még megvannak, pontosan úgy, ahogy voltak. Indítsd újra a telefont, majd próbáld meg ismét.';

  @override
  String get vaultMessageOther =>
      'Valami hiba történt az adataid megnyitásakor. Semmi sem törlődött. Sokszor segít, ha újraindítod a telefont.';

  @override
  String get vaultRetry => 'Próbáld újra';

  @override
  String get saveFailed => 'Nem sikerült menteni. Próbáld újra.';

  @override
  String get saveRetrying => 'Még nincs mentve. A Vaelo tovább próbálkozik.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mentetlen szövegből jegyzet lett.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'A meg nem nyitható adatok törlődnek, és ez a mentés kerül a helyükre: $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'A meg nem nyitható adatok $days napra félrekerülnek, és ez a mentés kerül a helyükre: $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'A meg nem nyitható adatok véglegesen törlődnek, és a Vaelo üresen indul.';

  @override
  String vaultResetAside(int days) {
    return 'A meg nem nyitható adatok $days napra félrekerülnek, és a Vaelo üresen indul. Itt próbálhatod meg újra megnyitni őket: Beállítások → Adatok és mentés.';
  }

  @override
  String get dayToday => 'Ma';

  @override
  String get dayTomorrow => 'Holnap';

  @override
  String get dayYesterday => 'Tegnap';

  @override
  String get dayNextWeek => 'Jövő hét';

  @override
  String get timeAllDay => 'Egész nap';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes perc');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds mp');
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours óra');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours ó');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes p');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => 'Válassz dátumot';

  @override
  String get pickerTime => 'Válassz időpontot';

  @override
  String get pickerHour => 'Óra';

  @override
  String get pickerMinute => 'Perc';

  @override
  String pickerUseTime(String time) {
    return 'Legyen $time';
  }

  @override
  String get pickerPreviousMonth => 'Előző hónap';

  @override
  String get pickerNextMonth => 'Következő hónap';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return '$_temp0. ikon';
  }

  @override
  String get hueDawn => 'Hajnali narancs';

  @override
  String get hueTide => 'Tengerzöld';

  @override
  String get hueGold => 'Arany';

  @override
  String get hueSky => 'Égkék';

  @override
  String get hueLeaf => 'Levélzöld';

  @override
  String get hueRose => 'Rózsaszín';

  @override
  String get hueIris => 'Íriszlila';

  @override
  String get hueClay => 'Agyag';

  @override
  String get navToday => 'Ma';

  @override
  String get navTasks => 'Feladatok';

  @override
  String get navHabits => 'Szokások';

  @override
  String get navSpaces => 'Terek';

  @override
  String get navCreate => 'Új létrehozása';

  @override
  String get moduleCalendar => 'Naptár';

  @override
  String get moduleGoals => 'Célok';

  @override
  String get moduleNotes => 'Jegyzetek';

  @override
  String get moduleFinance => 'Pénz';

  @override
  String get moduleFocus => 'Fókusz';

  @override
  String get moduleJournal => 'Napló';

  @override
  String get moduleReview => 'Heti áttekintés';

  @override
  String get moduleAchievements => 'Eredmények';

  @override
  String get moduleTimeline => 'Életvonal';

  @override
  String get moduleStatistics => 'Statisztika';

  @override
  String get moduleSettings => 'Beállítások';

  @override
  String get categoryPersonal => 'Személyes';

  @override
  String get categoryWork => 'Munka';

  @override
  String get categoryHome => 'Otthon';

  @override
  String get categoryErrands => 'Intéznivalók';

  @override
  String get categoryStudy => 'Tanulás';

  @override
  String get categoryHealth => 'Egészség';

  @override
  String get categoryMind => 'Elme';

  @override
  String get categoryMovement => 'Mozgás';

  @override
  String get categoryGrowth => 'Fejlődés';

  @override
  String get categoryCareer => 'Karrier';

  @override
  String get categoryWellbeing => 'Jóllét';

  @override
  String get categoryLearning => 'Tudás';

  @override
  String get categoryFinances => 'Pénzügyek';

  @override
  String get categoryRelationships => 'Kapcsolatok';

  @override
  String get categoryIdeas => 'Ötletek';

  @override
  String get categoryReference => 'Hasznos infók';

  @override
  String get categoryGroceries => 'Élelmiszer';

  @override
  String get categoryHousing => 'Lakhatás';

  @override
  String get categoryTransport => 'Közlekedés';

  @override
  String get categoryDining => 'Étterem';

  @override
  String get categoryLeisure => 'Szabadidő';

  @override
  String get categoryShopping => 'Vásárlás';

  @override
  String get categorySubscriptions => 'Előfizetések';

  @override
  String get categorySalary => 'Fizetés';

  @override
  String get categoryFreelance => 'Szabadúszás';

  @override
  String get categoryGifts => 'Ajándékok';

  @override
  String get categoryOtherIncome => 'Egyéb bevétel';

  @override
  String get categoryNone => 'Kategória nélkül';

  @override
  String get categoryField => 'Kategória';

  @override
  String get categoryNew => 'Új kategória';

  @override
  String get categoryEdit => 'Kategória szerkesztése';

  @override
  String get categoryName => 'Név';

  @override
  String get categoryNameHint => 'Például Kert';

  @override
  String get categoryColor => 'Szín';

  @override
  String get categoryIcon => 'Ikon';

  @override
  String get categoryDeleteTitle => 'Törlöd ezt a kategóriát?';

  @override
  String get categoryDeleteMessage =>
      'A tartalma megmarad, csak a kategóriáját veszti el. A kerete törlődik.';

  @override
  String get categoriesTitle => 'Kategóriák';

  @override
  String get categoriesTasks => 'Feladatok';

  @override
  String get categoriesHabits => 'Szokások';

  @override
  String get categoriesGoals => 'Célok';

  @override
  String get categoriesNotes => 'Jegyzetek';

  @override
  String get reminderField => 'Emlékeztető';

  @override
  String get reminderAdd => 'Időpont hozzáadása';

  @override
  String get reminderNone => 'Nincs emlékeztető';

  @override
  String get reminderAtTime => 'Pontosan ekkor';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes perccel előtte',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours órával előtte',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days nappal előtte',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Engedélyezed az értesítéseket?';

  @override
  String get reminderPermissionMessage =>
      'A Vaelónak az engedélyedre van szüksége, hogy emlékeztethessen. Az emlékeztetők csak ezen az eszközön jönnek létre.';

  @override
  String get reminderPermissionAllow => 'Engedélyezés';

  @override
  String get reminderBlocked =>
      'A Vaelo értesítései le vannak tiltva az Android beállításaiban.';

  @override
  String get reminderOpenSettings => 'Beállítások megnyitása';

  @override
  String get tagsField => 'Címkék';

  @override
  String get tagsHint => 'Címke hozzáadása';

  @override
  String tagsRemove(String name) {
    return '$name címke eltávolítása';
  }

  @override
  String get tagsEmptyTitle => 'Még nincsenek címkék';

  @override
  String get tagsEmptyMessage =>
      'A feladatokhoz és jegyzetekhez adott címkék itt gyűlnek össze.';

  @override
  String get tagsPageDetail => 'Átnevezés, összevonás vagy eltávolítás';

  @override
  String get tagsEdit => 'Címke szerkesztése';

  @override
  String tagsMerge(String name) {
    return 'Összevonás ezzel: #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Minden, amin #$tag van, helyette ezt kapja: #$name.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Mindenhonnan eltávolítod ezt: #$name?';
  }

  @override
  String get tagsRemoveMessage => 'Maguk a feladatok és jegyzetek megmaradnak.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count feladat');
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Ez már nincs itt';

  @override
  String get commonMissingMessage => 'Lehet, hogy törölték. Lépj vissza, és láthatod a többit.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Határidő: $when';
  }

  @override
  String get notifyHabitBody => 'Egy kis lépés is számít. Kezdd, amikor jólesik.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days napos sorozatod várja a mai napot.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name hamarosan megújul';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Elfogyott a keret';

  @override
  String get notifyBudgetCloseTitle => 'Hamarosan elfogy a keret';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: ebben a hónapban $spent elköltve ennyiből: $budget.';
  }

  @override
  String get notifyFocusDoneTitle => 'A fókuszidő véget ért';

  @override
  String get notifyFocusDoneBody => 'Szép munka. Ideje egy kis szünetnek.';

  @override
  String get notifyBreakDoneTitle => 'Vége a szünetnek';

  @override
  String get notifyBreakDoneBody => 'Jöhet a következő kör?';

  @override
  String get notifyFocusRunning => 'Fókusz folyamatban';

  @override
  String get notifyBreakRunning => 'Szünet folyamatban';

  @override
  String get notifyFocusLiveBody => 'Koppints, hogy visszatérj a Vaelóba.';

  @override
  String get channelTasks => 'Feladatok emlékeztetői';

  @override
  String get channelHabits => 'Szokások emlékeztetői';

  @override
  String get channelEvents => 'Események emlékeztetői';

  @override
  String get channelSubscriptions => 'Előfizetések megújulása';

  @override
  String get channelFocus => 'Fókusz és szünetek';

  @override
  String get channelFocusLive => 'Futó időzítő';

  @override
  String get channelBudgets => 'Keretfigyelmeztetések';

  @override
  String get channelJournal => 'Napló emlékeztetője';

  @override
  String get channelReview => 'Heti áttekintés emlékeztetője';

  @override
  String get channelBackup => 'Mentés emlékeztetője';

  @override
  String get channelGoals => 'Célok emlékeztetői';

  @override
  String get channelSummary => 'Napi áttekintés';

  @override
  String get notifyActionDone => 'Kész';

  @override
  String notifyActionSnooze(String time) {
    return '$time múlva';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name hamarosan érkezik';
  }

  @override
  String get notifyJournalTitle => 'Milyen napod volt?';

  @override
  String get notifyJournalBody => 'Néhány szó is elég a naplóba.';

  @override
  String get notifyReviewTitle => 'Ideje visszatekinteni';

  @override
  String get notifyReviewBody => 'A heted készen áll az áttekintésre.';

  @override
  String get notifyBackupTitle => 'Ideje menteni';

  @override
  String get notifyBackupNever => 'Még nincs mentésed.';

  @override
  String notifyBackupLast(String date) {
    return 'Az utolsó mentésed dátuma: $date.';
  }

  @override
  String get notifySummaryTitle => 'A mai napod';

  @override
  String get notifyHidden => 'Nyisd meg a Vaelót a megtekintéshez.';

  @override
  String get tasksTitle => 'Feladatok';

  @override
  String get tasksViewToday => 'Ma';

  @override
  String get tasksViewUpcoming => 'Közelgő';

  @override
  String get tasksViewOverdue => 'Lejárt';

  @override
  String get tasksViewAll => 'Nyitott';

  @override
  String get tasksViewDone => 'Kész';

  @override
  String get tasksSearchHint => 'Keresés feladatok, címkék és lépések között';

  @override
  String get tasksQuickAdd => 'Új feladat mára';

  @override
  String get tasksQuickAddAny => 'Új feladat';

  @override
  String tasksQuickHelp(String time) {
    return 'Írj be napot, például „holnap”, ismétlődést, például „minden hétfőn”, időpontot, például $time, címkéhez #szót, fontossághoz !, !! vagy !!! jelet';
  }

  @override
  String get tasksQuickDays =>
      'minden, múlt, jövő, következő, előző, fekete |  | ma | holnap | holnapután | hétfő, hétfőn | kedd, kedden | szerda, szerdán | csütörtök, csütörtökön | péntek, pénteken | szombat, szombaton | vasárnap';

  @override
  String get tasksQuickRepeats =>
      'minden nap, naponta | minden héten, hetente | minden hónapban, havonta | minden évben, évente | minden munkanap, munkanapokon | minden hétfőn, hétfőnként | minden kedden, keddenként | minden szerdán, szerdánként | minden csütörtökön, csütörtökönként | minden pénteken, péntekenként | minden szombaton, szombatonként | minden vasárnap, vasárnaponként | # naponta | # hetente | # havonta';

  @override
  String tasksQuickAdded(String day) {
    return 'Feladat hozzáadva: $day';
  }

  @override
  String get tasksNew => 'Új feladat';

  @override
  String get tasksEdit => 'Feladat szerkesztése';

  @override
  String get tasksFieldTitle => 'Cím';

  @override
  String get tasksFieldTitleHint => 'Mit kell megtenni?';

  @override
  String get tasksFieldDescription => 'Leírás';

  @override
  String get tasksFieldDescriptionHint => 'Részletek, linkek, háttér';

  @override
  String get tasksFieldPriority => 'Fontosság';

  @override
  String get tasksFieldDue => 'Határidő';

  @override
  String get tasksFieldTime => 'Időpont';

  @override
  String get tasksFieldRepeat => 'Ismétlődés';

  @override
  String get tasksFieldGoal => 'Cél';

  @override
  String get tasksFieldSteps => 'Lépések';

  @override
  String get tasksNoGoal => 'Nem tartozik célhoz';

  @override
  String get tasksNoDate => 'Nincs dátum';

  @override
  String get tasksNoTime => 'Bármikor';

  @override
  String get tasksStepHint => 'Lépés hozzáadása';

  @override
  String get tasksStepRemove => 'Lépés eltávolítása';

  @override
  String get tasksPriorityNone => 'Nincs';

  @override
  String get tasksPriorityLow => 'Alacsony';

  @override
  String get tasksPriorityMedium => 'Közepes';

  @override
  String get tasksPriorityHigh => 'Magas';

  @override
  String tasksPriorityLabel(String level) {
    return 'Fontosság: $level';
  }

  @override
  String get tasksRepeatNever => 'Nem ismétlődik';

  @override
  String get tasksRepeatDaily => 'Minden nap';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count naponta');
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Minden héten';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count hetente');
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Minden hónapban';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count havonta');
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Minden évben';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count évente');
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule: $days';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(nth, {
      'first': 'első $name',
      'second': 'második $name',
      'third': 'harmadik $name',
      'fourth': 'negyedik $name',
      'other': 'utolsó $name',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return '$day. nap';
  }

  @override
  String get tasksRepeatFromDone => 'az elvégzéstől';

  @override
  String get tasksRepeatUnitDay => 'Nap';

  @override
  String get tasksRepeatUnitWeek => 'Hét';

  @override
  String get tasksRepeatUnitMonth => 'Hónap';

  @override
  String get tasksRepeatUnitYear => 'Év';

  @override
  String get tasksRepeatEvery => 'Gyakoriság';

  @override
  String get tasksRepeatWeekdays => 'Ezeken a napokon';

  @override
  String get tasksRepeatWhichDay => 'Melyik nap';

  @override
  String get tasksRepeatAfterDone => 'Számolás az elvégzéstől';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'A következő dátum az elvégzés napjához igazodik, nem a tervezetthez.';

  @override
  String get tasksRepeatEndDate => 'Egy dátumig';

  @override
  String get tasksRepeatEndTimes => 'Adott számú alkalom';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alkalom',
      one: 'Egyszer',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Ne ismétlődjön';

  @override
  String get tasksComplete => 'Megjelölés késznek';

  @override
  String get tasksReopen => 'Újranyitás';

  @override
  String get tasksCompletedToast => 'Kész. Szép munka.';

  @override
  String tasksCompletedNext(String day) {
    return 'Kész. A következő: $day';
  }

  @override
  String get tasksPostponedToast => 'Áthelyezve holnapra';

  @override
  String get tasksDeleteTitle => 'Törlöd ezt a feladatot?';

  @override
  String tasksSkippedToast(String day) {
    return 'Kihagyva. Legközelebb: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Mára nem maradt semmi';

  @override
  String get tasksEmptyTodayMessage => 'Élvezd a szabad időt, vagy tervezz valami kicsit.';

  @override
  String get tasksEmptyUpcomingTitle => 'Szabad az út';

  @override
  String get tasksEmptyUpcomingMessage => 'A későbbi dátumú feladatok itt várnak majd.';

  @override
  String get tasksEmptyOverdueTitle => 'Minden időben halad';

  @override
  String get tasksEmptyOverdueMessage => 'Egy feladat sem csúszott meg.';

  @override
  String get tasksEmptyUndatedTitle => 'Minden feladatnak van dátuma';

  @override
  String get tasksEmptyUndatedMessage =>
      'Az ötletek és a majd egyszer feladatok itt várnak, dátum nélkül.';

  @override
  String get tasksEmptyAllTitle => 'Kezdd egyetlen feladattal';

  @override
  String get tasksEmptyAllMessage => 'Írd le, ami a fejedben jár. A részletek ráérnek.';

  @override
  String get tasksEmptyDoneTitle => 'Még nincs kész semmi';

  @override
  String get tasksEmptyDoneMessage => 'Az elvégzett feladatok itt gyűlnek.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done / $total lépés';
  }

  @override
  String get tasksDetail => 'Feladat';

  @override
  String tasksCompletedOn(String day) {
    return 'Elkészült: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Létrehozva: $day';
  }

  @override
  String get tasksStartFocus => 'Fókuszálj erre';

  @override
  String get tasksFilterTitle => 'Rendezés és szűrés';

  @override
  String get tasksFilterReset => 'Szűrők törlése';

  @override
  String filterRemove(String name) {
    return 'Szűrő eltávolítása: $name';
  }

  @override
  String get tasksSavedFilters => 'Mentett szűrők';

  @override
  String get tasksFilterName => 'A szűrő mentése így…';

  @override
  String get tasksChange => 'Módosítás';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count feladat módosítva',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Becsült idő';

  @override
  String get tasksNoPlanned => 'Nincs becslés';

  @override
  String get tasksSwipePostpone => 'Halasztás';

  @override
  String get tasksSwipeMove => 'Másik nap választása';

  @override
  String get tasksSort => 'Rendezés';

  @override
  String get tasksSortOwn => 'Saját sorrend';

  @override
  String get tasksSortDue => 'Határidő';

  @override
  String get tasksSortPriority => 'Fontosság';

  @override
  String get tasksSortTitle => 'Cím';

  @override
  String get tasksSortNewest => 'Legújabbak elöl';

  @override
  String get tasksSelect => 'Feladatok kijelölése';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count kijelölve');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Összes kijelölése';

  @override
  String get tasksMove => 'Áthelyezés';

  @override
  String tasksMovedTo(String day) {
    return 'Új dátum: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count feladat kész',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Töröljünk $count feladatot?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Lejárt';

  @override
  String get habitsTitle => 'Szokások';

  @override
  String get habitsNew => 'Új szokás';

  @override
  String get habitsEdit => 'Szokás szerkesztése';

  @override
  String get habitsDetail => 'Szokás';

  @override
  String habitsProgressToday(String done, String total) {
    return '$done / $total kész';
  }

  @override
  String get habitsAllDone => 'Minden szokás megvan. Gyönyörű.';

  @override
  String get habitsKeepGoing => 'Egyszerre csak egy kis lépés.';

  @override
  String get habitsNoneDue => 'Erre a napra nincs semmi.';

  @override
  String get habitsEmptyTitle => 'Növeszd meg az első szokásod';

  @override
  String get habitsEmptyMessage =>
      'Válassz valami olyan kicsit, ami a legrosszabb napodon is sikerül.';

  @override
  String get habitsFieldName => 'Név';

  @override
  String get habitsFieldNameHint => 'Például Olvass el 10 oldalt';

  @override
  String get habitsFieldDescription => 'Miért fontos';

  @override
  String get habitsFieldDescriptionHint => 'Egy ok, amiért visszatérsz hozzá';

  @override
  String get habitsFieldSchedule => 'Milyen gyakran';

  @override
  String get habitsFieldTarget => 'Naponta hányszor';

  @override
  String get habitsFieldUnit => 'Mértékegység';

  @override
  String get habitsFieldUnitHint => 'pohár, perc, oldal…';

  @override
  String get habitsReachTarget => 'Kiegészítés a célig';

  @override
  String get habitsFocusMinutes => 'A fókusz percben számít';

  @override
  String get habitsFocusMinutesDetail =>
      'A fókuszidő a perceit adja hozzá. Egyébként egyszer számít.';

  @override
  String get habitsFieldStart => 'Kezdőnap';

  @override
  String get habitsFieldReminder => 'Napi emlékeztető';

  @override
  String get habitsFieldColor => 'Szín';

  @override
  String get habitsFieldIcon => 'Ikon';

  @override
  String get habitsScheduleDaily => 'Naponta';

  @override
  String get habitsScheduleWeekdays => 'Napok';

  @override
  String get habitsSchedulePerWeek => 'Hetente';

  @override
  String get habitsScheduleInterval => 'Más';

  @override
  String get habitsScheduleTimesPerWeek => 'Hetente hányszor';

  @override
  String get habitsScheduleEveryDays => 'Hány naponta';

  @override
  String get habitsLabelDaily => 'Minden nap';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hetente $count-szer',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count naponta');
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'Hétvégén';

  @override
  String get habitsLabelWorkdays => 'Hétköznap';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nap',
      one: '$count nap',
      zero: 'Még nincs sorozat',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hét',
      one: '$count hét',
      zero: 'Még nincs sorozat',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Jelenlegi sorozat';

  @override
  String get habitsStatBest => 'Legjobb sorozat';

  @override
  String get habitsStatMonth => 'Elmúlt 30 nap';

  @override
  String get habitsStatWeek => 'Ez a hét';

  @override
  String get habitsStatTotal => 'Összesen';

  @override
  String get habitsHistoryHint => 'Koppints egy korábbi napra, ha módosítanád.';

  @override
  String get habitsWeeklyChart => 'Siker hétről hétre';

  @override
  String get habitsWeeklyChartLabel => 'Az elmúlt hetek teljesítési aránya';

  @override
  String habitsMark(String name) {
    return 'Megjelölés teljesítettnek: $name';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: ma $done / $total. Még egy hozzáadása';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: ma $done / $total. Szám módosítása';
  }

  @override
  String habitsUnmark(String name) {
    return 'Törlés erről a napról: $name';
  }

  @override
  String get habitsArchive => 'Archiválás';

  @override
  String get habitsRestore => 'Visszaállítás';

  @override
  String get habitsArchived => 'Archivált szokások';

  @override
  String get habitsArchivedToast => 'Szokás archiválva';

  @override
  String get habitsRestoredToast => 'Szokás visszaállítva';

  @override
  String get habitsArchivedEmpty => 'Nincs archivált szokás';

  @override
  String get habitsArchivedEmptyMessage =>
      'Az archivált szokások itt pihennek az előzményeikkel együtt.';

  @override
  String get habitsDeleteTitle => 'Törlöd ezt a szokást?';

  @override
  String get habitsDeleteMessage =>
      'A teljes előzménye is törlődik. Ha meg szeretnéd tartani, inkább archiváld.';

  @override
  String get habitsDone => 'Megvolt';

  @override
  String get habitsNotDone => 'Nem volt meg';

  @override
  String habitsWeekOf(String day) {
    return 'Hét kezdete: $day';
  }

  @override
  String get habitsReorder => 'Sorrend módosítása';

  @override
  String habitsPausedUntil(String day) {
    return 'Szünetel eddig: $day';
  }

  @override
  String get habitsPauseTitle => 'Mennyi ideig szeretnéd szüneteltetni?';

  @override
  String get habitsPauseOpen => 'Amíg nem folytatom';

  @override
  String get habitsPauseDetail => 'A sorozatod megmarad';

  @override
  String get goalsTitle => 'Célok';

  @override
  String get goalsNew => 'Új cél';

  @override
  String get goalsEdit => 'Cél szerkesztése';

  @override
  String get goalsDetail => 'Cél';

  @override
  String get goalsActive => 'Aktív';

  @override
  String get goalsCompleted => 'Elért';

  @override
  String get goalsShortTerm => 'Rövid távú';

  @override
  String get goalsLongTerm => 'Hosszú távú';

  @override
  String get goalsEmptyTitle => 'Nevezd meg a következő csúcsod';

  @override
  String get goalsEmptyMessage =>
      'Tűzz ki egy célt, bontsd állomásokra, és nézd, hogyan halad.';

  @override
  String get goalsEmptyCompletedTitle => 'Az archívumod már vár';

  @override
  String get goalsEmptyCompletedMessage => 'Az elért célok itt maradnak meg.';

  @override
  String get goalsFieldTitle => 'Cím';

  @override
  String get goalsFieldTitleHint => 'Például Fuss félmaratont';

  @override
  String get goalsFieldDescription => 'Leírás';

  @override
  String get goalsFieldDescriptionHint => 'Mi lesz más, amikor odaérsz?';

  @override
  String get goalsFieldHorizon => 'Időtáv';

  @override
  String get goalsFieldStart => 'Kezdés';

  @override
  String get goalsFieldEnd => 'Céldátum';

  @override
  String get goalsFieldNoEnd => 'Nincs vége';

  @override
  String get goalsFieldTracking => 'A haladás mérése';

  @override
  String get goalsFieldTarget => 'Célérték';

  @override
  String get goalsFieldUnit => 'Mértékegység';

  @override
  String get goalsFieldUnitHint => 'km, oldal, …';

  @override
  String get goalsFieldMilestones => 'Állomások';

  @override
  String get goalsTrackMilestones => 'Állomások';

  @override
  String get goalsTrackTasks => 'Feladatok';

  @override
  String get goalsTrackValue => 'Szám';

  @override
  String get goalsMilestoneHint => 'Állomás hozzáadása';

  @override
  String get goalsMilestoneRemove => 'Állomás eltávolítása';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done / $total állomás';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done / $total feladat';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value / $target';
  }

  @override
  String get goalsTargetInvalid => 'Adj meg nullánál nagyobb számot';

  @override
  String get goalsEndBeforeStart => 'A céldátum a kezdés előtt van';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Még $days nap',
      one: 'Még $days nap',
      zero: 'Ma jár le',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days napja lejárt',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Érték frissítése';

  @override
  String get goalsCurrentValue => 'Jelenlegi érték';

  @override
  String get goalsComplete => 'Cél lezárása';

  @override
  String get goalsReopen => 'Cél újranyitása';

  @override
  String goalsCompletedOn(String day) {
    return 'Elérve: $day';
  }

  @override
  String get goalsReadyTitle => 'Sikerült';

  @override
  String get goalsReadyMessage => 'Minden kész. Zárd le a célt, hogy az archívumodba kerüljön.';

  @override
  String get goalsLinkedTasks => 'Kapcsolódó feladatok';

  @override
  String get goalsAddTask => 'Új feladat';

  @override
  String get goalsNoTasks => 'Még nincs feladat. Add hozzá a következő lépést.';

  @override
  String get goalsNoMilestones => 'Még nincs állomás. Szerkeszd a célt, és adj hozzá néhányat.';

  @override
  String get goalsChart => 'Haladás az időben';

  @override
  String get goalsDeleteTitle => 'Törlöd ezt a célt?';

  @override
  String get goalsDeleteMessage =>
      'Az állomásai törlődnek. A kapcsolódó feladatok megmaradnak.';

  @override
  String get goalsCelebrate => 'Cél elérve. Ehhez tartás kellett.';

  @override
  String get goalsLinkedHabits => 'Kapcsolt szokások';

  @override
  String get goalsNoHabits =>
      'Kapcsolj ide szokásokat a szerkesztésüknél, és minden teljesített nap itt számít.';

  @override
  String get goalsTargetSame => 'A kezdet és a cél nem lehet azonos';

  @override
  String get goalsFieldTimes => 'Elérendő teljesített napok';

  @override
  String get goalsHabitsHint =>
      'Minden nap, amikor teljesítesz egy kapcsolt szokást, egynek számít.';

  @override
  String get goalsFieldStartValue => 'Kezdőérték';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done / $total nap';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, legfeljebb $target a cél';
  }

  @override
  String get notesTitle => 'Jegyzetek';

  @override
  String get notesNew => 'Új jegyzet';

  @override
  String get notesNewChecklist => 'Új lista';

  @override
  String get notesActive => 'Jegyzetek';

  @override
  String get notesFavorites => 'Kedvencek';

  @override
  String get notesArchived => 'Archívum';

  @override
  String get notesSearchHint => 'Keresés jegyzetek és címkék között';

  @override
  String get notesPinned => 'Kitűzve';

  @override
  String get notesOthers => 'Minden más';

  @override
  String get notesSortEdited => 'Utoljára szerkesztett';

  @override
  String get notesEmptyTitle => 'Egy csendes oldal';

  @override
  String get notesEmptyMessage =>
      'Ötletek, listák, megőrzendő dolgok. A Vaelo írás közben ment.';

  @override
  String get notesEmptyFavorites => 'Még nincs kedvenc';

  @override
  String get notesEmptyFavoritesMessage =>
      'Koppints a csillagra egy jegyzetben, hogy kéznél legyen.';

  @override
  String get notesEmptyArchive => 'Az archívum üres';

  @override
  String get notesEmptyArchiveMessage => 'A félretett jegyzetek itt is kereshetők.';

  @override
  String get notesTitleHint => 'Cím';

  @override
  String get notesBodyHint => 'Kezdj el írni…';

  @override
  String get notesItemHint => 'Elem hozzáadása';

  @override
  String get notesItemRemove => 'Elem eltávolítása';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kész tétel eltávolítása',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tétel eltávolítva',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Kész tételek lejjebb kerülnek';

  @override
  String get notesToChecklist => 'Átalakítás listává';

  @override
  String get notesToText => 'Átalakítás szöveggé';

  @override
  String get notesNowChecklist => 'A jegyzet mostantól lista';

  @override
  String get notesNowText => 'A lista mostantól szöveg';

  @override
  String get notesMakeTask => 'Legyen belőle feladat';

  @override
  String get notesMakeTasks => 'Tételekből feladatok';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count feladat hozzáadva',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Nincs nyitott tétel';

  @override
  String get notesUntitled => 'Névtelen';

  @override
  String notesEditedAt(String when) {
    return 'Szerkesztve: $when';
  }

  @override
  String get notesSaving => 'Mentés…';

  @override
  String get notesPin => 'Kitűzés';

  @override
  String get notesUnpin => 'Kitűzés megszüntetése';

  @override
  String get notesFavorite => 'Kedvencekhez adás';

  @override
  String get notesUnfavorite => 'Eltávolítás a kedvencek közül';

  @override
  String get notesArchive => 'Archiválás';

  @override
  String get notesUnarchive => 'Kivétel az archívumból';

  @override
  String get notesArchivedToast => 'Jegyzet archiválva';

  @override
  String get notesRestoredToast => 'Jegyzet visszaállítva';

  @override
  String get notesDetails => 'Részletek';

  @override
  String get notesColor => 'Szín';

  @override
  String get notesNoColor => 'Nincs szín';

  @override
  String get notesDeleteTitle => 'Törlöd ezt a jegyzetet?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get notesFormatBold => 'Félkövér';

  @override
  String get notesFormatItalic => 'Dőlt';

  @override
  String get notesFormatUnderline => 'Aláhúzott';

  @override
  String get notesFormatStrike => 'Áthúzott';

  @override
  String get notesFormatHighlight => 'Kiemelés';

  @override
  String get notesFormatHeading => 'Címsor';

  @override
  String get notesFormatBullets => 'Felsorolás';

  @override
  String get notesSaveAs => 'Mentés fájlként';

  @override
  String get notesPhotosAdd => 'Fotók hozzáadása';

  @override
  String notesPhotoOf(String number, String count) {
    return '$number. fotó, összesen $count';
  }

  @override
  String get notesPhotoRemoved => 'Fotó törölve';

  @override
  String photosFull(String count) {
    return 'Ide legfeljebb $count fotó fér';
  }

  @override
  String get notesPhotosFailed => 'A fotókat nem sikerült hozzáadni';

  @override
  String get notesFormatQuote => 'Idézet';

  @override
  String get financeTitle => 'Pénz';

  @override
  String get financeAdd => 'Új tétel';

  @override
  String get financeEdit => 'Tétel szerkesztése';

  @override
  String get financeNet => 'E havi maradék';

  @override
  String get financeNetPast => 'Maradt';

  @override
  String get financeIncome => 'Bevétel';

  @override
  String get financeExpense => 'Kiadás';

  @override
  String get financeExpenses => 'Kiadások';

  @override
  String get financeIncomes => 'Bevételek';

  @override
  String get financeOverallBudget => 'Egész hónap';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$spent elköltve ennyiből: $budget';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'Még $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Ebből $amount a múlt hónapból maradt';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Ebből $amount korábbi hónapokból maradt';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount a kereten felül';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name: túllépted a havi keretet, ennyivel: $amount.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name: a keret mindjárt elfogy. Még $amount maradt.';
  }

  @override
  String get financeBudgets => 'Keretek';

  @override
  String get financeBudgetsEdit => 'Szerkesztés';

  @override
  String get financeBudgetsEmpty =>
      'Állíts be havi korlátot, és a Vaelo szól, ha közel jársz hozzá.';

  @override
  String get financeBudgetsSet => 'Keretek beállítása';

  @override
  String get financeBudgetsIntro =>
      'A korlátok minden hónapra érvényesek. Hagyd üresen a mezőt, ha nem kell korlát.';

  @override
  String get financeMonthStart => 'A hónap kezdete';

  @override
  String get financeMonthStartDetail =>
      'Például fizetésnapon. A hónap minden pénzösszege ehhez igazodik.';

  @override
  String get financeCarryOver => 'Maradék átvitele';

  @override
  String get financeCarryOverDetail =>
      'Ami a múlt hónapban megmaradt egy keretből, hozzáadódik ehhez a hónaphoz.';

  @override
  String get financeCarryLast => 'Csak a múlt hónapból';

  @override
  String get financeCarryAll => 'Hónapról hónapra gyűlik';

  @override
  String financeBudgetField(String name) {
    return 'Havi korlát: $name';
  }

  @override
  String get financeBudgetRemove => 'Korlát törlése';

  @override
  String get financeNoLimit => 'Nincs korlát';

  @override
  String get financeCategories => 'Mire ment el';

  @override
  String get financeOther => 'Egyéb';

  @override
  String get financeTrend => 'Költés havonta';

  @override
  String get financeRecent => 'Legutóbbi tételek';

  @override
  String get financeHistory => 'Előzmények';

  @override
  String get financeHistorySearch => 'Keresés a leírásokban';

  @override
  String get financeEmptyTitle => 'Tiszta lap';

  @override
  String get financeEmptyMessage =>
      'Írd be, ami bejön és ami kimegy. A hónap magától összeadódik.';

  @override
  String get financeFieldAmount => 'Összeg';

  @override
  String get financeAmountInvalid => 'Adj meg nullánál nagyobb összeget';

  @override
  String get financeFieldDescription => 'Leírás';

  @override
  String get financeFieldDescriptionHint => 'Mire ment?';

  @override
  String get financeFieldDay => 'Dátum';

  @override
  String get financeFieldStarred => 'Fontos';

  @override
  String get financeFieldStarredDetail => 'Az életvonaladon is megjelenik';

  @override
  String get financeFromSubscription => 'Előfizetésből rögzítve';

  @override
  String get financeDeleteTitle => 'Törlöd ezt a tételt?';

  @override
  String get financeDeleteMessage => 'Minden összesítésből eltűnik.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Még esedékes megújulások ebben a hónapban: $amount';
  }

  @override
  String get entryPartAdd => 'Egy rész leválasztása';

  @override
  String get entryPartAddDetail => 'Például a szappan az élelmiszerek közül';

  @override
  String get entryPartsTooMuch => 'A részek többet tesznek ki az összegnél';

  @override
  String get entryReceipt => 'Nyugta';

  @override
  String get rulesTitle => 'Kategóriaszabályok';

  @override
  String get rulesIntro =>
      'A bankod ilyen szavakat tartalmazó fizetései maguktól megkapják a kategóriájukat.';

  @override
  String get rulesNew => 'Új szabály';

  @override
  String get rulesWords => 'Szavak a fizetésben';

  @override
  String get rulesWordsHint => 'Például egy bolt neve';

  @override
  String get rangeAny => 'Bármikor';

  @override
  String get rangeOwn => 'Napok kiválasztása';

  @override
  String get rangeFirst => 'Első nap';

  @override
  String get rangeLast => 'Utolsó nap';

  @override
  String get accountsTitle => 'Számlák';

  @override
  String get accountsField => 'Számla';

  @override
  String get accountsNone => 'Nincs számla';

  @override
  String get accountsNew => 'Új számla';

  @override
  String get accountsEdit => 'Számla szerkesztése';

  @override
  String get accountsTotal => 'Az összes számla együtt';

  @override
  String get accountsBalance => 'Egyenleg';

  @override
  String get accountsEmptyTitle => 'Hol van a pénzed';

  @override
  String get accountsEmptyMessage =>
      'Vedd fel a bankszámláidat, kártyáidat és a készpénzt, és látod, mennyi van rajtuk.';

  @override
  String get accountsNameHint => 'Például Folyószámla';

  @override
  String get accountsOpening => 'Mennyi volt rajta az elején';

  @override
  String get accountsOpeningDetail => 'Az első tétel előtt, amelyet a Vaelóban felveszel.';

  @override
  String get accountsHas => 'Pénz';

  @override
  String get accountsOwes => 'Tartozás';

  @override
  String get accountsGone => 'Törölt számla';

  @override
  String get accountsNoMoves => 'Itt látszik, ami erről a számláról kimegy vagy rá érkezik.';

  @override
  String get accountsDeleteTitle => 'Törlöd ezt a számlát?';

  @override
  String get accountsDeleteMessage =>
      'A tételei megmaradnak, de már egyik számlához sem tartoznak.';

  @override
  String get transfersTitle => 'Átvezetések';

  @override
  String get transferNew => 'Pénz átvezetése';

  @override
  String get transferEdit => 'Átvezetés szerkesztése';

  @override
  String get transferFrom => 'Honnan';

  @override
  String get transferTo => 'Hová';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return 'Innen: $name';
  }

  @override
  String transferToName(String name) {
    return 'Ide: $name';
  }

  @override
  String get transferSame => 'Válassz két különböző számlát';

  @override
  String get transferNote => 'Az átvezetés nem számít sem bevételnek, sem kiadásnak.';

  @override
  String get transferDeleteTitle => 'Törlöd ezt az átvezetést?';

  @override
  String get statementTitle => 'Bankszámlakivonat';

  @override
  String get statementImport => 'Bankszámlakivonat importálása';

  @override
  String get statementImportDetail =>
      'Hozzáadja a bankod fájljában lévő fizetéseket: CSV, OFX, QIF, CAMT vagy MT940';

  @override
  String get statementEmpty =>
      'Nincs benne fizetés. Válassz egy CSV-, OFX-, QIF-, CAMT- vagy MT940-fájlt a bankodtól.';

  @override
  String get statementNothing => 'Ezekkel az oszlopokkal nincs fizetés';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count új fizetés',
      zero: 'Nincs új fizetés',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fizetés már szerepel a Vaelóban, és kimarad.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fizetés hozzáadva',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'A fájl oszlopai';

  @override
  String statementColumn(String number) {
    return '$number. oszlop';
  }

  @override
  String get statementOrder => 'Sorrend a dátumban';

  @override
  String get statementDayFirst => 'Nap, majd hónap';

  @override
  String get statementMonthFirst => 'Hónap, majd nap';

  @override
  String get statementIncome => 'Külön oszlop a bevételeknek';

  @override
  String get statementPlus => 'Összegek mínuszjel nélkül';

  @override
  String get subsTitle => 'Előfizetések';

  @override
  String get subsNew => 'Új előfizetés';

  @override
  String get subsEdit => 'Előfizetés szerkesztése';

  @override
  String get subsPerMonth => 'Havonta';

  @override
  String get subsPerYear => 'Évente';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktív előfizetés',
      one: '$count aktív előfizetés',
      zero: 'Nincs aktív előfizetés',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Következő: $name, $day';
  }

  @override
  String get subsUpcoming => 'Hamarosan';

  @override
  String get subsPaused => 'Szünetel';

  @override
  String get subsOver => 'Lezárult';

  @override
  String subsInstalment(String number, String total) {
    return '$number/$total';
  }

  @override
  String get subsEmptyTitle => 'Még semmi sem újul meg';

  @override
  String get subsEmptyMessage =>
      'Add hozzá, amit rendszeresen fizetsz. Minden megújulás a saját napján, egyetlen kiadásként kerül be.';

  @override
  String get subsFieldName => 'Név';

  @override
  String get subsFieldNameHint => 'Például Zenei szolgáltatás';

  @override
  String get subsFieldCycle => 'Fizetési időszak';

  @override
  String get subsWeekly => 'Hetente';

  @override
  String get subsMonthly => 'Havonta';

  @override
  String get subsQuarterly => 'Negyedévente';

  @override
  String get subsYearly => 'Évente';

  @override
  String get subsPerWeekShort => '/ hét';

  @override
  String get subsPerMonthShort => '/ hónap';

  @override
  String get subsPerQuarterShort => '/ negyedév';

  @override
  String get subsPerYearShort => '/ év';

  @override
  String get subsFieldStart => 'Első fizetés';

  @override
  String get subsFieldStartDetail => 'A mai nap előtti megújulások nem kerülnek be';

  @override
  String get subsFieldNote => 'Megjegyzés';

  @override
  String get subsFieldNoteHint => 'Csomag, fiók vagy a lemondás módja';

  @override
  String get subsReminderDay => 'Aznap';

  @override
  String get subsPause => 'Szüneteltetés';

  @override
  String get subsResume => 'Folytatás';

  @override
  String get subsPausedToast => 'Szünetel. Nincs megújulás, amíg nem folytatod.';

  @override
  String get subsResumedToast => 'Folytatva';

  @override
  String get subsDeleteTitle => 'Törlöd ezt az előfizetést?';

  @override
  String get subsDeleteMessage => 'A már rögzített fizetések megmaradnak az előzményekben.';

  @override
  String subsRenews(String day) {
    return 'Megújul: $day';
  }

  @override
  String get subsBookedOnce =>
      'A megújulások maguktól bekerülnek a kiadások közé, pontosan egyszer.';

  @override
  String get subsIncome => 'Rendszeres bevétel';

  @override
  String get subsIncomeNew => 'Új rendszeres bevétel';

  @override
  String get subsIncomeEdit => 'Rendszeres bevétel szerkesztése';

  @override
  String subsIncomeNext(String day) {
    return 'Következő fizetés: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Törlöd ezt a rendszeres bevételt?';

  @override
  String get calendarTitle => 'Naptár';

  @override
  String get calendarMonth => 'Hónap';

  @override
  String get calendarWeek => 'Hét';

  @override
  String get calendarDay => 'Nap';

  @override
  String get calendarPreviousDay => 'Előző nap';

  @override
  String get calendarNextDay => 'Következő nap';

  @override
  String get calendarNewEvent => 'Új esemény';

  @override
  String get calendarEditEvent => 'Esemény szerkesztése';

  @override
  String get calendarToday => 'Ugrás a mai napra';

  @override
  String get calendarEvents => 'Események';

  @override
  String get calendarFilterTasks => 'Feladatok';

  @override
  String get calendarFilterHabits => 'Szokások';

  @override
  String get calendarFilterGoals => 'Célok';

  @override
  String get calendarFilterMoney => 'Megújulások';

  @override
  String get calendarNothing => 'Nincs terv';

  @override
  String get calendarNothingMessage => 'Szabad nap. Élvezd, vagy töltsd meg.';

  @override
  String get calendarUpcoming => 'Közelgő események';

  @override
  String get calendarNoUpcoming => 'A következő 60 napban nincs esemény.';

  @override
  String get calendarFieldTitle => 'Cím';

  @override
  String get calendarFieldTitleHint => 'Mi történik?';

  @override
  String get calendarFieldAllDay => 'Egész nap';

  @override
  String get calendarFieldStarts => 'Kezdete';

  @override
  String get calendarFieldEnds => 'Vége';

  @override
  String get calendarFieldLocation => 'Helyszín';

  @override
  String get calendarFieldLocationHint => 'Hol?';

  @override
  String get calendarFieldNotes => 'Jegyzetek';

  @override
  String get calendarFieldNotesHint => 'Amire emlékezni szeretnél';

  @override
  String get calendarEndInvalid => 'A vége a kezdete előtt van';

  @override
  String get calendarDeleteTitle => 'Törlöd ezt az eseményt?';

  @override
  String get calendarDeleteMessage => 'Az esemény és az emlékeztetője törlődik.';

  @override
  String get calendarGoalDue => 'Cél határideje';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Állomás ehhez: $goal';
  }

  @override
  String get calendarHabitDone => 'Megvolt';

  @override
  String get calendarRenewal => 'Előfizetés megújulása';

  @override
  String get calendarPreviousWeek => 'Előző hét';

  @override
  String get calendarNextWeek => 'Következő hét';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elem',
      one: '$count elem',
      zero: 'nincs terv',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'eddig: $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Csak ez: $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day és utána';
  }

  @override
  String get calendarDeleteAll => 'Minden időpont';

  @override
  String get calendarFieldUntil => 'Ismétlés eddig';

  @override
  String get calendarSaveTitle => 'Mi változzon?';

  @override
  String get focusTitle => 'Fókusz';

  @override
  String get focusToday => 'Mai fókusz';

  @override
  String focusGoalOf(String goal) {
    return 'cél: $goal';
  }

  @override
  String get focusStart => 'Indítás';

  @override
  String get focusPhaseFocus => 'Fókusz';

  @override
  String get focusPhaseShortBreak => 'Rövid szünet';

  @override
  String get focusPhaseLongBreak => 'Hosszú szünet';

  @override
  String focusRoundOf(String round, String rounds) {
    return '$round. kör / $rounds';
  }

  @override
  String get focusPause => 'Szünet';

  @override
  String get focusResume => 'Folytatás';

  @override
  String get focusFinish => 'Befejezés most';

  @override
  String get focusSkipBreak => 'Szünet kihagyása';

  @override
  String get focusFinishTitle => 'Befejezed ezt a fókuszidőt?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Az eddigi fókuszidő megmarad: $minutes.';
  }

  @override
  String get focusFinishShortMessage =>
      'Kevesebb mint egy perc telt el, ezért semmi sem kerül rögzítésre.';

  @override
  String get focusPausedState => 'Megállítva';

  @override
  String get focusReturn => 'Időzítő megnyitása';

  @override
  String focusEndsAt(String time) {
    return 'Vége: $time';
  }

  @override
  String focusSince(String time) {
    return 'Kezdete: $time';
  }

  @override
  String get focusPlanTitle => 'Ritmus';

  @override
  String get focusPlanEdit => 'Ritmus beállítása';

  @override
  String get focusFieldLength => 'Fókusz';

  @override
  String get focusFieldShortBreak => 'Rövid szünet';

  @override
  String get focusFieldLongBreak => 'Hosszú szünet';

  @override
  String get focusFieldRounds => 'Körök a hosszú szünetig';

  @override
  String get focusFieldGoal => 'Napi cél';

  @override
  String get focusOpenEnded => 'Stopper';

  @override
  String get focusOpenEndedDetail => 'Addig számol, amíg be nem fejezed';

  @override
  String get focusPresets => 'Saját ritmusaid';

  @override
  String get focusPresetName => 'A ritmus mentése így…';

  @override
  String get focusAutoStart => 'Magától folytatódjon';

  @override
  String get focusAutoStartDetail =>
      'A szünetek és a körök koppintás nélkül követik egymást, amíg a Vaelo nyitva van';

  @override
  String get focusKeepAwake => 'Maradjon bekapcsolva a képernyő';

  @override
  String get focusKeepAwakeDetail => 'Amíg az időzítő látható a képernyőn';

  @override
  String get focusTask => 'Min dolgozol';

  @override
  String get focusTaskNone => 'Semmi konkrét';

  @override
  String get focusTaskPick => 'Min fogsz dolgozni?';

  @override
  String get focusDoneTitle => 'Szép munka';

  @override
  String focusDoneMessage(String time) {
    return '$time teljes figyelem.';
  }

  @override
  String get focusBreakDoneTitle => 'Jobb most?';

  @override
  String get focusBreakDoneMessage => 'Vége a szünetnek. Kezdd, amikor jólesik.';

  @override
  String get focusStartShortBreak => 'Rövid szünet indítása';

  @override
  String get focusStartLongBreak => 'Hosszú szünet indítása';

  @override
  String get focusStartNext => 'Következő kör indítása';

  @override
  String get focusLeave => 'Most ennyi elég';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Ez a hét';

  @override
  String get focusGoalLine => 'Cél';

  @override
  String get focusHistory => 'Korábbi fókuszidők';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alkalom',
      one: '$count alkalom',
      zero: 'Nincs alkalom',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Alkalom hozzáadása';

  @override
  String get focusSessionEdit => 'Alkalom szerkesztése';

  @override
  String get focusSessionLength => 'Fókuszban töltött idő';

  @override
  String get focusSessionAhead => 'Ez az alkalom a jövőben érne véget';

  @override
  String get focusAverage => 'Átlag aktív naponként';

  @override
  String get focusBestDay => 'Legjobb nap';

  @override
  String get focusSessionFull => 'Teljes';

  @override
  String get focusSessionPart => 'Korábban befejezve';

  @override
  String get focusDeleteTitle => 'Törlöd ezt a fókuszidőt?';

  @override
  String get focusDeleteMessage => 'Az ideje és az XP-je törlődik.';

  @override
  String get focusEmptyTitle => 'Hely a gondolatoknak';

  @override
  String get focusEmptyMessage => 'Válassz egy dolgot, indítsd el az időzítőt, a többi várhat.';

  @override
  String get focusExactTitle => 'Csengjen időben az időzítő';

  @override
  String get focusExactMessage =>
      'Az Android késleltetheti a végső jelzést, ha a Vaelo nem állíthat be pontos ébresztést.';

  @override
  String get focusExactAllow => 'Engedélyezés';

  @override
  String get focusMinimize => 'Kicsinyítés';

  @override
  String get journalTitle => 'Napló';

  @override
  String get journalToday => 'Milyen volt a mai nap?';

  @override
  String get journalWrite => 'Írd meg a mai bejegyzést';

  @override
  String get journalContinue => 'Mai bejegyzés folytatása';

  @override
  String get journalSearch => 'Keresés a bejegyzésekben';

  @override
  String get journalMoodQuestion => 'Hogy vagy?';

  @override
  String get journalMoodRough => 'Rossz';

  @override
  String get journalMoodLow => 'Szomorú';

  @override
  String get journalMoodSteady => 'Közepes';

  @override
  String get journalMoodGood => 'Jó';

  @override
  String get journalMoodRadiant => 'Ragyogó';

  @override
  String get journalHighlight => 'A nap legszebb pillanata';

  @override
  String get journalHighlightHint => 'Az apróság is számít';

  @override
  String get journalRating => 'Milyen volt a nap összességében?';

  @override
  String journalRatingValue(String rating) {
    return '$rating / 10';
  }

  @override
  String get journalQuestions => 'Három kérdés';

  @override
  String get journalOwnQuestions => 'Saját kérdéseid';

  @override
  String get journalOwnIntro => 'A napló minden nap felteszi őket.';

  @override
  String get journalQuestionNew => 'Új kérdés';

  @override
  String get journalQuestionEdit => 'Kérdés szerkesztése';

  @override
  String get journalQuestionHint => 'Például: Mi nevettetett meg?';

  @override
  String get journalQuestionDrop => 'Ne kérdezze többé';

  @override
  String get journalQuestionsAside => 'Már nem kérdezi';

  @override
  String get journalQuestionAgain => 'Kérdezze újra';

  @override
  String get journalVaeloQuestions => 'A Vaelo kérdései';

  @override
  String get journalVaeloQuestionsDetail => 'Naponta három, mindig más';

  @override
  String get journalAnswerHint => 'A válaszod';

  @override
  String get journalReflection => 'Van még valami a szíveden?';

  @override
  String get journalReflectionHint => 'Írj szabadon. Ez az eszközödön marad.';

  @override
  String get journalPromptGrateful => 'Miért érzel ma hálát?';

  @override
  String get journalPromptLearned => 'Mit tanultál ma?';

  @override
  String get journalPromptProud => 'Mire vagy ma büszke?';

  @override
  String get journalPromptChallenge => 'Mi volt nehéz, és hogyan kezelted?';

  @override
  String get journalPromptEnergy => 'Mi adott ma erőt, és mi vette el?';

  @override
  String get journalPromptKindness => 'Ki volt kedves hozzád, vagy kinek segítettél?';

  @override
  String get journalPromptDifferently => 'Mit csinálnál másképp?';

  @override
  String get journalPromptLookingForward => 'Mit vársz örömmel?';

  @override
  String get journalPromptLetGo => 'Mit engedhetsz el ma este?';

  @override
  String get journalEmptyTitle => 'Itt kezdődik a történeted';

  @override
  String get journalEmptyMessage =>
      'Néhány őszinte sor naponta. Titkosítva, csak ezen az eszközön.';

  @override
  String get journalEntries => 'Bejegyzések';

  @override
  String get journalMonthEmpty => 'Ebben a hónapban nincs bejegyzés.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days nap egymás után',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Törlöd ezt a bejegyzést?';

  @override
  String get journalNoWords => 'Csak a hangulat';

  @override
  String get journalPrivate => 'Privát. Soha nem hagyja el ezt az eszközt.';

  @override
  String get journalFuture => 'Ez a nap még nem jött el.';

  @override
  String get reviewTitle => 'Heti áttekintés';

  @override
  String get reviewScore => 'Heti pontszám';

  @override
  String reviewScoreUp(String points) {
    return '$points ponttal több, mint az előző héten';
  }

  @override
  String reviewScoreDown(String points) {
    return '$points ponttal kevesebb, mint az előző héten';
  }

  @override
  String get reviewScoreSame => 'Ugyanannyi, mint az előző héten';

  @override
  String get reviewScoreNone =>
      'Még kevés az adat. A pontszám akkor jelenik meg, ha tervezel, pipálsz vagy fókuszálsz.';

  @override
  String get reviewCompleted => 'Elvégezve';

  @override
  String get reviewPostponed => 'Elhalasztva';

  @override
  String get reviewHabitRate => 'Szokások';

  @override
  String get reviewFocusTime => 'Fókuszidő';

  @override
  String get reviewCompletedTasks => 'Ami elkészült';

  @override
  String get reviewPostponedTasks => 'Ami továbbkerült';

  @override
  String get reviewNoCompleted => 'Ezen a héten nem készült el feladat.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'és még $count');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Szokások';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done / $expected';
  }

  @override
  String get reviewGoals => 'Haladó célok';

  @override
  String reviewGoalChange(String before, String after) {
    return '$before után most $after';
  }

  @override
  String get reviewNoGoals => 'Ezen a héten egy cél sem mozdult.';

  @override
  String get reviewMoney => 'Pénz';

  @override
  String get reviewMoneyNet => 'Maradt';

  @override
  String get reviewMood => 'Átlagos hangulat';

  @override
  String get reviewNotes => 'Jegyzeteid';

  @override
  String get reviewWins => 'Mi ment jól?';

  @override
  String get reviewWinsHint => 'Kis és nagy sikerek';

  @override
  String get reviewLessons => 'Mit viszel magaddal?';

  @override
  String get reviewLessonsHint => 'Amit megtartanál, változtatnál vagy abbahagynál';

  @override
  String get reviewIntentions => 'E heti szándékok';

  @override
  String get reviewNextIntentions => 'Szándékok a jövő hétre';

  @override
  String get reviewIntentionHint => 'Egy dolog, ami számít';

  @override
  String get reviewIntentionRemove => 'Szándék eltávolítása';

  @override
  String get reviewIntention => 'Szándék';

  @override
  String get reviewNoIntentions => 'Erre a hétre nincs beállítva semmi.';

  @override
  String get achTitle => 'Eredmények';

  @override
  String achLevel(String level) {
    return '$level. szint';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP a következő szintig ($level)';
  }

  @override
  String get achBadges => 'Jelvények';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked / $total';
  }

  @override
  String get achGroupTasks => 'Elvégzett dolgok';

  @override
  String get achGroupHabits => 'Szokások';

  @override
  String get achGroupFocus => 'Fókusz';

  @override
  String get achGroupGoals => 'Célok';

  @override
  String get achGroupReflection => 'Elmélyülés';

  @override
  String get achGroupConsistency => 'Kitartás';

  @override
  String achProgress(String value, String target) {
    return '$value / $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Megszerezve: $day';
  }

  @override
  String get achLocked => 'Még nincs meg';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Színvilágok';

  @override
  String get achRewardsMessage =>
      'Az új szintek új színeket nyitnak meg az egész alkalmazáshoz.';

  @override
  String achRewardLocked(String level) {
    return '$level. szinttől';
  }

  @override
  String get achRewardApplied => 'Használatban';

  @override
  String get achHistory => 'XP-előzmények';

  @override
  String get achHistoryEmpty => 'Az XP itt jelenik meg, amint elkészülsz valamivel.';

  @override
  String get achXpWeek => 'XP az elmúlt 7 napban';

  @override
  String get achSourceTask => 'Feladat elvégezve';

  @override
  String get achSourceHabit => 'Szokás teljesítve';

  @override
  String get achSourceFocus => 'Fókuszidő';

  @override
  String get achSourceGoal => 'Cél elérve';

  @override
  String get achSourceMilestone => 'Állomás elérve';

  @override
  String get achSourceJournal => 'Naplóbejegyzés';

  @override
  String get achSourceReview => 'Heti áttekintés';

  @override
  String get achSourceAchievement => 'Jelvény megszerezve';

  @override
  String get achUnlockedTitle => 'Jelvény megszerezve';

  @override
  String achLevelUpTitle(String level) {
    return '$level. szint';
  }

  @override
  String get achLevelUpMessage => 'A kitartó munkád meglátszik.';

  @override
  String achLevelUpReward(String name) {
    return '$name mostantól elérhető a Színvilágokban.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jelvény megszerezve',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Volt mit tenned. Mind megtalálod az Eredményekben.';

  @override
  String get achContinue => 'Tovább';

  @override
  String get achView => 'Összes megtekintése';

  @override
  String get auraDawn => 'Hajnal';

  @override
  String get auraTide => 'Dagály';

  @override
  String get auraPolar => 'Sarki';

  @override
  String get auraRosewood => 'Rózsafa';

  @override
  String get auraMeadow => 'Rét';

  @override
  String get auraTwilight => 'Alkony';

  @override
  String get auraSolar => 'Napfény';

  @override
  String get badgeFirstStep => 'Első lépés';

  @override
  String get badgeFirstStepInfo => 'Végezd el az első feladatod';

  @override
  String get badgeSteadyHands => 'Biztos kéz';

  @override
  String get badgeSteadyHandsInfo => 'Végezz el 25 feladatot';

  @override
  String get badgeCentury => 'Százas';

  @override
  String get badgeCenturyInfo => 'Végezz el 100 feladatot';

  @override
  String get badgeUnstoppable => 'Megállíthatatlan';

  @override
  String get badgeUnstoppableInfo => 'Végezz el 500 feladatot';

  @override
  String get badgeEyeOnTheBall => 'Szem a célon';

  @override
  String get badgeEyeOnTheBallInfo => 'Végezz el 20 magas fontosságú feladatot';

  @override
  String get badgeThreeInARow => 'Három egymás után';

  @override
  String get badgeThreeInARowInfo => 'Végezz el feladatot 3 egymást követő napon';

  @override
  String get badgeWeekOfWins => 'Sikeres hét';

  @override
  String get badgeWeekOfWinsInfo => 'Végezz el feladatot 7 egymást követő napon';

  @override
  String get badgeMonthOfWins => 'Sikeres hónap';

  @override
  String get badgeMonthOfWinsInfo => 'Végezz el feladatot 30 egymást követő napon';

  @override
  String get badgeSeedPlanted => 'Elvetett mag';

  @override
  String get badgeSeedPlantedInfo => 'Pipálj ki először egy szokást';

  @override
  String get badgeWeekStreak => 'Ritmus';

  @override
  String get badgeWeekStreakInfo => 'Érj el 7-es sorozatot egy szokással';

  @override
  String get badgeTakingRoot => 'Gyökeret ver';

  @override
  String get badgeTakingRootInfo => 'Érj el 21-es sorozatot egy szokással';

  @override
  String get badgeSecondNature => 'Második természet';

  @override
  String get badgeSecondNatureInfo => 'Érj el 66-os sorozatot egy szokással';

  @override
  String get badgeHundredCheckIns => 'Százszor';

  @override
  String get badgeHundredCheckInsInfo => 'Pipálj ki szokásokat 100 alkalommal';

  @override
  String get badgeDeepBreath => 'Mély lélegzet';

  @override
  String get badgeDeepBreathInfo => 'Fejezd be az első fókuszidőd';

  @override
  String get badgeInTheZone => 'Elmerülve';

  @override
  String get badgeInTheZoneInfo => 'Fókuszálj 2 órát egy napon';

  @override
  String get badgeTenHours => 'Tíz óra mélység';

  @override
  String get badgeTenHoursInfo => 'Fókuszálj összesen 10 órát';

  @override
  String get badgeFiftyHours => 'A csend mestere';

  @override
  String get badgeFiftyHoursInfo => 'Fókuszálj összesen 50 órát';

  @override
  String get badgeFirstMilestone => 'Fent a térképen';

  @override
  String get badgeFirstMilestoneInfo => 'Érd el az első állomást';

  @override
  String get badgeSummit => 'Csúcs';

  @override
  String get badgeSummitInfo => 'Érj el egy célt';

  @override
  String get badgeMountainRange => 'Hegylánc';

  @override
  String get badgeMountainRangeInfo => 'Érj el 5 célt';

  @override
  String get badgeDearDiary => 'Kedves naplóm';

  @override
  String get badgeDearDiaryInfo => 'Írd meg az első naplóbejegyzésed';

  @override
  String get badgeHonestWeek => 'Őszinte hét';

  @override
  String get badgeHonestWeekInfo => 'Írj naplót 7 egymást követő napon';

  @override
  String get badgePenInHand => 'Toll a kézben';

  @override
  String get badgePenInHandInfo => 'Írj 25 jegyzetet';

  @override
  String get badgeLookingBack => 'Visszatekintés';

  @override
  String get badgeLookingBackInfo => 'Írd meg az első heti áttekintésed';

  @override
  String get badgeFourSundays => 'Négy vasárnap';

  @override
  String get badgeFourSundaysInfo => 'Írj 4 heti áttekintést';

  @override
  String get badgeLevelFive => 'Felfelé';

  @override
  String get badgeLevelFiveInfo => 'Érd el az 5. szintet';

  @override
  String get badgeLevelTen => 'Delelő';

  @override
  String get badgeLevelTenInfo => 'Érd el a 10. szintet';

  @override
  String get badgeSaveTheDate => 'Beírva a naptárba';

  @override
  String get badgeSaveTheDateInfo => 'Vedd fel az első eseményt a naptárba';

  @override
  String get badgeWellPlanned => 'Jól megtervezve';

  @override
  String get badgeWellPlannedInfo => 'Vegyél fel 25 eseményt a naptárba';

  @override
  String get badgeEveryCoin => 'Minden fillér számít';

  @override
  String get badgeEveryCoinInfo => 'Jegyezd fel az első bevételed vagy kiadásod';

  @override
  String get badgeClearView => 'Tiszta kép';

  @override
  String get badgeClearViewInfo => 'Jegyezz fel bevételt vagy kiadást 30 különböző napon';

  @override
  String get badgeInThePlus => 'Pluszban';

  @override
  String get badgeInThePlusInfo => 'Zárj egy hónapot több bevétellel, mint kiadással';

  @override
  String get timelineTitle => 'Életvonal';

  @override
  String get timelineTasks => 'Feladatok';

  @override
  String get timelineHabits => 'Szokások';

  @override
  String get timelineGoals => 'Célok';

  @override
  String get timelineFocus => 'Fókusz';

  @override
  String get timelineJournal => 'Napló';

  @override
  String get timelineNotes => 'Jegyzetek';

  @override
  String get timelineMoney => 'Pénz';

  @override
  String get timelineBadges => 'Jelvények';

  @override
  String get timelineTaskDone => 'Feladat elvégezve';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days napos sorozat elérve',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Állomás elérve';

  @override
  String get timelineGoal => 'Cél elérve';

  @override
  String timelineFocused(String time) {
    return 'Fókuszidő: $time';
  }

  @override
  String get timelineJournalWritten => 'Naplóbejegyzés megírva';

  @override
  String get timelineNoteWritten => 'Jegyzet megírva';

  @override
  String get timelineEvent => 'Esemény';

  @override
  String get timelineReview => 'Visszatekintés egy hétre';

  @override
  String timelineMoneyIn(String amount) {
    return 'Bevétel: $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Kiadás: $amount';
  }

  @override
  String get timelineBadge => 'Jelvény megszerezve';

  @override
  String get timelineEmptyTitle => 'A vonalad ma indul';

  @override
  String get timelineEmptyMessage =>
      'Elvégzett feladatok, sorozatok, jegyzetek és állomások gyűlnek itt.';

  @override
  String get timelineAllTime => 'Teljes idő';

  @override
  String get statsTitle => 'Statisztika';

  @override
  String get statsDay => 'Nap';

  @override
  String get statsWeek => 'Hét';

  @override
  String get statsMonth => 'Hónap';

  @override
  String get statsYear => 'Év';

  @override
  String statsYearTitle(String year) {
    return 'A te $year éved';
  }

  @override
  String get statsYearBest => 'Legerősebb hónap';

  @override
  String get statsYearHabit => 'Legkitartóbb szokás';

  @override
  String get statsScore => 'Hatékonyság';

  @override
  String get statsScoreInfo => 'Hogyan működik a pontszám';

  @override
  String get statsScoreExplain =>
      'A pontszám az elvégzett feladatokat (40), a teljesített szokásokat (30), a célodhoz mért fókuszidőt (20) és a naplós napokat (10) veszi számba. Amit nem használsz, az kimarad, így sosem rontja a pontszámot.';

  @override
  String get statsNoData => 'Ebben az időszakban nincs rögzítve semmi';

  @override
  String get statsNoDataMessage =>
      'Tervezz be egy feladatot, pipálj ki egy szokást, vagy fókuszálj egy kicsit.';

  @override
  String get statsGrowth => 'Fejlődés az időben';

  @override
  String get statsTasks => 'Feladatok';

  @override
  String get statsTaskRate => 'Teljesítési arány';

  @override
  String get statsTasksDone => 'Elvégezve naponta';

  @override
  String get statsTasksDoneMonth => 'Elvégezve havonta';

  @override
  String statsDoneOf(String done, String total) {
    return '$done / $total kész';
  }

  @override
  String get statsHabits => 'Szokások';

  @override
  String get statsHabitRate => 'Sikerességi arány';

  @override
  String statsHabitDone(String done, String expected) {
    return '$done / $expected teljesítve';
  }

  @override
  String get statsFocus => 'Fókusz';

  @override
  String get statsFocusPerDay => 'Fókusz naponta';

  @override
  String get statsFocusPerMonth => 'Fókusz havonta';

  @override
  String get statsGoals => 'Célok haladása';

  @override
  String get statsMoney => 'Pénz';

  @override
  String get statsMoneyPerDay => 'Napi költés';

  @override
  String get statsMood => 'Hangulat';

  @override
  String get statsPrevious => 'Előző időszak';

  @override
  String get statsNext => 'Következő időszak';

  @override
  String statsPoints(String points) {
    return '$points pont';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points az előző időszakhoz képest';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points az előző időszakhoz képest';
  }

  @override
  String get statsVersusSame => 'Nincs változás az előző időszakhoz képest';

  @override
  String get dashMorning => 'Jó reggelt';

  @override
  String get dashAfternoon => 'Szép napot';

  @override
  String get dashEvening => 'Jó estét';

  @override
  String get dashNight => 'Jó éjszakát';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'a mai napból kész';

  @override
  String get dashNothingPlanned => 'Még nincs terv';

  @override
  String get dashClear => 'Mára minden kész';

  @override
  String get dashArcLabel => 'A mai haladás';

  @override
  String get dashAgenda => 'Következik';

  @override
  String get dashAgendaEmpty => 'Szabad a napod. Add hozzá, ami a legfontosabb.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fontos teendő',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Hamarosan';

  @override
  String get dashOverdue => 'Lejárt';

  @override
  String get dashOverdueMove => 'Mindet áthelyezem mára';

  @override
  String get dashOverdueMoved => 'Áthelyezve mára';

  @override
  String get dashHabits => 'Szokások';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done / $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tegnap $count szokás kimaradt',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Kezdd egyetlen kis szokással.';

  @override
  String get dashGoals => 'Célok';

  @override
  String get dashGoalsEmpty => 'Mit szeretnél elérni?';

  @override
  String get dashFocus => 'Fókusz ma';

  @override
  String get dashFocusStart => 'Indítás';

  @override
  String get dashMoney => 'Pénz ebben a hónapban';

  @override
  String dashMoneySpent(String month) {
    return '${month}i kiadások';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Rögzítsd az első ${month}i kiadást.';
  }

  @override
  String get dashMood => 'Hogy vagy?';

  @override
  String get dashReviewReady => 'Kész a heti áttekintésed';

  @override
  String get dashReviewReadyMessage =>
      'Nézd meg, hogy telt a hét, és készítsd elő a következőt.';

  @override
  String get dashIntentions => 'E heti szándékok';

  @override
  String get dashIntentionsEmpty => 'Válaszd ki, mi számít ezen a héten.';

  @override
  String get dashSpark => 'Egy gondolat mára';

  @override
  String get dashMemories => 'Ezen a napon';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hónapja',
      one: '1 hónapja',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éve',
      one: '1 éve',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'A Ma testreszabása';

  @override
  String get dashCustomizeMessage =>
      'Húzással átrendezheted. Kapcsold ki, amire nincs szükséged.';

  @override
  String get dashQuickTask => 'Feladat';

  @override
  String get dashQuickHabit => 'Szokás';

  @override
  String get dashQuickGoal => 'Cél';

  @override
  String get dashQuickNote => 'Jegyzet';

  @override
  String get dashQuickExpense => 'Kiadás';

  @override
  String get dashQuickIncome => 'Bevétel';

  @override
  String get dashQuickEvent => 'Esemény';

  @override
  String get dashQuickFocus => 'Fókusz';

  @override
  String get dashQuickJournal => 'Napló';

  @override
  String get dashCreateTitle => 'Mi jár a fejedben?';

  @override
  String get shareTitle => 'Mi legyen belőle?';

  @override
  String get shareUnknown => 'A Vaelo nem tudja megnyitni ezt a fájlt.';

  @override
  String get spark1 => 'Egy befejezett dolog felér öt elkezdettel.';

  @override
  String get spark2 => 'A mindennap megtett kis lépésekből távolság lesz.';

  @override
  String get spark3 => 'Kezdd el, mielőtt késznek éreznéd magad.';

  @override
  String get spark4 => 'A pihenés a munka része, nem szünet benne.';

  @override
  String get spark5 => 'A nehezét akkor csináld, amíg fiatal a nap.';

  @override
  String get spark6 => 'Amit ismételsz, azzá válsz.';

  @override
  String get spark7 => 'Hagyj egy kis helyet a napban a szerencsének.';

  @override
  String get spark8 =>
      'A haladás szereti a társaságot. Kapcsold a szokást ahhoz, amit már úgyis csinálsz.';

  @override
  String get spark9 => 'Egy tiszta terv is egyfajta nyugalom.';

  @override
  String get spark10 => 'Nem kell mindent megtenned. Csak a következőt.';

  @override
  String get spark11 => 'A figyelem a legritkább ajándék. Add egyetlen dolognak.';

  @override
  String get spark12 => 'A tegnap lecke, nem ítélet.';

  @override
  String get spark13 => 'Legyen könnyű elkezdeni és nehéz kihagyni.';

  @override
  String get spark14 => 'Mondj egyszer nemet, és igent mondasz valami jobbra.';

  @override
  String get spark15 => 'Ami lassú, az sima, és ami sima, az célba ér.';

  @override
  String get spark16 => 'Ünnepeld a hétköznapokat. Ők viszik a többit.';

  @override
  String get spark17 => 'Ha két perc az egész, legyen az a két perc most.';

  @override
  String get spark18 => 'A nap csendben kel fel. A jó munka is.';

  @override
  String get spark19 => 'Zárd le a napot, és engedd el.';

  @override
  String get spark20 => 'A kíváncsiság messzebbre visz, mint a nyomás.';

  @override
  String get spark21 => 'Írd le, és a fejed elengedheti.';

  @override
  String get hubTitle => 'Terek';

  @override
  String get hubPlan => 'Tervezz';

  @override
  String get hubReflect => 'Gondold át';

  @override
  String get hubGrow => 'Fejlődj';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ma $count esemény',
      one: 'Ma $count esemény',
      zero: 'Ma nincs esemény',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktív cél',
      one: '$count aktív cél',
      zero: 'Nincs aktív cél',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jegyzet',
      one: '$count jegyzet',
      zero: 'Még nincs jegyzet',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return 'E havi kiadás: $amount';
  }

  @override
  String hubFocus(String time) {
    return 'Ma $time';
  }

  @override
  String get hubFocusRunning => 'Időzítő folyamatban';

  @override
  String get hubJournalToday => 'Ma megírva';

  @override
  String get hubJournalOpen => 'Ma még üres';

  @override
  String hubReview(String day) {
    return 'Hét kezdete: $day';
  }

  @override
  String hubAchievements(String level) {
    return '$level. szint';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Kezdete: $date';
  }

  @override
  String get hubStatistics => 'Jelentések és fejlődés';

  @override
  String get hubSettings => 'Megjelenés, emlékeztetők, mentés';

  @override
  String get settingsTitle => 'Beállítások';

  @override
  String get settingsName => 'A neved';

  @override
  String get settingsNameHint => 'Így köszön rád a Vaelo';

  @override
  String get settingsNameNone => 'Nincs megadva';

  @override
  String get settingsAppearance => 'Megjelenés';

  @override
  String get settingsThemeSystem => 'Rendszer';

  @override
  String get settingsThemeLight => 'Világos';

  @override
  String get settingsThemeDark => 'Sötét';

  @override
  String get settingsPureBlack => 'Teljesen fekete';

  @override
  String get settingsPureBlackDetail => 'Kíméli az akkumulátort OLED-kijelzőn';

  @override
  String get settingsReducedEffects => 'Kevesebb effekt';

  @override
  String get settingsReducedEffectsDetail =>
      'Kevesebb elmosás és mozgás, simább futás régebbi telefonon';

  @override
  String get settingsCelebrations => 'Ünneplések';

  @override
  String get settingsCelebrationsDetail => 'Üzenetet mutat minden új szintnél és jelvénynél';

  @override
  String get settingsRegion => 'Nyelv és régió';

  @override
  String get settingsLanguage => 'Nyelv';

  @override
  String get settingsLanguageName => 'Magyar';

  @override
  String get settingsLanguageSystem => 'Az eszköz szerint';

  @override
  String get settingsCurrency => 'Pénznem';

  @override
  String get settingsCurrencyDetail => 'A jel változik, az összegek maradnak';

  @override
  String get settingsOrganize => 'Rendszerezés';

  @override
  String get settingsNotifications => 'Értesítések';

  @override
  String get settingsNotificationsOn => 'Be';

  @override
  String get settingsNotificationsOff => 'Ki';

  @override
  String get settingsData => 'Adatok és mentés';

  @override
  String get settingsAbout => 'A Vaelo névjegye';

  @override
  String get settingsMore => 'Továbbiak';

  @override
  String get settingsFirstWeekday => 'A hét kezdőnapja';

  @override
  String get settingsDayHours => 'A napom';

  @override
  String get settingsDayHoursDetail => 'A Ma oldal íve az első időponttól a másodikig tart.';

  @override
  String get settingsSwipeRight => 'Feladat húzása jobbra';

  @override
  String get settingsSwipeLeft => 'Feladat húzása balra';

  @override
  String get settingsDayStart => 'A napom kezdete';

  @override
  String get settingsDayEnd => 'A napom vége';

  @override
  String get settingsLock => 'Alkalmazászár';

  @override
  String get settingsLockDetail => 'Ujjlenyomattal, arccal vagy a telefon PIN-kódjával nyílik';

  @override
  String get settingsLockMissing => 'Előbb állíts be képernyőzárat a telefonodon.';

  @override
  String get settingsLockAfter => 'Zárolás ideje';

  @override
  String get settingsHideButtons => 'Emlékeztetők gombok nélkül';

  @override
  String get settingsHideButtonsDetail =>
      'Az alkalmazás megnyitása nélkül senki sem pipálhat ki vagy halaszthat el semmit.';

  @override
  String get settingsLockAtOnce => 'Azonnal';

  @override
  String get settingsHide => 'Elrejtés a legutóbbiak közt';

  @override
  String get settingsHideDetail =>
      'Ott üres kártya látszik. Android 12-n és régebbin a képernyőképeket is letiltja.';

  @override
  String get settingsHideTitles => 'Címek elrejtése az emlékeztetőkben és a widgetekben';

  @override
  String get settingsHideTitlesDetail =>
      'Csak azt mondják, hogy valami esedékes, azt nem, hogy mi.';

  @override
  String get settingsPromise => 'Így védjük az adataidat';

  @override
  String get notifTitle => 'Értesítések';

  @override
  String get notifBlockedTitle => 'Az értesítések ki vannak kapcsolva';

  @override
  String get notifBlockedMessage => 'Az Android most nem engedi, hogy a Vaelo értesítsen.';

  @override
  String get notifAllow => 'Engedélyezés';

  @override
  String get notifTopics => 'Emlékeztess ezekre';

  @override
  String get notifTopicTasks => 'Feladatok';

  @override
  String get notifTopicHabits => 'Szokások';

  @override
  String get notifTopicEvents => 'Események';

  @override
  String get notifTopicSubscriptions => 'Előfizetések megújulása';

  @override
  String get notifTopicFocus => 'Fókuszidő és szünetek';

  @override
  String get notifTopicBudgets => 'Fogytán lévő keretek';

  @override
  String get notifTopicGoals => 'Célok és állomások';

  @override
  String get notifSummary => 'Napi áttekintés';

  @override
  String get notifSummaryDetail => 'Ami tervben van, minden nap ebben az időben';

  @override
  String get notifSnooze => 'Halasztás ideje';

  @override
  String get notifSnoozeDetail => 'Amikor elhalasztasz egy emlékeztetőt';

  @override
  String get notifAllDay => 'Egész napos elemek ideje';

  @override
  String get notifAllDayDetail =>
      'Időpont nélküli feladatok és események, valamint megújulások';

  @override
  String get notifExact => 'Pontos idő';

  @override
  String get notifExactOn => 'Az emlékeztetők percre pontosan szólnak';

  @override
  String get notifExactOff => 'Az Android néhány perccel késleltetheti az emlékeztetőket';

  @override
  String get notifLocal =>
      'Minden emlékeztető ezen az eszközön jön létre. Semmi sem megy ki az internetre.';

  @override
  String get notifJournalDetail => 'Minden nap, ha még nem írtál';

  @override
  String get notifReviewDetail => 'A hét utolsó napján';

  @override
  String get notifBackupDetail => '30 nappal az utolsó után';

  @override
  String get dataTitle => 'Adatok és mentés';

  @override
  String get dataBackup => 'Biztonsági mentés';

  @override
  String get dataBackupCreate => 'Mentés készítése';

  @override
  String get dataBackupPlain => 'Jelszó nélkül bárki elolvashatja, akinél ott a fájl.';

  @override
  String get dataBackupSaved => 'Mentés elkészült';

  @override
  String get dataRestore => 'Mentés visszaállítása';

  @override
  String get dataRestoreDetail => 'Lecseréli azt, ami ezen az eszközön van';

  @override
  String get dataRestoreParts => 'Mi kerüljön vissza?';

  @override
  String get dataRestoreTitle => 'Visszaállítod ezt a mentést?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'A mentés dátuma: $date ($rows). Minden, ami most a Vaelóban van, lecserélődik.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Ami a mentésben ($date) ezekből a részekből megvan, lecseréli a mostanit: $parts. Minden más marad, ahogy van.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count bejegyzés');
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Visszaállítás';

  @override
  String get dataRestored => 'Mentés visszaállítva';

  @override
  String get dataExport => 'Exportálás';

  @override
  String get dataExportDetail => 'CSV-fájlok táblázatkezelőkhöz';

  @override
  String get dataExportTasks => 'Feladatok';

  @override
  String get dataExportHabits => 'Szokásnapló';

  @override
  String get dataExportMoney => 'Pénzügyi tételek';

  @override
  String get dataExportFocus => 'Fókuszidők';

  @override
  String get dataExportSaved => 'Fájl elmentve';

  @override
  String get dataExportPages => 'PDF- vagy szövegfájlok';

  @override
  String get dataExportNotesPhotos =>
      'Fotók nélkül. Egyetlen jegyzet a fotóival együtt is menthető.';

  @override
  String get exportFormat => 'Mentés mint';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Papíron és minden képernyőn jól mutat';

  @override
  String get exportText => 'Szövegfájl';

  @override
  String get exportTextDetail => 'Csak a szavak, mindenhol megnyílik';

  @override
  String get exportNothing => 'Még nincs mit menteni.';

  @override
  String get calendarFileExport => 'Naptár exportálása';

  @override
  String get calendarFileExportDetail =>
      'Események és nyitott feladatok más naptáralkalmazásoknak (.ics)';

  @override
  String get calendarFileImport => 'Naptár importálása';

  @override
  String get calendarFileImportDetail => 'Hozzáadja egy .ics fájl eseményeit és feladatait';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hozzáadjunk $count bejegyzést?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Ami már a Vaelóban van, az marad, ahogy van.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bejegyzés már megvan, és kimarad.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count bejegyzés olyan módon ismétlődik, amelyet a Vaelo nem ismer. Csak az első dátum kerül be.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bejegyzés hozzáadva',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'Ebben a fájlban nincs semmi új.';

  @override
  String get calendarFileError => 'Ez a fájl nem naptár.';

  @override
  String get dataReset => 'Újrakezdés';

  @override
  String get dataResetAction => 'Minden adat törlése';

  @override
  String get dataResetDetail => 'Törli az összes feladatot, jegyzetet, tételt és beállítást';

  @override
  String get dataResetTitle => 'Mindent törölsz?';

  @override
  String get dataResetMessage =>
      'A Vaelo minden adata véglegesen törlődik erről az eszközről. Előbb készíts mentést, ha még szükséged lehet rájuk.';

  @override
  String get dataResetAgainTitle => 'Biztos?';

  @override
  String get dataResetAgainMessage => 'Ez az utolsó lépés. Nem lehet visszavonni.';

  @override
  String get dataResetConfirm => 'Minden törlése';

  @override
  String get dataErrorNotJson => 'Ez a fájl nem Vaelo-mentés.';

  @override
  String get dataErrorNewer =>
      'Ez a mentés a Vaelo egy újabb verziójából származik. Előbb frissítsd az alkalmazást.';

  @override
  String get dataErrorCorrupted => 'Ez a mentés sérült. A jelenlegi adataid nem változtak.';

  @override
  String get dataErrorSave => 'A fájlt nem sikerült elmenteni.';

  @override
  String get dataErrorRead => 'A fájlt nem sikerült beolvasni.';

  @override
  String get dataErrorPassword => 'Ez a jelszó nem nyitja a mentést.';

  @override
  String get dataErrorTooLarge => 'Ez a fájl túl nagy a Vaelónak.';

  @override
  String get passwordField => 'Jelszó';

  @override
  String get passwordRepeat => 'Jelszó ismét';

  @override
  String get passwordShow => 'Jelszó megjelenítése';

  @override
  String get passwordHide => 'Jelszó elrejtése';

  @override
  String passwordShort(int count) {
    return 'Legalább $count karakter kell';
  }

  @override
  String get passwordDiffers => 'A két jelszó különbözik';

  @override
  String get dataBackupWithPassword => 'Mentés jelszóval';

  @override
  String get dataBackupWithout => 'Mentés jelszó nélkül';

  @override
  String get dataBackupPasswordNote =>
      'A mentés csak ezzel a jelszóval nyílik. Senki sem tudja visszaállítani, ezért őrizd biztos helyen.';

  @override
  String get dataBackupNone => 'Még nincs mentés';

  @override
  String dataBackupLast(String date) {
    return 'Utolsó mentés: $date';
  }

  @override
  String get autoBackup => 'Automatikus mentés';

  @override
  String get autoBackupOff => 'Minden nap elment egy másolatot az általad választott mappába';

  @override
  String autoBackupOn(String folder) {
    return 'Minden nap ide: „$folder”. Az utolsó napok, hetek és hónapok másolatai megmaradnak.';
  }

  @override
  String get autoBackupFailed => 'Az utolsó másolatot nem sikerült elmenteni';

  @override
  String get autoBackupNow => 'Másolat mentése most';

  @override
  String get autoBackupChange => 'Mappa vagy jelszó módosítása';

  @override
  String get autoBackupStop => 'Kikapcsolás';

  @override
  String get autoBackupStarted => 'Az automatikus mentés be van kapcsolva';

  @override
  String get autoBackupFolderError =>
      'A Vaelo semmit sem tud menteni ebbe a mappába. Válassz másikat.';

  @override
  String get autoBackupToast => 'Az automatikus mentés nem sikerült. Ellenőrizd a mappát.';

  @override
  String get autoBackupLost => 'Az automatikus mentés leállt. Állítsd be újra.';

  @override
  String get dataPasswordTitle => 'Ennek a mentésnek jelszava van';

  @override
  String get dataPasswordOpen => 'Megnyitás';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Ezt $days napig visszavonhatod.';
  }

  @override
  String get dataUndoRestore => 'Utolsó visszaállítás visszavonása';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Visszaállítva: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Visszajön, ami a visszaállítás előtt volt a Vaelóban, és a mostani helyére kerül.';

  @override
  String get vaultAside => 'Adatok, amelyeket nem sikerült megnyitni';

  @override
  String vaultAsideDetail(String day) {
    return 'Félretéve: $day. Koppints, és próbáld újra.';
  }

  @override
  String get vaultAsideTitle => 'Visszahozzuk ezeket az adatokat?';

  @override
  String get vaultAsideMessage => 'Mindent lecserélnek, ami most a Vaelóban van.';

  @override
  String get vaultAsideFailed => 'Ezek az adatok még mindig nem nyithatók meg.';

  @override
  String get dataSamples => 'Mintaadatok törlése';

  @override
  String get dataSamplesDetail => 'Amit te adtál hozzá vagy szerkesztettél, megmarad';

  @override
  String get dataSamplesTitle => 'Törlöd a mintaadatokat?';

  @override
  String get dataSamplesMessage =>
      'Minden minta, amit nem szerkesztettél, véglegesen törlődik a velük szerzett XP-vel és jelvényekkel együtt. A saját dolgaid megmaradnak.';

  @override
  String get dataSamplesDone => 'Mintaadatok törölve';

  @override
  String get searchHint => 'Keresés mindenhol';

  @override
  String get searchIdleTitle => 'Mit keresel?';

  @override
  String get searchIdleMessage =>
      'Feladatok, szokások, célok, jegyzetek, események, pénz és napló egy helyen.';

  @override
  String get searchNothingMessage => 'Próbálj másik vagy rövidebb szót.';

  @override
  String get searchRecent => 'Legutóbbi keresések';

  @override
  String get searchForget => 'Törlés';

  @override
  String get widgetAllDone => 'Mára minden kész';

  @override
  String get widgetFree => 'Nincs semmi tervben';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count tennivaló');
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Nyisd meg a Vaelót, és nézd meg a napodat';

  @override
  String get lockTitle => 'A Vaelo zárolva van';

  @override
  String get lockOpen => 'Feloldás';

  @override
  String get lockReason => 'Vaelo feloldása';

  @override
  String get lockGone =>
      'Az alkalmazászár kikapcsolt, mert ezen a telefonon már nincs képernyőzár.';

  @override
  String get trashToast => 'Törölve';

  @override
  String get trashRestored => 'Visszahozva';

  @override
  String get trashTitle => 'Nemrég törölt';

  @override
  String trashNote(int days) {
    return '$days napig visszahozhatod itt: Adatok és mentés.';
  }

  @override
  String get trashDayTaken => 'Ehhez a naphoz már van bejegyzés. Előbb azt töröld.';

  @override
  String get trashEventGone =>
      'Az esemény, amelyhez ez a dátum tartozik, már nincs meg. Előbb azt hozd vissza.';

  @override
  String get trashEmptyAction => 'Ürítés';

  @override
  String get trashEmptyTitle => 'Nincs itt semmi';

  @override
  String trashEmptyMessage(int days) {
    return 'Amit törölsz, $days napig itt marad, mielőtt végleg eltűnik.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Törölve: $day';
  }

  @override
  String get csvDate => 'Dátum';

  @override
  String get csvTitle => 'Cím';

  @override
  String get csvDone => 'Kész';

  @override
  String get csvDue => 'Határidő';

  @override
  String get csvPriority => 'Fontosság';

  @override
  String get csvCategory => 'Kategória';

  @override
  String get csvTags => 'Címkék';

  @override
  String get csvHabit => 'Szokás';

  @override
  String get csvCount => 'Darab';

  @override
  String get csvTarget => 'Cél';

  @override
  String get csvProgress => 'Haladás százalékban';

  @override
  String get csvRating => 'Értékelés';

  @override
  String get csvText => 'Szöveg';

  @override
  String get csvType => 'Típus';

  @override
  String get csvAmount => 'Összeg';

  @override
  String get csvCurrency => 'Pénznem';

  @override
  String get csvDescription => 'Leírás';

  @override
  String get csvStart => 'Kezdete';

  @override
  String get csvEnd => 'Vége';

  @override
  String get csvMinutes => 'Perc';

  @override
  String get csvTask => 'Feladat';

  @override
  String get csvYes => 'igen';

  @override
  String get csvNo => 'nem';

  @override
  String get aboutTitle => 'Névjegy';

  @override
  String get aboutTagline => 'A napod, a megfelelő fényben.';

  @override
  String aboutVersion(String version, String build) {
    return 'Verzió: $version ($build)';
  }

  @override
  String get aboutDescription =>
      'A Vaelo egy nyugodt helyen fogja össze a feladatokat, szokásokat, célokat, jegyzeteket, a pénzt és a fókuszt. Fiók és internet nélkül működik.';

  @override
  String get aboutPrivacy => 'Adatvédelem';

  @override
  String get aboutLicenses => 'Nyílt forráskódú licencek';

  @override
  String get errorsTitle => 'Hibalista';

  @override
  String get errorsNote =>
      'Ez a lista a telefonodon marad. Csak azt nevezi meg, hol hibázott az alkalmazás, és semmi olyat nem tartalmaz, amit te írtál. Ha hibát jelentesz, elmentheted és mellékelheted.';

  @override
  String get errorsEmptyTitle => 'Nincs hiba';

  @override
  String get errorsEmptyMessage => 'Ha valami elromlik, az ide kerül.';

  @override
  String get errorsClear => 'Lista törlése';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count licenc');
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Ingyenes és nyílt forráskódú, MIT-licenccel';

  @override
  String get creditsTitle => 'Közreműködők';

  @override
  String get creditsRole => 'Fejlesztés';

  @override
  String creditsText(String name) {
    return 'A Vaelo tervezője és fejlesztője: $name.';
  }

  @override
  String get creditsOpen => 'GitHub-profil megnyitása';

  @override
  String get creditsFailed => 'Egyetlen alkalmazás sem tudta megnyitni a hivatkozást.';

  @override
  String get privacyTitle => 'Adatvédelem';

  @override
  String get privacyIntro => 'A Vaelo úgy készült, hogy az életed a tiéd maradjon.';

  @override
  String get privacyLocalTitle => 'Minden itt marad';

  @override
  String get privacyLocal =>
      'Az adataid csak ezen az eszközön vannak. Nincs fiók, nincs szerver, nincs felhő.';

  @override
  String get privacyEncryptedTitle => 'Titkosított tárolás';

  @override
  String get privacyEncrypted =>
      'Az adatbázist véletlenszerű kulcs titkosítja, amelyet az Android Keystore véd.';

  @override
  String get privacyOfflineTitle => 'Nincs internet-hozzáférés';

  @override
  String get privacyOffline =>
      'A Vaelo nem tud csatlakozni a hálózatra. Nincs elemzés, reklám, sem követés.';

  @override
  String get privacyRemindersTitle => 'Helyi emlékeztetők';

  @override
  String get privacyReminders =>
      'Az értesítések az eszközödön jönnek létre, és a zárolt képernyőn elrejtik a tartalmukat, ha az Android így van beállítva. Az emlékeztetőkhöz és a widgethez a megjelenő címek a titkosított adatbázison kívül is megvannak, egy olyan mappában, amelyet más alkalmazások nem tudnak olvasni.';

  @override
  String get privacyBackupTitle => 'A mentésekről te döntesz';

  @override
  String get privacyBackup =>
      'Az adatok csak akkor hagyják el a Vaelót, ha mentést készítesz, mappát választasz az automatikus mentésekhez, vagy valamit fájlként mentesz. Az Android automatikus felhőmentése ki van kapcsolva ennél az alkalmazásnál.';

  @override
  String get welcomeTitle => 'Üdv a Vaelóban';

  @override
  String get welcomeMessage =>
      'Feladatok, szokások, célok, jegyzetek, pénz és fókusz. Egy nyugodt hely, teljes egészében a telefonodon.';

  @override
  String get welcomeStart => 'Kezdjük';

  @override
  String get welcomePointOffline => 'Internet és fiók nélkül működik';

  @override
  String get welcomePointPrivate => 'Titkosítva, csak ezen az eszközön';

  @override
  String get welcomePointTogether => 'Minden összekapcsolva, egy nézetben';

  @override
  String get setupTitle => 'Szabd magadra';

  @override
  String get setupName => 'Hogyan szólítson a Vaelo?';

  @override
  String get setupNameHint => 'A neved (nem kötelező)';

  @override
  String get setupTheme => 'Melyik fényt szereted?';

  @override
  String get setupCurrency => 'A pénznemed';

  @override
  String get setupContinue => 'Tovább';

  @override
  String get readyTitle => 'Kezdd, amikor jólesik';

  @override
  String get readyMessage => 'Indulj tiszta lappal, vagy nézz körül előbb mintaadatokkal.';

  @override
  String get readyFresh => 'Tiszta lappal kezdek';

  @override
  String get readySample => 'Felfedezés mintaadatokkal';

  @override
  String get readySampleNote =>
      'A mintaadatokat bármikor törölheted itt: Beállítások, Adatok és mentés.';

  @override
  String get readyRestore => 'Van mentésem';

  @override
  String get readyLoading => 'Készül a napod…';

  @override
  String get sampleHabitWalk => 'Reggeli séta';

  @override
  String get sampleHabitRead => 'Olvass el 20 oldalt';

  @override
  String get sampleHabitWater => 'Igyál vizet';

  @override
  String get sampleHabitStrength => 'Erősítő edzés';

  @override
  String get sampleHabitMeditate => 'Meditáció';

  @override
  String get sampleHabitPlan => 'Tervezd meg a holnapot';

  @override
  String get sampleGoalRun => 'Fuss 10 kilométert';

  @override
  String get sampleGoalRunInfo => 'Lassan építsd fel: heti két könnyű futás és egy hosszú.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Indítsd el a portfóliómat';

  @override
  String get sampleGoalPortfolioInfo => 'Egy kis oldal öt projekttel, amelyek fontosak nekem.';

  @override
  String get sampleGoalPortfolioStep1 => 'Válassz ki öt projektet';

  @override
  String get sampleGoalPortfolioStep2 => 'Írd meg az esettanulmányokat';

  @override
  String get sampleGoalPortfolioStep3 => 'Tervezd meg a kezdőlapot';

  @override
  String get sampleGoalPortfolioStep4 => 'Építsd meg, és próbáld ki mobilon';

  @override
  String get sampleGoalPortfolioStep5 => 'Tedd közzé, és oszd meg';

  @override
  String get sampleGoalTrip => 'Gyűjts Japánra';

  @override
  String get sampleGoalTripInfo => 'Két hét tavasszal: Tokió, Kiotó és a tengerpart.';

  @override
  String get sampleGoalPhoto => 'Végezd el a fotós tanfolyamot';

  @override
  String get sampleGoalPhotoStep1 => 'Fény és kompozíció';

  @override
  String get sampleGoalPhotoStep2 => 'Utcai fotózás';

  @override
  String get sampleGoalPhotoStep3 => 'Záróprojekt';

  @override
  String get sampleTaskSlides => 'Fejezd be a negyedéves prezentációt';

  @override
  String get sampleTaskSlidesInfo => 'Legfeljebb tíz dia. Kezdd az ügyfél történetével.';

  @override
  String get sampleTaskSlidesStep1 => 'Frissítsd a számokat';

  @override
  String get sampleTaskSlidesStep2 => 'Egyszerűsítsd a diagramokat';

  @override
  String get sampleTaskSlidesStep3 => 'Próbáld el egyszer hangosan';

  @override
  String get sampleTaskInbox => 'Válaszolj három fontos e-mailre';

  @override
  String get sampleTaskStandup => 'Rövid egyeztetés a csapattal';

  @override
  String get sampleTaskCase => 'Írd meg a második esettanulmányt';

  @override
  String get sampleTaskGroceries => 'Heti bevásárlás';

  @override
  String get sampleTaskPlants => 'Öntözd meg a növényeket';

  @override
  String get sampleTaskCall => 'Hívd fel a nagyit';

  @override
  String get sampleTaskDentist => 'Foglalj időpontot az autószervizbe';

  @override
  String get sampleTaskBill => 'Küldd el a számlát';

  @override
  String get sampleTaskHero => 'Vázold fel a portfólió kezdőlapját';

  @override
  String get sampleTaskShoes => 'Vegyél új futócipőt';

  @override
  String get sampleTaskHotel => 'Hasonlíts össze kiotói szállodákat';

  @override
  String get sampleTaskReport => 'Nézd át a csapat jelentését';

  @override
  String get sampleTaskPassport => 'Újítsd meg az útleveled';

  @override
  String get samplePast1 => 'Készítsd elő a megbeszélés napirendjét';

  @override
  String get samplePast2 => 'Rendezd az asztali fájlokat';

  @override
  String get samplePast3 => 'Fizesd be a villanyszámlát';

  @override
  String get samplePast4 => 'Vázold fel a blogbejegyzést';

  @override
  String get samplePast5 => 'Javítsd meg a konyhai lámpát';

  @override
  String get samplePast6 => 'Mentsd le a fényképeket';

  @override
  String get samplePast7 => 'Küldj visszajelzést a tervről';

  @override
  String get samplePast8 => 'Vedd át a csomagot';

  @override
  String get samplePast9 => 'Tervezd meg a hétvégi kirándulást';

  @override
  String get samplePast10 => 'Frissítsd a projekt ütemtervét';

  @override
  String get samplePast11 => 'Rakj rendet az íróasztalon';

  @override
  String get samplePast12 => 'Tanulj meg tíz új szót';

  @override
  String get samplePast13 => 'Készítsd el a holnapi ebédet';

  @override
  String get samplePast14 => 'Írd meg a kiadási jegyzeteket';

  @override
  String get samplePast15 => 'Vidd vissza a könyvtári könyveket';

  @override
  String get samplePast16 => 'Nyújts tíz percet';

  @override
  String get sampleTagDeep => 'mély munka';

  @override
  String get sampleTagQuick => 'gyors';

  @override
  String get sampleTagTravel => 'utazás';

  @override
  String get sampleTagKitchen => 'konyha';

  @override
  String get sampleNoteKyotoTitle => 'Kiotó négy nap alatt';

  @override
  String get sampleNoteKyoto =>
      'Indulj korán\n• Fusimi Inari nyolc előtt\n• Tea Udzsiban a második napon\n• Hagyj egy délutánt terv nélkül\nA templomok mögötti csendes utcák a legszebbek.';

  @override
  String get sampleNoteIdeasTitle => 'Ötletek a portfólióhoz';

  @override
  String get sampleNoteIdeas =>
      'A folyamatot mutasd, ne csak az eredményt.\nProjektenként egy oldal, és egy mondat arról, miért volt fontos.';

  @override
  String get sampleNoteMarketTitle => 'Hétvégi piac';

  @override
  String get sampleNoteMarket1 => 'Paradicsom';

  @override
  String get sampleNoteMarket2 => 'Friss bazsalikom';

  @override
  String get sampleNoteMarket3 => 'Kovászos kenyér';

  @override
  String get sampleNoteMarket4 => 'Olajbogyó';

  @override
  String get sampleNotePastaTitle => 'Citromos tészta';

  @override
  String get sampleNotePasta =>
      'Először a héja, a leve a végén. Tegyél félre egy csésze főzővizet, és mindent a serpenyőben fejezz be.';

  @override
  String get sampleNoteBooksTitle => 'Olvasnivalók';

  @override
  String get sampleNoteBooks1 => 'Egy regény a tengerhez';

  @override
  String get sampleNoteBooks2 => 'Valami az építészetről';

  @override
  String get sampleNoteBooks3 => 'Esszék a vonatútra';

  @override
  String get sampleNoteMeetingTitle => 'Csapatműhely';

  @override
  String get sampleNoteMeeting =>
      'Döntések\n• Először az új üdvözlőképernyő jelenjen meg\n• Hónap végéig teszt öt emberrel';

  @override
  String get sampleNoteQuoteTitle => 'Érdemes megjegyezni';

  @override
  String get sampleNoteQuote =>
      'A tisztánlátás a cselekvésből jön, nem abból, hogy gondolkodunk rajta.';

  @override
  String get sampleMoneySalary => 'Fizetés';

  @override
  String get sampleMoneyFreelance => 'Logótervezés';

  @override
  String get sampleMoneyRent => 'Lakbér';

  @override
  String get sampleMoneyMarket => 'Termelői piac';

  @override
  String get sampleMoneySupermarket => 'Szupermarket';

  @override
  String get sampleMoneyTrain => 'Vonatjegy';

  @override
  String get sampleMoneyFuel => 'Üzemanyag';

  @override
  String get sampleMoneyCoffee => 'Kávé egy baráttal';

  @override
  String get sampleMoneyDinner => 'Vacsora étteremben';

  @override
  String get sampleMoneyLunch => 'Ebéd a sarkon';

  @override
  String get sampleMoneyCinema => 'Mozi';

  @override
  String get sampleMoneyBooks => 'Könyvesbolt';

  @override
  String get sampleMoneyPharmacy => 'Gyógyszertár';

  @override
  String get sampleMoneyShoes => 'Télikabát';

  @override
  String get sampleSubMusic => 'Zenei szolgáltatás';

  @override
  String get sampleSubCloud => 'Felhőtárhely';

  @override
  String get sampleSubGym => 'Mászóterem';

  @override
  String get sampleSubMagazine => 'Dizájnmagazin';

  @override
  String get sampleAccountBank => 'Folyószámla';

  @override
  String get sampleAccountCash => 'Készpénz';

  @override
  String get sampleAccountSavings => 'Megtakarítás';

  @override
  String get sampleEventDinner => 'Vacsora Majával';

  @override
  String get sampleEventDinnerPlace => 'A kiskert';

  @override
  String get sampleEventWorkshop => 'Csapatműhely';

  @override
  String get sampleEventWorkshopPlace => '4-es terem';

  @override
  String get sampleEventDentist => 'Fogorvos';

  @override
  String get sampleEventTrip => 'Hétvége a hegyekben';

  @override
  String get sampleEventConcert => 'Szabadtéri koncert';

  @override
  String get sampleDay1 => 'Kávé a napon, mielőtt bárki más felébredt.';

  @override
  String get sampleDay2 => 'A prezentáció jobban sikerült, mint vártam.';

  @override
  String get sampleDay3 => 'Hosszú beszélgetés egy régi baráttal.';

  @override
  String get sampleDay4 => 'Megtaláltam a hibát, amely egész héten bosszantott minket.';

  @override
  String get sampleDay5 => 'Valami újat főztem, és sikerült.';

  @override
  String get sampleDay6 => 'Messzebbre futottam, mint valaha.';

  @override
  String get sampleDay7 => 'Egy este képernyő nélkül.';

  @override
  String get sampleDay8 => 'Valaki megköszönt egy apróságot, amit már el is felejtettem.';

  @override
  String get sampleDay9 => 'Egy nagyon jó könyv első oldala.';

  @override
  String get sampleDay10 => 'Eső az ablakon, és sehová sem kell menni.';

  @override
  String get sampleReflection1 =>
      'Csendes nap. Feltűnt, hogy jobban dolgozom, ha a telefon a másik szobában van.';

  @override
  String get sampleReflection2 =>
      'Túl sok megbeszélés, de a hazafelé séta mindent helyrerakott.';

  @override
  String get sampleReflection3 =>
      'Lassú reggeleket szeretnék. Azok döntik el, milyen lesz a többi.';

  @override
  String get sampleAnswer1 => 'Hogy ma volt elég idő.';

  @override
  String get sampleAnswer2 => 'Elkezdeni a munka nagyobbik fele.';

  @override
  String get sampleWin1 => 'Megmaradt a sétasorozat, és elkészült a prezentáció.';

  @override
  String get sampleWin2 => 'Három este valódi fókusszal a portfólión.';

  @override
  String get sampleLesson1 => 'Kevesebb terv hétfőre.';

  @override
  String get sampleLesson2 => 'Délelőtt fókusz, délután megbeszélések.';

  @override
  String get sampleIntention1 => 'Fejezd be a második esettanulmányt';

  @override
  String get sampleIntention2 => 'Két futás és egy hosszú séta';

  @override
  String get sampleIntention3 => 'Egy este internet nélkül';
}

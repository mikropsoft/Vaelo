// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Sulje';

  @override
  String get commonBack => 'Takaisin';

  @override
  String get commonCancel => 'Peruuta';

  @override
  String get commonSave => 'Tallenna';

  @override
  String get commonDone => 'Valmis';

  @override
  String get commonDelete => 'Poista';

  @override
  String get commonEdit => 'Muokkaa';

  @override
  String get commonClear => 'Tyhjennä';

  @override
  String get commonUndo => 'Kumoa';

  @override
  String get commonRedo => 'Tee uudelleen';

  @override
  String get commonAdd => 'Lisää';

  @override
  String get tasksDuplicate => 'Monista';

  @override
  String get commonNone => 'Ei mitään';

  @override
  String get commonAll => 'Kaikki';

  @override
  String get commonMore => 'Lisää valintoja';

  @override
  String get commonSearch => 'Hae';

  @override
  String get commonFilter => 'Suodata';

  @override
  String get commonLoading => 'Ladataan';

  @override
  String get commonSeeAll => 'Näytä kaikki';

  @override
  String get commonOff => 'Pois';

  @override
  String get commonOn => 'Päällä';

  @override
  String get commonDecrease => 'Vähennä';

  @override
  String get commonIncrease => 'Lisää';

  @override
  String get commonRequired => 'Tämä kenttä on pakollinen';

  @override
  String get commonDiscardTitle => 'Hylätäänkö muutokset?';

  @override
  String get commonDiscardMessage => 'Tässä tekemiäsi muutoksia ei tallenneta.';

  @override
  String get commonDiscard => 'Hylkää';

  @override
  String get commonNoResults => 'Mitään ei löytynyt';

  @override
  String get commonNoResultsMessage => 'Kokeile toista sanaa tai vähempiä suodattimia.';

  @override
  String get errorTitle => 'Se ei onnistunut';

  @override
  String get errorMessage => 'Tietosi ovat turvassa tällä laitteella. Yritä uudelleen.';

  @override
  String get errorRetry => 'Yritä uudelleen';

  @override
  String get vaultTitle => 'Vaelo ei voi avata tietojasi';

  @override
  String get vaultMessage =>
      'Tietojasi suojaavaa avainta ei voitu lukea. Mitään ei ole poistettu. Puhelimen käynnistäminen uudelleen auttaa usein.';

  @override
  String get vaultMessageKeyGone =>
      'Tietojasi suojaavaa avainta ei enää ole, joten kukaan ei voi avata näitä tietoja. Vain varmuuskopio voi tuoda ne takaisin.';

  @override
  String get vaultMessageFull =>
      'Puhelimessa ei ole enää tilaa. Mitään ei ole poistettu. Vapauta hieman tilaa ja yritä uudelleen.';

  @override
  String get vaultMessageUpgrade =>
      'Tietojasi ei voitu valmistella tälle Vaelon versiolle. Ne ovat yhä tallessa sellaisina kuin olivat. Käynnistä puhelin uudelleen ja yritä sitten uudelleen.';

  @override
  String get vaultMessageOther =>
      'Tietojesi avaamisessa meni jokin vikaan. Mitään ei ole poistettu. Puhelimen käynnistäminen uudelleen auttaa usein.';

  @override
  String get vaultRetry => 'Yritä uudelleen';

  @override
  String get saveFailed => 'Tallennus ei onnistunut. Yritä uudelleen.';

  @override
  String get saveRetrying => 'Ei vielä tallennettu. Vaelo yrittää edelleen.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tallentamatta jäänyttä tekstiä on nyt muistioina.',
      one: 'Tallentamatta jäänyt teksti on nyt muistio.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Tiedot, joita ei voi avata, poistetaan ja korvataan kopiolla päivältä $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Tiedot, joita ei voi avata, siirretään syrjään $days päiväksi ja korvataan kopiolla päivältä $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'Tiedot, joita ei voi avata, poistetaan pysyvästi, ja Vaelo alkaa tyhjänä.';

  @override
  String vaultResetAside(int days) {
    return 'Tiedot, joita ei voi avata, siirretään syrjään $days päiväksi, ja Vaelo alkaa tyhjänä. Kohdassa Asetukset → Tiedot ja varmuuskopio voit yrittää avata ne uudelleen.';
  }

  @override
  String get dayToday => 'Tänään';

  @override
  String get dayTomorrow => 'Huomenna';

  @override
  String get dayYesterday => 'Eilen';

  @override
  String get dayNextWeek => 'Ensi viikolla';

  @override
  String get timeAllDay => 'Koko päivä';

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
  String get pickerDate => 'Valitse päivä';

  @override
  String get pickerTime => 'Valitse aika';

  @override
  String get pickerHour => 'Tunti';

  @override
  String get pickerMinute => 'Minuutti';

  @override
  String pickerUseTime(String time) {
    return 'Käytä: $time';
  }

  @override
  String get pickerPreviousMonth => 'Edellinen kuukausi';

  @override
  String get pickerNextMonth => 'Seuraava kuukausi';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Kuvake $_temp0';
  }

  @override
  String get hueDawn => 'Aamunoranssi';

  @override
  String get hueTide => 'Merenvihreä';

  @override
  String get hueGold => 'Kulta';

  @override
  String get hueSky => 'Taivaansininen';

  @override
  String get hueLeaf => 'Lehdenvihreä';

  @override
  String get hueRose => 'Ruusu';

  @override
  String get hueIris => 'Iiriksenvioletti';

  @override
  String get hueClay => 'Savi';

  @override
  String get navToday => 'Tänään';

  @override
  String get navTasks => 'Tehtävät';

  @override
  String get navHabits => 'Tavat';

  @override
  String get navSpaces => 'Tilat';

  @override
  String get navCreate => 'Luo jotain uutta';

  @override
  String get moduleCalendar => 'Kalenteri';

  @override
  String get moduleGoals => 'Tavoitteet';

  @override
  String get moduleNotes => 'Muistiot';

  @override
  String get moduleFinance => 'Rahat';

  @override
  String get moduleFocus => 'Keskittyminen';

  @override
  String get moduleJournal => 'Päiväkirja';

  @override
  String get moduleReview => 'Viikkokatsaus';

  @override
  String get moduleAchievements => 'Saavutukset';

  @override
  String get moduleTimeline => 'Elämän aikajana';

  @override
  String get moduleStatistics => 'Tilastot';

  @override
  String get moduleSettings => 'Asetukset';

  @override
  String get categoryPersonal => 'Oma';

  @override
  String get categoryWork => 'Työ';

  @override
  String get categoryHome => 'Koti';

  @override
  String get categoryErrands => 'Asiointi';

  @override
  String get categoryStudy => 'Opiskelu';

  @override
  String get categoryHealth => 'Terveys';

  @override
  String get categoryMind => 'Mieli';

  @override
  String get categoryMovement => 'Liikunta';

  @override
  String get categoryGrowth => 'Kehitys';

  @override
  String get categoryCareer => 'Ura';

  @override
  String get categoryWellbeing => 'Hyvinvointi';

  @override
  String get categoryLearning => 'Oppiminen';

  @override
  String get categoryFinances => 'Talous';

  @override
  String get categoryRelationships => 'Ihmissuhteet';

  @override
  String get categoryIdeas => 'Ideat';

  @override
  String get categoryReference => 'Hakutieto';

  @override
  String get categoryGroceries => 'Ruokaostokset';

  @override
  String get categoryHousing => 'Asuminen';

  @override
  String get categoryTransport => 'Liikenne';

  @override
  String get categoryDining => 'Ulkona syöminen';

  @override
  String get categoryLeisure => 'Vapaa-aika';

  @override
  String get categoryShopping => 'Ostokset';

  @override
  String get categorySubscriptions => 'Tilaukset';

  @override
  String get categorySalary => 'Palkka';

  @override
  String get categoryFreelance => 'Freelance';

  @override
  String get categoryGifts => 'Lahjat';

  @override
  String get categoryOtherIncome => 'Muut tulot';

  @override
  String get categoryNone => 'Ei luokkaa';

  @override
  String get categoryField => 'Luokka';

  @override
  String get categoryNew => 'Uusi luokka';

  @override
  String get categoryEdit => 'Muokkaa luokkaa';

  @override
  String get categoryName => 'Nimi';

  @override
  String get categoryNameHint => 'Esimerkiksi Puutarha';

  @override
  String get categoryColor => 'Väri';

  @override
  String get categoryIcon => 'Kuvake';

  @override
  String get categoryDeleteTitle => 'Poistetaanko tämä luokka?';

  @override
  String get categoryDeleteMessage =>
      'Sen sisältö säilyy ja menettää vain luokkansa. Luokan budjetti poistetaan.';

  @override
  String get categoriesTitle => 'Luokat';

  @override
  String get categoriesTasks => 'Tehtävät';

  @override
  String get categoriesHabits => 'Tavat';

  @override
  String get categoriesGoals => 'Tavoitteet';

  @override
  String get categoriesNotes => 'Muistiot';

  @override
  String get reminderField => 'Muistutus';

  @override
  String get reminderAdd => 'Lisää aika';

  @override
  String get reminderNone => 'Ei muistutusta';

  @override
  String get reminderAtTime => 'Tasan silloin';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuuttia ennen',
      one: '$minutes minuutti ennen',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours tuntia ennen',
      one: '$hours tunti ennen',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days päivää ennen',
      one: '$days päivä ennen',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Sallitaanko ilmoitukset?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo tarvitsee luvan muistuttaa sinua. Muistutukset luodaan vain tällä laitteella.';

  @override
  String get reminderPermissionAllow => 'Salli';

  @override
  String get reminderBlocked => 'Vaelon ilmoitukset on estetty Androidin asetuksissa.';

  @override
  String get reminderOpenSettings => 'Avaa asetukset';

  @override
  String get tagsField => 'Tunnisteet';

  @override
  String get tagsHint => 'Lisää tunniste';

  @override
  String tagsRemove(String name) {
    return 'Poista tunniste $name';
  }

  @override
  String get tagsEmptyTitle => 'Ei vielä tunnisteita';

  @override
  String get tagsEmptyMessage => 'Tehtäville ja muistioille antamasi tunnisteet kootaan tähän.';

  @override
  String get tagsPageDetail => 'Nimeä uudelleen, yhdistä tai poista';

  @override
  String get tagsEdit => 'Muokkaa tunnistetta';

  @override
  String tagsMerge(String name) {
    return 'Yhdistä tunnisteeseen #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Kaikki, missä on #$tag, saa sen tilalle #$name.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Poistetaanko #$name kaikkialta?';
  }

  @override
  String get tagsRemoveMessage => 'Tehtävät ja muistiot säilyvät.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tehtävää',
      one: '$count tehtävä',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Tätä ei enää ole';

  @override
  String get commonMissingMessage =>
      'Se on ehkä poistettu. Palaa takaisin nähdäksesi kaiken muun.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Määräaika: $when';
  }

  @override
  String get notifyHabitBody => 'Pienikin askel lasketaan. Aloita, kun sinulle sopii.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days päivän putkesi odottaa tätä päivää.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name uusiutuu pian';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Budjetti tuli täyteen';

  @override
  String get notifyBudgetCloseTitle => 'Budjetti on melkein käytetty';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: $spent / $budget käytetty tässä kuussa.';
  }

  @override
  String get notifyFocusDoneTitle => 'Keskittymisjakso valmis';

  @override
  String get notifyFocusDoneBody => 'Hyvin tehty. Nyt on tauon aika.';

  @override
  String get notifyBreakDoneTitle => 'Tauko on ohi';

  @override
  String get notifyBreakDoneBody => 'Valmiina seuraavaan kierrokseen?';

  @override
  String get notifyFocusRunning => 'Keskittyminen käynnissä';

  @override
  String get notifyBreakRunning => 'Tauolla';

  @override
  String get notifyFocusLiveBody => 'Palaa Vaeloon napauttamalla.';

  @override
  String get channelTasks => 'Tehtävien muistutukset';

  @override
  String get channelHabits => 'Tapojen muistutukset';

  @override
  String get channelEvents => 'Tapahtumien muistutukset';

  @override
  String get channelSubscriptions => 'Tilausten uusiutumiset';

  @override
  String get channelFocus => 'Keskittyminen ja tauot';

  @override
  String get channelFocusLive => 'Käynnissä oleva ajastin';

  @override
  String get channelBudgets => 'Budjettihälytykset';

  @override
  String get channelJournal => 'Päiväkirjan muistutus';

  @override
  String get channelReview => 'Viikkokatsauksen muistutus';

  @override
  String get channelBackup => 'Varmuuskopion muistutus';

  @override
  String get channelGoals => 'Tavoitteiden muistutukset';

  @override
  String get channelSummary => 'Päivän yleiskatsaus';

  @override
  String get notifyActionDone => 'Valmis';

  @override
  String notifyActionSnooze(String time) {
    return '$time päästä';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name on tulossa pian';
  }

  @override
  String get notifyJournalTitle => 'Millainen päiväsi oli?';

  @override
  String get notifyJournalBody => 'Muutama sana päiväkirjaan riittää.';

  @override
  String get notifyReviewTitle => 'Aika katsoa taaksepäin';

  @override
  String get notifyReviewBody => 'Viikkosi on valmis katsaukseen.';

  @override
  String get notifyBackupTitle => 'Aika varmuuskopioida';

  @override
  String get notifyBackupNever => 'Sinulla ei ole vielä varmuuskopiota.';

  @override
  String notifyBackupLast(String date) {
    return 'Viimeisin varmuuskopiosi on päivältä $date.';
  }

  @override
  String get notifySummaryTitle => 'Päiväsi';

  @override
  String get notifyHidden => 'Avaa Vaelo, niin näet sen.';

  @override
  String get tasksTitle => 'Tehtävät';

  @override
  String get tasksViewToday => 'Tänään';

  @override
  String get tasksViewUpcoming => 'Tulossa';

  @override
  String get tasksViewOverdue => 'Myöhässä';

  @override
  String get tasksViewAll => 'Avoimet';

  @override
  String get tasksViewDone => 'Valmiit';

  @override
  String get tasksSearchHint => 'Hae tehtäviä, tunnisteita ja vaiheita';

  @override
  String get tasksQuickAdd => 'Lisää tehtävä tälle päivälle';

  @override
  String get tasksQuickAddAny => 'Lisää tehtävä';

  @override
  String tasksQuickHelp(String time) {
    return 'Kirjoita päivä kuten ”huomenna”, rytmi kuten ”joka maanantai”, kellonaika kuten $time, #sana tunnisteeksi tai !, !! ja !!! tärkeydeksi';
  }

  @override
  String get tasksQuickDays =>
      'joka, viime, ensi, seuraava, edellinen |  | tänään | huomenna | ylihuomenna | maanantai, maanantaina | tiistai, tiistaina | keskiviikko, keskiviikkona | torstai, torstaina | perjantai, perjantaina | lauantai, lauantaina | sunnuntai, sunnuntaina';

  @override
  String get tasksQuickRepeats =>
      'joka päivä, päivittäin | joka viikko, viikoittain | joka kuukausi, kuukausittain | joka vuosi, vuosittain | joka arkipäivä, arkipäivisin | joka maanantai, maanantaisin | joka tiistai, tiistaisin | joka keskiviikko, keskiviikkoisin | joka torstai, torstaisin | joka perjantai, perjantaisin | joka lauantai, lauantaisin | joka sunnuntai, sunnuntaisin | # päivän välein | # viikon välein | # kuukauden välein';

  @override
  String tasksQuickAdded(String day) {
    return 'Tehtävä lisätty: $day';
  }

  @override
  String get tasksNew => 'Uusi tehtävä';

  @override
  String get tasksEdit => 'Muokkaa tehtävää';

  @override
  String get tasksFieldTitle => 'Otsikko';

  @override
  String get tasksFieldTitleHint => 'Mitä pitää tehdä?';

  @override
  String get tasksFieldDescription => 'Kuvaus';

  @override
  String get tasksFieldDescriptionHint => 'Yksityiskohdat, linkit, tausta';

  @override
  String get tasksFieldPriority => 'Tärkeys';

  @override
  String get tasksFieldDue => 'Määräpäivä';

  @override
  String get tasksFieldTime => 'Aika';

  @override
  String get tasksFieldRepeat => 'Toisto';

  @override
  String get tasksFieldGoal => 'Tavoite';

  @override
  String get tasksFieldSteps => 'Vaiheet';

  @override
  String get tasksNoGoal => 'Ei liitetty tavoitteeseen';

  @override
  String get tasksNoDate => 'Ei päivää';

  @override
  String get tasksNoTime => 'Mihin aikaan vain';

  @override
  String get tasksStepHint => 'Lisää vaihe';

  @override
  String get tasksStepRemove => 'Poista vaihe';

  @override
  String get tasksPriorityNone => 'Ei mitään';

  @override
  String get tasksPriorityLow => 'Matala';

  @override
  String get tasksPriorityMedium => 'Keskitaso';

  @override
  String get tasksPriorityHigh => 'Korkea';

  @override
  String tasksPriorityLabel(String level) {
    return 'Tärkeys: $level';
  }

  @override
  String get tasksRepeatNever => 'Ei toistu';

  @override
  String get tasksRepeatDaily => 'Joka päivä';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Joka $count. päivä',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Joka viikko';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Joka $count. viikko',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Joka kuukausi';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Joka $count. kuukausi',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Joka vuosi';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Joka $count. vuosi',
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
      'first': 'ensimmäinen $name',
      'second': 'toinen $name',
      'third': 'kolmas $name',
      'fourth': 'neljäs $name',
      'other': 'viimeinen $name',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return '$day. päivä';
  }

  @override
  String get tasksRepeatFromDone => 'valmistumisesta';

  @override
  String get tasksRepeatUnitDay => 'Päivä';

  @override
  String get tasksRepeatUnitWeek => 'Viikko';

  @override
  String get tasksRepeatUnitMonth => 'Kuukausi';

  @override
  String get tasksRepeatUnitYear => 'Vuosi';

  @override
  String get tasksRepeatEvery => 'Väli';

  @override
  String get tasksRepeatWeekdays => 'Näinä päivinä';

  @override
  String get tasksRepeatWhichDay => 'Mikä päivä';

  @override
  String get tasksRepeatAfterDone => 'Laske valmistumisesta';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'Seuraava päivä riippuu siitä, milloin saat tehtävän valmiiksi, ei suunnitellusta päivästä.';

  @override
  String get tasksRepeatEndDate => 'Tiettyyn päivään asti';

  @override
  String get tasksRepeatEndTimes => 'Tietty määrä kertoja';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kertaa',
      one: 'Kerran',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Älä toista';

  @override
  String get tasksComplete => 'Merkitse valmiiksi';

  @override
  String get tasksReopen => 'Avaa uudelleen';

  @override
  String get tasksCompletedToast => 'Valmis. Hienoa työtä.';

  @override
  String tasksCompletedNext(String day) {
    return 'Valmis. Seuraava: $day';
  }

  @override
  String get tasksPostponedToast => 'Siirretty huomiselle';

  @override
  String get tasksDeleteTitle => 'Poistetaanko tämä tehtävä?';

  @override
  String tasksSkippedToast(String day) {
    return 'Ohitettu. Seuraava kerta: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Tälle päivälle ei ole enää mitään';

  @override
  String get tasksEmptyTodayMessage => 'Nauti tilasta tai suunnittele jotain pientä.';

  @override
  String get tasksEmptyUpcomingTitle => 'Tie edessä on vapaa';

  @override
  String get tasksEmptyUpcomingMessage => 'Myöhemmät tehtävät odottavat täällä.';

  @override
  String get tasksEmptyOverdueTitle => 'Kaikki on ajan tasalla';

  @override
  String get tasksEmptyOverdueMessage => 'Yksikään tehtävä ei ole myöhässä.';

  @override
  String get tasksEmptyUndatedTitle => 'Jokaisella tehtävällä on päivä';

  @override
  String get tasksEmptyUndatedMessage =>
      'Ideat ja joskus tehtävät asiat odottavat tässä ilman päivää.';

  @override
  String get tasksEmptyAllTitle => 'Aloita yhdestä tehtävästä';

  @override
  String get tasksEmptyAllMessage =>
      'Kirjoita ylös, mitä mielessäsi on. Voit lisätä tietoja myöhemmin.';

  @override
  String get tasksEmptyDoneTitle => 'Mitään ei ole vielä valmiina';

  @override
  String get tasksEmptyDoneMessage => 'Valmiit tehtävät kertyvät tänne.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done / $total vaihetta';
  }

  @override
  String get tasksDetail => 'Tehtävä';

  @override
  String tasksCompletedOn(String day) {
    return 'Valmis: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Luotu: $day';
  }

  @override
  String get tasksStartFocus => 'Keskity tähän';

  @override
  String get tasksFilterTitle => 'Järjestä ja suodata';

  @override
  String get tasksFilterReset => 'Nollaa suodattimet';

  @override
  String filterRemove(String name) {
    return 'Poista suodatin: $name';
  }

  @override
  String get tasksSavedFilters => 'Tallennetut suodattimet';

  @override
  String get tasksFilterName => 'Tallenna suodatin nimellä…';

  @override
  String get tasksChange => 'Muuta';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tehtävää muutettu',
      one: '$count tehtävä muutettu',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Arvioitu kesto';

  @override
  String get tasksNoPlanned => 'Ei arviota';

  @override
  String get tasksSwipePostpone => 'Lykkää';

  @override
  String get tasksSwipeMove => 'Valitse toinen päivä';

  @override
  String get tasksSort => 'Järjestys';

  @override
  String get tasksSortOwn => 'Oma järjestykseni';

  @override
  String get tasksSortDue => 'Määräpäivä';

  @override
  String get tasksSortPriority => 'Tärkeys';

  @override
  String get tasksSortTitle => 'Otsikko';

  @override
  String get tasksSortNewest => 'Uusimmat ensin';

  @override
  String get tasksSelect => 'Valitse tehtäviä';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count valittu');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Valitse kaikki';

  @override
  String get tasksMove => 'Siirrä';

  @override
  String tasksMovedTo(String day) {
    return 'Uusi päivä: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tehtävää valmiina',
      one: '$count tehtävä valmis',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Poistetaanko $count tehtävää?',
      one: 'Poistetaanko $count tehtävä?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Myöhässä';

  @override
  String get habitsTitle => 'Tavat';

  @override
  String get habitsNew => 'Uusi tapa';

  @override
  String get habitsEdit => 'Muokkaa tapaa';

  @override
  String get habitsDetail => 'Tapa';

  @override
  String habitsProgressToday(String done, String total) {
    return '$done / $total tehty';
  }

  @override
  String get habitsAllDone => 'Kaikki tavat tehty. Kaunista.';

  @override
  String get habitsKeepGoing => 'Yksi pieni askel kerrallaan.';

  @override
  String get habitsNoneDue => 'Tälle päivälle ei ole suunnitelmia.';

  @override
  String get habitsEmptyTitle => 'Kasvata ensimmäinen tapasi';

  @override
  String get habitsEmptyMessage =>
      'Valitse jotain niin pientä, että onnistut huonoimpanakin päivänä.';

  @override
  String get habitsFieldName => 'Nimi';

  @override
  String get habitsFieldNameHint => 'Esimerkiksi Lue 10 sivua';

  @override
  String get habitsFieldDescription => 'Miksi se on tärkeää';

  @override
  String get habitsFieldDescriptionHint => 'Syy palata takaisin';

  @override
  String get habitsFieldSchedule => 'Kuinka usein';

  @override
  String get habitsFieldTarget => 'Kertaa päivässä';

  @override
  String get habitsFieldUnit => 'Yksikkö';

  @override
  String get habitsFieldUnitHint => 'lasia, minuuttia, sivua…';

  @override
  String get habitsReachTarget => 'Täytä tavoitteeseen asti';

  @override
  String get habitsFocusMinutes => 'Keskittyminen lasketaan minuutteina';

  @override
  String get habitsFocusMinutesDetail =>
      'Keskittymisjakso lisää minuuttinsa. Muuten se lasketaan kerran.';

  @override
  String get habitsFieldStart => 'Alkamispäivä';

  @override
  String get habitsFieldReminder => 'Päivittäinen muistutus';

  @override
  String get habitsFieldColor => 'Väri';

  @override
  String get habitsFieldIcon => 'Kuvake';

  @override
  String get habitsScheduleDaily => 'Päivittäin';

  @override
  String get habitsScheduleWeekdays => 'Päivinä';

  @override
  String get habitsSchedulePerWeek => 'Viikoittain';

  @override
  String get habitsScheduleInterval => 'Oma';

  @override
  String get habitsScheduleTimesPerWeek => 'Kertaa viikossa';

  @override
  String get habitsScheduleEveryDays => 'Päivien väli';

  @override
  String get habitsLabelDaily => 'Joka päivä';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kertaa viikossa',
      one: 'Kerran viikossa',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Joka $count. päivä',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'Viikonloppuisin';

  @override
  String get habitsLabelWorkdays => 'Arkisin';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count päivää',
      one: '$count päivä',
      zero: 'Ei vielä putkea',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viikkoa',
      one: '$count viikko',
      zero: 'Ei vielä putkea',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Nykyinen putki';

  @override
  String get habitsStatBest => 'Paras putki';

  @override
  String get habitsStatMonth => 'Viimeiset 30 päivää';

  @override
  String get habitsStatWeek => 'Tämä viikko';

  @override
  String get habitsStatTotal => 'Yhteensä';

  @override
  String get habitsHistoryHint => 'Muuta mennyttä päivää napauttamalla sitä.';

  @override
  String get habitsWeeklyChart => 'Onnistuminen viikoittain';

  @override
  String get habitsWeeklyChartLabel => 'Onnistumisprosentti kultakin viime viikolta';

  @override
  String habitsMark(String name) {
    return 'Merkitse tehdyksi: $name';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: $done / $total tänään. Lisää yksi';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: tänään $done/$total. Muuta määrää';
  }

  @override
  String habitsUnmark(String name) {
    return 'Tyhjennä tältä päivältä: $name';
  }

  @override
  String get habitsArchive => 'Arkistoi';

  @override
  String get habitsRestore => 'Palauta';

  @override
  String get habitsArchived => 'Arkistoidut tavat';

  @override
  String get habitsArchivedToast => 'Tapa arkistoitu';

  @override
  String get habitsRestoredToast => 'Tapa palautettu';

  @override
  String get habitsArchivedEmpty => 'Ei arkistoituja tapoja';

  @override
  String get habitsArchivedEmptyMessage => 'Arkistoimasi tavat lepäävät täällä historioineen.';

  @override
  String get habitsDeleteTitle => 'Poistetaanko tämä tapa?';

  @override
  String get habitsDeleteMessage =>
      'Myös koko sen historia poistetaan. Arkistoi se, jos haluat säilyttää merkinnät.';

  @override
  String get habitsDone => 'Tehty';

  @override
  String get habitsNotDone => 'Ei tehty';

  @override
  String habitsWeekOf(String day) {
    return 'Viikko alkaen $day';
  }

  @override
  String get habitsReorder => 'Muuta järjestystä';

  @override
  String habitsPausedUntil(String day) {
    return 'Tauolla $day asti';
  }

  @override
  String get habitsPauseTitle => 'Kuinka pitkän tauon haluat?';

  @override
  String get habitsPauseOpen => 'Kunnes jatkan';

  @override
  String get habitsPauseDetail => 'Putkesi säilyy ennallaan';

  @override
  String get goalsTitle => 'Tavoitteet';

  @override
  String get goalsNew => 'Uusi tavoite';

  @override
  String get goalsEdit => 'Muokkaa tavoitetta';

  @override
  String get goalsDetail => 'Tavoite';

  @override
  String get goalsActive => 'Käynnissä';

  @override
  String get goalsCompleted => 'Saavutetut';

  @override
  String get goalsShortTerm => 'Lyhyt aikaväli';

  @override
  String get goalsLongTerm => 'Pitkä aikaväli';

  @override
  String get goalsEmptyTitle => 'Nimeä seuraava huippusi';

  @override
  String get goalsEmptyMessage =>
      'Aseta tavoite, jaa se välietappeihin ja katso, kun se etenee.';

  @override
  String get goalsEmptyCompletedTitle => 'Arkistosi odottaa';

  @override
  String get goalsEmptyCompletedMessage => 'Saavuttamasi tavoitteet säilyvät täällä.';

  @override
  String get goalsFieldTitle => 'Otsikko';

  @override
  String get goalsFieldTitleHint => 'Esimerkiksi Juokse puolimaraton';

  @override
  String get goalsFieldDescription => 'Kuvaus';

  @override
  String get goalsFieldDescriptionHint => 'Mikä on toisin, kun olet perillä?';

  @override
  String get goalsFieldHorizon => 'Aikaväli';

  @override
  String get goalsFieldStart => 'Alku';

  @override
  String get goalsFieldEnd => 'Tavoitepäivä';

  @override
  String get goalsFieldNoEnd => 'Ei päättymispäivää';

  @override
  String get goalsFieldTracking => 'Edistymisen mittari';

  @override
  String get goalsFieldTarget => 'Tavoitearvo';

  @override
  String get goalsFieldUnit => 'Yksikkö';

  @override
  String get goalsFieldUnitHint => 'km, sivua, …';

  @override
  String get goalsFieldMilestones => 'Välietapit';

  @override
  String get goalsTrackMilestones => 'Välietapit';

  @override
  String get goalsTrackTasks => 'Tehtävät';

  @override
  String get goalsTrackValue => 'Luku';

  @override
  String get goalsMilestoneHint => 'Lisää välietappi';

  @override
  String get goalsMilestoneRemove => 'Poista välietappi';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done / $total välietappia';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done / $total tehtävää';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value / $target';
  }

  @override
  String get goalsTargetInvalid => 'Anna nollaa suurempi luku';

  @override
  String get goalsEndBeforeStart => 'Tavoitepäivä on ennen alkua';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days päivää jäljellä',
      one: '$days päivä jäljellä',
      zero: 'Viimeinen päivä',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days päivää yli',
      one: '$days päivä yli',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Päivitä arvo';

  @override
  String get goalsCurrentValue => 'Nykyinen arvo';

  @override
  String get goalsComplete => 'Merkitse saavutetuksi';

  @override
  String get goalsReopen => 'Avaa tavoite uudelleen';

  @override
  String goalsCompletedOn(String day) {
    return 'Saavutettu: $day';
  }

  @override
  String get goalsReadyTitle => 'Sinä onnistuit';

  @override
  String get goalsReadyMessage =>
      'Kaikki on tehty. Merkitse tavoite saavutetuksi, niin se säilyy arkistossasi.';

  @override
  String get goalsLinkedTasks => 'Liitetyt tehtävät';

  @override
  String get goalsAddTask => 'Lisää tehtävä';

  @override
  String get goalsNoTasks => 'Ei vielä tehtäviä. Lisää seuraava askel.';

  @override
  String get goalsNoMilestones => 'Ei vielä välietappeja. Lisää niitä muokkaamalla tavoitetta.';

  @override
  String get goalsChart => 'Edistyminen ajan myötä';

  @override
  String get goalsDeleteTitle => 'Poistetaanko tämä tavoite?';

  @override
  String get goalsDeleteMessage => 'Sen välietapit poistetaan. Liitetyt tehtävät säilyvät.';

  @override
  String get goalsCelebrate => 'Tavoite saavutettu. Se vaati luonnetta.';

  @override
  String get goalsLinkedHabits => 'Liitetyt tavat';

  @override
  String get goalsNoHabits =>
      'Liitä tapoja niiden muokkausnäytössä, niin jokainen tehty päivä lasketaan tähän.';

  @override
  String get goalsTargetSame => 'Alku ja tavoite eivät voi olla samat';

  @override
  String get goalsFieldTimes => 'Tehtyjä päiviä tavoitteeseen';

  @override
  String get goalsHabitsHint => 'Jokainen päivä, jona teet liitetyn tavan, on yksi.';

  @override
  String get goalsFieldStartValue => 'Lähtöarvo';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done / $total päivää';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, tavoite enintään $target';
  }

  @override
  String get notesTitle => 'Muistiot';

  @override
  String get notesNew => 'Uusi muistio';

  @override
  String get notesNewChecklist => 'Uusi lista';

  @override
  String get notesActive => 'Muistiot';

  @override
  String get notesFavorites => 'Suosikit';

  @override
  String get notesArchived => 'Arkisto';

  @override
  String get notesSearchHint => 'Hae muistioita ja tunnisteita';

  @override
  String get notesPinned => 'Kiinnitetyt';

  @override
  String get notesOthers => 'Kaikki muut';

  @override
  String get notesSortEdited => 'Viimeksi muokattu';

  @override
  String get notesEmptyTitle => 'Hiljainen sivu';

  @override
  String get notesEmptyMessage =>
      'Ideoita, listoja ja säilyttämisen arvoisia asioita. Vaelo tallentaa, kun kirjoitat.';

  @override
  String get notesEmptyFavorites => 'Ei vielä suosikkeja';

  @override
  String get notesEmptyFavoritesMessage => 'Pidä muistio lähellä napauttamalla sen tähteä.';

  @override
  String get notesEmptyArchive => 'Arkisto on tyhjä';

  @override
  String get notesEmptyArchiveMessage => 'Syrjään laittamasi muistiot löytyvät haulla täältä.';

  @override
  String get notesTitleHint => 'Otsikko';

  @override
  String get notesBodyHint => 'Ala kirjoittaa…';

  @override
  String get notesItemHint => 'Lisää kohta';

  @override
  String get notesItemRemove => 'Poista kohta';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Poista $count valmista kohtaa',
      one: 'Poista $count valmis kohta',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kohtaa poistettu',
      one: '$count kohta poistettu',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Siirrä valmiit alimmaksi';

  @override
  String get notesToChecklist => 'Muuta tarkistuslistaksi';

  @override
  String get notesToText => 'Muuta tekstiksi';

  @override
  String get notesNowChecklist => 'Muistio on nyt tarkistuslista';

  @override
  String get notesNowText => 'Tarkistuslista on nyt teksti';

  @override
  String get notesMakeTask => 'Tee siitä tehtävä';

  @override
  String get notesMakeTasks => 'Tee kohdista tehtäviä';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tehtävää lisätty',
      one: '$count tehtävä lisätty',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Avoimia kohtia ei ole';

  @override
  String get notesUntitled => 'Nimetön';

  @override
  String notesEditedAt(String when) {
    return 'Muokattu: $when';
  }

  @override
  String get notesSaving => 'Tallennetaan…';

  @override
  String get notesPin => 'Kiinnitä';

  @override
  String get notesUnpin => 'Irrota';

  @override
  String get notesFavorite => 'Lisää suosikkeihin';

  @override
  String get notesUnfavorite => 'Poista suosikeista';

  @override
  String get notesArchive => 'Arkistoi';

  @override
  String get notesUnarchive => 'Palauta arkistosta';

  @override
  String get notesArchivedToast => 'Muistio arkistoitu';

  @override
  String get notesRestoredToast => 'Muistio palautettu';

  @override
  String get notesDetails => 'Tiedot';

  @override
  String get notesColor => 'Väri';

  @override
  String get notesNoColor => 'Ei väriä';

  @override
  String get notesDeleteTitle => 'Poistetaanko tämä muistio?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get notesFormatBold => 'Lihavointi';

  @override
  String get notesFormatItalic => 'Kursivointi';

  @override
  String get notesFormatUnderline => 'Alleviivaus';

  @override
  String get notesFormatStrike => 'Yliviivaus';

  @override
  String get notesFormatHighlight => 'Korostus';

  @override
  String get notesFormatHeading => 'Otsikko';

  @override
  String get notesFormatBullets => 'Luettelo';

  @override
  String get notesSaveAs => 'Tallenna tiedostona';

  @override
  String get notesPhotosAdd => 'Lisää kuvia';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Kuva $number/$count';
  }

  @override
  String get notesPhotoRemoved => 'Kuva poistettu';

  @override
  String photosFull(String count) {
    return 'Tähän mahtuu enintään $count kuvaa';
  }

  @override
  String get notesPhotosFailed => 'Kuvia ei voitu lisätä';

  @override
  String get notesFormatQuote => 'Lainaus';

  @override
  String get financeTitle => 'Rahat';

  @override
  String get financeAdd => 'Uusi kirjaus';

  @override
  String get financeEdit => 'Muokkaa kirjausta';

  @override
  String get financeNet => 'Jäljellä tässä kuussa';

  @override
  String get financeNetPast => 'Jäljellä';

  @override
  String get financeIncome => 'Tulo';

  @override
  String get financeExpense => 'Meno';

  @override
  String get financeExpenses => 'Menot';

  @override
  String get financeIncomes => 'Tulot';

  @override
  String get financeOverallBudget => 'Koko kuukausi';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$spent / $budget käytetty';
  }

  @override
  String financeBudgetLeft(String amount) {
    return '$amount jäljellä';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Sisältää $amount viime kuulta';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Sisältää $amount aiemmilta kuukausilta';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount yli budjetin';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name on $amount yli kuukausibudjetin.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name on melkein käytetty. $amount jäljellä.';
  }

  @override
  String get financeBudgets => 'Budjetit';

  @override
  String get financeBudgetsEdit => 'Muokkaa';

  @override
  String get financeBudgetsEmpty =>
      'Aseta kuukausiraja, niin Vaelo kertoo, kun se alkaa täyttyä.';

  @override
  String get financeBudgetsSet => 'Aseta budjetit';

  @override
  String get financeBudgetsIntro =>
      'Rajat koskevat jokaista kuukautta. Jätä kenttä tyhjäksi, jos et halua rajaa.';

  @override
  String get financeMonthStart => 'Kuukausi alkaa';

  @override
  String get financeMonthStartDetail =>
      'Esimerkiksi palkkapäivänä. Kaikki kuukauden rahasummat lasketaan siitä.';

  @override
  String get financeCarryOver => 'Siirrä ylijäämä';

  @override
  String get financeCarryOverDetail =>
      'Mitä budjetista jäi viime kuussa, lisätään tähän kuuhun.';

  @override
  String get financeCarryLast => 'Vain viime kuulta';

  @override
  String get financeCarryAll => 'Kertyy joka kuukausi';

  @override
  String financeBudgetField(String name) {
    return 'Kuukausiraja: $name';
  }

  @override
  String get financeBudgetRemove => 'Poista raja';

  @override
  String get financeNoLimit => 'Ei rajaa';

  @override
  String get financeCategories => 'Mihin rahat menivät';

  @override
  String get financeOther => 'Muut';

  @override
  String get financeTrend => 'Menot kuukausittain';

  @override
  String get financeRecent => 'Viimeisimmät kirjaukset';

  @override
  String get financeHistory => 'Historia';

  @override
  String get financeHistorySearch => 'Hae kuvauksista';

  @override
  String get financeEmptyTitle => 'Selkeä alku';

  @override
  String get financeEmptyMessage =>
      'Lisää tulot ja menot. Kuukausi laskee itse itsensä yhteen.';

  @override
  String get financeFieldAmount => 'Summa';

  @override
  String get financeAmountInvalid => 'Anna nollaa suurempi summa';

  @override
  String get financeFieldDescription => 'Kuvaus';

  @override
  String get financeFieldDescriptionHint => 'Mihin se meni?';

  @override
  String get financeFieldDay => 'Päivä';

  @override
  String get financeFieldStarred => 'Tärkeä';

  @override
  String get financeFieldStarredDetail => 'Näkyy myös elämän aikajanalla';

  @override
  String get financeFromSubscription => 'Kirjattu tilauksesta';

  @override
  String get financeDeleteTitle => 'Poistetaanko tämä kirjaus?';

  @override
  String get financeDeleteMessage => 'Se katoaa kaikista summista.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Tässä kuussa vielä uusiutuu: $amount';
  }

  @override
  String get entryPartAdd => 'Erota osa';

  @override
  String get entryPartAddDetail => 'Esimerkiksi saippua ruokaostosten joukosta';

  @override
  String get entryPartsTooMuch => 'Osat ovat enemmän kuin summa';

  @override
  String get entryReceipt => 'Kuitti';

  @override
  String get rulesTitle => 'Luokkien säännöt';

  @override
  String get rulesIntro => 'Pankkisi maksut, joissa on nämä sanat, saavat luokkansa itsestään.';

  @override
  String get rulesNew => 'Uusi sääntö';

  @override
  String get rulesWords => 'Sanat maksussa';

  @override
  String get rulesWordsHint => 'Esimerkiksi kaupan nimi';

  @override
  String get rangeAny => 'Milloin vain';

  @override
  String get rangeOwn => 'Valitse päivät';

  @override
  String get rangeFirst => 'Ensimmäinen päivä';

  @override
  String get rangeLast => 'Viimeinen päivä';

  @override
  String get accountsTitle => 'Tilit';

  @override
  String get accountsField => 'Tili';

  @override
  String get accountsNone => 'Ei tiliä';

  @override
  String get accountsNew => 'Uusi tili';

  @override
  String get accountsEdit => 'Muokkaa tiliä';

  @override
  String get accountsTotal => 'Kaikki tilit yhteensä';

  @override
  String get accountsBalance => 'Saldo';

  @override
  String get accountsEmptyTitle => 'Missä rahasi ovat';

  @override
  String get accountsEmptyMessage =>
      'Lisää pankkitilit, kortit ja käteinen, niin näet, paljonko niillä on.';

  @override
  String get accountsNameHint => 'Esimerkiksi Käyttötili';

  @override
  String get accountsOpening => 'Paljonko tilillä oli alussa';

  @override
  String get accountsOpeningDetail => 'Ennen ensimmäistä kirjausta, jonka lisäät Vaeloon.';

  @override
  String get accountsHas => 'Rahaa';

  @override
  String get accountsOwes => 'Velkaa';

  @override
  String get accountsGone => 'Poistettu tili';

  @override
  String get accountsNoMoves => 'Tililtä maksetut ja tilille tulleet rahat näkyvät täällä.';

  @override
  String get accountsDeleteTitle => 'Poistetaanko tämä tili?';

  @override
  String get accountsDeleteMessage =>
      'Kirjaukset säilyvät, mutta eivät kuulu enää millekään tilille.';

  @override
  String get transfersTitle => 'Siirrot';

  @override
  String get transferNew => 'Siirrä rahaa';

  @override
  String get transferEdit => 'Muokkaa siirtoa';

  @override
  String get transferFrom => 'Mistä';

  @override
  String get transferTo => 'Mihin';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return 'Tililtä $name';
  }

  @override
  String transferToName(String name) {
    return 'Tilille $name';
  }

  @override
  String get transferSame => 'Valitse kaksi eri tiliä';

  @override
  String get transferNote => 'Siirto ei ole tulo eikä meno.';

  @override
  String get transferDeleteTitle => 'Poistetaanko tämä siirto?';

  @override
  String get statementTitle => 'Tiliote';

  @override
  String get statementImport => 'Tuo tiliote';

  @override
  String get statementImportDetail =>
      'Lisää maksut pankkisi tiedostosta: CSV, OFX, QIF, CAMT tai MT940';

  @override
  String get statementEmpty =>
      'Maksuja ei löytynyt. Valitse pankkisi CSV-, OFX-, QIF-, CAMT- tai MT940-tiedosto.';

  @override
  String get statementNothing => 'Näillä sarakkeilla ei löydy maksuja';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uutta maksua',
      one: '$count uusi maksu',
      zero: 'Ei uusia maksuja',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maksua on jo Vaelossa, ja ne ohitetaan.',
      one: '$count maksu on jo Vaelossa, ja se ohitetaan.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maksua lisätty',
      one: '$count maksu lisätty',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Tiedoston sarakkeet';

  @override
  String statementColumn(String number) {
    return 'Sarake $number';
  }

  @override
  String get statementOrder => 'Päiväyksen järjestys';

  @override
  String get statementDayFirst => 'Päivä, sitten kuukausi';

  @override
  String get statementMonthFirst => 'Kuukausi, sitten päivä';

  @override
  String get statementIncome => 'Tuloille oma sarake';

  @override
  String get statementPlus => 'Summat ilman miinusta';

  @override
  String get subsTitle => 'Tilaukset';

  @override
  String get subsNew => 'Uusi tilaus';

  @override
  String get subsEdit => 'Muokkaa tilausta';

  @override
  String get subsPerMonth => 'Kuukaudessa';

  @override
  String get subsPerYear => 'Vuodessa';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktiivista tilausta',
      one: '$count aktiivinen tilaus',
      zero: 'Ei aktiivisia tilauksia',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Seuraava: $name, $day';
  }

  @override
  String get subsUpcoming => 'Tulossa';

  @override
  String get subsPaused => 'Tauolla';

  @override
  String get subsOver => 'Päättynyt';

  @override
  String subsInstalment(String number, String total) {
    return '$number/$total';
  }

  @override
  String get subsEmptyTitle => 'Mikään ei vielä uusiudu';

  @override
  String get subsEmptyMessage =>
      'Lisää säännölliset maksusi. Jokainen uusiutuminen kirjataan yhtenä menona sen päivänä.';

  @override
  String get subsFieldName => 'Nimi';

  @override
  String get subsFieldNameHint => 'Esimerkiksi Musiikkipalvelu';

  @override
  String get subsFieldCycle => 'Laskutusväli';

  @override
  String get subsWeekly => 'Viikko';

  @override
  String get subsMonthly => 'Kuukausi';

  @override
  String get subsQuarterly => '3 kuukautta';

  @override
  String get subsYearly => 'Vuosi';

  @override
  String get subsPerWeekShort => '/ viikko';

  @override
  String get subsPerMonthShort => '/ kk';

  @override
  String get subsPerQuarterShort => '/ 3 kk';

  @override
  String get subsPerYearShort => '/ vuosi';

  @override
  String get subsFieldStart => 'Ensimmäinen maksu';

  @override
  String get subsFieldStartDetail => 'Ennen tätä päivää olevia uusiutumisia ei kirjata';

  @override
  String get subsFieldNote => 'Muistiinpano';

  @override
  String get subsFieldNoteHint => 'Sopimus, tili tai irtisanomistapa';

  @override
  String get subsReminderDay => 'Samana päivänä';

  @override
  String get subsPause => 'Keskeytä';

  @override
  String get subsResume => 'Jatka';

  @override
  String get subsPausedToast => 'Tauolla. Ei uusiutumisia, ennen kuin jatkat.';

  @override
  String get subsResumedToast => 'Jatkuu';

  @override
  String get subsDeleteTitle => 'Poistetaanko tämä tilaus?';

  @override
  String get subsDeleteMessage => 'Jo kirjatut maksut säilyvät historiassasi.';

  @override
  String subsRenews(String day) {
    return 'Uusiutuu: $day';
  }

  @override
  String get subsBookedOnce => 'Uusiutumiset lisätään menoihisi automaattisesti, tasan kerran.';

  @override
  String get subsIncome => 'Säännöllinen tulo';

  @override
  String get subsIncomeNew => 'Uusi säännöllinen tulo';

  @override
  String get subsIncomeEdit => 'Muokkaa säännöllistä tuloa';

  @override
  String subsIncomeNext(String day) {
    return 'Seuraava maksu: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Poistetaanko tämä säännöllinen tulo?';

  @override
  String get calendarTitle => 'Kalenteri';

  @override
  String get calendarMonth => 'Kuukausi';

  @override
  String get calendarWeek => 'Viikko';

  @override
  String get calendarDay => 'Päivä';

  @override
  String get calendarPreviousDay => 'Edellinen päivä';

  @override
  String get calendarNextDay => 'Seuraava päivä';

  @override
  String get calendarNewEvent => 'Uusi tapahtuma';

  @override
  String get calendarEditEvent => 'Muokkaa tapahtumaa';

  @override
  String get calendarToday => 'Siirry tähän päivään';

  @override
  String get calendarEvents => 'Tapahtumat';

  @override
  String get calendarFilterTasks => 'Tehtävät';

  @override
  String get calendarFilterHabits => 'Tavat';

  @override
  String get calendarFilterGoals => 'Tavoitteet';

  @override
  String get calendarFilterMoney => 'Uusiutumiset';

  @override
  String get calendarNothing => 'Ei suunnitelmia';

  @override
  String get calendarNothingMessage => 'Vapaa päivä. Nauti siitä tai täytä se.';

  @override
  String get calendarUpcoming => 'Tulevat tapahtumat';

  @override
  String get calendarNoUpcoming => 'Ei tapahtumia seuraavien 60 päivän aikana.';

  @override
  String get calendarFieldTitle => 'Otsikko';

  @override
  String get calendarFieldTitleHint => 'Mitä tapahtuu?';

  @override
  String get calendarFieldAllDay => 'Koko päivä';

  @override
  String get calendarFieldStarts => 'Alkaa';

  @override
  String get calendarFieldEnds => 'Päättyy';

  @override
  String get calendarFieldLocation => 'Paikka';

  @override
  String get calendarFieldLocationHint => 'Missä?';

  @override
  String get calendarFieldNotes => 'Muistiinpanot';

  @override
  String get calendarFieldNotesHint => 'Jotain muistettavaa';

  @override
  String get calendarEndInvalid => 'Loppu on ennen alkua';

  @override
  String get calendarDeleteTitle => 'Poistetaanko tämä tapahtuma?';

  @override
  String get calendarDeleteMessage => 'Tapahtuma ja sen muistutus poistetaan.';

  @override
  String get calendarGoalDue => 'Tavoitepäivä';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Välietappi tavoitteessa $goal';
  }

  @override
  String get calendarHabitDone => 'Tehty';

  @override
  String get calendarRenewal => 'Tilauksen uusiutuminen';

  @override
  String get calendarPreviousWeek => 'Edellinen viikko';

  @override
  String get calendarNextWeek => 'Seuraava viikko';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kohtaa',
      one: '$count kohta',
      zero: 'ei suunnitelmia',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return '$day asti';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Vain $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day ja myöhemmät';
  }

  @override
  String get calendarDeleteAll => 'Kaikki päivät';

  @override
  String get calendarFieldUntil => 'Toiston viimeinen päivä';

  @override
  String get calendarSaveTitle => 'Mitä muutetaan?';

  @override
  String get focusTitle => 'Keskittyminen';

  @override
  String get focusToday => 'Keskittymistä tänään';

  @override
  String focusGoalOf(String goal) {
    return 'tavoite: $goal';
  }

  @override
  String get focusStart => 'Aloita keskittyminen';

  @override
  String get focusPhaseFocus => 'Keskittyminen';

  @override
  String get focusPhaseShortBreak => 'Lyhyt tauko';

  @override
  String get focusPhaseLongBreak => 'Pitkä tauko';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Kierros $round / $rounds';
  }

  @override
  String get focusPause => 'Keskeytä';

  @override
  String get focusResume => 'Jatka';

  @override
  String get focusFinish => 'Lopeta nyt';

  @override
  String get focusSkipBreak => 'Ohita tauko';

  @override
  String get focusFinishTitle => 'Lopetetaanko tämä jakso?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Tähän asti kertynyt aika säilyy: $minutes.';
  }

  @override
  String get focusFinishShortMessage =>
      'Aikaa on kulunut alle minuutti, joten mitään ei tallenneta.';

  @override
  String get focusPausedState => 'Tauolla';

  @override
  String get focusReturn => 'Avaa jakso';

  @override
  String focusEndsAt(String time) {
    return 'Päättyy klo $time';
  }

  @override
  String focusSince(String time) {
    return 'Alkaen $time';
  }

  @override
  String get focusPlanTitle => 'Rytmi';

  @override
  String get focusPlanEdit => 'Säädä rytmiä';

  @override
  String get focusFieldLength => 'Keskittyminen';

  @override
  String get focusFieldShortBreak => 'Lyhyt tauko';

  @override
  String get focusFieldLongBreak => 'Pitkä tauko';

  @override
  String get focusFieldRounds => 'Kierroksia ennen pitkää taukoa';

  @override
  String get focusFieldGoal => 'Päivätavoite';

  @override
  String get focusOpenEnded => 'Ajanotto';

  @override
  String get focusOpenEndedDetail => 'Laskee ylöspäin, kunnes olet valmis';

  @override
  String get focusPresets => 'Omat rytmisi';

  @override
  String get focusPresetName => 'Tallenna rytmi nimellä…';

  @override
  String get focusAutoStart => 'Jatka itsestään';

  @override
  String get focusAutoStartDetail =>
      'Tauot ja kierrokset seuraavat toisiaan ilman napautusta, kun Vaelo on auki';

  @override
  String get focusKeepAwake => 'Pidä näyttö päällä';

  @override
  String get focusKeepAwakeDetail => 'Kun ajastin on esillä näytöllä';

  @override
  String get focusTask => 'Työn alla';

  @override
  String get focusTaskNone => 'Ei mitään tiettyä';

  @override
  String get focusTaskPick => 'Mitä aiot tehdä?';

  @override
  String get focusDoneTitle => 'Hyvin tehty';

  @override
  String focusDoneMessage(String time) {
    return '$time jakamatonta huomiota.';
  }

  @override
  String get focusBreakDoneTitle => 'Virkistyitkö?';

  @override
  String get focusBreakDoneMessage => 'Taukosi on ohi. Aloita, kun sinulle sopii.';

  @override
  String get focusStartShortBreak => 'Aloita lyhyt tauko';

  @override
  String get focusStartLongBreak => 'Aloita pitkä tauko';

  @override
  String get focusStartNext => 'Aloita seuraava kierros';

  @override
  String get focusLeave => 'Riittää tältä erää';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Tämä viikko';

  @override
  String get focusGoalLine => 'Tavoite';

  @override
  String get focusHistory => 'Aiemmat jaksot';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jaksoa',
      one: '$count jakso',
      zero: 'Ei jaksoja',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Lisää jakso';

  @override
  String get focusSessionEdit => 'Muokkaa jaksoa';

  @override
  String get focusSessionLength => 'Keskittymisaika';

  @override
  String get focusSessionAhead => 'Tämä jakso päättyisi tulevaisuudessa';

  @override
  String get focusAverage => 'Keskiarvo aktiivista päivää kohti';

  @override
  String get focusBestDay => 'Paras päivä';

  @override
  String get focusSessionFull => 'Suoritettu';

  @override
  String get focusSessionPart => 'Lopetettu kesken';

  @override
  String get focusDeleteTitle => 'Poistetaanko tämä jakso?';

  @override
  String get focusDeleteMessage => 'Sen aika ja XP poistetaan.';

  @override
  String get focusEmptyTitle => 'Tilaa ajatella';

  @override
  String get focusEmptyMessage => 'Valitse yksi asia, käynnistä ajastin ja anna muun odottaa.';

  @override
  String get focusExactTitle => 'Anna ajastimen soida ajallaan';

  @override
  String get focusExactMessage =>
      'Android voi viivästyttää loppumerkkiä, jos Vaelo ei saa asettaa tarkkoja hälytyksiä.';

  @override
  String get focusExactAllow => 'Salli';

  @override
  String get focusMinimize => 'Pienennä';

  @override
  String get journalTitle => 'Päiväkirja';

  @override
  String get journalToday => 'Millainen päivä oli?';

  @override
  String get journalWrite => 'Kirjoita tästä päivästä';

  @override
  String get journalContinue => 'Jatka tämän päivän tekstiä';

  @override
  String get journalSearch => 'Hae päiväkirjasta';

  @override
  String get journalMoodQuestion => 'Miltä sinusta tuntuu?';

  @override
  String get journalMoodRough => 'Kurja';

  @override
  String get journalMoodLow => 'Alavire';

  @override
  String get journalMoodSteady => 'Tasainen';

  @override
  String get journalMoodGood => 'Hyvä';

  @override
  String get journalMoodRadiant => 'Loistava';

  @override
  String get journalHighlight => 'Päivän paras hetki';

  @override
  String get journalHighlightHint => 'Pienikin asia lasketaan';

  @override
  String get journalRating => 'Millainen päivä oli kaiken kaikkiaan?';

  @override
  String journalRatingValue(String rating) {
    return '$rating / 10';
  }

  @override
  String get journalQuestions => 'Kolme kysymystä';

  @override
  String get journalOwnQuestions => 'Omat kysymyksesi';

  @override
  String get journalOwnIntro => 'Päiväkirja kysyy nämä joka päivä.';

  @override
  String get journalQuestionNew => 'Uusi kysymys';

  @override
  String get journalQuestionEdit => 'Muokkaa kysymystä';

  @override
  String get journalQuestionHint => 'Esimerkiksi: Mikä sai minut nauramaan?';

  @override
  String get journalQuestionDrop => 'Älä kysy enää';

  @override
  String get journalQuestionsAside => 'Ei enää kysytä';

  @override
  String get journalQuestionAgain => 'Kysy taas';

  @override
  String get journalVaeloQuestions => 'Vaelon kysymykset';

  @override
  String get journalVaeloQuestionsDetail => 'Kolme joka päivä, aina eri kysymykset';

  @override
  String get journalAnswerHint => 'Vastauksesi';

  @override
  String get journalReflection => 'Onko mielessäsi muuta?';

  @override
  String get journalReflectionHint => 'Kirjoita vapaasti. Tämä pysyy laitteellasi.';

  @override
  String get journalPromptGrateful => 'Mistä olet kiitollinen tänään?';

  @override
  String get journalPromptLearned => 'Mitä opit tänään?';

  @override
  String get journalPromptProud => 'Mistä olet ylpeä tänään?';

  @override
  String get journalPromptChallenge => 'Mikä oli vaikeaa, ja miten selvisit siitä?';

  @override
  String get journalPromptEnergy => 'Mikä antoi sinulle energiaa, ja mikä vei sitä?';

  @override
  String get journalPromptKindness => 'Kuka oli sinulle ystävällinen, tai ketä sinä autoit?';

  @override
  String get journalPromptDifferently => 'Mitä tekisit toisin?';

  @override
  String get journalPromptLookingForward => 'Mitä odotat innolla?';

  @override
  String get journalPromptLetGo => 'Mistä voit päästää irti tänä iltana?';

  @override
  String get journalEmptyTitle => 'Tarinasi alkaa tästä';

  @override
  String get journalEmptyMessage =>
      'Muutama vilpitön rivi päivässä. Salattuna ja vain tällä laitteella.';

  @override
  String get journalEntries => 'Merkinnät';

  @override
  String get journalMonthEmpty => 'Ei merkintöjä tässä kuussa.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days päivää peräkkäin',
      one: '$days päivä peräkkäin',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Poistetaanko tämä merkintä?';

  @override
  String get journalNoWords => 'Vain mieliala';

  @override
  String get journalPrivate => 'Yksityinen. Ei koskaan poistu tältä laitteelta.';

  @override
  String get journalFuture => 'Tämä päivä ei ole vielä tullut.';

  @override
  String get reviewTitle => 'Viikkokatsaus';

  @override
  String get reviewScore => 'Viikon pisteet';

  @override
  String reviewScoreUp(String points) {
    return '$points pistettä enemmän kuin edellisviikolla';
  }

  @override
  String reviewScoreDown(String points) {
    return '$points pistettä vähemmän kuin edellisviikolla';
  }

  @override
  String get reviewScoreSame => 'Sama kuin edellisviikolla';

  @override
  String get reviewScoreNone =>
      'Tietoa ei ole vielä tarpeeksi. Pisteet näkyvät, kun suunnittelet, merkitset tai keskityt.';

  @override
  String get reviewCompleted => 'Valmiit';

  @override
  String get reviewPostponed => 'Siirretyt';

  @override
  String get reviewHabitRate => 'Tavat pidetty';

  @override
  String get reviewFocusTime => 'Keskittymisaika';

  @override
  String get reviewCompletedTasks => 'Mitä sait aikaan';

  @override
  String get reviewPostponedTasks => 'Mikä siirtyi eteenpäin';

  @override
  String get reviewNoCompleted => 'Tällä viikolla ei valmistunut tehtäviä.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'ja $count muuta');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Tavat';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done / $expected';
  }

  @override
  String get reviewGoals => 'Liikkeessä olevat tavoitteet';

  @override
  String reviewGoalChange(String before, String after) {
    return '$before → $after';
  }

  @override
  String get reviewNoGoals => 'Mikään tavoite ei edennyt tällä viikolla.';

  @override
  String get reviewMoney => 'Rahat';

  @override
  String get reviewMoneyNet => 'Jäljellä';

  @override
  String get reviewMood => 'Mieliala keskimäärin';

  @override
  String get reviewNotes => 'Muistiinpanosi';

  @override
  String get reviewWins => 'Mikä meni hyvin?';

  @override
  String get reviewWinsHint => 'Onnistumisia, isoja ja pieniä';

  @override
  String get reviewLessons => 'Mitä otat mukaasi?';

  @override
  String get reviewLessonsHint => 'Jotain säilytettävää, muutettavaa tai lopetettavaa';

  @override
  String get reviewIntentions => 'Tämän viikon aikeet';

  @override
  String get reviewNextIntentions => 'Aseta ensi viikolle';

  @override
  String get reviewIntentionHint => 'Yksi asia, jolla on väliä';

  @override
  String get reviewIntentionRemove => 'Poista aie';

  @override
  String get reviewIntention => 'Aie';

  @override
  String get reviewNoIntentions => 'Tälle viikolle ei ole asetettu mitään.';

  @override
  String get achTitle => 'Saavutukset';

  @override
  String achLevel(String level) {
    return 'Taso $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP tasolle $level';
  }

  @override
  String get achBadges => 'Merkit';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked / $total';
  }

  @override
  String get achGroupTasks => 'Aikaansaannokset';

  @override
  String get achGroupHabits => 'Tavat';

  @override
  String get achGroupFocus => 'Keskittyminen';

  @override
  String get achGroupGoals => 'Tavoitteet';

  @override
  String get achGroupReflection => 'Pohdinta';

  @override
  String get achGroupConsistency => 'Sinnikkyys';

  @override
  String achProgress(String value, String target) {
    return '$value / $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Ansaittu: $day';
  }

  @override
  String get achLocked => 'Ei vielä ansaittu';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Värimaailmat';

  @override
  String get achRewardsMessage => 'Uudet tasot avaavat uusia värejä koko sovellukseen.';

  @override
  String achRewardLocked(String level) {
    return 'Avautuu tasolla $level';
  }

  @override
  String get achRewardApplied => 'Käytössä';

  @override
  String get achHistory => 'XP-historia';

  @override
  String get achHistoryEmpty => 'XP näkyy täällä heti, kun saat jotain valmiiksi.';

  @override
  String get achXpWeek => 'XP viimeisten 7 päivän ajalta';

  @override
  String get achSourceTask => 'Tehtävä valmis';

  @override
  String get achSourceHabit => 'Tapa pidetty';

  @override
  String get achSourceFocus => 'Keskittymisjakso';

  @override
  String get achSourceGoal => 'Tavoite saavutettu';

  @override
  String get achSourceMilestone => 'Välietappi saavutettu';

  @override
  String get achSourceJournal => 'Päiväkirjamerkintä';

  @override
  String get achSourceReview => 'Viikkokatsaus';

  @override
  String get achSourceAchievement => 'Merkki ansaittu';

  @override
  String get achUnlockedTitle => 'Merkki ansaittu';

  @override
  String achLevelUpTitle(String level) {
    return 'Taso $level';
  }

  @override
  String get achLevelUpMessage => 'Tasainen työsi näkyy.';

  @override
  String achLevelUpReward(String name) {
    return '$name on nyt valittavissa Värimaailmoissa.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count merkkiä ansaittu',
      one: '$count merkki ansaittu',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Olet ollut ahkera. Löydät ne kaikki Saavutuksista.';

  @override
  String get achContinue => 'Jatka';

  @override
  String get achView => 'Näytä kaikki';

  @override
  String get auraDawn => 'Aamunkoi';

  @override
  String get auraTide => 'Vuorovesi';

  @override
  String get auraPolar => 'Revontuli';

  @override
  String get auraRosewood => 'Ruusupuu';

  @override
  String get auraMeadow => 'Niitty';

  @override
  String get auraTwilight => 'Iltahämärä';

  @override
  String get auraSolar => 'Aurinko';

  @override
  String get badgeFirstStep => 'Ensimmäinen askel';

  @override
  String get badgeFirstStepInfo => 'Tee ensimmäinen tehtäväsi';

  @override
  String get badgeSteadyHands => 'Vakaat kädet';

  @override
  String get badgeSteadyHandsInfo => 'Tee 25 tehtävää';

  @override
  String get badgeCentury => 'Satanen';

  @override
  String get badgeCenturyInfo => 'Tee 100 tehtävää';

  @override
  String get badgeUnstoppable => 'Pysäyttämätön';

  @override
  String get badgeUnstoppableInfo => 'Tee 500 tehtävää';

  @override
  String get badgeEyeOnTheBall => 'Katse maalissa';

  @override
  String get badgeEyeOnTheBallInfo => 'Tee 20 tärkeää tehtävää';

  @override
  String get badgeThreeInARow => 'Kolme peräkkäin';

  @override
  String get badgeThreeInARowInfo => 'Tee tehtävä 3 päivänä peräkkäin';

  @override
  String get badgeWeekOfWins => 'Voittojen viikko';

  @override
  String get badgeWeekOfWinsInfo => 'Tee tehtävä 7 päivänä peräkkäin';

  @override
  String get badgeMonthOfWins => 'Voittojen kuukausi';

  @override
  String get badgeMonthOfWinsInfo => 'Tee tehtävä 30 päivänä peräkkäin';

  @override
  String get badgeSeedPlanted => 'Siemen kylvetty';

  @override
  String get badgeSeedPlantedInfo => 'Merkitse tapa ensimmäistä kertaa';

  @override
  String get badgeWeekStreak => 'Rytmi';

  @override
  String get badgeWeekStreakInfo => 'Yllä tavassa 7 putkeen';

  @override
  String get badgeTakingRoot => 'Juurtumassa';

  @override
  String get badgeTakingRootInfo => 'Yllä tavassa 21 putkeen';

  @override
  String get badgeSecondNature => 'Toinen luonto';

  @override
  String get badgeSecondNatureInfo => 'Yllä tavassa 66 putkeen';

  @override
  String get badgeHundredCheckIns => 'Sata kertaa';

  @override
  String get badgeHundredCheckInsInfo => 'Merkitse tapoja 100 kertaa';

  @override
  String get badgeDeepBreath => 'Syvä hengitys';

  @override
  String get badgeDeepBreathInfo => 'Tee ensimmäinen keskittymisjaksosi';

  @override
  String get badgeInTheZone => 'Vireessä';

  @override
  String get badgeInTheZoneInfo => 'Keskity 2 tuntia yhden päivän aikana';

  @override
  String get badgeTenHours => 'Kymmenen tuntia syvällä';

  @override
  String get badgeTenHoursInfo => 'Keskity yhteensä 10 tuntia';

  @override
  String get badgeFiftyHours => 'Hiljaisuuden mestari';

  @override
  String get badgeFiftyHoursInfo => 'Keskity yhteensä 50 tuntia';

  @override
  String get badgeFirstMilestone => 'Kartalla';

  @override
  String get badgeFirstMilestoneInfo => 'Saavuta ensimmäinen välietappisi';

  @override
  String get badgeSummit => 'Huippu';

  @override
  String get badgeSummitInfo => 'Saavuta tavoite';

  @override
  String get badgeMountainRange => 'Vuorijono';

  @override
  String get badgeMountainRangeInfo => 'Saavuta 5 tavoitetta';

  @override
  String get badgeDearDiary => 'Rakas päiväkirja';

  @override
  String get badgeDearDiaryInfo => 'Kirjoita ensimmäinen päiväkirjamerkintäsi';

  @override
  String get badgeHonestWeek => 'Vilpitön viikko';

  @override
  String get badgeHonestWeekInfo => 'Kirjoita päiväkirjaa 7 päivää peräkkäin';

  @override
  String get badgePenInHand => 'Kynä kädessä';

  @override
  String get badgePenInHandInfo => 'Kirjoita 25 muistiota';

  @override
  String get badgeLookingBack => 'Katse taaksepäin';

  @override
  String get badgeLookingBackInfo => 'Kirjoita ensimmäinen viikkokatsauksesi';

  @override
  String get badgeFourSundays => 'Neljä sunnuntaita';

  @override
  String get badgeFourSundaysInfo => 'Kirjoita 4 viikkokatsausta';

  @override
  String get badgeLevelFive => 'Nousussa';

  @override
  String get badgeLevelFiveInfo => 'Saavuta taso 5';

  @override
  String get badgeLevelTen => 'Keskipäivä';

  @override
  String get badgeLevelTenInfo => 'Saavuta taso 10';

  @override
  String get badgeSaveTheDate => 'Päivä varattu';

  @override
  String get badgeSaveTheDateInfo => 'Lisää ensimmäinen tapahtuma kalenteriin';

  @override
  String get badgeWellPlanned => 'Hyvin suunniteltu';

  @override
  String get badgeWellPlannedInfo => 'Lisää 25 tapahtumaa kalenteriin';

  @override
  String get badgeEveryCoin => 'Jokainen sentti ratkaisee';

  @override
  String get badgeEveryCoinInfo => 'Kirjaa ensimmäinen tulo tai meno';

  @override
  String get badgeClearView => 'Selkeä kuva';

  @override
  String get badgeClearViewInfo => 'Kirjaa tuloja tai menoja 30 eri päivänä';

  @override
  String get badgeInThePlus => 'Plussalla';

  @override
  String get badgeInThePlusInfo => 'Päätä kuukausi, jossa tuloja on enemmän kuin menoja';

  @override
  String get timelineTitle => 'Elämän aikajana';

  @override
  String get timelineTasks => 'Tehtävät';

  @override
  String get timelineHabits => 'Tavat';

  @override
  String get timelineGoals => 'Tavoitteet';

  @override
  String get timelineFocus => 'Keskittyminen';

  @override
  String get timelineJournal => 'Päiväkirja';

  @override
  String get timelineNotes => 'Muistiot';

  @override
  String get timelineMoney => 'Rahat';

  @override
  String get timelineBadges => 'Merkit';

  @override
  String get timelineTaskDone => 'Tehtävä valmis';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days päivän putki saavutettu',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Välietappi saavutettu';

  @override
  String get timelineGoal => 'Tavoite saavutettu';

  @override
  String timelineFocused(String time) {
    return 'Keskittymistä $time';
  }

  @override
  String get timelineJournalWritten => 'Päiväkirjaan kirjoitettu';

  @override
  String get timelineNoteWritten => 'Muistio kirjoitettu';

  @override
  String get timelineEvent => 'Tapahtuma';

  @override
  String get timelineReview => 'Katsaus viikkoon';

  @override
  String timelineMoneyIn(String amount) {
    return 'Saatu $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Käytetty $amount';
  }

  @override
  String get timelineBadge => 'Merkki ansaittu';

  @override
  String get timelineEmptyTitle => 'Aikajanasi alkaa tänään';

  @override
  String get timelineEmptyMessage =>
      'Valmiit tehtävät, putket, muistiot ja välietapit kertyvät tänne.';

  @override
  String get timelineAllTime => 'Koko aika';

  @override
  String get statsTitle => 'Tilastot';

  @override
  String get statsDay => 'Päivä';

  @override
  String get statsWeek => 'Viikko';

  @override
  String get statsMonth => 'Kuukausi';

  @override
  String get statsYear => 'Vuosi';

  @override
  String statsYearTitle(String year) {
    return 'Vuotesi $year';
  }

  @override
  String get statsYearBest => 'Vahvin kuukausi';

  @override
  String get statsYearHabit => 'Pidetyin tapa';

  @override
  String get statsScore => 'Tuottavuus';

  @override
  String get statsScoreInfo => 'Näin pisteet lasketaan';

  @override
  String get statsScoreExplain =>
      'Pisteisiin vaikuttavat valmiit tehtävät (40), pidetyt tavat (30), keskittyminen suhteessa tavoitteeseesi (20) ja päiväkirjapäivät (10). Osiot, joita et käytä, jätetään pois, joten ne eivät koskaan laske pisteitä.';

  @override
  String get statsNoData => 'Tältä ajalta ei ole merkintöjä';

  @override
  String get statsNoDataMessage => 'Suunnittele tehtävä, merkitse tapa tai keskity hetki.';

  @override
  String get statsGrowth => 'Kehitys ajan myötä';

  @override
  String get statsTasks => 'Tehtävät';

  @override
  String get statsTaskRate => 'Valmistumisaste';

  @override
  String get statsTasksDone => 'Valmistunut päivässä';

  @override
  String get statsTasksDoneMonth => 'Valmistunut kuukaudessa';

  @override
  String statsDoneOf(String done, String total) {
    return '$done / $total tehty';
  }

  @override
  String get statsHabits => 'Tavat';

  @override
  String get statsHabitRate => 'Onnistumisprosentti';

  @override
  String statsHabitDone(String done, String expected) {
    return '$done / $expected pidetty';
  }

  @override
  String get statsFocus => 'Keskittyminen';

  @override
  String get statsFocusPerDay => 'Keskittymistä päivässä';

  @override
  String get statsFocusPerMonth => 'Keskittymistä kuukaudessa';

  @override
  String get statsGoals => 'Tavoitteiden edistyminen';

  @override
  String get statsMoney => 'Rahat';

  @override
  String get statsMoneyPerDay => 'Menot päivässä';

  @override
  String get statsMood => 'Mieliala';

  @override
  String get statsPrevious => 'Edellinen jakso';

  @override
  String get statsNext => 'Seuraava jakso';

  @override
  String statsPoints(String points) {
    return '$points p';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points edelliseen jaksoon verrattuna';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points edelliseen jaksoon verrattuna';
  }

  @override
  String get statsVersusSame => 'Ei muutosta edelliseen jaksoon';

  @override
  String get dashMorning => 'Hyvää huomenta';

  @override
  String get dashAfternoon => 'Hyvää iltapäivää';

  @override
  String get dashEvening => 'Hyvää iltaa';

  @override
  String get dashNight => 'Hyvää yötä';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'päivästä tehty';

  @override
  String get dashNothingPlanned => 'Ei vielä suunnitelmia';

  @override
  String get dashClear => 'Kaikki tehty tältä päivältä';

  @override
  String get dashArcLabel => 'Päivän edistyminen';

  @override
  String get dashAgenda => 'Seuraavaksi';

  @override
  String get dashAgendaEmpty => 'Päiväsi on avoin. Lisää tärkein asia.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tärkeää',
      one: '$count tärkeä',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Tulossa';

  @override
  String get dashOverdue => 'Myöhässä';

  @override
  String get dashOverdueMove => 'Siirrä kaikki tälle päivälle';

  @override
  String get dashOverdueMoved => 'Siirretty tälle päivälle';

  @override
  String get dashHabits => 'Tavat';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done / $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tapaa jäi eilen väliin',
      one: '$count tapa jäi eilen väliin',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Aloita yhdestä pienestä tavasta.';

  @override
  String get dashGoals => 'Tavoitteet';

  @override
  String get dashGoalsEmpty => 'Mitä haluaisit saavuttaa?';

  @override
  String get dashFocus => 'Keskittyminen tänään';

  @override
  String get dashFocusStart => 'Aloita';

  @override
  String get dashMoney => 'Rahat tässä kuussa';

  @override
  String dashMoneySpent(String month) {
    return '${month}n menot';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Kirjaa ${month}n ensimmäinen meno.';
  }

  @override
  String get dashMood => 'Mitä kuuluu?';

  @override
  String get dashReviewReady => 'Viikkokatsauksesi on valmis';

  @override
  String get dashReviewReadyMessage => 'Katso, miten viikko sujui, ja valmistele seuraava.';

  @override
  String get dashIntentions => 'Tämän viikon aikeet';

  @override
  String get dashIntentionsEmpty => 'Valitse, mikä on tällä viikolla tärkeää.';

  @override
  String get dashSpark => 'Ajatus tälle päivälle';

  @override
  String get dashMemories => 'Tänä päivänä ennen';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kuukautta sitten',
      one: '1 kuukausi sitten',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vuotta sitten',
      one: '1 vuosi sitten',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Mukauta Tänään';

  @override
  String get dashCustomizeMessage => 'Järjestä vetämällä. Poista käytöstä, mitä et tarvitse.';

  @override
  String get dashQuickTask => 'Tehtävä';

  @override
  String get dashQuickHabit => 'Tapa';

  @override
  String get dashQuickGoal => 'Tavoite';

  @override
  String get dashQuickNote => 'Muistio';

  @override
  String get dashQuickExpense => 'Meno';

  @override
  String get dashQuickIncome => 'Tulo';

  @override
  String get dashQuickEvent => 'Tapahtuma';

  @override
  String get dashQuickFocus => 'Keskity';

  @override
  String get dashQuickJournal => 'Päiväkirja';

  @override
  String get dashCreateTitle => 'Mitä sinulla on mielessä?';

  @override
  String get shareTitle => 'Mikä tästä tehdään?';

  @override
  String get shareUnknown => 'Vaelo ei voi avata tätä tiedostoa.';

  @override
  String get spark1 => 'Yksi valmis asia voittaa viisi aloitettua.';

  @override
  String get spark2 => 'Pienistä päivittäisistä askelista kertyy matkaa.';

  @override
  String get spark3 => 'Aloita, ennen kuin tunnet olevasi valmis.';

  @override
  String get spark4 => 'Lepo on osa työtä, ei tauko siitä.';

  @override
  String get spark5 => 'Tee vaikein, kun päivä on nuori.';

  @override
  String get spark6 => 'Se, mitä toistat, sinusta tulee.';

  @override
  String get spark7 => 'Jätä päivään vähän tilaa onnelle.';

  @override
  String get spark8 => 'Edistyminen pitää seurasta. Yhdistä tapa johonkin, mitä jo teet.';

  @override
  String get spark9 => 'Selkeä suunnitelma on eräänlaista rauhaa.';

  @override
  String get spark10 => 'Sinun ei tarvitse tehdä kaikkea. Vain seuraava asia.';

  @override
  String get spark11 => 'Huomio on harvinaisin lahja. Anna se yhdelle asialle.';

  @override
  String get spark12 => 'Eilinen on opetus, ei tuomio.';

  @override
  String get spark13 => 'Tee aloittamisesta helppoa ja väliin jättämisestä vaikeaa.';

  @override
  String get spark14 => 'Sano kerran ei, niin sanot kyllä jollekin paremmalle.';

  @override
  String get spark15 => 'Hitaasti on sulavasti, ja sulavasti pääsee perille.';

  @override
  String get spark16 => 'Juhli tavallisia päiviä. Ne kantavat muita.';

  @override
  String get spark17 => 'Jos siihen menee kaksi minuuttia, käytä ne kaksi minuuttia nyt.';

  @override
  String get spark18 => 'Aurinko nousee hiljaa. Niin syntyy hyvä työkin.';

  @override
  String get spark19 => 'Päätä päivä ja anna sen olla.';

  @override
  String get spark20 => 'Uteliaisuus vie sinut pidemmälle kuin paine.';

  @override
  String get spark21 => 'Kirjoita se ylös, niin mielesi voi päästää siitä irti.';

  @override
  String get hubTitle => 'Tilat';

  @override
  String get hubPlan => 'Suunnittele';

  @override
  String get hubReflect => 'Pohdi';

  @override
  String get hubGrow => 'Kasva';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tapahtumaa tänään',
      one: '$count tapahtuma tänään',
      zero: 'Ei tapahtumia tänään',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tavoitetta käynnissä',
      one: '$count tavoite käynnissä',
      zero: 'Ei tavoitteita käynnissä',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count muistiota',
      one: '$count muistio',
      zero: 'Ei vielä muistioita',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '$amount käytetty tässä kuussa';
  }

  @override
  String hubFocus(String time) {
    return '$time tänään';
  }

  @override
  String get hubFocusRunning => 'Jakso käynnissä';

  @override
  String get hubJournalToday => 'Kirjoitettu tänään';

  @override
  String get hubJournalOpen => 'Tänään ei ole kirjoitettu';

  @override
  String hubReview(String day) {
    return 'Viikko alkaen $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Taso $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Alkaen $date';
  }

  @override
  String get hubStatistics => 'Raportit ja kehitys';

  @override
  String get hubSettings => 'Ulkoasu, muistutukset, kopio';

  @override
  String get settingsTitle => 'Asetukset';

  @override
  String get settingsName => 'Nimesi';

  @override
  String get settingsNameHint => 'Näin Vaelo tervehtii sinua';

  @override
  String get settingsNameNone => 'Ei asetettu';

  @override
  String get settingsAppearance => 'Ulkoasu';

  @override
  String get settingsThemeSystem => 'Järjestelmä';

  @override
  String get settingsThemeLight => 'Vaalea';

  @override
  String get settingsThemeDark => 'Tumma';

  @override
  String get settingsPureBlack => 'Täysin musta';

  @override
  String get settingsPureBlackDetail => 'Säästää virtaa OLED-näytöillä';

  @override
  String get settingsReducedEffects => 'Vähennä tehosteita';

  @override
  String get settingsReducedEffectsDetail =>
      'Vähemmän sumennusta ja liikettä, sujuvampi vanhoilla puhelimilla';

  @override
  String get settingsCelebrations => 'Juhlistukset';

  @override
  String get settingsCelebrationsDetail =>
      'Näyttää viestin jokaisesta uudesta tasosta ja merkistä';

  @override
  String get settingsRegion => 'Kieli ja alue';

  @override
  String get settingsLanguage => 'Kieli';

  @override
  String get settingsLanguageName => 'Suomi';

  @override
  String get settingsLanguageSystem => 'Sama kuin laitteessa';

  @override
  String get settingsCurrency => 'Valuutta';

  @override
  String get settingsCurrencyDetail => 'Vaihtaa merkin, summat pysyvät ennallaan';

  @override
  String get settingsOrganize => 'Järjestele';

  @override
  String get settingsNotifications => 'Ilmoitukset';

  @override
  String get settingsNotificationsOn => 'Päällä';

  @override
  String get settingsNotificationsOff => 'Pois';

  @override
  String get settingsData => 'Tiedot ja varmuuskopio';

  @override
  String get settingsAbout => 'Tietoja Vaelosta';

  @override
  String get settingsMore => 'Muut';

  @override
  String get settingsFirstWeekday => 'Viikon ensimmäinen päivä';

  @override
  String get settingsDayHours => 'Päiväni';

  @override
  String get settingsDayHoursDetail =>
      'Tänään-sivun kaari kulkee ensimmäisestä kellonajasta toiseen.';

  @override
  String get settingsSwipeRight => 'Pyyhkäise tehtävää oikealle';

  @override
  String get settingsSwipeLeft => 'Pyyhkäise tehtävää vasemmalle';

  @override
  String get settingsDayStart => 'Päiväni alkaa';

  @override
  String get settingsDayEnd => 'Päiväni päättyy';

  @override
  String get settingsLock => 'Sovelluslukko';

  @override
  String get settingsLockDetail =>
      'Avautuu sormenjäljellä, kasvoilla tai puhelimen PIN-koodilla';

  @override
  String get settingsLockMissing => 'Ota ensin puhelimen näytön lukitus käyttöön.';

  @override
  String get settingsLockAfter => 'Lukituksen viive';

  @override
  String get settingsHideButtons => 'Muistutukset ilman painikkeita';

  @override
  String get settingsHideButtonsDetail =>
      'Kukaan ei voi merkitä mitään tehdyksi tai lykätä avaamatta sovellusta.';

  @override
  String get settingsLockAtOnce => 'Heti';

  @override
  String get settingsHide => 'Piilota viimeisimmissä';

  @override
  String get settingsHideDetail =>
      'Näyttää siellä tyhjän kortin. Android 12:ssa ja vanhemmissa estää myös kuvakaappaukset.';

  @override
  String get settingsHideTitles => 'Piilota otsikot muistutuksissa ja widgeteissä';

  @override
  String get settingsHideTitlesDetail => 'Ne kertovat vain, että jokin odottaa, eivät mikä.';

  @override
  String get settingsPromise => 'Näin tietosi on suojattu';

  @override
  String get notifTitle => 'Ilmoitukset';

  @override
  String get notifBlockedTitle => 'Ilmoitukset ovat pois päältä';

  @override
  String get notifBlockedMessage =>
      'Android ei tällä hetkellä anna Vaelon lähettää ilmoituksia.';

  @override
  String get notifAllow => 'Salli';

  @override
  String get notifTopics => 'Muistuta minua näistä';

  @override
  String get notifTopicTasks => 'Tehtävät';

  @override
  String get notifTopicHabits => 'Tavat';

  @override
  String get notifTopicEvents => 'Tapahtumat';

  @override
  String get notifTopicSubscriptions => 'Tilausten uusiutumiset';

  @override
  String get notifTopicFocus => 'Keskittymisjaksot ja tauot';

  @override
  String get notifTopicBudgets => 'Vähiin käyvät budjetit';

  @override
  String get notifTopicGoals => 'Tavoitteet ja välietapit';

  @override
  String get notifSummary => 'Päivän yleiskatsaus';

  @override
  String get notifSummaryDetail => 'Mitä on suunnitteilla, joka päivä tähän aikaan';

  @override
  String get notifSnooze => 'Torkkuaika';

  @override
  String get notifSnoozeDetail => 'Kun siirrät muistutusta myöhemmäksi';

  @override
  String get notifAllDay => 'Koko päivän asioiden aika';

  @override
  String get notifAllDayDetail => 'Tehtävät ja tapahtumat ilman aikaa sekä uusiutumiset';

  @override
  String get notifExact => 'Tarkka aika';

  @override
  String get notifExactOn => 'Muistutukset soivat minuutilleen';

  @override
  String get notifExactOff => 'Android voi viivästyttää muistutuksia muutamalla minuutilla';

  @override
  String get notifLocal =>
      'Jokainen muistutus luodaan tällä laitteella. Mitään ei lähetetä internetin kautta.';

  @override
  String get notifJournalDetail => 'Joka päivä, ellet ole jo kirjoittanut';

  @override
  String get notifReviewDetail => 'Viikon viimeisenä päivänä';

  @override
  String get notifBackupDetail => '30 päivää viimeisimmästä';

  @override
  String get dataTitle => 'Tiedot ja varmuuskopio';

  @override
  String get dataBackup => 'Varmuuskopio';

  @override
  String get dataBackupCreate => 'Luo varmuuskopio';

  @override
  String get dataBackupPlain =>
      'Ilman salasanaa kuka tahansa, jolla on tiedosto, voi lukea sen.';

  @override
  String get dataBackupSaved => 'Varmuuskopio tallennettu';

  @override
  String get dataRestore => 'Palauta varmuuskopio';

  @override
  String get dataRestoreDetail => 'Korvaa sen, mitä tällä laitteella on';

  @override
  String get dataRestoreParts => 'Mitä haluat takaisin?';

  @override
  String get dataRestoreTitle => 'Palautetaanko tämä kopio?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Kopio päivältä $date ($rows). Kaikki, mitä Vaelossa nyt on, korvataan.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Se, mitä kopiossa päivältä $date on näistä osista, korvaa nykyisen sisällön: $parts. Kaikki muu pysyy ennallaan.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count merkintää',
      one: '$count merkintä',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Palauta';

  @override
  String get dataRestored => 'Varmuuskopio palautettu';

  @override
  String get dataExport => 'Vie';

  @override
  String get dataExportDetail => 'CSV-tiedostot taulukkolaskentaan';

  @override
  String get dataExportTasks => 'Tehtävät';

  @override
  String get dataExportHabits => 'Tapojen merkinnät';

  @override
  String get dataExportMoney => 'Rahakirjaukset';

  @override
  String get dataExportFocus => 'Keskittymisjaksot';

  @override
  String get dataExportSaved => 'Tiedosto tallennettu';

  @override
  String get dataExportPages => 'PDF- tai tekstitiedostot';

  @override
  String get dataExportNotesPhotos =>
      'Ilman kuvia. Yksittäisen muistion voi tallentaa kuvineen.';

  @override
  String get exportFormat => 'Tallennusmuoto';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Näyttää hyvältä paperilla ja jokaisella näytöllä';

  @override
  String get exportText => 'Tekstitiedosto';

  @override
  String get exportTextDetail => 'Pelkät sanat, aukeaa kaikkialla';

  @override
  String get exportNothing => 'Tallennettavaa ei vielä ole.';

  @override
  String get calendarFileExport => 'Vie kalenteri';

  @override
  String get calendarFileExportDetail =>
      'Tapahtumat ja avoimet tehtävät muille kalenterisovelluksille (.ics)';

  @override
  String get calendarFileImport => 'Tuo kalenteri';

  @override
  String get calendarFileImportDetail => 'Lisää .ics-tiedoston tapahtumat ja tehtävät';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lisätäänkö $count merkintää?',
      one: 'Lisätäänkö $count merkintä?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Vaelossa jo oleva pysyy ennallaan.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count merkintää on jo olemassa, ja ne ohitetaan.',
      one: '$count merkintä on jo olemassa, ja se ohitetaan.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count merkintää toistuu tavalla, jota Vaelo ei tunne. Vain niiden ensimmäiset päivät lisätään.',
      one:
          '$count merkintä toistuu tavalla, jota Vaelo ei tunne. Vain sen ensimmäinen päivä lisätään.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count merkintää lisätty',
      one: '$count merkintä lisätty',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'Tässä tiedostossa ei ole mitään uutta.';

  @override
  String get calendarFileError => 'Tämä tiedosto ei ole kalenteri.';

  @override
  String get dataReset => 'Aloita alusta';

  @override
  String get dataResetAction => 'Poista kaikki tiedot';

  @override
  String get dataResetDetail => 'Tyhjentää kaikki tehtävät, muistiot, kirjaukset ja asetukset';

  @override
  String get dataResetTitle => 'Poistetaanko kaikki?';

  @override
  String get dataResetMessage =>
      'Kaikki Vaelon tiedot poistetaan pysyvästi tältä laitteelta. Luo ensin varmuuskopio, jos saatat tarvita niitä.';

  @override
  String get dataResetAgainTitle => 'Oletko varma?';

  @override
  String get dataResetAgainMessage => 'Tämä on viimeinen vaihe. Sitä ei voi perua.';

  @override
  String get dataResetConfirm => 'Poista kaikki';

  @override
  String get dataErrorNotJson => 'Tämä tiedosto ei ole Vaelon varmuuskopio.';

  @override
  String get dataErrorNewer =>
      'Tämä kopio on Vaelon uudemmasta versiosta. Päivitä sovellus ensin.';

  @override
  String get dataErrorCorrupted => 'Tämä kopio on vioittunut. Nykyisiä tietojasi ei muutettu.';

  @override
  String get dataErrorSave => 'Tiedostoa ei voitu tallentaa.';

  @override
  String get dataErrorRead => 'Tiedostoa ei voitu lukea.';

  @override
  String get dataErrorPassword => 'Tämä salasana ei avaa varmuuskopiota.';

  @override
  String get dataErrorTooLarge => 'Tämä tiedosto on liian suuri Vaelolle.';

  @override
  String get passwordField => 'Salasana';

  @override
  String get passwordRepeat => 'Toista salasana';

  @override
  String get passwordShow => 'Näytä salasana';

  @override
  String get passwordHide => 'Piilota salasana';

  @override
  String passwordShort(int count) {
    return 'Käytä vähintään $count merkkiä';
  }

  @override
  String get passwordDiffers => 'Salasanat eivät täsmää';

  @override
  String get dataBackupWithPassword => 'Tallenna salasanalla';

  @override
  String get dataBackupWithout => 'Tallenna ilman salasanaa';

  @override
  String get dataBackupPasswordNote =>
      'Varmuuskopio avautuu vain tällä salasanalla. Kukaan ei voi palauttaa sitä, joten säilytä se turvallisesti.';

  @override
  String get dataBackupNone => 'Ei vielä varmuuskopiota';

  @override
  String dataBackupLast(String date) {
    return 'Viimeisin varmuuskopio: $date';
  }

  @override
  String get autoBackup => 'Automaattinen varmuuskopio';

  @override
  String get autoBackupOff => 'Tallentaa joka päivä kopion valitsemaasi kansioon';

  @override
  String autoBackupOn(String folder) {
    return 'Joka päivä kansioon ”$folder”. Viime päivien, viikkojen ja kuukausien kopiot säilytetään.';
  }

  @override
  String get autoBackupFailed => 'Viimeisintä kopiota ei voitu tallentaa';

  @override
  String get autoBackupNow => 'Tallenna kopio nyt';

  @override
  String get autoBackupChange => 'Vaihda kansio tai salasana';

  @override
  String get autoBackupStop => 'Poista käytöstä';

  @override
  String get autoBackupStarted => 'Automaattinen varmuuskopio on käytössä';

  @override
  String get autoBackupFolderError =>
      'Vaelo ei voi tallentaa mitään tähän kansioon. Valitse toinen.';

  @override
  String get autoBackupToast =>
      'Automaattista varmuuskopiota ei voitu tallentaa. Tarkista kansio.';

  @override
  String get autoBackupLost =>
      'Automaattinen varmuuskopiointi on pysähtynyt. Ota se uudelleen käyttöön.';

  @override
  String get dataPasswordTitle => 'Tällä varmuuskopiolla on salasana';

  @override
  String get dataPasswordOpen => 'Avaa';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Voit kumota tämän $days päivän ajan.';
  }

  @override
  String get dataUndoRestore => 'Kumoa viimeisin palautus';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Palautettu: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Se, mitä Vaelossa oli ennen palautusta, tulee takaisin ja korvaa nykyisen sisällön.';

  @override
  String get vaultAside => 'Tiedot, joita ei voitu avata';

  @override
  String vaultAsideDetail(String day) {
    return 'Siirretty syrjään: $day. Yritä uudelleen napauttamalla.';
  }

  @override
  String get vaultAsideTitle => 'Palautetaanko nämä tiedot?';

  @override
  String get vaultAsideMessage => 'Ne korvaavat kaiken, mitä Vaelossa nyt on.';

  @override
  String get vaultAsideFailed => 'Näitä tietoja ei vieläkään voi avata.';

  @override
  String get dataSamples => 'Poista esimerkit';

  @override
  String get dataSamplesDetail => 'Itse lisäämäsi ja muokkaamasi säilyy';

  @override
  String get dataSamplesTitle => 'Poistetaanko esimerkit?';

  @override
  String get dataSamplesMessage =>
      'Kaikki esimerkit, joita et ole muokannut, poistetaan pysyvästi, samoin niiden tuomat XP:t ja merkit. Omasi säilyvät.';

  @override
  String get dataSamplesDone => 'Esimerkit poistettu';

  @override
  String get searchHint => 'Etsi kaikkialta';

  @override
  String get searchIdleTitle => 'Mitä etsit?';

  @override
  String get searchIdleMessage =>
      'Tehtävät, tavat, tavoitteet, muistiot, tapahtumat, rahat ja päiväkirja yhdessä paikassa.';

  @override
  String get searchNothingMessage => 'Kokeile toista tai lyhyempää sanaa.';

  @override
  String get searchRecent => 'Viimeisimmät haut';

  @override
  String get searchForget => 'Tyhjennä';

  @override
  String get widgetAllDone => 'Kaikki tehty tältä päivältä';

  @override
  String get widgetFree => 'Ei suunnitelmia';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count asiaa tehtävänä',
      one: '1 asia tehtävänä',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Avaa Vaelo, niin näet päiväsi';

  @override
  String get lockTitle => 'Vaelo on lukittu';

  @override
  String get lockOpen => 'Avaa lukitus';

  @override
  String get lockReason => 'Avaa Vaelon lukitus';

  @override
  String get lockGone =>
      'Sovelluslukko on pois päältä, koska puhelimessa ei enää ole näytön lukitusta.';

  @override
  String get trashToast => 'Poistettu';

  @override
  String get trashRestored => 'Palautettu';

  @override
  String get trashTitle => 'Äskettäin poistetut';

  @override
  String trashNote(int days) {
    return 'Voit palauttaa sen $days päivän ajan kohdassa Tiedot ja varmuuskopio.';
  }

  @override
  String get trashDayTaken => 'Tälle päivälle on jo merkintä. Poista ensin se.';

  @override
  String get trashEventGone =>
      'Tapahtumaa, johon tämä päivä kuuluu, ei enää ole. Palauta ensin se.';

  @override
  String get trashEmptyAction => 'Tyhjennä';

  @override
  String get trashEmptyTitle => 'Täällä ei ole mitään';

  @override
  String trashEmptyMessage(int days) {
    return 'Poistamasi säilyy täällä $days päivää ennen kuin se katoaa pysyvästi.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Poistettu: $day';
  }

  @override
  String get csvDate => 'Päivä';

  @override
  String get csvTitle => 'Otsikko';

  @override
  String get csvDone => 'Valmis';

  @override
  String get csvDue => 'Määräpäivä';

  @override
  String get csvPriority => 'Tärkeys';

  @override
  String get csvCategory => 'Luokka';

  @override
  String get csvTags => 'Tunnisteet';

  @override
  String get csvHabit => 'Tapa';

  @override
  String get csvCount => 'Määrä';

  @override
  String get csvTarget => 'Tavoite';

  @override
  String get csvProgress => 'Edistyminen prosentteina';

  @override
  String get csvRating => 'Arvio';

  @override
  String get csvText => 'Teksti';

  @override
  String get csvType => 'Tyyppi';

  @override
  String get csvAmount => 'Summa';

  @override
  String get csvCurrency => 'Valuutta';

  @override
  String get csvDescription => 'Kuvaus';

  @override
  String get csvStart => 'Alku';

  @override
  String get csvEnd => 'Loppu';

  @override
  String get csvMinutes => 'Minuutit';

  @override
  String get csvTask => 'Tehtävä';

  @override
  String get csvYes => 'kyllä';

  @override
  String get csvNo => 'ei';

  @override
  String get aboutTitle => 'Tietoja';

  @override
  String get aboutTagline => 'Päiväsi, oikeassa valossa.';

  @override
  String aboutVersion(String version, String build) {
    return 'Versio $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo tuo tehtävät, tavat, tavoitteet, muistiot, rahat ja keskittymisen yhteen rauhalliseen paikkaan. Se toimii ilman tiliä ja ilman internetiä.';

  @override
  String get aboutPrivacy => 'Yksityisyys';

  @override
  String get aboutLicenses => 'Avoimen lähdekoodin lisenssit';

  @override
  String get errorsTitle => 'Virheluettelo';

  @override
  String get errorsNote =>
      'Tämä luettelo pysyy puhelimessasi. Se kertoo vain, missä kohdassa sovellusta jokin meni vikaan, eikä sisällä mitään kirjoittamaasi. Jos ilmoitat ongelmasta, voit tallentaa luettelon ja lähettää sen mukana.';

  @override
  String get errorsEmptyTitle => 'Ei virheitä';

  @override
  String get errorsEmptyMessage => 'Jos jokin menee vikaan, se kirjataan tähän.';

  @override
  String get errorsClear => 'Tyhjennä luettelo';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lisenssiä',
      one: '$count lisenssi',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Ilmainen ja avointa lähdekoodia MIT-lisenssillä';

  @override
  String get creditsTitle => 'Tekijät';

  @override
  String get creditsRole => 'Kehitys';

  @override
  String creditsText(String name) {
    return 'Vaelon on suunnitellut ja kehittänyt $name.';
  }

  @override
  String get creditsOpen => 'Avaa GitHub-profiili';

  @override
  String get creditsFailed => 'Mikään sovellus ei voinut avata linkkiä.';

  @override
  String get privacyTitle => 'Yksityisyys';

  @override
  String get privacyIntro => 'Vaelo on tehty niin, että elämäsi pysyy sinun omanasi.';

  @override
  String get privacyLocalTitle => 'Kaikki pysyy täällä';

  @override
  String get privacyLocal =>
      'Tietosi tallennetaan vain tälle laitteelle. Ei tiliä, ei palvelinta, ei pilveä.';

  @override
  String get privacyEncryptedTitle => 'Salattu tallennus';

  @override
  String get privacyEncrypted =>
      'Tietokanta on salattu satunnaisella avaimella, jota Android Keystore suojaa.';

  @override
  String get privacyOfflineTitle => 'Ei pääsyä internetiin';

  @override
  String get privacyOffline =>
      'Vaelo ei voi mennä verkkoon. Ei analytiikkaa, ei mainoksia, ei seurantaa.';

  @override
  String get privacyRemindersTitle => 'Paikalliset muistutukset';

  @override
  String get privacyReminders =>
      'Ilmoitukset luodaan laitteellasi, ja ne piilottavat sisältönsä lukitusnäytöllä, jos Android on asetettu niin. Muistutuksia ja widgetiä varten näytettävät otsikot säilytetään myös salatun tietokannan ulkopuolella kansiossa, jota muut sovellukset eivät voi lukea.';

  @override
  String get privacyBackupTitle => 'Sinä päätät kopioista';

  @override
  String get privacyBackup =>
      'Tiedot poistuvat Vaelosta vain, kun luot varmuuskopion, valitset kansion automaattisille kopioille tai tallennat jotain tiedostona. Androidin automaattinen pilvivarmuuskopiointi on pois päältä tässä sovelluksessa.';

  @override
  String get welcomeTitle => 'Tervetuloa Vaeloon';

  @override
  String get welcomeMessage =>
      'Tehtävät, tavat, tavoitteet, muistiot, rahat ja keskittyminen. Yksi rauhallinen paikka, kokonaan puhelimessasi.';

  @override
  String get welcomeStart => 'Aloita';

  @override
  String get welcomePointOffline => 'Toimii ilman internetiä ja tiliä';

  @override
  String get welcomePointPrivate => 'Salattu ja vain tällä laitteella';

  @override
  String get welcomePointTogether => 'Kaikki yhdessä näkymässä';

  @override
  String get setupTitle => 'Tee siitä omasi';

  @override
  String get setupName => 'Miksi Vaelo kutsuisi sinua?';

  @override
  String get setupNameHint => 'Nimesi (valinnainen)';

  @override
  String get setupTheme => 'Kummasta valosta pidät enemmän?';

  @override
  String get setupCurrency => 'Valuuttasi';

  @override
  String get setupContinue => 'Jatka';

  @override
  String get readyTitle => 'Aloita, kun sinulle sopii';

  @override
  String get readyMessage =>
      'Aloita tyhjältä sivulta tai katsele ensin ympärillesi esimerkkien avulla.';

  @override
  String get readyFresh => 'Aloita tyhjästä';

  @override
  String get readySample => 'Tutustu esimerkkeihin';

  @override
  String get readySampleNote =>
      'Voit poistaa esimerkit milloin vain kohdassa Asetukset, Tiedot ja varmuuskopio.';

  @override
  String get readyRestore => 'Minulla on varmuuskopio';

  @override
  String get readyLoading => 'Päivääsi valmistellaan…';

  @override
  String get sampleHabitWalk => 'Aamukävely';

  @override
  String get sampleHabitRead => 'Lue 20 sivua';

  @override
  String get sampleHabitWater => 'Juo vettä';

  @override
  String get sampleHabitStrength => 'Voimaharjoittelu';

  @override
  String get sampleHabitMeditate => 'Meditoi';

  @override
  String get sampleHabitPlan => 'Suunnittele huominen';

  @override
  String get sampleGoalRun => 'Juokse 10 kilometriä';

  @override
  String get sampleGoalRunInfo =>
      'Rauhallisesti ylöspäin: kaksi kevyttä lenkkiä ja yksi pitkä viikossa.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Julkaise portfolioni';

  @override
  String get sampleGoalPortfolioInfo =>
      'Pieni sivusto, jossa on viisi projektia, joista olen ylpeä.';

  @override
  String get sampleGoalPortfolioStep1 => 'Valitse viisi projektia';

  @override
  String get sampleGoalPortfolioStep2 => 'Kirjoita projektien esittelyt';

  @override
  String get sampleGoalPortfolioStep3 => 'Suunnittele etusivu';

  @override
  String get sampleGoalPortfolioStep4 => 'Rakenna ja testaa puhelimella';

  @override
  String get sampleGoalPortfolioStep5 => 'Julkaise ja jaa';

  @override
  String get sampleGoalTrip => 'Säästä Japanin matkaan';

  @override
  String get sampleGoalTripInfo => 'Kaksi viikkoa keväällä: Tokio, Kioto ja rannikko.';

  @override
  String get sampleGoalPhoto => 'Käy valokuvauskurssi loppuun';

  @override
  String get sampleGoalPhotoStep1 => 'Valo ja sommittelu';

  @override
  String get sampleGoalPhotoStep2 => 'Katukuvaus';

  @override
  String get sampleGoalPhotoStep3 => 'Lopputyö';

  @override
  String get sampleTaskSlides => 'Viimeistele neljännesvuosiesitys';

  @override
  String get sampleTaskSlidesInfo => 'Enintään kymmenen diaa. Aloita asiakkaan tarinasta.';

  @override
  String get sampleTaskSlidesStep1 => 'Päivitä luvut';

  @override
  String get sampleTaskSlidesStep2 => 'Yksinkertaista kaaviot';

  @override
  String get sampleTaskSlidesStep3 => 'Harjoittele kerran ääneen';

  @override
  String get sampleTaskInbox => 'Vastaa kolmeen tärkeään sähköpostiin';

  @override
  String get sampleTaskStandup => 'Tiimin pikapalaveri';

  @override
  String get sampleTaskCase => 'Kirjoita toinen projektiesittely';

  @override
  String get sampleTaskGroceries => 'Osta viikon ruoat';

  @override
  String get sampleTaskPlants => 'Kastele kasvit';

  @override
  String get sampleTaskCall => 'Soita mummolle';

  @override
  String get sampleTaskDentist => 'Varaa auton katsastus';

  @override
  String get sampleTaskBill => 'Lähetä lasku';

  @override
  String get sampleTaskHero => 'Luonnostele portfolion etusivu';

  @override
  String get sampleTaskShoes => 'Osta uudet juoksukengät';

  @override
  String get sampleTaskHotel => 'Vertaile hotelleja Kiotossa';

  @override
  String get sampleTaskReport => 'Lue tiimin raportti läpi';

  @override
  String get sampleTaskPassport => 'Uusi passi';

  @override
  String get samplePast1 => 'Valmistele kokouksen asialista';

  @override
  String get samplePast2 => 'Siivoa tietokoneen työpöytä';

  @override
  String get samplePast3 => 'Maksa sähkölasku';

  @override
  String get samplePast4 => 'Hahmottele blogikirjoitus';

  @override
  String get samplePast5 => 'Korjaa keittiön lamppu';

  @override
  String get samplePast6 => 'Varmuuskopioi valokuvat';

  @override
  String get samplePast7 => 'Lähetä palaute suunnittelutiimille';

  @override
  String get samplePast8 => 'Hae paketti';

  @override
  String get samplePast9 => 'Suunnittele viikonloppuretki';

  @override
  String get samplePast10 => 'Päivitä projektin aikataulu';

  @override
  String get samplePast11 => 'Siivoa työpiste';

  @override
  String get samplePast12 => 'Opettele kymmenen uutta sanaa';

  @override
  String get samplePast13 => 'Valmista huomisen lounas';

  @override
  String get samplePast14 => 'Kirjoita julkaisutiedot';

  @override
  String get samplePast15 => 'Palauta kirjaston kirjat';

  @override
  String get samplePast16 => 'Venyttele kymmenen minuuttia';

  @override
  String get sampleTagDeep => 'syvä työ';

  @override
  String get sampleTagQuick => 'nopea';

  @override
  String get sampleTagTravel => 'matka';

  @override
  String get sampleTagKitchen => 'keittiö';

  @override
  String get sampleNoteKyotoTitle => 'Kioto neljässä päivässä';

  @override
  String get sampleNoteKyoto =>
      'Lähde aikaisin\n• Fushimi Inari ennen kahdeksaa\n• Teetä Ujissa toisena päivänä\n• Jätä yksi iltapäivä ilman suunnitelmia\nTemppelien takana olevat hiljaiset kadut ovat parasta.';

  @override
  String get sampleNoteIdeasTitle => 'Ideoita portfolioon';

  @override
  String get sampleNoteIdeas =>
      'Näytä matka, älä vain lopputulosta.\nYksi sivu projektia kohti, yksi lause siitä, miksi se oli tärkeä.';

  @override
  String get sampleNoteMarketTitle => 'Viikonlopun tori';

  @override
  String get sampleNoteMarket1 => 'Tomaatteja';

  @override
  String get sampleNoteMarket2 => 'Tuoretta basilikaa';

  @override
  String get sampleNoteMarket3 => 'Hapanjuurileipää';

  @override
  String get sampleNoteMarket4 => 'Oliiveja';

  @override
  String get sampleNotePastaTitle => 'Sitruunapasta';

  @override
  String get sampleNotePasta =>
      'Ensin kuori, viimeisenä mehu. Säästä kupillinen pastan keitinvettä ja viimeistele kaikki pannulla.';

  @override
  String get sampleNoteBooksTitle => 'Luettavia kirjoja';

  @override
  String get sampleNoteBooks1 => 'Meren rannalle sijoittuva romaani';

  @override
  String get sampleNoteBooks2 => 'Jotain arkkitehtuurista';

  @override
  String get sampleNoteBooks3 => 'Esseitä junamatkalle';

  @override
  String get sampleNoteMeetingTitle => 'Tiimin työpaja';

  @override
  String get sampleNoteMeeting =>
      'Päätökset\n• Julkaise ensin uusi aloitus\n• Testaa viiden ihmisen kanssa ennen kuun loppua';

  @override
  String get sampleNoteQuoteTitle => 'Muistamisen arvoista';

  @override
  String get sampleNoteQuote => 'Selkeys syntyy tekemisestä, ei tekemisen miettimisestä.';

  @override
  String get sampleMoneySalary => 'Palkka';

  @override
  String get sampleMoneyFreelance => 'Logon suunnittelu';

  @override
  String get sampleMoneyRent => 'Vuokra';

  @override
  String get sampleMoneyMarket => 'Tori';

  @override
  String get sampleMoneySupermarket => 'Ruokakauppa';

  @override
  String get sampleMoneyTrain => 'Junalippu';

  @override
  String get sampleMoneyFuel => 'Polttoaine';

  @override
  String get sampleMoneyCoffee => 'Kahvit ystävän kanssa';

  @override
  String get sampleMoneyDinner => 'Illallinen ulkona';

  @override
  String get sampleMoneyLunch => 'Lounas kulman takana';

  @override
  String get sampleMoneyCinema => 'Elokuvat';

  @override
  String get sampleMoneyBooks => 'Kirjakauppa';

  @override
  String get sampleMoneyPharmacy => 'Apteekki';

  @override
  String get sampleMoneyShoes => 'Talvitakki';

  @override
  String get sampleSubMusic => 'Musiikkipalvelu';

  @override
  String get sampleSubCloud => 'Pilvitallennus';

  @override
  String get sampleSubGym => 'Kiipeilyhalli';

  @override
  String get sampleSubMagazine => 'Muotoilulehti';

  @override
  String get sampleAccountBank => 'Käyttötili';

  @override
  String get sampleAccountCash => 'Käteinen';

  @override
  String get sampleAccountSavings => 'Säästöt';

  @override
  String get sampleEventDinner => 'Illallinen Mayan kanssa';

  @override
  String get sampleEventDinnerPlace => 'Pikku Puutarha';

  @override
  String get sampleEventWorkshop => 'Tiimin työpaja';

  @override
  String get sampleEventWorkshopPlace => 'Huone 4';

  @override
  String get sampleEventDentist => 'Hammaslääkäri';

  @override
  String get sampleEventTrip => 'Viikonloppu vuorilla';

  @override
  String get sampleEventConcert => 'Ulkoilmakonsertti';

  @override
  String get sampleDay1 => 'Kahvi auringossa ennen kuin kukaan muu oli hereillä.';

  @override
  String get sampleDay2 => 'Esitys meni paremmin kuin odotin.';

  @override
  String get sampleDay3 => 'Pitkä puhelu vanhan ystävän kanssa.';

  @override
  String get sampleDay4 => 'Löysin virheen, joka oli vaivannut meitä viikon.';

  @override
  String get sampleDay5 => 'Kokkasin jotain uutta, ja se onnistui.';

  @override
  String get sampleDay6 => 'Juoksin pidemmälle kuin koskaan.';

  @override
  String get sampleDay7 => 'Ilta ilman yhtäkään ruutua.';

  @override
  String get sampleDay8 => 'Joku kiitti minua pienestä asiasta, jonka olin jo unohtanut.';

  @override
  String get sampleDay9 => 'Todella hyvän kirjan ensimmäinen sivu.';

  @override
  String get sampleDay10 => 'Sadetta ikkunassa eikä kiire minnekään.';

  @override
  String get sampleReflection1 =>
      'Rauhallinen päivä. Huomasin, että työskentelen paremmin, kun puhelin on toisessa huoneessa.';

  @override
  String get sampleReflection2 =>
      'Liikaa kokouksia, mutta kävely kotiin laittoi asiat taas paikoilleen.';

  @override
  String get sampleReflection3 =>
      'Haluan pitää aamut hitaina. Ne ratkaisevat, miten loput sujuu.';

  @override
  String get sampleAnswer1 => 'Siitä, että tänään oli tarpeeksi aikaa.';

  @override
  String get sampleAnswer2 => 'Aloittaminen on suurin osa työtä.';

  @override
  String get sampleWin1 => 'Pidin kävelyputken ja sain esityksen valmiiksi.';

  @override
  String get sampleWin2 => 'Kolme iltaa todellista keskittymistä portfolioon.';

  @override
  String get sampleLesson1 => 'Suunnittele maanantaille vähemmän.';

  @override
  String get sampleLesson2 => 'Keskittymistä aamulla, kokouksia iltapäivällä.';

  @override
  String get sampleIntention1 => 'Viimeistele toinen projektiesittely';

  @override
  String get sampleIntention2 => 'Kaksi lenkkiä ja yksi pitkä kävely';

  @override
  String get sampleIntention3 => 'Yksi ilta ilman verkkoa';
}

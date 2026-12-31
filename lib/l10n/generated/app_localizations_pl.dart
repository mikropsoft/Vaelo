// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Zamknij';

  @override
  String get commonBack => 'Wstecz';

  @override
  String get commonCancel => 'Anuluj';

  @override
  String get commonSave => 'Zapisz';

  @override
  String get commonDone => 'Gotowe';

  @override
  String get commonDelete => 'Usuń';

  @override
  String get commonEdit => 'Edytuj';

  @override
  String get commonClear => 'Wyczyść';

  @override
  String get commonUndo => 'Cofnij';

  @override
  String get commonRedo => 'Ponów';

  @override
  String get commonAdd => 'Dodaj';

  @override
  String get tasksDuplicate => 'Duplikuj';

  @override
  String get commonNone => 'Brak';

  @override
  String get commonAll => 'Wszystko';

  @override
  String get commonMore => 'Więcej opcji';

  @override
  String get commonSearch => 'Szukaj';

  @override
  String get commonFilter => 'Filtruj';

  @override
  String get commonLoading => 'Wczytywanie';

  @override
  String get commonSeeAll => 'Pokaż wszystko';

  @override
  String get commonOff => 'Wyłączone';

  @override
  String get commonOn => 'Włączone';

  @override
  String get commonDecrease => 'Zmniejsz';

  @override
  String get commonIncrease => 'Zwiększ';

  @override
  String get commonRequired => 'To pole jest wymagane';

  @override
  String get commonDiscardTitle => 'Odrzucić zmiany?';

  @override
  String get commonDiscardMessage => 'To, co tu zmieniono, nie zostanie zapisane.';

  @override
  String get commonDiscard => 'Odrzuć';

  @override
  String get commonNoResults => 'Nic nie znaleziono';

  @override
  String get commonNoResultsMessage => 'Spróbuj innego słowa albo mniejszej liczby filtrów.';

  @override
  String get errorTitle => 'To się nie udało';

  @override
  String get errorMessage => 'Twoje dane są bezpieczne na tym urządzeniu. Spróbuj ponownie.';

  @override
  String get errorRetry => 'Spróbuj ponownie';

  @override
  String get vaultTitle => 'Vaelo nie może otworzyć Twoich danych';

  @override
  String get vaultMessage =>
      'Nie udało się odczytać klucza, który chroni Twoje dane. Nic nie zostało usunięte. Często pomaga ponowne uruchomienie telefonu.';

  @override
  String get vaultMessageKeyGone =>
      'Klucz, który chroni Twoje dane, już nie istnieje, więc nikt nie może ich otworzyć. Przywrócić je może tylko kopia zapasowa.';

  @override
  String get vaultMessageFull =>
      'Na tym telefonie nie ma już miejsca. Nic nie zostało usunięte. Zwolnij trochę miejsca i spróbuj ponownie.';

  @override
  String get vaultMessageUpgrade =>
      'Nie udało się przygotować Twoich danych dla tej wersji Vaelo. Są nadal na miejscu, bez zmian. Uruchom telefon ponownie i spróbuj jeszcze raz.';

  @override
  String get vaultMessageOther =>
      'Coś poszło nie tak przy otwieraniu Twoich danych. Nic nie zostało usunięte. Często pomaga ponowne uruchomienie telefonu.';

  @override
  String get vaultRetry => 'Spróbuj ponownie';

  @override
  String get saveFailed => 'Nie udało się zapisać. Spróbuj ponownie.';

  @override
  String get saveRetrying => 'Jeszcze nie zapisano. Vaelo próbuje dalej.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tekstu, których nie udało się zapisać, jest teraz notatkami.',
      many: '$count tekstów, których nie udało się zapisać, jest teraz notatkami.',
      few: '$count teksty, których nie udało się zapisać, są teraz notatkami.',
      one: 'Tekst, którego nie udało się zapisać, jest teraz notatką.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Dane, których nie można otworzyć, zostaną usunięte i zastąpione kopią z $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Dane, których nie można otworzyć, zostaną odłożone na $days dni i zastąpione kopią z $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'Dane, których nie można otworzyć, zostaną trwale usunięte, a Vaelo zacznie od zera.';

  @override
  String vaultResetAside(int days) {
    return 'Dane, których nie można otworzyć, zostaną odłożone na $days dni, a Vaelo zacznie od zera. W Ustawienia → Dane i kopia zapasowa możesz spróbować otworzyć je ponownie.';
  }

  @override
  String get dayToday => 'Dzisiaj';

  @override
  String get dayTomorrow => 'Jutro';

  @override
  String get dayYesterday => 'Wczoraj';

  @override
  String get dayNextWeek => 'Za tydzień';

  @override
  String get timeAllDay => 'Cały dzień';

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
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours godz.');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours godz.');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes min');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => 'Wybierz datę';

  @override
  String get pickerTime => 'Wybierz godzinę';

  @override
  String get pickerHour => 'Godzina';

  @override
  String get pickerMinute => 'Minuta';

  @override
  String pickerUseTime(String time) {
    return 'Ustaw $time';
  }

  @override
  String get pickerPreviousMonth => 'Poprzedni miesiąc';

  @override
  String get pickerNextMonth => 'Następny miesiąc';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Ikona $_temp0';
  }

  @override
  String get hueDawn => 'Pomarańcz świtu';

  @override
  String get hueTide => 'Morska zieleń';

  @override
  String get hueGold => 'Złoto';

  @override
  String get hueSky => 'Błękit nieba';

  @override
  String get hueLeaf => 'Zieleń liści';

  @override
  String get hueRose => 'Róż';

  @override
  String get hueIris => 'Fiolet irysa';

  @override
  String get hueClay => 'Glina';

  @override
  String get navToday => 'Dzisiaj';

  @override
  String get navTasks => 'Zadania';

  @override
  String get navHabits => 'Nawyki';

  @override
  String get navSpaces => 'Strefy';

  @override
  String get navCreate => 'Utwórz coś nowego';

  @override
  String get moduleCalendar => 'Kalendarz';

  @override
  String get moduleGoals => 'Cele';

  @override
  String get moduleNotes => 'Notatki';

  @override
  String get moduleFinance => 'Pieniądze';

  @override
  String get moduleFocus => 'Skupienie';

  @override
  String get moduleJournal => 'Dziennik';

  @override
  String get moduleReview => 'Podsumowanie tygodnia';

  @override
  String get moduleAchievements => 'Osiągnięcia';

  @override
  String get moduleTimeline => 'Linia życia';

  @override
  String get moduleStatistics => 'Statystyki';

  @override
  String get moduleSettings => 'Ustawienia';

  @override
  String get categoryPersonal => 'Osobiste';

  @override
  String get categoryWork => 'Praca';

  @override
  String get categoryHome => 'Dom';

  @override
  String get categoryErrands => 'Sprawy';

  @override
  String get categoryStudy => 'Nauka';

  @override
  String get categoryHealth => 'Zdrowie';

  @override
  String get categoryMind => 'Umysł';

  @override
  String get categoryMovement => 'Ruch';

  @override
  String get categoryGrowth => 'Rozwój';

  @override
  String get categoryCareer => 'Kariera';

  @override
  String get categoryWellbeing => 'Dobrostan';

  @override
  String get categoryLearning => 'Uczenie się';

  @override
  String get categoryFinances => 'Finanse';

  @override
  String get categoryRelationships => 'Relacje';

  @override
  String get categoryIdeas => 'Pomysły';

  @override
  String get categoryReference => 'Materiały';

  @override
  String get categoryGroceries => 'Spożywcze';

  @override
  String get categoryHousing => 'Mieszkanie';

  @override
  String get categoryTransport => 'Transport';

  @override
  String get categoryDining => 'Jedzenie na mieście';

  @override
  String get categoryLeisure => 'Rozrywka';

  @override
  String get categoryShopping => 'Zakupy';

  @override
  String get categorySubscriptions => 'Subskrypcje';

  @override
  String get categorySalary => 'Pensja';

  @override
  String get categoryFreelance => 'Zlecenia';

  @override
  String get categoryGifts => 'Prezenty';

  @override
  String get categoryOtherIncome => 'Inne przychody';

  @override
  String get categoryNone => 'Bez kategorii';

  @override
  String get categoryField => 'Kategoria';

  @override
  String get categoryNew => 'Nowa kategoria';

  @override
  String get categoryEdit => 'Edytuj kategorię';

  @override
  String get categoryName => 'Nazwa';

  @override
  String get categoryNameHint => 'Na przykład Ogród';

  @override
  String get categoryColor => 'Kolor';

  @override
  String get categoryIcon => 'Ikona';

  @override
  String get categoryDeleteTitle => 'Usunąć tę kategorię?';

  @override
  String get categoryDeleteMessage =>
      'Jej zawartość zostaje i traci tylko kategorię. Budżet kategorii zostanie usunięty.';

  @override
  String get categoriesTitle => 'Kategorie';

  @override
  String get categoriesTasks => 'Zadania';

  @override
  String get categoriesHabits => 'Nawyki';

  @override
  String get categoriesGoals => 'Cele';

  @override
  String get categoriesNotes => 'Notatki';

  @override
  String get reminderField => 'Przypomnienie';

  @override
  String get reminderAdd => 'Dodaj godzinę';

  @override
  String get reminderNone => 'Bez przypomnienia';

  @override
  String get reminderAtTime => 'O czasie';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuty wcześniej',
      many: '$minutes minut wcześniej',
      few: '$minutes minuty wcześniej',
      one: '$minutes minutę wcześniej',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours godziny wcześniej',
      many: '$hours godzin wcześniej',
      few: '$hours godziny wcześniej',
      one: '$hours godzinę wcześniej',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dnia wcześniej',
      many: '$days dni wcześniej',
      few: '$days dni wcześniej',
      one: '$days dzień wcześniej',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Zezwolić na powiadomienia?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo potrzebuje Twojej zgody, żeby Ci przypominać. Przypomnienia powstają tylko na tym urządzeniu.';

  @override
  String get reminderPermissionAllow => 'Zezwól';

  @override
  String get reminderBlocked => 'Powiadomienia Vaelo są zablokowane w ustawieniach Androida.';

  @override
  String get reminderOpenSettings => 'Otwórz ustawienia';

  @override
  String get tagsField => 'Tagi';

  @override
  String get tagsHint => 'Dodaj tag';

  @override
  String tagsRemove(String name) {
    return 'Usuń tag $name';
  }

  @override
  String get tagsEmptyTitle => 'Nie ma jeszcze tagów';

  @override
  String get tagsEmptyMessage => 'Tu zbierają się tagi, które nadajesz zadaniom i notatkom.';

  @override
  String get tagsPageDetail => 'Zmień nazwę, połącz lub usuń';

  @override
  String get tagsEdit => 'Edytuj tag';

  @override
  String tagsMerge(String name) {
    return 'Połącz z #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Wszystko z tagiem #$tag dostanie zamiast niego #$name.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Usunąć #$name wszędzie?';
  }

  @override
  String get tagsRemoveMessage => 'Same zadania i notatki zostają.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zadania',
      many: '$count zadań',
      few: '$count zadania',
      one: '$count zadanie',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Tego już tu nie ma';

  @override
  String get commonMissingMessage =>
      'Możliwe, że zostało usunięte. Wróć, żeby zobaczyć całą resztę.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Termin: $when';
  }

  @override
  String get notifyHabitBody => 'Mały krok też się liczy. Zacznij, kiedy zechcesz.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Twoja seria $days dni czeka na dzisiaj.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name: wkrótce odnowienie';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Budżet wykorzystany';

  @override
  String get notifyBudgetCloseTitle => 'Budżet prawie wykorzystany';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: w tym miesiącu wydano $spent z $budget.';
  }

  @override
  String get notifyFocusDoneTitle => 'Sesja skupienia ukończona';

  @override
  String get notifyFocusDoneBody => 'Dobra robota. Czas na przerwę.';

  @override
  String get notifyBreakDoneTitle => 'Koniec przerwy';

  @override
  String get notifyBreakDoneBody => 'Gotowe na następną rundę?';

  @override
  String get notifyFocusRunning => 'Trwa skupienie';

  @override
  String get notifyBreakRunning => 'Trwa przerwa';

  @override
  String get notifyFocusLiveBody => 'Dotknij, żeby wrócić do Vaelo.';

  @override
  String get channelTasks => 'Przypomnienia o zadaniach';

  @override
  String get channelHabits => 'Przypomnienia o nawykach';

  @override
  String get channelEvents => 'Przypomnienia o wydarzeniach';

  @override
  String get channelSubscriptions => 'Odnowienia subskrypcji';

  @override
  String get channelFocus => 'Skupienie i przerwy';

  @override
  String get channelFocusLive => 'Działający minutnik';

  @override
  String get channelBudgets => 'Alerty budżetu';

  @override
  String get channelJournal => 'Przypomnienie o dzienniku';

  @override
  String get channelReview => 'Przypomnienie o podsumowaniu tygodnia';

  @override
  String get channelBackup => 'Przypomnienie o kopii zapasowej';

  @override
  String get channelGoals => 'Przypomnienia o celach';

  @override
  String get channelSummary => 'Przegląd dnia';

  @override
  String get notifyActionDone => 'Gotowe';

  @override
  String notifyActionSnooze(String time) {
    return 'Za $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name: wkrótce wpływ';
  }

  @override
  String get notifyJournalTitle => 'Jak minął dzień?';

  @override
  String get notifyJournalBody => 'Wystarczy kilka słów w dzienniku.';

  @override
  String get notifyReviewTitle => 'Czas spojrzeć wstecz';

  @override
  String get notifyReviewBody => 'Twój tydzień czeka na podsumowanie.';

  @override
  String get notifyBackupTitle => 'Czas na kopię zapasową';

  @override
  String get notifyBackupNever => 'Nie masz jeszcze kopii zapasowej.';

  @override
  String notifyBackupLast(String date) {
    return 'Twoja ostatnia kopia jest z $date.';
  }

  @override
  String get notifySummaryTitle => 'Twój dzień';

  @override
  String get notifyHidden => 'Otwórz Vaelo, aby zobaczyć.';

  @override
  String get tasksTitle => 'Zadania';

  @override
  String get tasksViewToday => 'Dzisiaj';

  @override
  String get tasksViewUpcoming => 'Nadchodzące';

  @override
  String get tasksViewOverdue => 'Zaległe';

  @override
  String get tasksViewAll => 'Otwarte';

  @override
  String get tasksViewDone => 'Gotowe';

  @override
  String get tasksSearchHint => 'Szukaj zadań, tagów i kroków';

  @override
  String get tasksQuickAdd => 'Dodaj zadanie na dzisiaj';

  @override
  String get tasksQuickAddAny => 'Dodaj zadanie';

  @override
  String tasksQuickHelp(String time) {
    return 'Wpisz dzień, np. „jutro”, rytm, np. „co poniedziałek”, godzinę, np. $time, #słowo jako tag albo !, !! i !!! jako priorytet';
  }

  @override
  String get tasksQuickDays =>
      'każdy, każdą, każda, co, ostatni, ostatnią, przyszły, przyszłą, następny, następną, zeszły, zeszłą, wielki, wielką, czarny | wielkanocny, wielkanocna | dziś, dzisiaj | jutro | pojutrze | poniedziałek, w poniedziałek | wtorek, we wtorek | środa, w środę, środę | czwartek, w czwartek | piątek, w piątek | sobota, w sobotę, sobotę | niedziela, w niedzielę, niedzielę';

  @override
  String get tasksQuickRepeats =>
      'codziennie, co dzień, każdego dnia | co tydzień, cotygodniowo | co miesiąc, comiesięcznie | co rok, co roku, corocznie | w dni robocze, każdego dnia roboczego | co poniedziałek, w każdy poniedziałek, w poniedziałki | co wtorek, w każdy wtorek, we wtorki | co środę, w każdą środę, w środy | co czwartek, w każdy czwartek, w czwartki | co piątek, w każdy piątek, w piątki | co sobotę, w każdą sobotę, w soboty | co niedzielę, w każdą niedzielę, w niedziele | co # dni | co # tygodnie, co # tygodni | co # miesiące, co # miesięcy';

  @override
  String tasksQuickAdded(String day) {
    return 'Dodano zadanie: $day';
  }

  @override
  String get tasksNew => 'Nowe zadanie';

  @override
  String get tasksEdit => 'Edytuj zadanie';

  @override
  String get tasksFieldTitle => 'Tytuł';

  @override
  String get tasksFieldTitleHint => 'Co trzeba zrobić?';

  @override
  String get tasksFieldDescription => 'Opis';

  @override
  String get tasksFieldDescriptionHint => 'Szczegóły, linki, kontekst';

  @override
  String get tasksFieldPriority => 'Priorytet';

  @override
  String get tasksFieldDue => 'Termin';

  @override
  String get tasksFieldTime => 'Godzina';

  @override
  String get tasksFieldRepeat => 'Powtarzanie';

  @override
  String get tasksFieldGoal => 'Cel';

  @override
  String get tasksFieldSteps => 'Kroki';

  @override
  String get tasksNoGoal => 'Bez powiązania z celem';

  @override
  String get tasksNoDate => 'Bez daty';

  @override
  String get tasksNoTime => 'O dowolnej porze';

  @override
  String get tasksStepHint => 'Dodaj krok';

  @override
  String get tasksStepRemove => 'Usuń krok';

  @override
  String get tasksPriorityNone => 'Brak';

  @override
  String get tasksPriorityLow => 'Niski';

  @override
  String get tasksPriorityMedium => 'Średni';

  @override
  String get tasksPriorityHigh => 'Wysoki';

  @override
  String tasksPriorityLabel(String level) {
    return 'Priorytet: $level';
  }

  @override
  String get tasksRepeatNever => 'Nie powtarza się';

  @override
  String get tasksRepeatDaily => 'Codziennie';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Co $count dnia',
      many: 'Co $count dni',
      few: 'Co $count dni',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Co tydzień';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Co $count tygodnia',
      many: 'Co $count tygodni',
      few: 'Co $count tygodnie',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Co miesiąc';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Co $count miesiąca',
      many: 'Co $count miesięcy',
      few: 'Co $count miesiące',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Co rok';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Co $count roku',
      many: 'Co $count lat',
      few: 'Co $count lata',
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
      'wed': 'pierwsza',
      'sat': 'pierwsza',
      'sun': 'pierwsza',
      'other': 'pierwszy',
    });
    String _temp1 = intl.Intl.selectLogic(day, {
      'wed': 'druga',
      'sat': 'druga',
      'sun': 'druga',
      'other': 'drugi',
    });
    String _temp2 = intl.Intl.selectLogic(day, {
      'wed': 'trzecia',
      'sat': 'trzecia',
      'sun': 'trzecia',
      'other': 'trzeci',
    });
    String _temp3 = intl.Intl.selectLogic(day, {
      'wed': 'czwarta',
      'sat': 'czwarta',
      'sun': 'czwarta',
      'other': 'czwarty',
    });
    String _temp4 = intl.Intl.selectLogic(day, {
      'wed': 'ostatnia',
      'sat': 'ostatnia',
      'sun': 'ostatnia',
      'other': 'ostatni',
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
    return 'Dzień $day.';
  }

  @override
  String get tasksRepeatFromDone => 'po ukończeniu';

  @override
  String get tasksRepeatUnitDay => 'Dzień';

  @override
  String get tasksRepeatUnitWeek => 'Tydzień';

  @override
  String get tasksRepeatUnitMonth => 'Miesiąc';

  @override
  String get tasksRepeatUnitYear => 'Rok';

  @override
  String get tasksRepeatEvery => 'Co ile';

  @override
  String get tasksRepeatWeekdays => 'W te dni';

  @override
  String get tasksRepeatWhichDay => 'Który dzień';

  @override
  String get tasksRepeatAfterDone => 'Licz od ukończenia';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'Następny termin zależy od dnia ukończenia, a nie od planowanego.';

  @override
  String get tasksRepeatEndDate => 'Do daty';

  @override
  String get tasksRepeatEndTimes => 'Określoną liczbę razy';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count razy',
      many: '$count razy',
      few: '$count razy',
      one: 'Raz',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Nie powtarzaj';

  @override
  String get tasksComplete => 'Oznacz jako gotowe';

  @override
  String get tasksReopen => 'Otwórz ponownie';

  @override
  String get tasksCompletedToast => 'Zrobione. Dobra robota.';

  @override
  String tasksCompletedNext(String day) {
    return 'Zrobione. Następne: $day';
  }

  @override
  String get tasksPostponedToast => 'Przeniesiono na jutro';

  @override
  String get tasksDeleteTitle => 'Usunąć to zadanie?';

  @override
  String tasksSkippedToast(String day) {
    return 'Pominięto. Następne: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Na dzisiaj to już wszystko';

  @override
  String get tasksEmptyTodayMessage => 'Ciesz się wolną chwilą albo zaplanuj coś małego.';

  @override
  String get tasksEmptyUpcomingTitle => 'Droga jest wolna';

  @override
  String get tasksEmptyUpcomingMessage => 'Tutaj czekają zadania z późniejszą datą.';

  @override
  String get tasksEmptyOverdueTitle => 'Wszystko na bieżąco';

  @override
  String get tasksEmptyOverdueMessage => 'Żadne zadanie nie jest po terminie.';

  @override
  String get tasksEmptyUndatedTitle => 'Każde zadanie ma datę';

  @override
  String get tasksEmptyUndatedMessage => 'Pomysły i zadania na kiedyś poczekają tu bez daty.';

  @override
  String get tasksEmptyAllTitle => 'Zacznij od jednego zadania';

  @override
  String get tasksEmptyAllMessage =>
      'Zapisz, co masz w głowie. Szczegóły możesz dodać później.';

  @override
  String get tasksEmptyDoneTitle => 'Jeszcze nic nie ukończono';

  @override
  String get tasksEmptyDoneMessage => 'Tutaj zbierają się ukończone zadania.';

  @override
  String tasksStepsProgress(String done, String total) {
    return 'Kroki: $done z $total';
  }

  @override
  String get tasksDetail => 'Zadanie';

  @override
  String tasksCompletedOn(String day) {
    return 'Ukończono: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Utworzono: $day';
  }

  @override
  String get tasksStartFocus => 'Skup się na tym';

  @override
  String get tasksFilterTitle => 'Sortuj i filtruj';

  @override
  String get tasksFilterReset => 'Wyczyść filtry';

  @override
  String filterRemove(String name) {
    return 'Usuń filtr: $name';
  }

  @override
  String get tasksSavedFilters => 'Zapisane filtry';

  @override
  String get tasksFilterName => 'Zapisz ten filtr jako…';

  @override
  String get tasksChange => 'Zmień';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zmieniono $count zadania',
      many: 'Zmieniono $count zadań',
      few: 'Zmieniono $count zadania',
      one: 'Zmieniono $count zadanie',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Szacowany czas';

  @override
  String get tasksNoPlanned => 'Bez szacunku';

  @override
  String get tasksSwipePostpone => 'Odłóż';

  @override
  String get tasksSwipeMove => 'Wybierz inny dzień';

  @override
  String get tasksSort => 'Sortuj według';

  @override
  String get tasksSortOwn => 'Moja kolejność';

  @override
  String get tasksSortDue => 'Termin';

  @override
  String get tasksSortPriority => 'Priorytet';

  @override
  String get tasksSortTitle => 'Tytuł';

  @override
  String get tasksSortNewest => 'Od najnowszych';

  @override
  String get tasksSelect => 'Zaznacz zadania';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zaznaczono: $count',
    );
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Zaznacz wszystko';

  @override
  String get tasksMove => 'Przenieś';

  @override
  String tasksMovedTo(String day) {
    return 'Nowy termin: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zadania zrobionego',
      many: '$count zadań zrobionych',
      few: '$count zadania zrobione',
      one: '$count zadanie zrobione',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunąć $count zadania?',
      many: 'Usunąć $count zadań?',
      few: 'Usunąć $count zadania?',
      one: 'Usunąć $count zadanie?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Po terminie';

  @override
  String get habitsTitle => 'Nawyki';

  @override
  String get habitsNew => 'Nowy nawyk';

  @override
  String get habitsEdit => 'Edytuj nawyk';

  @override
  String get habitsDetail => 'Nawyk';

  @override
  String habitsProgressToday(String done, String total) {
    return 'Zrobione: $done z $total';
  }

  @override
  String get habitsAllDone => 'Wszystkie nawyki zrobione. Pięknie.';

  @override
  String get habitsKeepGoing => 'Jeden mały krok naraz.';

  @override
  String get habitsNoneDue => 'Nic nie zaplanowano na ten dzień.';

  @override
  String get habitsEmptyTitle => 'Wyhoduj swój pierwszy nawyk';

  @override
  String get habitsEmptyMessage =>
      'Wybierz coś tak małego, żeby udało się nawet w najgorszy dzień.';

  @override
  String get habitsFieldName => 'Nazwa';

  @override
  String get habitsFieldNameHint => 'Na przykład Przeczytać 10 stron';

  @override
  String get habitsFieldDescription => 'Dlaczego to ważne';

  @override
  String get habitsFieldDescriptionHint => 'Powód, do którego warto wracać';

  @override
  String get habitsFieldSchedule => 'Jak często';

  @override
  String get habitsFieldTarget => 'Razy dziennie';

  @override
  String get habitsFieldUnit => 'Jednostka';

  @override
  String get habitsFieldUnitHint => 'szklanki, minuty, strony…';

  @override
  String get habitsReachTarget => 'Uzupełnij do celu';

  @override
  String get habitsFocusMinutes => 'Skupienie liczy się w minutach';

  @override
  String get habitsFocusMinutesDetail =>
      'Sesja skupienia dodaje swoje minuty. W przeciwnym razie liczy się raz.';

  @override
  String get habitsFieldStart => 'Data rozpoczęcia';

  @override
  String get habitsFieldReminder => 'Codzienne przypomnienie';

  @override
  String get habitsFieldColor => 'Kolor';

  @override
  String get habitsFieldIcon => 'Ikona';

  @override
  String get habitsScheduleDaily => 'Codziennie';

  @override
  String get habitsScheduleWeekdays => 'Dni';

  @override
  String get habitsSchedulePerWeek => 'Tydzień';

  @override
  String get habitsScheduleInterval => 'Własny';

  @override
  String get habitsScheduleTimesPerWeek => 'Razy w tygodniu';

  @override
  String get habitsScheduleEveryDays => 'Co ile dni';

  @override
  String get habitsLabelDaily => 'Codziennie';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count razu w tygodniu',
      many: '$count razy w tygodniu',
      few: '$count razy w tygodniu',
      one: 'Raz w tygodniu',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Co $count dnia',
      many: 'Co $count dni',
      few: 'Co $count dni',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'W weekendy';

  @override
  String get habitsLabelWorkdays => 'W dni robocze';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia',
      many: '$count dni',
      few: '$count dni',
      one: '$count dzień',
      zero: 'Jeszcze bez serii',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tygodnia',
      many: '$count tygodni',
      few: '$count tygodnie',
      one: '$count tydzień',
      zero: 'Jeszcze bez serii',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Obecna seria';

  @override
  String get habitsStatBest => 'Najlepsza seria';

  @override
  String get habitsStatMonth => 'Ostatnie 30 dni';

  @override
  String get habitsStatWeek => 'Ten tydzień';

  @override
  String get habitsStatTotal => 'Łącznie';

  @override
  String get habitsHistoryHint => 'Dotknij minionego dnia, żeby go zmienić.';

  @override
  String get habitsWeeklyChart => 'Skuteczność tygodniami';

  @override
  String get habitsWeeklyChartLabel => 'Skuteczność w każdym z ostatnich tygodni';

  @override
  String habitsMark(String name) {
    return 'Oznacz jako zrobione: $name';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: dzisiaj $done z $total. Dodaj jeden';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: dziś $done z $total. Zmień liczbę';
  }

  @override
  String habitsUnmark(String name) {
    return 'Wyczyść ten dzień: $name';
  }

  @override
  String get habitsArchive => 'Archiwizuj';

  @override
  String get habitsRestore => 'Przywróć';

  @override
  String get habitsArchived => 'Zarchiwizowane nawyki';

  @override
  String get habitsArchivedToast => 'Nawyk zarchiwizowany';

  @override
  String get habitsRestoredToast => 'Nawyk przywrócony';

  @override
  String get habitsArchivedEmpty => 'Brak zarchiwizowanych nawyków';

  @override
  String get habitsArchivedEmptyMessage =>
      'Zarchiwizowane nawyki odpoczywają tu razem ze swoją historią.';

  @override
  String get habitsDeleteTitle => 'Usunąć ten nawyk?';

  @override
  String get habitsDeleteMessage =>
      'Usunięta zostanie też cała jego historia. Zarchiwizuj go, żeby ją zachować.';

  @override
  String get habitsDone => 'Zrobione';

  @override
  String get habitsNotDone => 'Niezrobione';

  @override
  String habitsWeekOf(String day) {
    return 'Tydzień od $day';
  }

  @override
  String get habitsReorder => 'Zmień kolejność';

  @override
  String habitsPausedUntil(String day) {
    return 'Wstrzymane do $day';
  }

  @override
  String get habitsPauseTitle => 'Na jak długo chcesz wstrzymać?';

  @override
  String get habitsPauseOpen => 'Do czasu, aż wznowię';

  @override
  String get habitsPauseDetail => 'Twoja seria zostaje bez zmian';

  @override
  String get goalsTitle => 'Cele';

  @override
  String get goalsNew => 'Nowy cel';

  @override
  String get goalsEdit => 'Edytuj cel';

  @override
  String get goalsDetail => 'Cel';

  @override
  String get goalsActive => 'Aktywne';

  @override
  String get goalsCompleted => 'Osiągnięte';

  @override
  String get goalsShortTerm => 'Krótkoterminowy';

  @override
  String get goalsLongTerm => 'Długoterminowy';

  @override
  String get goalsEmptyTitle => 'Nazwij swój następny szczyt';

  @override
  String get goalsEmptyMessage =>
      'Wyznacz cel, podziel go na etapy i patrz, jak posuwa się naprzód.';

  @override
  String get goalsEmptyCompletedTitle => 'Twoje archiwum czeka';

  @override
  String get goalsEmptyCompletedMessage => 'Tutaj zostają osiągnięte cele.';

  @override
  String get goalsFieldTitle => 'Tytuł';

  @override
  String get goalsFieldTitleHint => 'Na przykład Przebiec półmaraton';

  @override
  String get goalsFieldDescription => 'Opis';

  @override
  String get goalsFieldDescriptionHint => 'Co będzie inaczej, gdy tam dotrzesz?';

  @override
  String get goalsFieldHorizon => 'Horyzont';

  @override
  String get goalsFieldStart => 'Początek';

  @override
  String get goalsFieldEnd => 'Data docelowa';

  @override
  String get goalsFieldNoEnd => 'Bez końca';

  @override
  String get goalsFieldTracking => 'Mierz postęp przez';

  @override
  String get goalsFieldTarget => 'Wartość docelowa';

  @override
  String get goalsFieldUnit => 'Jednostka';

  @override
  String get goalsFieldUnitHint => 'km, strony, …';

  @override
  String get goalsFieldMilestones => 'Etapy';

  @override
  String get goalsTrackMilestones => 'Etapy';

  @override
  String get goalsTrackTasks => 'Zadania';

  @override
  String get goalsTrackValue => 'Liczba';

  @override
  String get goalsMilestoneHint => 'Dodaj etap';

  @override
  String get goalsMilestoneRemove => 'Usuń etap';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return 'Etapy: $done z $total';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return 'Zadania: $done z $total';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value z $target';
  }

  @override
  String get goalsTargetInvalid => 'Wpisz liczbę większą od zera';

  @override
  String get goalsEndBeforeStart => 'Data docelowa jest przed początkiem';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Zostało $days dnia',
      many: 'Zostało $days dni',
      few: 'Zostały $days dni',
      one: 'Został $days dzień',
      zero: 'Termin mija dzisiaj',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dnia po terminie',
      many: '$days dni po terminie',
      few: '$days dni po terminie',
      one: '$days dzień po terminie',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Zaktualizuj wartość';

  @override
  String get goalsCurrentValue => 'Obecna wartość';

  @override
  String get goalsComplete => 'Zakończ cel';

  @override
  String get goalsReopen => 'Otwórz cel ponownie';

  @override
  String goalsCompletedOn(String day) {
    return 'Osiągnięto: $day';
  }

  @override
  String get goalsReadyTitle => 'Udało się';

  @override
  String get goalsReadyMessage =>
      'Wszystko zrobione. Zakończ cel, żeby zachować go w archiwum.';

  @override
  String get goalsLinkedTasks => 'Powiązane zadania';

  @override
  String get goalsAddTask => 'Dodaj zadanie';

  @override
  String get goalsNoTasks => 'Nie ma jeszcze zadań. Dodaj następny krok.';

  @override
  String get goalsNoMilestones => 'Nie ma jeszcze etapów. Edytuj cel, żeby je dodać.';

  @override
  String get goalsChart => 'Postęp w czasie';

  @override
  String get goalsDeleteTitle => 'Usunąć ten cel?';

  @override
  String get goalsDeleteMessage => 'Jego etapy zostaną usunięte. Powiązane zadania zostają.';

  @override
  String get goalsCelebrate => 'Cel osiągnięty. To wymagało charakteru.';

  @override
  String get goalsLinkedHabits => 'Powiązane nawyki';

  @override
  String get goalsNoHabits =>
      'Powiąż nawyki na ekranie ich edycji, a każdy ukończony dzień policzy się tutaj.';

  @override
  String get goalsTargetSame => 'Początek i cel nie mogą być takie same';

  @override
  String get goalsFieldTimes => 'Ukończone dni do osiągnięcia';

  @override
  String get goalsHabitsHint =>
      'Każdy dzień, w którym ukończysz powiązany nawyk, liczy się jako jeden.';

  @override
  String get goalsFieldStartValue => 'Wartość początkowa';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done z $total dni';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, zejść do $target';
  }

  @override
  String get notesTitle => 'Notatki';

  @override
  String get notesNew => 'Nowa notatka';

  @override
  String get notesNewChecklist => 'Nowa lista';

  @override
  String get notesActive => 'Notatki';

  @override
  String get notesFavorites => 'Ulubione';

  @override
  String get notesArchived => 'Archiwum';

  @override
  String get notesSearchHint => 'Szukaj notatek i tagów';

  @override
  String get notesPinned => 'Przypięte';

  @override
  String get notesOthers => 'Cała reszta';

  @override
  String get notesSortEdited => 'Ostatnio edytowane';

  @override
  String get notesEmptyTitle => 'Spokojna strona';

  @override
  String get notesEmptyMessage =>
      'Pomysły, listy i rzeczy warte zachowania. Vaelo zapisuje, gdy piszesz.';

  @override
  String get notesEmptyFavorites => 'Nie ma jeszcze ulubionych';

  @override
  String get notesEmptyFavoritesMessage => 'Dotknij gwiazdki w notatce, żeby mieć ją pod ręką.';

  @override
  String get notesEmptyArchive => 'Archiwum jest puste';

  @override
  String get notesEmptyArchiveMessage => 'Odłożone notatki nadal można tu wyszukać.';

  @override
  String get notesTitleHint => 'Tytuł';

  @override
  String get notesBodyHint => 'Zacznij pisać…';

  @override
  String get notesItemHint => 'Dodaj pozycję';

  @override
  String get notesItemRemove => 'Usuń pozycję';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usuń $count zrobionej pozycji',
      many: 'Usuń $count zrobionych pozycji',
      few: 'Usuń $count zrobione pozycje',
      one: 'Usuń $count zrobioną pozycję',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $count pozycji',
      many: 'Usunięto $count pozycji',
      few: 'Usunięto $count pozycje',
      one: 'Usunięto $count pozycję',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Przenoś zrobione na dół';

  @override
  String get notesToChecklist => 'Zamień w listę';

  @override
  String get notesToText => 'Zamień w tekst';

  @override
  String get notesNowChecklist => 'Notatka jest teraz listą';

  @override
  String get notesNowText => 'Lista jest teraz tekstem';

  @override
  String get notesMakeTask => 'Zrób z tego zadanie';

  @override
  String get notesMakeTasks => 'Zrób zadania z pozycji';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dodano $count zadania',
      many: 'Dodano $count zadań',
      few: 'Dodano $count zadania',
      one: 'Dodano $count zadanie',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Nie ma otwartych pozycji';

  @override
  String get notesUntitled => 'Bez tytułu';

  @override
  String notesEditedAt(String when) {
    return 'Edytowano: $when';
  }

  @override
  String get notesSaving => 'Zapisywanie…';

  @override
  String get notesPin => 'Przypnij';

  @override
  String get notesUnpin => 'Odepnij';

  @override
  String get notesFavorite => 'Dodaj do ulubionych';

  @override
  String get notesUnfavorite => 'Usuń z ulubionych';

  @override
  String get notesArchive => 'Archiwizuj';

  @override
  String get notesUnarchive => 'Przywróć z archiwum';

  @override
  String get notesArchivedToast => 'Notatka zarchiwizowana';

  @override
  String get notesRestoredToast => 'Notatka przywrócona';

  @override
  String get notesDetails => 'Szczegóły';

  @override
  String get notesColor => 'Kolor';

  @override
  String get notesNoColor => 'Bez koloru';

  @override
  String get notesDeleteTitle => 'Usunąć tę notatkę?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done z $total';
  }

  @override
  String get notesFormatBold => 'Pogrubienie';

  @override
  String get notesFormatItalic => 'Kursywa';

  @override
  String get notesFormatUnderline => 'Podkreślenie';

  @override
  String get notesFormatStrike => 'Przekreślenie';

  @override
  String get notesFormatHighlight => 'Wyróżnienie';

  @override
  String get notesFormatHeading => 'Nagłówek';

  @override
  String get notesFormatBullets => 'Lista punktowana';

  @override
  String get notesSaveAs => 'Zapisz jako plik';

  @override
  String get notesPhotosAdd => 'Dodaj zdjęcia';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Zdjęcie $number z $count';
  }

  @override
  String get notesPhotoRemoved => 'Usunięto zdjęcie';

  @override
  String photosFull(String count) {
    return 'Tu zmieści się najwyżej $count zdjęć';
  }

  @override
  String get notesPhotosFailed => 'Nie udało się dodać zdjęć';

  @override
  String get notesFormatQuote => 'Cytat';

  @override
  String get financeTitle => 'Pieniądze';

  @override
  String get financeAdd => 'Nowy wpis';

  @override
  String get financeEdit => 'Edytuj wpis';

  @override
  String get financeNet => 'Zostało w tym miesiącu';

  @override
  String get financeNetPast => 'Zostało';

  @override
  String get financeIncome => 'Przychód';

  @override
  String get financeExpense => 'Wydatek';

  @override
  String get financeExpenses => 'Wydatki';

  @override
  String get financeIncomes => 'Przychody';

  @override
  String get financeOverallBudget => 'Cały miesiąc';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return 'Wydano $spent z $budget';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'Zostało $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'W tym $amount z poprzedniego miesiąca';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'W tym $amount z wcześniejszych miesięcy';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount ponad budżet';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name: budżet miesięczny przekroczony o $amount.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name: budżet prawie wykorzystany. Zostało $amount.';
  }

  @override
  String get financeBudgets => 'Budżety';

  @override
  String get financeBudgetsEdit => 'Edytuj';

  @override
  String get financeBudgetsEmpty =>
      'Ustal miesięczny limit, a Vaelo da znać, gdy zrobi się ciasno.';

  @override
  String get financeBudgetsSet => 'Ustal budżety';

  @override
  String get financeBudgetsIntro =>
      'Limity obowiązują co miesiąc. Zostaw pole puste, jeśli nie chcesz limitu.';

  @override
  String get financeMonthStart => 'Początek miesiąca';

  @override
  String get financeMonthStartDetail =>
      'Na przykład w dniu wypłaty. Wszystkie kwoty miesiąca liczą się od niego.';

  @override
  String get financeCarryOver => 'Przenoś to, co zostało';

  @override
  String get financeCarryOverDetail =>
      'To, co zostało z budżetu w zeszłym miesiącu, jest dodawane do tego miesiąca.';

  @override
  String get financeCarryLast => 'Tylko z poprzedniego miesiąca';

  @override
  String get financeCarryAll => 'Sumuje się co miesiąc';

  @override
  String financeBudgetField(String name) {
    return 'Limit miesięczny: $name';
  }

  @override
  String get financeBudgetRemove => 'Usuń limit';

  @override
  String get financeNoLimit => 'Bez limitu';

  @override
  String get financeCategories => 'Na co poszły';

  @override
  String get financeOther => 'Inne';

  @override
  String get financeTrend => 'Wydatki według miesięcy';

  @override
  String get financeRecent => 'Ostatnie wpisy';

  @override
  String get financeHistory => 'Historia';

  @override
  String get financeHistorySearch => 'Szukaj w opisach';

  @override
  String get financeEmptyTitle => 'Czysty początek';

  @override
  String get financeEmptyMessage =>
      'Dodawaj to, co wpływa i wypływa. Miesiąc podsumuje się sam.';

  @override
  String get financeFieldAmount => 'Kwota';

  @override
  String get financeAmountInvalid => 'Wpisz kwotę większą od zera';

  @override
  String get financeFieldDescription => 'Opis';

  @override
  String get financeFieldDescriptionHint => 'Na co to było?';

  @override
  String get financeFieldDay => 'Data';

  @override
  String get financeFieldStarred => 'Ważne';

  @override
  String get financeFieldStarredDetail => 'Widoczne też na Twojej linii życia';

  @override
  String get financeFromSubscription => 'Zapisano z subskrypcji';

  @override
  String get financeDeleteTitle => 'Usunąć ten wpis?';

  @override
  String get financeDeleteMessage => 'Zniknie ze wszystkich sum.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Odnowienia jeszcze w tym miesiącu: $amount';
  }

  @override
  String get entryPartAdd => 'Wydziel część';

  @override
  String get entryPartAddDetail => 'Na przykład mydło wśród zakupów spożywczych';

  @override
  String get entryPartsTooMuch => 'Części dają więcej niż kwota';

  @override
  String get entryReceipt => 'Paragon';

  @override
  String get rulesTitle => 'Reguły kategorii';

  @override
  String get rulesIntro => 'Płatności z Twojego banku z tymi słowami same dostają kategorię.';

  @override
  String get rulesNew => 'Nowa reguła';

  @override
  String get rulesWords => 'Słowa w płatności';

  @override
  String get rulesWordsHint => 'Na przykład nazwa sklepu';

  @override
  String get rangeAny => 'Dowolny czas';

  @override
  String get rangeOwn => 'Wybierz dni';

  @override
  String get rangeFirst => 'Pierwszy dzień';

  @override
  String get rangeLast => 'Ostatni dzień';

  @override
  String get accountsTitle => 'Konta';

  @override
  String get accountsField => 'Konto';

  @override
  String get accountsNone => 'Bez konta';

  @override
  String get accountsNew => 'Nowe konto';

  @override
  String get accountsEdit => 'Edytuj konto';

  @override
  String get accountsTotal => 'Wszystkie konta razem';

  @override
  String get accountsBalance => 'Saldo';

  @override
  String get accountsEmptyTitle => 'Gdzie są Twoje pieniądze';

  @override
  String get accountsEmptyMessage =>
      'Dodaj konta bankowe, karty i gotówkę, aby widzieć, ile na nich jest.';

  @override
  String get accountsNameHint => 'Na przykład Konto osobiste';

  @override
  String get accountsOpening => 'Ile było na początku';

  @override
  String get accountsOpeningDetail => 'Przed pierwszym wpisem, który dodasz w Vaelo.';

  @override
  String get accountsHas => 'Pieniądze';

  @override
  String get accountsOwes => 'Dług';

  @override
  String get accountsGone => 'Usunięte konto';

  @override
  String get accountsNoMoves => 'Tu pojawi się to, co z tego konta wychodzi lub na nie wpływa.';

  @override
  String get accountsDeleteTitle => 'Usunąć to konto?';

  @override
  String get accountsDeleteMessage =>
      'Jego wpisy zostaną, ale nie będą należeć do żadnego konta.';

  @override
  String get transfersTitle => 'Przelewy';

  @override
  String get transferNew => 'Przelej pieniądze';

  @override
  String get transferEdit => 'Edytuj przelew';

  @override
  String get transferFrom => 'Z';

  @override
  String get transferTo => 'Na';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return 'Z konta $name';
  }

  @override
  String transferToName(String name) {
    return 'Na konto $name';
  }

  @override
  String get transferSame => 'Wybierz dwa różne konta';

  @override
  String get transferNote => 'Przelew nie liczy się ani jako przychód, ani jako wydatek.';

  @override
  String get transferDeleteTitle => 'Usunąć ten przelew?';

  @override
  String get statementTitle => 'Wyciąg bankowy';

  @override
  String get statementImport => 'Importuj wyciąg bankowy';

  @override
  String get statementImportDetail =>
      'Dodaje płatności z pliku z Twojego banku: CSV, OFX, QIF, CAMT lub MT940';

  @override
  String get statementEmpty =>
      'Nie znaleziono płatności. Wybierz plik CSV, OFX, QIF, CAMT lub MT940 z Twojego banku.';

  @override
  String get statementNothing => 'Brak płatności przy tych kolumnach';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nowej płatności',
      many: '$count nowych płatności',
      few: '$count nowe płatności',
      one: '$count nowa płatność',
      zero: 'Brak nowych płatności',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count płatności jest już w Vaelo i zostanie pominięte.',
      many: '$count płatności jest już w Vaelo i zostanie pominiętych.',
      few: '$count płatności są już w Vaelo i zostaną pominięte.',
      one: '$count płatność jest już w Vaelo i zostanie pominięta.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dodano $count płatności',
      many: 'Dodano $count płatności',
      few: 'Dodano $count płatności',
      one: 'Dodano $count płatność',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Kolumny w pliku';

  @override
  String statementColumn(String number) {
    return 'Kolumna $number';
  }

  @override
  String get statementOrder => 'Kolejność w dacie';

  @override
  String get statementDayFirst => 'Dzień, potem miesiąc';

  @override
  String get statementMonthFirst => 'Miesiąc, potem dzień';

  @override
  String get statementIncome => 'Osobna kolumna na przychody';

  @override
  String get statementPlus => 'Kwoty bez minusa';

  @override
  String get subsTitle => 'Subskrypcje';

  @override
  String get subsNew => 'Nowa subskrypcja';

  @override
  String get subsEdit => 'Edytuj subskrypcję';

  @override
  String get subsPerMonth => 'Miesięcznie';

  @override
  String get subsPerYear => 'Rocznie';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktywnej subskrypcji',
      many: '$count aktywnych subskrypcji',
      few: '$count aktywne subskrypcje',
      one: '$count aktywna subskrypcja',
      zero: 'Brak aktywnych subskrypcji',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Następna: $name, $day';
  }

  @override
  String get subsUpcoming => 'Wkrótce';

  @override
  String get subsPaused => 'Wstrzymane';

  @override
  String get subsOver => 'Zakończone';

  @override
  String subsInstalment(String number, String total) {
    return '$number z $total';
  }

  @override
  String get subsEmptyTitle => 'Jeszcze nic się nie odnawia';

  @override
  String get subsEmptyMessage =>
      'Dodaj to, za co płacisz regularnie. Każde odnowienie zapisze się jako jeden wydatek w dniu płatności.';

  @override
  String get subsFieldName => 'Nazwa';

  @override
  String get subsFieldNameHint => 'Na przykład Muzyka online';

  @override
  String get subsFieldCycle => 'Okres płatności';

  @override
  String get subsWeekly => 'Co tydzień';

  @override
  String get subsMonthly => 'Co miesiąc';

  @override
  String get subsQuarterly => 'Co kwartał';

  @override
  String get subsYearly => 'Co rok';

  @override
  String get subsPerWeekShort => '/ tydzień';

  @override
  String get subsPerMonthShort => '/ miesiąc';

  @override
  String get subsPerQuarterShort => '/ kwartał';

  @override
  String get subsPerYearShort => '/ rok';

  @override
  String get subsFieldStart => 'Pierwsza płatność';

  @override
  String get subsFieldStartDetail => 'Odnowienia sprzed dzisiaj nie są zapisywane';

  @override
  String get subsFieldNote => 'Notatka';

  @override
  String get subsFieldNoteHint => 'Plan, konto albo sposób rezygnacji';

  @override
  String get subsReminderDay => 'W tym samym dniu';

  @override
  String get subsPause => 'Wstrzymaj';

  @override
  String get subsResume => 'Wznów';

  @override
  String get subsPausedToast => 'Wstrzymano. Bez odnowień, dopóki jej nie wznowisz.';

  @override
  String get subsResumedToast => 'Wznowiono';

  @override
  String get subsDeleteTitle => 'Usunąć tę subskrypcję?';

  @override
  String get subsDeleteMessage => 'Zapisane już płatności zostają w historii.';

  @override
  String subsRenews(String day) {
    return 'Odnowienie: $day';
  }

  @override
  String get subsBookedOnce => 'Odnowienia same trafiają do wydatków, dokładnie raz.';

  @override
  String get subsIncome => 'Stały przychód';

  @override
  String get subsIncomeNew => 'Nowy stały przychód';

  @override
  String get subsIncomeEdit => 'Edytuj stały przychód';

  @override
  String subsIncomeNext(String day) {
    return 'Następna wpłata: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Usunąć ten stały przychód?';

  @override
  String get calendarTitle => 'Kalendarz';

  @override
  String get calendarMonth => 'Miesiąc';

  @override
  String get calendarWeek => 'Tydzień';

  @override
  String get calendarDay => 'Dzień';

  @override
  String get calendarPreviousDay => 'Poprzedni dzień';

  @override
  String get calendarNextDay => 'Następny dzień';

  @override
  String get calendarNewEvent => 'Nowe wydarzenie';

  @override
  String get calendarEditEvent => 'Edytuj wydarzenie';

  @override
  String get calendarToday => 'Przejdź do dzisiaj';

  @override
  String get calendarEvents => 'Wydarzenia';

  @override
  String get calendarFilterTasks => 'Zadania';

  @override
  String get calendarFilterHabits => 'Nawyki';

  @override
  String get calendarFilterGoals => 'Cele';

  @override
  String get calendarFilterMoney => 'Odnowienia';

  @override
  String get calendarNothing => 'Nic w planach';

  @override
  String get calendarNothingMessage => 'Wolny dzień. Ciesz się nim albo go wypełnij.';

  @override
  String get calendarUpcoming => 'Nadchodzące wydarzenia';

  @override
  String get calendarNoUpcoming => 'Brak wydarzeń w ciągu najbliższych 60 dni.';

  @override
  String get calendarFieldTitle => 'Tytuł';

  @override
  String get calendarFieldTitleHint => 'Co się dzieje?';

  @override
  String get calendarFieldAllDay => 'Cały dzień';

  @override
  String get calendarFieldStarts => 'Początek';

  @override
  String get calendarFieldEnds => 'Koniec';

  @override
  String get calendarFieldLocation => 'Miejsce';

  @override
  String get calendarFieldLocationHint => 'Gdzie?';

  @override
  String get calendarFieldNotes => 'Notatki';

  @override
  String get calendarFieldNotesHint => 'Coś do zapamiętania';

  @override
  String get calendarEndInvalid => 'Koniec jest przed początkiem';

  @override
  String get calendarDeleteTitle => 'Usunąć to wydarzenie?';

  @override
  String get calendarDeleteMessage => 'Wydarzenie i jego przypomnienie zostaną usunięte.';

  @override
  String get calendarGoalDue => 'Data docelowa celu';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Etap celu: $goal';
  }

  @override
  String get calendarHabitDone => 'Zrobione';

  @override
  String get calendarRenewal => 'Odnowienie subskrypcji';

  @override
  String get calendarPreviousWeek => 'Poprzedni tydzień';

  @override
  String get calendarNextWeek => 'Następny tydzień';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozycji',
      many: '$count pozycji',
      few: '$count pozycje',
      one: '$count pozycja',
      zero: 'nic w planach',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'do $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Tylko $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day i później';
  }

  @override
  String get calendarDeleteAll => 'Wszystkie terminy';

  @override
  String get calendarFieldUntil => 'Powtarzaj do';

  @override
  String get calendarSaveTitle => 'Co ma się zmienić?';

  @override
  String get focusTitle => 'Skupienie';

  @override
  String get focusToday => 'Skupienie dzisiaj';

  @override
  String focusGoalOf(String goal) {
    return 'cel: $goal';
  }

  @override
  String get focusStart => 'Zacznij';

  @override
  String get focusPhaseFocus => 'Skupienie';

  @override
  String get focusPhaseShortBreak => 'Krótka przerwa';

  @override
  String get focusPhaseLongBreak => 'Długa przerwa';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Runda $round z $rounds';
  }

  @override
  String get focusPause => 'Wstrzymaj';

  @override
  String get focusResume => 'Wznów';

  @override
  String get focusFinish => 'Zakończ teraz';

  @override
  String get focusSkipBreak => 'Pomiń przerwę';

  @override
  String get focusFinishTitle => 'Zakończyć tę sesję?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Dotychczasowy czas skupienia zostanie zachowany: $minutes.';
  }

  @override
  String get focusFinishShortMessage =>
      'Minęła niecała minuta, więc nic nie zostanie zapisane.';

  @override
  String get focusPausedState => 'Wstrzymano';

  @override
  String get focusReturn => 'Otwórz sesję';

  @override
  String focusEndsAt(String time) {
    return 'Koniec o $time';
  }

  @override
  String focusSince(String time) {
    return 'Od $time';
  }

  @override
  String get focusPlanTitle => 'Rytm';

  @override
  String get focusPlanEdit => 'Dostosuj rytm';

  @override
  String get focusFieldLength => 'Skupienie';

  @override
  String get focusFieldShortBreak => 'Krótka przerwa';

  @override
  String get focusFieldLongBreak => 'Długa przerwa';

  @override
  String get focusFieldRounds => 'Rundy przed długą przerwą';

  @override
  String get focusFieldGoal => 'Cel dzienny';

  @override
  String get focusOpenEnded => 'Stoper';

  @override
  String get focusOpenEndedDetail => 'Liczy w górę, aż skończysz';

  @override
  String get focusPresets => 'Twoje rytmy';

  @override
  String get focusPresetName => 'Zapisz ten rytm jako…';

  @override
  String get focusAutoStart => 'Kontynuuj samoczynnie';

  @override
  String get focusAutoStartDetail =>
      'Przerwy i rundy następują po sobie bez dotykania, dopóki Vaelo jest otwarte';

  @override
  String get focusKeepAwake => 'Nie wygaszaj ekranu';

  @override
  String get focusKeepAwakeDetail => 'Gdy minutnik działa na ekranie';

  @override
  String get focusTask => 'Pracujesz nad';

  @override
  String get focusTaskNone => 'Nic konkretnego';

  @override
  String get focusTaskPick => 'Nad czym będziesz pracować?';

  @override
  String get focusDoneTitle => 'Dobra robota';

  @override
  String focusDoneMessage(String time) {
    return 'Pełna uwaga przez $time.';
  }

  @override
  String get focusBreakDoneTitle => 'Lepiej?';

  @override
  String get focusBreakDoneMessage => 'Koniec przerwy. Zacznij, kiedy zechcesz.';

  @override
  String get focusStartShortBreak => 'Zacznij krótką przerwę';

  @override
  String get focusStartLongBreak => 'Zacznij długą przerwę';

  @override
  String get focusStartNext => 'Zacznij następną rundę';

  @override
  String get focusLeave => 'Na razie wystarczy';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Ten tydzień';

  @override
  String get focusGoalLine => 'Cel';

  @override
  String get focusHistory => 'Historia sesji';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesji',
      many: '$count sesji',
      few: '$count sesje',
      one: '$count sesja',
      zero: 'Brak sesji',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Dodaj sesję';

  @override
  String get focusSessionEdit => 'Edytuj sesję';

  @override
  String get focusSessionLength => 'Czas skupienia';

  @override
  String get focusSessionAhead => 'Ta sesja skończyłaby się w przyszłości';

  @override
  String get focusAverage => 'Średnio na aktywny dzień';

  @override
  String get focusBestDay => 'Najlepszy dzień';

  @override
  String get focusSessionFull => 'Ukończona';

  @override
  String get focusSessionPart => 'Zakończona wcześniej';

  @override
  String get focusDeleteTitle => 'Usunąć tę sesję?';

  @override
  String get focusDeleteMessage => 'Jej czas i XP zostaną usunięte.';

  @override
  String get focusEmptyTitle => 'Miejsce na myślenie';

  @override
  String get focusEmptyMessage =>
      'Wybierz jedną rzecz, włącz minutnik, a reszta niech poczeka.';

  @override
  String get focusExactTitle => 'Niech minutnik zadzwoni na czas';

  @override
  String get focusExactMessage =>
      'Android może opóźnić sygnał końca, jeśli Vaelo nie ma zgody na dokładne alarmy.';

  @override
  String get focusExactAllow => 'Zezwól';

  @override
  String get focusMinimize => 'Minimalizuj';

  @override
  String get journalTitle => 'Dziennik';

  @override
  String get journalToday => 'Jak minął dzień?';

  @override
  String get journalWrite => 'Napisz dzisiejszy wpis';

  @override
  String get journalContinue => 'Dokończ dzisiejszy wpis';

  @override
  String get journalSearch => 'Szukaj we wpisach';

  @override
  String get journalMoodQuestion => 'Jak się czujesz?';

  @override
  String get journalMoodRough => 'Źle';

  @override
  String get journalMoodLow => 'Słabo';

  @override
  String get journalMoodSteady => 'Stabilnie';

  @override
  String get journalMoodGood => 'Dobrze';

  @override
  String get journalMoodRadiant => 'Świetnie';

  @override
  String get journalHighlight => 'Najlepsza chwila dnia';

  @override
  String get journalHighlightHint => 'Coś małego też się liczy';

  @override
  String get journalRating => 'Jak ogólnie minął dzień?';

  @override
  String journalRatingValue(String rating) {
    return '$rating na 10';
  }

  @override
  String get journalQuestions => 'Trzy pytania';

  @override
  String get journalOwnQuestions => 'Twoje własne pytania';

  @override
  String get journalOwnIntro => 'Dziennik zadaje je codziennie.';

  @override
  String get journalQuestionNew => 'Nowe pytanie';

  @override
  String get journalQuestionEdit => 'Edytuj pytanie';

  @override
  String get journalQuestionHint => 'Na przykład: Co mnie rozbawiło?';

  @override
  String get journalQuestionDrop => 'Przestań pytać';

  @override
  String get journalQuestionsAside => 'Już niezadawane';

  @override
  String get journalQuestionAgain => 'Pytaj znowu';

  @override
  String get journalVaeloQuestions => 'Pytania od Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Trzy dziennie, zawsze inne';

  @override
  String get journalAnswerHint => 'Twoja odpowiedź';

  @override
  String get journalReflection => 'Coś jeszcze chodzi Ci po głowie?';

  @override
  String get journalReflectionHint => 'Pisz swobodnie. To zostaje na Twoim urządzeniu.';

  @override
  String get journalPromptGrateful => 'Za co czujesz dziś wdzięczność?';

  @override
  String get journalPromptLearned => 'Czego nauczył Cię ten dzień?';

  @override
  String get journalPromptProud => 'Z czego czujesz dziś dumę?';

  @override
  String get journalPromptChallenge => 'Co było trudne i jak sobie z tym radzisz?';

  @override
  String get journalPromptEnergy => 'Co dało Ci energię, a co ją zabrało?';

  @override
  String get journalPromptKindness => 'Kto okazał Ci dobroć albo komu udało Ci się pomóc?';

  @override
  String get journalPromptDifferently => 'Co można było zrobić inaczej?';

  @override
  String get journalPromptLookingForward => 'Na co się cieszysz?';

  @override
  String get journalPromptLetGo => 'Co możesz dziś wieczorem odpuścić?';

  @override
  String get journalEmptyTitle => 'Twoja historia zaczyna się tutaj';

  @override
  String get journalEmptyMessage =>
      'Kilka szczerych zdań dziennie. Zaszyfrowane i tylko na tym urządzeniu.';

  @override
  String get journalEntries => 'Wpisy';

  @override
  String get journalMonthEmpty => 'Brak wpisów w tym miesiącu.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dnia z rzędu',
      many: '$days dni z rzędu',
      few: '$days dni z rzędu',
      one: '$days dzień z rzędu',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Usunąć ten wpis?';

  @override
  String get journalNoWords => 'Tylko nastrój';

  @override
  String get journalPrivate => 'Prywatne. Nigdy nie opuszcza tego urządzenia.';

  @override
  String get journalFuture => 'Ten dzień jeszcze nie nadszedł.';

  @override
  String get reviewTitle => 'Podsumowanie tygodnia';

  @override
  String get reviewScore => 'Wynik tygodnia';

  @override
  String reviewScoreUp(String points) {
    return 'O $points pkt więcej niż tydzień wcześniej';
  }

  @override
  String reviewScoreDown(String points) {
    return 'O $points pkt mniej niż tydzień wcześniej';
  }

  @override
  String get reviewScoreSame => 'Tak samo jak tydzień wcześniej';

  @override
  String get reviewScoreNone =>
      'Za mało danych. Wynik pojawi się, gdy zaczniesz planować, odhaczać albo się skupiać.';

  @override
  String get reviewCompleted => 'Ukończone';

  @override
  String get reviewPostponed => 'Przełożone';

  @override
  String get reviewHabitRate => 'Nawyki';

  @override
  String get reviewFocusTime => 'Czas skupienia';

  @override
  String get reviewCompletedTasks => 'Co udało się zrobić';

  @override
  String get reviewPostponedTasks => 'Co poszło dalej';

  @override
  String get reviewNoCompleted => 'W tym tygodniu nie ukończono żadnego zadania.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'i jeszcze $count');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Nawyki';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done z $expected';
  }

  @override
  String get reviewGoals => 'Cele w ruchu';

  @override
  String reviewGoalChange(String before, String after) {
    return 'Z $before na $after';
  }

  @override
  String get reviewNoGoals => 'W tym tygodniu żaden cel się nie ruszył.';

  @override
  String get reviewMoney => 'Pieniądze';

  @override
  String get reviewMoneyNet => 'Zostało';

  @override
  String get reviewMood => 'Średni nastrój';

  @override
  String get reviewNotes => 'Twoje notatki';

  @override
  String get reviewWins => 'Co poszło dobrze?';

  @override
  String get reviewWinsHint => 'Małe i duże sukcesy';

  @override
  String get reviewLessons => 'Co zabierasz ze sobą?';

  @override
  String get reviewLessonsHint => 'Coś do zachowania, zmiany lub porzucenia';

  @override
  String get reviewIntentions => 'Zamiary na ten tydzień';

  @override
  String get reviewNextIntentions => 'Ustal na następny tydzień';

  @override
  String get reviewIntentionHint => 'Jedna rzecz, która się liczy';

  @override
  String get reviewIntentionRemove => 'Usuń zamiar';

  @override
  String get reviewIntention => 'Zamiar';

  @override
  String get reviewNoIntentions => 'Nic nie ustalono na ten tydzień.';

  @override
  String get achTitle => 'Osiągnięcia';

  @override
  String achLevel(String level) {
    return 'Poziom $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP do poziomu $level';
  }

  @override
  String get achBadges => 'Odznaki';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked z $total';
  }

  @override
  String get achGroupTasks => 'Zrobione sprawy';

  @override
  String get achGroupHabits => 'Nawyki';

  @override
  String get achGroupFocus => 'Skupienie';

  @override
  String get achGroupGoals => 'Cele';

  @override
  String get achGroupReflection => 'Refleksja';

  @override
  String get achGroupConsistency => 'Wytrwałość';

  @override
  String achProgress(String value, String target) {
    return '$value z $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Zdobyto: $day';
  }

  @override
  String get achLocked => 'Jeszcze nie zdobyto';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Światy kolorów';

  @override
  String get achRewardsMessage => 'Nowe poziomy odblokowują nowe kolory całej aplikacji.';

  @override
  String achRewardLocked(String level) {
    return 'Od poziomu $level';
  }

  @override
  String get achRewardApplied => 'W użyciu';

  @override
  String get achHistory => 'Historia XP';

  @override
  String get achHistoryEmpty => 'XP pojawią się tutaj, gdy tylko coś ukończysz.';

  @override
  String get achXpWeek => 'XP z ostatnich 7 dni';

  @override
  String get achSourceTask => 'Zadanie ukończone';

  @override
  String get achSourceHabit => 'Nawyk wykonany';

  @override
  String get achSourceFocus => 'Sesja skupienia';

  @override
  String get achSourceGoal => 'Cel osiągnięty';

  @override
  String get achSourceMilestone => 'Etap osiągnięty';

  @override
  String get achSourceJournal => 'Wpis w dzienniku';

  @override
  String get achSourceReview => 'Podsumowanie tygodnia';

  @override
  String get achSourceAchievement => 'Odznaka zdobyta';

  @override
  String get achUnlockedTitle => 'Odznaka zdobyta';

  @override
  String achLevelUpTitle(String level) {
    return 'Poziom $level';
  }

  @override
  String get achLevelUpMessage => 'Widać Twoją wytrwałą pracę.';

  @override
  String achLevelUpReward(String name) {
    return '$name: już dostępne w Światach kolorów.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zdobyto $count odznaki',
      many: 'Zdobyto $count odznak',
      few: 'Zdobyto $count odznaki',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Dużo się działo. Wszystkie znajdziesz w Osiągnięciach.';

  @override
  String get achContinue => 'Dalej';

  @override
  String get achView => 'Zobacz wszystkie';

  @override
  String get auraDawn => 'Świt';

  @override
  String get auraTide => 'Przypływ';

  @override
  String get auraPolar => 'Zorza';

  @override
  String get auraRosewood => 'Palisander';

  @override
  String get auraMeadow => 'Łąka';

  @override
  String get auraTwilight => 'Zmierzch';

  @override
  String get auraSolar => 'Słońce';

  @override
  String get badgeFirstStep => 'Pierwszy krok';

  @override
  String get badgeFirstStepInfo => 'Ukończ pierwsze zadanie';

  @override
  String get badgeSteadyHands => 'Pewna ręka';

  @override
  String get badgeSteadyHandsInfo => 'Ukończ 25 zadań';

  @override
  String get badgeCentury => 'Setka';

  @override
  String get badgeCenturyInfo => 'Ukończ 100 zadań';

  @override
  String get badgeUnstoppable => 'Nie do zatrzymania';

  @override
  String get badgeUnstoppableInfo => 'Ukończ 500 zadań';

  @override
  String get badgeEyeOnTheBall => 'Oko na cel';

  @override
  String get badgeEyeOnTheBallInfo => 'Ukończ 20 zadań o wysokim priorytecie';

  @override
  String get badgeThreeInARow => 'Trzy z rzędu';

  @override
  String get badgeThreeInARowInfo => 'Ukończ zadanie 3 dni z rzędu';

  @override
  String get badgeWeekOfWins => 'Tydzień wygranych';

  @override
  String get badgeWeekOfWinsInfo => 'Ukończ zadanie 7 dni z rzędu';

  @override
  String get badgeMonthOfWins => 'Miesiąc wygranych';

  @override
  String get badgeMonthOfWinsInfo => 'Ukończ zadanie 30 dni z rzędu';

  @override
  String get badgeSeedPlanted => 'Zasiane ziarno';

  @override
  String get badgeSeedPlantedInfo => 'Odhacz nawyk po raz pierwszy';

  @override
  String get badgeWeekStreak => 'Rytm';

  @override
  String get badgeWeekStreakInfo => 'Osiągnij w nawyku serię 7';

  @override
  String get badgeTakingRoot => 'Zapuszcza korzenie';

  @override
  String get badgeTakingRootInfo => 'Osiągnij w nawyku serię 21';

  @override
  String get badgeSecondNature => 'Druga natura';

  @override
  String get badgeSecondNatureInfo => 'Osiągnij w nawyku serię 66';

  @override
  String get badgeHundredCheckIns => 'Sto razy';

  @override
  String get badgeHundredCheckInsInfo => 'Odhacz nawyki 100 razy';

  @override
  String get badgeDeepBreath => 'Głęboki oddech';

  @override
  String get badgeDeepBreathInfo => 'Ukończ pierwszą sesję skupienia';

  @override
  String get badgeInTheZone => 'W swoim żywiole';

  @override
  String get badgeInTheZoneInfo => 'Skupiaj się 2 godziny w ciągu jednego dnia';

  @override
  String get badgeTenHours => 'Dziesięć godzin w głąb';

  @override
  String get badgeTenHoursInfo => 'Skupiaj się łącznie 10 godzin';

  @override
  String get badgeFiftyHours => 'Mistrzostwo ciszy';

  @override
  String get badgeFiftyHoursInfo => 'Skupiaj się łącznie 50 godzin';

  @override
  String get badgeFirstMilestone => 'Na mapie';

  @override
  String get badgeFirstMilestoneInfo => 'Osiągnij pierwszy etap';

  @override
  String get badgeSummit => 'Szczyt';

  @override
  String get badgeSummitInfo => 'Osiągnij cel';

  @override
  String get badgeMountainRange => 'Pasmo górskie';

  @override
  String get badgeMountainRangeInfo => 'Osiągnij 5 celów';

  @override
  String get badgeDearDiary => 'Drogi dzienniku';

  @override
  String get badgeDearDiaryInfo => 'Napisz pierwszy wpis w dzienniku';

  @override
  String get badgeHonestWeek => 'Szczery tydzień';

  @override
  String get badgeHonestWeekInfo => 'Pisz w dzienniku 7 dni z rzędu';

  @override
  String get badgePenInHand => 'Pióro w dłoni';

  @override
  String get badgePenInHandInfo => 'Napisz 25 notatek';

  @override
  String get badgeLookingBack => 'Spojrzenie wstecz';

  @override
  String get badgeLookingBackInfo => 'Napisz pierwsze podsumowanie tygodnia';

  @override
  String get badgeFourSundays => 'Cztery niedziele';

  @override
  String get badgeFourSundaysInfo => 'Napisz 4 podsumowania tygodnia';

  @override
  String get badgeLevelFive => 'W górę';

  @override
  String get badgeLevelFiveInfo => 'Osiągnij poziom 5';

  @override
  String get badgeLevelTen => 'Samo południe';

  @override
  String get badgeLevelTenInfo => 'Osiągnij poziom 10';

  @override
  String get badgeSaveTheDate => 'Zapisana data';

  @override
  String get badgeSaveTheDateInfo => 'Dodaj pierwsze wydarzenie do kalendarza';

  @override
  String get badgeWellPlanned => 'Dobrze zaplanowane';

  @override
  String get badgeWellPlannedInfo => 'Dodaj 25 wydarzeń do kalendarza';

  @override
  String get badgeEveryCoin => 'Liczy się każdy grosz';

  @override
  String get badgeEveryCoinInfo => 'Zapisz pierwszy przychód lub wydatek';

  @override
  String get badgeClearView => 'Jasny obraz';

  @override
  String get badgeClearViewInfo => 'Zapisuj przychody lub wydatki w 30 różnych dniach';

  @override
  String get badgeInThePlus => 'Na plusie';

  @override
  String get badgeInThePlusInfo => 'Zakończ miesiąc z przychodami większymi niż wydatki';

  @override
  String get timelineTitle => 'Linia życia';

  @override
  String get timelineTasks => 'Zadania';

  @override
  String get timelineHabits => 'Nawyki';

  @override
  String get timelineGoals => 'Cele';

  @override
  String get timelineFocus => 'Skupienie';

  @override
  String get timelineJournal => 'Dziennik';

  @override
  String get timelineNotes => 'Notatki';

  @override
  String get timelineMoney => 'Pieniądze';

  @override
  String get timelineBadges => 'Odznaki';

  @override
  String get timelineTaskDone => 'Ukończono zadanie';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Osiągnięto serię $days dni',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Osiągnięto etap';

  @override
  String get timelineGoal => 'Osiągnięto cel';

  @override
  String timelineFocused(String time) {
    return 'Skupienie przez $time';
  }

  @override
  String get timelineJournalWritten => 'Dodano wpis w dzienniku';

  @override
  String get timelineNoteWritten => 'Napisano notatkę';

  @override
  String get timelineEvent => 'Wydarzenie';

  @override
  String get timelineReview => 'Spojrzenie na tydzień';

  @override
  String timelineMoneyIn(String amount) {
    return 'Wpłynęło $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Wydano $amount';
  }

  @override
  String get timelineBadge => 'Zdobyto odznakę';

  @override
  String get timelineEmptyTitle => 'Twoja linia zaczyna się dzisiaj';

  @override
  String get timelineEmptyMessage =>
      'Tutaj zbierają się ukończone zadania, serie, notatki i etapy.';

  @override
  String get timelineAllTime => 'Cały czas';

  @override
  String get statsTitle => 'Statystyki';

  @override
  String get statsDay => 'Dzień';

  @override
  String get statsWeek => 'Tydzień';

  @override
  String get statsMonth => 'Miesiąc';

  @override
  String get statsYear => 'Rok';

  @override
  String statsYearTitle(String year) {
    return 'Twój $year';
  }

  @override
  String get statsYearBest => 'Najlepszy miesiąc';

  @override
  String get statsYearHabit => 'Najczęstszy nawyk';

  @override
  String get statsScore => 'Produktywność';

  @override
  String get statsScoreInfo => 'Jak działa wynik';

  @override
  String get statsScoreExplain =>
      'Na wynik składają się ukończone zadania (40), wykonane nawyki (30), skupienie względem celu (20) i dni z dziennikiem (10). To, z czego nie korzystasz, nie jest liczone, więc nigdy nie obniża wyniku.';

  @override
  String get statsNoData => 'Brak zapisów w tym okresie';

  @override
  String get statsNoDataMessage => 'Zaplanuj zadanie, odhacz nawyk albo skup się na chwilę.';

  @override
  String get statsGrowth => 'Rozwój w czasie';

  @override
  String get statsTasks => 'Zadania';

  @override
  String get statsTaskRate => 'Odsetek ukończonych';

  @override
  String get statsTasksDone => 'Ukończone dziennie';

  @override
  String get statsTasksDoneMonth => 'Ukończone miesięcznie';

  @override
  String statsDoneOf(String done, String total) {
    return 'Zrobione: $done z $total';
  }

  @override
  String get statsHabits => 'Nawyki';

  @override
  String get statsHabitRate => 'Skuteczność';

  @override
  String statsHabitDone(String done, String expected) {
    return 'Wykonane: $done z $expected';
  }

  @override
  String get statsFocus => 'Skupienie';

  @override
  String get statsFocusPerDay => 'Skupienie dziennie';

  @override
  String get statsFocusPerMonth => 'Skupienie miesięcznie';

  @override
  String get statsGoals => 'Postęp celów';

  @override
  String get statsMoney => 'Pieniądze';

  @override
  String get statsMoneyPerDay => 'Wydatki dziennie';

  @override
  String get statsMood => 'Nastrój';

  @override
  String get statsPrevious => 'Poprzedni okres';

  @override
  String get statsNext => 'Następny okres';

  @override
  String statsPoints(String points) {
    return '$points pkt';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points w porównaniu z poprzednim okresem';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points w porównaniu z poprzednim okresem';
  }

  @override
  String get statsVersusSame => 'Bez zmian względem poprzedniego okresu';

  @override
  String get dashMorning => 'Dzień dobry';

  @override
  String get dashAfternoon => 'Dzień dobry';

  @override
  String get dashEvening => 'Dobry wieczór';

  @override
  String get dashNight => 'Dobranoc';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'dnia zrobione';

  @override
  String get dashNothingPlanned => 'Jeszcze nic w planach';

  @override
  String get dashClear => 'Na dzisiaj wszystko zrobione';

  @override
  String get dashArcLabel => 'Dzisiejszy postęp';

  @override
  String get dashAgenda => 'Co dalej';

  @override
  String get dashAgendaEmpty => 'Twój dzień jest otwarty. Dodaj to, co najważniejsze.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count priorytetu',
      many: '$count priorytetów',
      few: '$count priorytety',
      one: '$count priorytet',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Wkrótce';

  @override
  String get dashOverdue => 'Zaległe';

  @override
  String get dashOverdueMove => 'Przenieś wszystko na dzisiaj';

  @override
  String get dashOverdueMoved => 'Przeniesiono na dzisiaj';

  @override
  String get dashHabits => 'Nawyki';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done z $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wczoraj pominięto $count nawyku',
      many: 'Wczoraj pominięto $count nawyków',
      few: 'Wczoraj pominięto $count nawyki',
      one: 'Wczoraj pominięto $count nawyk',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Zacznij od jednego małego nawyku.';

  @override
  String get dashGoals => 'Cele';

  @override
  String get dashGoalsEmpty => 'Co chcesz osiągnąć?';

  @override
  String get dashFocus => 'Skupienie dzisiaj';

  @override
  String get dashFocusStart => 'Zacznij';

  @override
  String get dashMoney => 'Pieniądze w tym miesiącu';

  @override
  String dashMoneySpent(String month) {
    return 'wydatki $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Zapisz pierwszy wydatek $month.';
  }

  @override
  String get dashMood => 'Jak się masz?';

  @override
  String get dashReviewReady => 'Podsumowanie tygodnia jest gotowe';

  @override
  String get dashReviewReadyMessage => 'Zobacz, jak minął tydzień, i przygotuj następny.';

  @override
  String get dashIntentions => 'Zamiary na ten tydzień';

  @override
  String get dashIntentionsEmpty => 'Wybierz, co jest ważne w tym tygodniu.';

  @override
  String get dashSpark => 'Myśl na dzisiaj';

  @override
  String get dashMemories => 'Tego dnia';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miesiąca temu',
      many: '$count miesięcy temu',
      few: '$count miesiące temu',
      one: '1 miesiąc temu',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count roku temu',
      many: '$count lat temu',
      few: '$count lata temu',
      one: '1 rok temu',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Dostosuj stronę Dzisiaj';

  @override
  String get dashCustomizeMessage =>
      'Przeciągnij, żeby zmienić kolejność. Wyłącz to, czego nie potrzebujesz.';

  @override
  String get dashQuickTask => 'Zadanie';

  @override
  String get dashQuickHabit => 'Nawyk';

  @override
  String get dashQuickGoal => 'Cel';

  @override
  String get dashQuickNote => 'Notatka';

  @override
  String get dashQuickExpense => 'Wydatek';

  @override
  String get dashQuickIncome => 'Przychód';

  @override
  String get dashQuickEvent => 'Wydarzenie';

  @override
  String get dashQuickFocus => 'Skupienie';

  @override
  String get dashQuickJournal => 'Dziennik';

  @override
  String get dashCreateTitle => 'Co Ci chodzi po głowie?';

  @override
  String get shareTitle => 'Co z tego zrobić?';

  @override
  String get shareUnknown => 'Vaelo nie może otworzyć tego pliku.';

  @override
  String get spark1 => 'Jedna skończona rzecz jest lepsza niż pięć zaczętych.';

  @override
  String get spark2 => 'Małe kroki, stawiane codziennie, stają się drogą.';

  @override
  String get spark3 => 'Zacznij, zanim poczujesz gotowość.';

  @override
  String get spark4 => 'Odpoczynek jest częścią pracy, a nie przerwą od niej.';

  @override
  String get spark5 => 'Zrób to, co trudne, póki dzień jest młody.';

  @override
  String get spark6 => 'Stajesz się tym, co powtarzasz.';

  @override
  String get spark7 => 'Zostaw w ciągu dnia trochę miejsca na szczęście.';

  @override
  String get spark8 => 'Postęp lubi towarzystwo. Połącz nawyk z czymś, co już robisz.';

  @override
  String get spark9 => 'Jasny plan to rodzaj spokoju.';

  @override
  String get spark10 => 'Nie musisz robić wszystkiego. Wystarczy następna rzecz.';

  @override
  String get spark11 => 'Uwaga to najrzadszy z darów. Daj ją jednej rzeczy.';

  @override
  String get spark12 => 'Wczoraj to lekcja, nie wyrok.';

  @override
  String get spark13 => 'Niech łatwo będzie zacząć, a trudno pominąć.';

  @override
  String get spark14 => 'Powiedz raz nie, a powiesz tak czemuś lepszemu.';

  @override
  String get spark15 => 'Powoli znaczy płynnie, a płynnie dociera do celu.';

  @override
  String get spark16 => 'Świętuj zwykłe dni. To one niosą resztę.';

  @override
  String get spark17 => 'Jeśli zajmie to dwie minuty, niech to będą dwie minuty teraz.';

  @override
  String get spark18 => 'Słońce wschodzi po cichu. Dobra praca też.';

  @override
  String get spark19 => 'Zakończ dzień i zostaw go za sobą.';

  @override
  String get spark20 => 'Ciekawość zaprowadzi Cię dalej niż presja.';

  @override
  String get spark21 => 'Zapisz to, a głowa będzie mogła odpuścić.';

  @override
  String get hubTitle => 'Strefy';

  @override
  String get hubPlan => 'Planuj';

  @override
  String get hubReflect => 'Rozważaj';

  @override
  String get hubGrow => 'Rozwijaj się';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wydarzenia dzisiaj',
      many: '$count wydarzeń dzisiaj',
      few: '$count wydarzenia dzisiaj',
      one: '$count wydarzenie dzisiaj',
      zero: 'Dziś brak wydarzeń',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktywnego celu',
      many: '$count aktywnych celów',
      few: '$count aktywne cele',
      one: '$count aktywny cel',
      zero: 'Brak aktywnych celów',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notatki',
      many: '$count notatek',
      few: '$count notatki',
      one: '$count notatka',
      zero: 'Jeszcze bez notatek',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return 'Wydano w tym miesiącu $amount';
  }

  @override
  String hubFocus(String time) {
    return 'Dzisiaj $time';
  }

  @override
  String get hubFocusRunning => 'Trwa sesja';

  @override
  String get hubJournalToday => 'Dzisiaj zapisano';

  @override
  String get hubJournalOpen => 'Dzisiaj jeszcze nic';

  @override
  String hubReview(String day) {
    return 'Tydzień od $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Poziom $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Od $date';
  }

  @override
  String get hubStatistics => 'Raporty i rozwój';

  @override
  String get hubSettings => 'Wygląd, przypomnienia, kopia';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get settingsName => 'Twoje imię';

  @override
  String get settingsNameHint => 'Tak wita Cię Vaelo';

  @override
  String get settingsNameNone => 'Nie ustawiono';

  @override
  String get settingsAppearance => 'Wygląd';

  @override
  String get settingsThemeSystem => 'Systemowy';

  @override
  String get settingsThemeLight => 'Jasny';

  @override
  String get settingsThemeDark => 'Ciemny';

  @override
  String get settingsPureBlack => 'Czysta czerń';

  @override
  String get settingsPureBlackDetail => 'Oszczędza baterię na ekranach OLED';

  @override
  String get settingsReducedEffects => 'Ogranicz efekty';

  @override
  String get settingsReducedEffectsDetail =>
      'Mniej rozmycia i ruchu, płynniej na starszych telefonach';

  @override
  String get settingsCelebrations => 'Gratulacje';

  @override
  String get settingsCelebrationsDetail =>
      'Pokazuje wiadomość przy każdym nowym poziomie i odznace';

  @override
  String get settingsRegion => 'Język i region';

  @override
  String get settingsLanguage => 'Język';

  @override
  String get settingsLanguageName => 'Polski';

  @override
  String get settingsLanguageSystem => 'Jak w urządzeniu';

  @override
  String get settingsCurrency => 'Waluta';

  @override
  String get settingsCurrencyDetail => 'Zmienia symbol, kwoty pozostają takie same';

  @override
  String get settingsOrganize => 'Porządek';

  @override
  String get settingsNotifications => 'Powiadomienia';

  @override
  String get settingsNotificationsOn => 'Włączone';

  @override
  String get settingsNotificationsOff => 'Wyłączone';

  @override
  String get settingsData => 'Dane i kopia zapasowa';

  @override
  String get settingsAbout => 'O aplikacji Vaelo';

  @override
  String get settingsMore => 'Więcej';

  @override
  String get settingsFirstWeekday => 'Tydzień zaczyna się w';

  @override
  String get settingsDayHours => 'Mój dzień';

  @override
  String get settingsDayHoursDetail =>
      'Łuk na stronie Dzisiaj biegnie od pierwszej do drugiej godziny.';

  @override
  String get settingsSwipeRight => 'Przesunięcie zadania w prawo';

  @override
  String get settingsSwipeLeft => 'Przesunięcie zadania w lewo';

  @override
  String get settingsDayStart => 'Mój dzień zaczyna się o';

  @override
  String get settingsDayEnd => 'Mój dzień kończy się o';

  @override
  String get settingsLock => 'Blokada aplikacji';

  @override
  String get settingsLockDetail => 'Otwiera się odciskiem palca, twarzą lub PIN-em telefonu';

  @override
  String get settingsLockMissing => 'Najpierw ustaw blokadę ekranu w telefonie.';

  @override
  String get settingsLockAfter => 'Zablokuj po';

  @override
  String get settingsHideButtons => 'Przypomnienia bez przycisków';

  @override
  String get settingsHideButtonsDetail =>
      'Kto nie otworzy aplikacji, nie może niczego odhaczyć ani odłożyć.';

  @override
  String get settingsLockAtOnce => 'Od razu';

  @override
  String get settingsHide => 'Ukryj w ostatnich aplikacjach';

  @override
  String get settingsHideDetail =>
      'Pokazuje tam pustą kartę. W Androidzie 12 i starszych blokuje też zrzuty ekranu.';

  @override
  String get settingsHideTitles => 'Ukryj tytuły w przypomnieniach i widżetach';

  @override
  String get settingsHideTitlesDetail => 'Mówią tylko, że coś czeka, a nie co.';

  @override
  String get settingsPromise => 'Jak chronione są Twoje dane';

  @override
  String get notifTitle => 'Powiadomienia';

  @override
  String get notifBlockedTitle => 'Powiadomienia są wyłączone';

  @override
  String get notifBlockedMessage => 'Android obecnie nie pozwala Vaelo wysyłać powiadomień.';

  @override
  String get notifAllow => 'Zezwól';

  @override
  String get notifTopics => 'Przypominaj mi o';

  @override
  String get notifTopicTasks => 'Zadania';

  @override
  String get notifTopicHabits => 'Nawyki';

  @override
  String get notifTopicEvents => 'Wydarzenia';

  @override
  String get notifTopicSubscriptions => 'Odnowienia subskrypcji';

  @override
  String get notifTopicFocus => 'Sesje skupienia i przerwy';

  @override
  String get notifTopicBudgets => 'Budżety na wyczerpaniu';

  @override
  String get notifTopicGoals => 'Cele i etapy';

  @override
  String get notifSummary => 'Przegląd dnia';

  @override
  String get notifSummaryDetail => 'Co jest zaplanowane, codziennie o tej porze';

  @override
  String get notifSnooze => 'Czas odłożenia';

  @override
  String get notifSnoozeDetail => 'Gdy odkładasz przypomnienie';

  @override
  String get notifAllDay => 'Godzina dla pozycji całodniowych';

  @override
  String get notifAllDayDetail => 'Zadania i wydarzenia bez godziny oraz odnowienia';

  @override
  String get notifExact => 'Dokładny czas';

  @override
  String get notifExactOn => 'Przypomnienia dzwonią co do minuty';

  @override
  String get notifExactOff => 'Android może opóźnić przypomnienia o kilka minut';

  @override
  String get notifLocal =>
      'Każde przypomnienie powstaje na tym urządzeniu. Nic nie jest wysyłane przez internet.';

  @override
  String get notifJournalDetail => 'Codziennie, chyba że masz już wpis';

  @override
  String get notifReviewDetail => 'W ostatnim dniu tygodnia';

  @override
  String get notifBackupDetail => '30 dni po ostatniej';

  @override
  String get dataTitle => 'Dane i kopia zapasowa';

  @override
  String get dataBackup => 'Kopia zapasowa';

  @override
  String get dataBackupCreate => 'Utwórz kopię';

  @override
  String get dataBackupPlain => 'Bez hasła każdy, kto ma plik, może go odczytać.';

  @override
  String get dataBackupSaved => 'Kopia zapisana';

  @override
  String get dataRestore => 'Przywróć kopię';

  @override
  String get dataRestoreDetail => 'Zastępuje to, co jest na tym urządzeniu';

  @override
  String get dataRestoreParts => 'Co ma wrócić?';

  @override
  String get dataRestoreTitle => 'Przywrócić tę kopię?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Kopia z $date ($rows). Wszystko, co jest teraz w Vaelo, zostanie zastąpione.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'To, co kopia z $date ma dla tych części, zastąpi to, co jest tam teraz: $parts. Cała reszta zostaje bez zmian.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wpisu',
      many: '$count wpisów',
      few: '$count wpisy',
      one: '$count wpis',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Przywróć';

  @override
  String get dataRestored => 'Kopia przywrócona';

  @override
  String get dataExport => 'Eksport';

  @override
  String get dataExportDetail => 'Pliki CSV do arkuszy kalkulacyjnych';

  @override
  String get dataExportTasks => 'Zadania';

  @override
  String get dataExportHabits => 'Zapisy nawyków';

  @override
  String get dataExportMoney => 'Wpisy finansowe';

  @override
  String get dataExportFocus => 'Sesje skupienia';

  @override
  String get dataExportSaved => 'Plik zapisany';

  @override
  String get dataExportPages => 'Pliki PDF lub tekstowe';

  @override
  String get dataExportNotesPhotos =>
      'Bez zdjęć. Pojedynczą notatkę można zapisać razem z jej zdjęciami.';

  @override
  String get exportFormat => 'Zapisz jako';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Dobrze wygląda na papierze i na każdym ekranie';

  @override
  String get exportText => 'Plik tekstowy';

  @override
  String get exportTextDetail => 'Same słowa, otwiera się wszędzie';

  @override
  String get exportNothing => 'Nie ma jeszcze czego zapisać.';

  @override
  String get calendarFileExport => 'Eksportuj kalendarz';

  @override
  String get calendarFileExportDetail =>
      'Wydarzenia i otwarte zadania dla innych aplikacji kalendarza (.ics)';

  @override
  String get calendarFileImport => 'Importuj kalendarz';

  @override
  String get calendarFileImportDetail => 'Dodaje wydarzenia i zadania z pliku .ics';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dodać $count pozycji?',
      many: 'Dodać $count pozycji?',
      few: 'Dodać $count pozycje?',
      one: 'Dodać $count pozycję?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'To, co już jest w Vaelo, pozostaje bez zmian.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozycji już tu jest i zostanie pominięte.',
      many: '$count pozycji już tu jest i zostanie pominiętych.',
      few: '$count pozycje już tu są i zostaną pominięte.',
      one: '$count pozycja już tu jest i zostanie pominięta.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count pozycji powtarza się w sposób, którego Vaelo nie zna. Zostaną dodane tylko pierwsze daty.',
      many:
          '$count pozycji powtarza się w sposób, którego Vaelo nie zna. Zostaną dodane tylko ich pierwsze daty.',
      few:
          '$count pozycje powtarzają się w sposób, którego Vaelo nie zna. Zostaną dodane tylko ich pierwsze daty.',
      one:
          '$count pozycja powtarza się w sposób, którego Vaelo nie zna. Zostanie dodana tylko jej pierwsza data.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dodano $count pozycji',
      many: 'Dodano $count pozycji',
      few: 'Dodano $count pozycje',
      one: 'Dodano $count pozycję',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'W tym pliku nie ma nic nowego.';

  @override
  String get calendarFileError => 'Ten plik nie jest kalendarzem.';

  @override
  String get dataReset => 'Zacznij od nowa';

  @override
  String get dataResetAction => 'Usuń wszystkie dane';

  @override
  String get dataResetDetail => 'Czyści każde zadanie, notatkę, wpis i ustawienie';

  @override
  String get dataResetTitle => 'Usunąć wszystko?';

  @override
  String get dataResetMessage =>
      'Wszystkie dane Vaelo zostaną trwale usunięte z tego urządzenia. Jeśli mogą się przydać, najpierw utwórz kopię.';

  @override
  String get dataResetAgainTitle => 'Na pewno?';

  @override
  String get dataResetAgainMessage => 'To ostatni krok. Nie można go cofnąć.';

  @override
  String get dataResetConfirm => 'Usuń wszystko';

  @override
  String get dataErrorNotJson => 'Ten plik nie jest kopią Vaelo.';

  @override
  String get dataErrorNewer =>
      'Ta kopia pochodzi z nowszej wersji Vaelo. Najpierw zaktualizuj aplikację.';

  @override
  String get dataErrorCorrupted =>
      'Ta kopia jest uszkodzona. Twoje obecne dane się nie zmieniły.';

  @override
  String get dataErrorSave => 'Nie udało się zapisać pliku.';

  @override
  String get dataErrorRead => 'Nie udało się odczytać pliku.';

  @override
  String get dataErrorPassword => 'To hasło nie otwiera tej kopii.';

  @override
  String get dataErrorTooLarge => 'Ten plik jest za duży dla Vaelo.';

  @override
  String get passwordField => 'Hasło';

  @override
  String get passwordRepeat => 'Powtórz hasło';

  @override
  String get passwordShow => 'Pokaż hasło';

  @override
  String get passwordHide => 'Ukryj hasło';

  @override
  String passwordShort(int count) {
    return 'Użyj co najmniej $count znaków';
  }

  @override
  String get passwordDiffers => 'Te dwa hasła są różne';

  @override
  String get dataBackupWithPassword => 'Zapisz z hasłem';

  @override
  String get dataBackupWithout => 'Zapisz bez hasła';

  @override
  String get dataBackupPasswordNote =>
      'Kopia otwiera się tylko tym hasłem. Nikt nie może go odzyskać, więc przechowuj je w bezpiecznym miejscu.';

  @override
  String get dataBackupNone => 'Brak kopii';

  @override
  String dataBackupLast(String date) {
    return 'Ostatnia kopia: $date';
  }

  @override
  String get autoBackup => 'Automatyczna kopia';

  @override
  String get autoBackupOff => 'Codziennie zapisuje kopię w wybranym folderze';

  @override
  String autoBackupOn(String folder) {
    return 'Codziennie w „$folder”. Zachowywane są kopie z ostatnich dni, tygodni i miesięcy.';
  }

  @override
  String get autoBackupFailed => 'Nie udało się zapisać ostatniej kopii';

  @override
  String get autoBackupNow => 'Zapisz kopię teraz';

  @override
  String get autoBackupChange => 'Zmień folder lub hasło';

  @override
  String get autoBackupStop => 'Wyłącz';

  @override
  String get autoBackupStarted => 'Automatyczna kopia jest włączona';

  @override
  String get autoBackupFolderError =>
      'Vaelo nie może nic zapisać w tym folderze. Wybierz inny.';

  @override
  String get autoBackupToast => 'Nie udało się zapisać automatycznej kopii. Sprawdź folder.';

  @override
  String get autoBackupLost => 'Automatyczna kopia przestała działać. Skonfiguruj ją ponownie.';

  @override
  String get dataPasswordTitle => 'Ta kopia ma hasło';

  @override
  String get dataPasswordOpen => 'Otwórz';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Możesz to cofnąć przez $days dni.';
  }

  @override
  String get dataUndoRestore => 'Cofnij ostatnie przywrócenie';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Przywrócono: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'To, co było w Vaelo przed przywróceniem, wróci i zastąpi to, co jest teraz.';

  @override
  String get vaultAside => 'Dane, których nie udało się otworzyć';

  @override
  String vaultAsideDetail(String day) {
    return 'Odłożono: $day. Dotknij, aby spróbować ponownie.';
  }

  @override
  String get vaultAsideTitle => 'Przywrócić te dane?';

  @override
  String get vaultAsideMessage => 'Zastąpią wszystko, co jest teraz w Vaelo.';

  @override
  String get vaultAsideFailed => 'Tych danych nadal nie można otworzyć.';

  @override
  String get dataSamples => 'Usuń przykłady';

  @override
  String get dataSamplesDetail => 'To, co dodasz lub zmienisz, zostaje';

  @override
  String get dataSamplesTitle => 'Usunąć przykłady?';

  @override
  String get dataSamplesMessage =>
      'Wszystkie przykłady, których nie zmieniono, zostaną trwale usunięte wraz z punktami XP i odznakami, które dały. Twoje rzeczy zostają.';

  @override
  String get dataSamplesDone => 'Przykłady usunięte';

  @override
  String get searchHint => 'Szukaj wszędzie';

  @override
  String get searchIdleTitle => 'Czego szukasz?';

  @override
  String get searchIdleMessage =>
      'Zadania, nawyki, cele, notatki, wydarzenia, pieniądze i dziennik w jednym miejscu.';

  @override
  String get searchNothingMessage => 'Spróbuj innego lub krótszego słowa.';

  @override
  String get searchRecent => 'Ostatnie wyszukiwania';

  @override
  String get searchForget => 'Wyczyść';

  @override
  String get widgetAllDone => 'Na dziś wszystko zrobione';

  @override
  String get widgetFree => 'Nic nie zaplanowano';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rzeczy do zrobienia',
      many: '$count rzeczy do zrobienia',
      few: '$count rzeczy do zrobienia',
      one: '1 rzecz do zrobienia',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Otwórz Vaelo, aby zobaczyć swój dzień';

  @override
  String get lockTitle => 'Vaelo jest zablokowane';

  @override
  String get lockOpen => 'Odblokuj';

  @override
  String get lockReason => 'Odblokuj Vaelo';

  @override
  String get lockGone =>
      'Blokada aplikacji jest wyłączona, bo ten telefon nie ma już blokady ekranu.';

  @override
  String get trashToast => 'Usunięto';

  @override
  String get trashRestored => 'Przywrócono';

  @override
  String get trashTitle => 'Ostatnio usunięte';

  @override
  String trashNote(int days) {
    return 'Możesz to przywrócić przez $days dni w sekcji Dane i kopia zapasowa.';
  }

  @override
  String get trashDayTaken => 'Dla tego dnia jest już wpis. Najpierw usuń tamten.';

  @override
  String get trashEventGone =>
      'Wydarzenie, do którego należy ta data, już nie istnieje. Najpierw przywróć je.';

  @override
  String get trashEmptyAction => 'Opróżnij';

  @override
  String get trashEmptyTitle => 'Nic tu nie ma';

  @override
  String trashEmptyMessage(int days) {
    return 'To, co usuniesz, zostaje tu przez $days dni, zanim zniknie na zawsze.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Usunięto: $day';
  }

  @override
  String get csvDate => 'Data';

  @override
  String get csvTitle => 'Tytuł';

  @override
  String get csvDone => 'Zrobione';

  @override
  String get csvDue => 'Termin';

  @override
  String get csvPriority => 'Priorytet';

  @override
  String get csvCategory => 'Kategoria';

  @override
  String get csvTags => 'Tagi';

  @override
  String get csvHabit => 'Nawyk';

  @override
  String get csvCount => 'Liczba';

  @override
  String get csvTarget => 'Cel';

  @override
  String get csvProgress => 'Postęp w procentach';

  @override
  String get csvRating => 'Ocena';

  @override
  String get csvText => 'Tekst';

  @override
  String get csvType => 'Typ';

  @override
  String get csvAmount => 'Kwota';

  @override
  String get csvCurrency => 'Waluta';

  @override
  String get csvDescription => 'Opis';

  @override
  String get csvStart => 'Początek';

  @override
  String get csvEnd => 'Koniec';

  @override
  String get csvMinutes => 'Minuty';

  @override
  String get csvTask => 'Zadanie';

  @override
  String get csvYes => 'tak';

  @override
  String get csvNo => 'nie';

  @override
  String get aboutTitle => 'O aplikacji';

  @override
  String get aboutTagline => 'Twój dzień we właściwym świetle.';

  @override
  String aboutVersion(String version, String build) {
    return 'Wersja $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo łączy zadania, nawyki, cele, notatki, pieniądze i skupienie w jednym spokojnym miejscu. Działa bez konta i bez internetu.';

  @override
  String get aboutPrivacy => 'Prywatność';

  @override
  String get aboutLicenses => 'Licencje open source';

  @override
  String get errorsTitle => 'Lista błędów';

  @override
  String get errorsNote =>
      'Ta lista zostaje w Twoim telefonie. Wskazuje tylko miejsce w aplikacji, w którym coś poszło nie tak, i nie zawiera niczego, co piszesz. Jeśli zgłaszasz problem, możesz ją zapisać i dołączyć.';

  @override
  String get errorsEmptyTitle => 'Brak błędów';

  @override
  String get errorsEmptyMessage => 'Jeśli coś pójdzie nie tak, zostanie tu zapisane.';

  @override
  String get errorsClear => 'Wyczyść listę';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licencji',
      many: '$count licencji',
      few: '$count licencje',
      one: '$count licencja',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Darmowa i otwarta na licencji MIT';

  @override
  String get creditsTitle => 'Twórcy';

  @override
  String get creditsRole => 'Tworzenie aplikacji';

  @override
  String creditsText(String name) {
    return 'Projekt i wykonanie Vaelo: $name.';
  }

  @override
  String get creditsOpen => 'Otwórz profil GitHub';

  @override
  String get creditsFailed => 'Żadna aplikacja nie mogła otworzyć linku.';

  @override
  String get privacyTitle => 'Prywatność';

  @override
  String get privacyIntro => 'Vaelo powstało po to, żeby Twoje życie pozostało Twoje.';

  @override
  String get privacyLocalTitle => 'Wszystko zostaje tutaj';

  @override
  String get privacyLocal =>
      'Twoje dane są przechowywane tylko na tym urządzeniu. Bez konta, bez serwera, bez chmury.';

  @override
  String get privacyEncryptedTitle => 'Zaszyfrowany zapis';

  @override
  String get privacyEncrypted =>
      'Baza danych jest zaszyfrowana losowym kluczem, który chroni Android Keystore.';

  @override
  String get privacyOfflineTitle => 'Bez dostępu do internetu';

  @override
  String get privacyOffline =>
      'Vaelo nie może połączyć się z siecią. Bez analityki, bez reklam, bez śledzenia.';

  @override
  String get privacyRemindersTitle => 'Lokalne przypomnienia';

  @override
  String get privacyReminders =>
      'Powiadomienia powstają na Twoim urządzeniu i ukrywają treść na ekranie blokady, jeśli tak ustawisz Androida. Na potrzeby przypomnień i widżetu wyświetlane tytuły są przechowywane także poza zaszyfrowaną bazą danych, w folderze, którego inne aplikacje nie mogą odczytać.';

  @override
  String get privacyBackupTitle => 'Ty decydujesz o kopiach';

  @override
  String get privacyBackup =>
      'Dane opuszczają Vaelo tylko wtedy, gdy tworzysz kopię, wybierasz folder na automatyczne kopie lub zapisujesz coś jako plik. Automatyczna kopia Androida w chmurze jest dla tej aplikacji wyłączona.';

  @override
  String get welcomeTitle => 'Witaj w Vaelo';

  @override
  String get welcomeMessage =>
      'Zadania, nawyki, cele, notatki, pieniądze i skupienie. Jedno spokojne miejsce, w całości na Twoim telefonie.';

  @override
  String get welcomeStart => 'Zaczynamy';

  @override
  String get welcomePointOffline => 'Działa bez internetu i konta';

  @override
  String get welcomePointPrivate => 'Zaszyfrowane i tylko na tym urządzeniu';

  @override
  String get welcomePointTogether => 'Wszystko połączone w jednym widoku';

  @override
  String get setupTitle => 'Urządź po swojemu';

  @override
  String get setupName => 'Jak Vaelo ma się do Ciebie zwracać?';

  @override
  String get setupNameHint => 'Twoje imię (opcjonalnie)';

  @override
  String get setupTheme => 'Jakie światło wolisz?';

  @override
  String get setupCurrency => 'Twoja waluta';

  @override
  String get setupContinue => 'Dalej';

  @override
  String get readyTitle => 'Zacznij, kiedy zechcesz';

  @override
  String get readyMessage =>
      'Zacznij od czystej strony albo najpierw rozejrzyj się z przykładowymi danymi.';

  @override
  String get readyFresh => 'Zacznij od zera';

  @override
  String get readySample => 'Poznaj na przykładach';

  @override
  String get readySampleNote =>
      'Przykładowe dane możesz usunąć w każdej chwili w Ustawieniach, Dane i kopia zapasowa.';

  @override
  String get readyRestore => 'Mam kopię zapasową';

  @override
  String get readyLoading => 'Przygotowuję Twój dzień…';

  @override
  String get sampleHabitWalk => 'Poranny spacer';

  @override
  String get sampleHabitRead => 'Przeczytać 20 stron';

  @override
  String get sampleHabitWater => 'Pić wodę';

  @override
  String get sampleHabitStrength => 'Trening siłowy';

  @override
  String get sampleHabitMeditate => 'Medytować';

  @override
  String get sampleHabitPlan => 'Zaplanować jutro';

  @override
  String get sampleGoalRun => 'Przebiec 10 kilometrów';

  @override
  String get sampleGoalRunInfo =>
      'Powoli zwiększać: dwa lekkie biegi i jeden długi w tygodniu.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Opublikować portfolio';

  @override
  String get sampleGoalPortfolioInfo =>
      'Mała strona z pięcioma projektami, na których mi zależy.';

  @override
  String get sampleGoalPortfolioStep1 => 'Wybrać pięć projektów';

  @override
  String get sampleGoalPortfolioStep2 => 'Napisać opisy projektów';

  @override
  String get sampleGoalPortfolioStep3 => 'Zaprojektować stronę główną';

  @override
  String get sampleGoalPortfolioStep4 => 'Zbudować i sprawdzić na telefonie';

  @override
  String get sampleGoalPortfolioStep5 => 'Opublikować i udostępnić';

  @override
  String get sampleGoalTrip => 'Oszczędzić na Japonię';

  @override
  String get sampleGoalTripInfo => 'Dwa tygodnie wiosną: Tokio, Kioto i wybrzeże.';

  @override
  String get sampleGoalPhoto => 'Ukończyć kurs fotografii';

  @override
  String get sampleGoalPhotoStep1 => 'Światło i kompozycja';

  @override
  String get sampleGoalPhotoStep2 => 'Fotografia uliczna';

  @override
  String get sampleGoalPhotoStep3 => 'Projekt końcowy';

  @override
  String get sampleTaskSlides => 'Dokończyć prezentację kwartalną';

  @override
  String get sampleTaskSlidesInfo => 'Najwyżej dziesięć slajdów. Zacząć od historii klienta.';

  @override
  String get sampleTaskSlidesStep1 => 'Zaktualizować liczby';

  @override
  String get sampleTaskSlidesStep2 => 'Uprościć wykresy';

  @override
  String get sampleTaskSlidesStep3 => 'Raz przećwiczyć na głos';

  @override
  String get sampleTaskInbox => 'Odpisać na trzy ważne e-maile';

  @override
  String get sampleTaskStandup => 'Krótkie spotkanie zespołu';

  @override
  String get sampleTaskCase => 'Napisać drugi opis projektu';

  @override
  String get sampleTaskGroceries => 'Zrobić zakupy na tydzień';

  @override
  String get sampleTaskPlants => 'Podlać rośliny';

  @override
  String get sampleTaskCall => 'Zadzwonić do babci';

  @override
  String get sampleTaskDentist => 'Umówić przegląd samochodu';

  @override
  String get sampleTaskBill => 'Wysłać fakturę';

  @override
  String get sampleTaskHero => 'Naszkicować stronę portfolio';

  @override
  String get sampleTaskShoes => 'Kupić nowe buty do biegania';

  @override
  String get sampleTaskHotel => 'Porównać hotele w Kioto';

  @override
  String get sampleTaskReport => 'Przejrzeć raport zespołu';

  @override
  String get sampleTaskPassport => 'Wymienić paszport';

  @override
  String get samplePast1 => 'Przygotować plan spotkania';

  @override
  String get samplePast2 => 'Uporządkować pulpit';

  @override
  String get samplePast3 => 'Zapłacić rachunek za prąd';

  @override
  String get samplePast4 => 'Rozpisać plan artykułu';

  @override
  String get samplePast5 => 'Naprawić lampę w kuchni';

  @override
  String get samplePast6 => 'Zrobić kopię zdjęć';

  @override
  String get samplePast7 => 'Wysłać uwagi do zespołu projektowego';

  @override
  String get samplePast8 => 'Odebrać paczkę';

  @override
  String get samplePast9 => 'Zaplanować wyjazd na weekend';

  @override
  String get samplePast10 => 'Zaktualizować harmonogram projektu';

  @override
  String get samplePast11 => 'Posprzątać miejsce pracy';

  @override
  String get samplePast12 => 'Nauczyć się dziesięciu nowych słów';

  @override
  String get samplePast13 => 'Przygotować lunch na jutro';

  @override
  String get samplePast14 => 'Napisać opis wydania';

  @override
  String get samplePast15 => 'Oddać książki do biblioteki';

  @override
  String get samplePast16 => 'Rozciągać się dziesięć minut';

  @override
  String get sampleTagDeep => 'głęboka praca';

  @override
  String get sampleTagQuick => 'szybkie';

  @override
  String get sampleTagTravel => 'podróże';

  @override
  String get sampleTagKitchen => 'kuchnia';

  @override
  String get sampleNoteKyotoTitle => 'Kioto w cztery dni';

  @override
  String get sampleNoteKyoto =>
      'Zacząć wcześnie\n• Fushimi Inari przed ósmą\n• Herbata w Uji drugiego dnia\n• Zostawić jedno popołudnie bez planu\nNajlepsze są ciche ulice za świątyniami.';

  @override
  String get sampleNoteIdeasTitle => 'Pomysły na portfolio';

  @override
  String get sampleNoteIdeas =>
      'Pokazać proces, nie tylko efekt.\nJedna strona na projekt, jedno zdanie o tym, dlaczego był ważny.';

  @override
  String get sampleNoteMarketTitle => 'Targ w weekend';

  @override
  String get sampleNoteMarket1 => 'Pomidory';

  @override
  String get sampleNoteMarket2 => 'Świeża bazylia';

  @override
  String get sampleNoteMarket3 => 'Chleb na zakwasie';

  @override
  String get sampleNoteMarket4 => 'Oliwki';

  @override
  String get sampleNotePastaTitle => 'Makaron cytrynowy';

  @override
  String get sampleNotePasta =>
      'Najpierw skórka, na końcu sok. Zostawić szklankę wody z makaronu i wykończyć wszystko na patelni.';

  @override
  String get sampleNoteBooksTitle => 'Książki do przeczytania';

  @override
  String get sampleNoteBooks1 => 'Powieść nad morzem';

  @override
  String get sampleNoteBooks2 => 'Coś o architekturze';

  @override
  String get sampleNoteBooks3 => 'Eseje do pociągu';

  @override
  String get sampleNoteMeetingTitle => 'Warsztat zespołu';

  @override
  String get sampleNoteMeeting =>
      'Decyzje\n• Najpierw wydać nowy ekran powitalny\n• Sprawdzić z pięcioma osobami do końca miesiąca';

  @override
  String get sampleNoteQuoteTitle => 'Warto pamiętać';

  @override
  String get sampleNoteQuote => 'Jasność bierze się z działania, nie z myślenia o działaniu.';

  @override
  String get sampleMoneySalary => 'Pensja';

  @override
  String get sampleMoneyFreelance => 'Projekt logo';

  @override
  String get sampleMoneyRent => 'Czynsz';

  @override
  String get sampleMoneyMarket => 'Targ';

  @override
  String get sampleMoneySupermarket => 'Supermarket';

  @override
  String get sampleMoneyTrain => 'Bilet na pociąg';

  @override
  String get sampleMoneyFuel => 'Paliwo';

  @override
  String get sampleMoneyCoffee => 'Kawa z przyjacielem';

  @override
  String get sampleMoneyDinner => 'Kolacja na mieście';

  @override
  String get sampleMoneyLunch => 'Obiad za rogiem';

  @override
  String get sampleMoneyCinema => 'Kino';

  @override
  String get sampleMoneyBooks => 'Księgarnia';

  @override
  String get sampleMoneyPharmacy => 'Apteka';

  @override
  String get sampleMoneyShoes => 'Zimowa kurtka';

  @override
  String get sampleSubMusic => 'Muzyka online';

  @override
  String get sampleSubCloud => 'Dysk w chmurze';

  @override
  String get sampleSubGym => 'Ścianka wspinaczkowa';

  @override
  String get sampleSubMagazine => 'Magazyn o designie';

  @override
  String get sampleAccountBank => 'Konto osobiste';

  @override
  String get sampleAccountCash => 'Gotówka';

  @override
  String get sampleAccountSavings => 'Oszczędności';

  @override
  String get sampleEventDinner => 'Kolacja z Mają';

  @override
  String get sampleEventDinnerPlace => 'Mały Ogród';

  @override
  String get sampleEventWorkshop => 'Warsztat zespołu';

  @override
  String get sampleEventWorkshopPlace => 'Sala 4';

  @override
  String get sampleEventDentist => 'Dentysta';

  @override
  String get sampleEventTrip => 'Weekend w górach';

  @override
  String get sampleEventConcert => 'Koncert plenerowy';

  @override
  String get sampleDay1 => 'Kawa w słońcu, zanim ktokolwiek inny się obudził.';

  @override
  String get sampleDay2 => 'Prezentacja poszła lepiej, niż się zapowiadało.';

  @override
  String get sampleDay3 => 'Długa rozmowa ze starym przyjacielem.';

  @override
  String get sampleDay4 => 'Znalazł się błąd, który męczył nas od tygodnia.';

  @override
  String get sampleDay5 => 'Nowe danie i od razu udane.';

  @override
  String get sampleDay6 => 'Najdłuższy bieg w życiu.';

  @override
  String get sampleDay7 => 'Wieczór bez żadnych ekranów.';

  @override
  String get sampleDay8 => 'Ktoś podziękował mi za drobiazg, który wyleciał mi z głowy.';

  @override
  String get sampleDay9 => 'Pierwsza strona bardzo dobrej książki.';

  @override
  String get sampleDay10 => 'Deszcz za oknem i nigdzie nie trzeba iść.';

  @override
  String get sampleReflection1 =>
      'Spokojny dzień. Widzę, że pracuję lepiej, gdy telefon leży w innym pokoju.';

  @override
  String get sampleReflection2 => 'Za dużo spotkań, ale spacer do domu wszystko poukładał.';

  @override
  String get sampleReflection3 => 'Chcę mieć powolne poranki. To one decydują o reszcie dnia.';

  @override
  String get sampleAnswer1 => 'Za to, że było dziś dość czasu.';

  @override
  String get sampleAnswer2 => 'Zacząć to większość pracy.';

  @override
  String get sampleWin1 => 'Seria spacerów utrzymana, prezentacja skończona.';

  @override
  String get sampleWin2 => 'Trzy wieczory prawdziwego skupienia nad portfolio.';

  @override
  String get sampleLesson1 => 'Planować mniej rzeczy na poniedziałki.';

  @override
  String get sampleLesson2 => 'Skupienie rano, spotkania po południu.';

  @override
  String get sampleIntention1 => 'Dokończyć drugi opis projektu';

  @override
  String get sampleIntention2 => 'Dwa biegi i jeden długi spacer';

  @override
  String get sampleIntention3 => 'Jeden wieczór offline';
}

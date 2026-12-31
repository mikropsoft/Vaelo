// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Schließen';

  @override
  String get commonBack => 'Zurück';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonSave => 'Speichern';

  @override
  String get commonDone => 'Fertig';

  @override
  String get commonDelete => 'Löschen';

  @override
  String get commonEdit => 'Bearbeiten';

  @override
  String get commonClear => 'Leeren';

  @override
  String get commonUndo => 'Rückgängig';

  @override
  String get commonRedo => 'Wiederholen';

  @override
  String get commonAdd => 'Hinzufügen';

  @override
  String get tasksDuplicate => 'Duplizieren';

  @override
  String get commonNone => 'Keine';

  @override
  String get commonAll => 'Alle';

  @override
  String get commonMore => 'Weitere Optionen';

  @override
  String get commonSearch => 'Suchen';

  @override
  String get commonFilter => 'Filtern';

  @override
  String get commonLoading => 'Wird geladen';

  @override
  String get commonSeeAll => 'Alle anzeigen';

  @override
  String get commonOff => 'Aus';

  @override
  String get commonOn => 'An';

  @override
  String get commonDecrease => 'Verringern';

  @override
  String get commonIncrease => 'Erhöhen';

  @override
  String get commonRequired => 'Dieses Feld ist erforderlich';

  @override
  String get commonDiscardTitle => 'Änderungen verwerfen?';

  @override
  String get commonDiscardMessage => 'Was du hier geändert hast, wird nicht gespeichert.';

  @override
  String get commonDiscard => 'Verwerfen';

  @override
  String get commonNoResults => 'Nichts gefunden';

  @override
  String get commonNoResultsMessage =>
      'Versuch es mit einem anderen Wort oder weniger Filtern.';

  @override
  String get errorTitle => 'Das hat nicht geklappt';

  @override
  String get errorMessage =>
      'Deine Daten sind auf diesem Gerät sicher. Bitte versuch es noch einmal.';

  @override
  String get errorRetry => 'Erneut versuchen';

  @override
  String get vaultTitle => 'Vaelo kann deine Daten nicht öffnen';

  @override
  String get vaultMessage =>
      'Der Schlüssel, der deine Daten schützt, konnte nicht gelesen werden. Es wurde nichts gelöscht. Oft hilft ein Neustart des Handys.';

  @override
  String get vaultMessageKeyGone =>
      'Der Schlüssel, der deine Daten schützt, ist nicht mehr da. Deshalb kann niemand diese Daten noch öffnen. Nur ein Backup kann sie zurückbringen.';

  @override
  String get vaultMessageFull =>
      'Auf diesem Handy ist kein Speicher mehr frei. Es wurde nichts gelöscht. Schaffe etwas Platz und versuche es dann erneut.';

  @override
  String get vaultMessageUpgrade =>
      'Deine Daten konnten nicht für diese Version von Vaelo vorbereitet werden. Sie sind unverändert noch da. Starte das Handy neu und versuche es dann erneut.';

  @override
  String get vaultMessageOther =>
      'Beim Öffnen deiner Daten ist etwas schiefgegangen. Es wurde nichts gelöscht. Oft hilft ein Neustart des Handys.';

  @override
  String get vaultRetry => 'Erneut versuchen';

  @override
  String get saveFailed =>
      'Das konnte nicht gespeichert werden. Bitte versuche es noch einmal.';

  @override
  String get saveRetrying => 'Noch nicht gespeichert. Vaelo versucht es weiter.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Texte, die nicht gespeichert waren, sind jetzt Notizen.',
      one: 'Ein Text, der nicht gespeichert war, ist jetzt eine Notiz.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Die Daten, die sich nicht öffnen lassen, werden gelöscht und durch das Backup vom $date ($rows) ersetzt.';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Die Daten, die sich nicht öffnen lassen, werden $days Tage lang beiseitegelegt und durch das Backup vom $date ($rows) ersetzt.';
  }

  @override
  String get vaultResetMessage =>
      'Die Daten, die sich nicht öffnen lassen, werden endgültig gelöscht, und Vaelo beginnt leer.';

  @override
  String vaultResetAside(int days) {
    return 'Die Daten, die sich nicht öffnen lassen, werden $days Tage lang beiseitegelegt, und Vaelo beginnt leer. Unter Einstellungen → Daten und Backup kannst du versuchen, sie wieder zu öffnen.';
  }

  @override
  String get dayToday => 'Heute';

  @override
  String get dayTomorrow => 'Morgen';

  @override
  String get dayYesterday => 'Gestern';

  @override
  String get dayNextWeek => 'Nächste Woche';

  @override
  String get timeAllDay => 'Ganztägig';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes Min.');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds Sek.');
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours Std.');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours Std.');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes Min.');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => 'Datum wählen';

  @override
  String get pickerTime => 'Uhrzeit wählen';

  @override
  String get pickerHour => 'Stunde';

  @override
  String get pickerMinute => 'Minute';

  @override
  String pickerUseTime(String time) {
    return '$time übernehmen';
  }

  @override
  String get pickerPreviousMonth => 'Vorheriger Monat';

  @override
  String get pickerNextMonth => 'Nächster Monat';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Symbol $_temp0';
  }

  @override
  String get hueDawn => 'Morgenorange';

  @override
  String get hueTide => 'Meergrün';

  @override
  String get hueGold => 'Gold';

  @override
  String get hueSky => 'Himmelblau';

  @override
  String get hueLeaf => 'Blattgrün';

  @override
  String get hueRose => 'Rosé';

  @override
  String get hueIris => 'Irisviolett';

  @override
  String get hueClay => 'Ton';

  @override
  String get navToday => 'Heute';

  @override
  String get navTasks => 'Aufgaben';

  @override
  String get navHabits => 'Gewohnheiten';

  @override
  String get navSpaces => 'Bereiche';

  @override
  String get navCreate => 'Neues anlegen';

  @override
  String get moduleCalendar => 'Kalender';

  @override
  String get moduleGoals => 'Ziele';

  @override
  String get moduleNotes => 'Notizen';

  @override
  String get moduleFinance => 'Geld';

  @override
  String get moduleFocus => 'Fokus';

  @override
  String get moduleJournal => 'Tagebuch';

  @override
  String get moduleReview => 'Wochenrückblick';

  @override
  String get moduleAchievements => 'Erfolge';

  @override
  String get moduleTimeline => 'Lebenslinie';

  @override
  String get moduleStatistics => 'Statistik';

  @override
  String get moduleSettings => 'Einstellungen';

  @override
  String get categoryPersonal => 'Persönlich';

  @override
  String get categoryWork => 'Arbeit';

  @override
  String get categoryHome => 'Zuhause';

  @override
  String get categoryErrands => 'Besorgungen';

  @override
  String get categoryStudy => 'Lernen';

  @override
  String get categoryHealth => 'Gesundheit';

  @override
  String get categoryMind => 'Geist';

  @override
  String get categoryMovement => 'Bewegung';

  @override
  String get categoryGrowth => 'Entwicklung';

  @override
  String get categoryCareer => 'Beruf';

  @override
  String get categoryWellbeing => 'Wohlbefinden';

  @override
  String get categoryLearning => 'Weiterbildung';

  @override
  String get categoryFinances => 'Finanzen';

  @override
  String get categoryRelationships => 'Beziehungen';

  @override
  String get categoryIdeas => 'Ideen';

  @override
  String get categoryReference => 'Nachschlagen';

  @override
  String get categoryGroceries => 'Lebensmittel';

  @override
  String get categoryHousing => 'Wohnen';

  @override
  String get categoryTransport => 'Mobilität';

  @override
  String get categoryDining => 'Essen gehen';

  @override
  String get categoryLeisure => 'Freizeit';

  @override
  String get categoryShopping => 'Einkäufe';

  @override
  String get categorySubscriptions => 'Abos';

  @override
  String get categorySalary => 'Gehalt';

  @override
  String get categoryFreelance => 'Freiberuflich';

  @override
  String get categoryGifts => 'Geschenke';

  @override
  String get categoryOtherIncome => 'Sonstiges Einkommen';

  @override
  String get categoryNone => 'Keine Kategorie';

  @override
  String get categoryField => 'Kategorie';

  @override
  String get categoryNew => 'Neue Kategorie';

  @override
  String get categoryEdit => 'Kategorie bearbeiten';

  @override
  String get categoryName => 'Name';

  @override
  String get categoryNameHint => 'Zum Beispiel Garten';

  @override
  String get categoryColor => 'Farbe';

  @override
  String get categoryIcon => 'Symbol';

  @override
  String get categoryDeleteTitle => 'Diese Kategorie löschen?';

  @override
  String get categoryDeleteMessage =>
      'Die Einträge darin bleiben und verlieren nur ihre Kategorie. Ein Budget dafür wird entfernt.';

  @override
  String get categoriesTitle => 'Kategorien';

  @override
  String get categoriesTasks => 'Aufgaben';

  @override
  String get categoriesHabits => 'Gewohnheiten';

  @override
  String get categoriesGoals => 'Ziele';

  @override
  String get categoriesNotes => 'Notizen';

  @override
  String get reminderField => 'Erinnerung';

  @override
  String get reminderAdd => 'Uhrzeit hinzufügen';

  @override
  String get reminderNone => 'Keine Erinnerung';

  @override
  String get reminderAtTime => 'Zum Zeitpunkt';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten vorher',
      one: '$minutes Minute vorher',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours Stunden vorher',
      one: '$hours Stunde vorher',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage vorher',
      one: '$days Tag vorher',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Mitteilungen erlauben?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo braucht deine Erlaubnis, um dich zu erinnern. Erinnerungen entstehen nur auf diesem Gerät.';

  @override
  String get reminderPermissionAllow => 'Erlauben';

  @override
  String get reminderBlocked =>
      'Mitteilungen von Vaelo sind in den Android-Einstellungen blockiert.';

  @override
  String get reminderOpenSettings => 'Einstellungen öffnen';

  @override
  String get tagsField => 'Tags';

  @override
  String get tagsHint => 'Tag hinzufügen';

  @override
  String tagsRemove(String name) {
    return 'Tag $name entfernen';
  }

  @override
  String get tagsEmptyTitle => 'Noch keine Tags';

  @override
  String get tagsEmptyMessage => 'Tags, die du Aufgaben und Notizen gibst, sammeln sich hier.';

  @override
  String get tagsPageDetail => 'Umbenennen, zusammenführen oder entfernen';

  @override
  String get tagsEdit => 'Tag bearbeiten';

  @override
  String tagsMerge(String name) {
    return 'Mit #$name zusammenführen';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Alles mit #$tag bekommt stattdessen #$name.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return '#$name überall entfernen?';
  }

  @override
  String get tagsRemoveMessage => 'Die Aufgaben und Notizen selbst bleiben.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben',
      one: '$count Aufgabe',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Das gibt es hier nicht mehr';

  @override
  String get commonMissingMessage =>
      'Vielleicht wurde es gelöscht. Geh zurück, um alles andere zu sehen.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Fällig: $when';
  }

  @override
  String get notifyHabitBody =>
      'Auch ein kleiner Schritt zählt. Leg los, wenn du so weit bist.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Deine Serie von $days Tagen wartet auf heute.',
      one: 'Deine Serie von $days Tag wartet auf heute.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name verlängert sich bald';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Budget erreicht';

  @override
  String get notifyBudgetCloseTitle => 'Budget fast aufgebraucht';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: $spent von $budget diesen Monat ausgegeben.';
  }

  @override
  String get notifyFocusDoneTitle => 'Fokuszeit geschafft';

  @override
  String get notifyFocusDoneBody => 'Gut gemacht. Zeit für eine Pause.';

  @override
  String get notifyBreakDoneTitle => 'Die Pause ist vorbei';

  @override
  String get notifyBreakDoneBody => 'Bereit für die nächste Runde?';

  @override
  String get notifyFocusRunning => 'Im Fokus';

  @override
  String get notifyBreakRunning => 'In der Pause';

  @override
  String get notifyFocusLiveBody => 'Tippe, um zu Vaelo zurückzukehren.';

  @override
  String get channelTasks => 'Aufgaben-Erinnerungen';

  @override
  String get channelHabits => 'Erinnerungen an Gewohnheiten';

  @override
  String get channelEvents => 'Termin-Erinnerungen';

  @override
  String get channelSubscriptions => 'Abo-Verlängerungen';

  @override
  String get channelFocus => 'Fokus und Pausen';

  @override
  String get channelFocusLive => 'Laufender Timer';

  @override
  String get channelBudgets => 'Budget-Hinweise';

  @override
  String get channelJournal => 'Tagebuch-Erinnerung';

  @override
  String get channelReview => 'Erinnerung an den Wochenrückblick';

  @override
  String get channelBackup => 'Backup-Erinnerung';

  @override
  String get channelGoals => 'Erinnerungen an Ziele';

  @override
  String get channelSummary => 'Tagesüberblick';

  @override
  String get notifyActionDone => 'Erledigt';

  @override
  String notifyActionSnooze(String time) {
    return 'In $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name kommt bald';
  }

  @override
  String get notifyJournalTitle => 'Wie war dein Tag?';

  @override
  String get notifyJournalBody => 'Ein paar Worte im Tagebuch genügen.';

  @override
  String get notifyReviewTitle => 'Zeit für den Rückblick';

  @override
  String get notifyReviewBody => 'Deine Woche wartet auf ihren Rückblick.';

  @override
  String get notifyBackupTitle => 'Zeit für ein Backup';

  @override
  String get notifyBackupNever => 'Du hast noch kein Backup.';

  @override
  String notifyBackupLast(String date) {
    return 'Dein letztes Backup ist vom $date.';
  }

  @override
  String get notifySummaryTitle => 'Dein Tag';

  @override
  String get notifyHidden => 'Öffne Vaelo, um es zu sehen.';

  @override
  String get tasksTitle => 'Aufgaben';

  @override
  String get tasksViewToday => 'Heute';

  @override
  String get tasksViewUpcoming => 'Geplant';

  @override
  String get tasksViewOverdue => 'Überfällig';

  @override
  String get tasksViewAll => 'Offen';

  @override
  String get tasksViewDone => 'Erledigt';

  @override
  String get tasksSearchHint => 'Aufgaben, Tags und Schritte suchen';

  @override
  String get tasksQuickAdd => 'Aufgabe für heute hinzufügen';

  @override
  String get tasksQuickAddAny => 'Aufgabe hinzufügen';

  @override
  String tasksQuickHelp(String time) {
    return 'Schreib einen Termin wie „morgen“, einen Rhythmus wie „jeden Montag“, eine Uhrzeit wie $time, #Wort für einen Tag oder !, !! und !!! für die Priorität';
  }

  @override
  String get tasksQuickDays =>
      'jeden, jeder, letzten, letzter, nächsten, nächster, guten, am, diesen, der, den, dem, zum |  | heute | morgen | übermorgen | montag, am montag, diesen montag | dienstag, am dienstag, diesen dienstag | mittwoch, am mittwoch, diesen mittwoch | donnerstag, am donnerstag, diesen donnerstag | freitag, am freitag, diesen freitag | samstag, am samstag, diesen samstag, sonnabend, am sonnabend | sonntag, am sonntag, diesen sonntag';

  @override
  String get tasksQuickRepeats =>
      'jeden tag, täglich | jede woche, wöchentlich | jeden monat, monatlich | jedes jahr, jährlich | jeden werktag, werktags | jeden montag, montags | jeden dienstag, dienstags | jeden mittwoch, mittwochs | jeden donnerstag, donnerstags | jeden freitag, freitags | jeden samstag, samstags, jeden sonnabend, sonnabends | jeden sonntag, sonntags | alle # tage | alle # wochen | alle # monate';

  @override
  String tasksQuickAdded(String day) {
    return 'Aufgabe hinzugefügt: $day';
  }

  @override
  String get tasksNew => 'Neue Aufgabe';

  @override
  String get tasksEdit => 'Aufgabe bearbeiten';

  @override
  String get tasksFieldTitle => 'Titel';

  @override
  String get tasksFieldTitleHint => 'Was ist zu tun?';

  @override
  String get tasksFieldDescription => 'Beschreibung';

  @override
  String get tasksFieldDescriptionHint => 'Details, Links, Hintergrund';

  @override
  String get tasksFieldPriority => 'Priorität';

  @override
  String get tasksFieldDue => 'Fällig am';

  @override
  String get tasksFieldTime => 'Uhrzeit';

  @override
  String get tasksFieldRepeat => 'Wiederholen';

  @override
  String get tasksFieldGoal => 'Ziel';

  @override
  String get tasksFieldSteps => 'Schritte';

  @override
  String get tasksNoGoal => 'Mit keinem Ziel verknüpft';

  @override
  String get tasksNoDate => 'Kein Datum';

  @override
  String get tasksNoTime => 'Jederzeit';

  @override
  String get tasksStepHint => 'Schritt hinzufügen';

  @override
  String get tasksStepRemove => 'Schritt entfernen';

  @override
  String get tasksPriorityNone => 'Keine';

  @override
  String get tasksPriorityLow => 'Niedrig';

  @override
  String get tasksPriorityMedium => 'Mittel';

  @override
  String get tasksPriorityHigh => 'Hoch';

  @override
  String tasksPriorityLabel(String level) {
    return 'Priorität: $level';
  }

  @override
  String get tasksRepeatNever => 'Keine Wiederholung';

  @override
  String get tasksRepeatDaily => 'Jeden Tag';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Alle $count Tage');
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Jede Woche';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Wochen',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Jeden Monat';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Monate',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Jedes Jahr';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Jahre',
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
      'first': 'erster $name',
      'second': 'zweiter $name',
      'third': 'dritter $name',
      'fourth': 'vierter $name',
      'other': 'letzter $name',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return 'Tag $day';
  }

  @override
  String get tasksRepeatFromDone => 'nach dem Erledigen';

  @override
  String get tasksRepeatUnitDay => 'Tag';

  @override
  String get tasksRepeatUnitWeek => 'Woche';

  @override
  String get tasksRepeatUnitMonth => 'Monat';

  @override
  String get tasksRepeatUnitYear => 'Jahr';

  @override
  String get tasksRepeatEvery => 'Alle';

  @override
  String get tasksRepeatWeekdays => 'An diesen Tagen';

  @override
  String get tasksRepeatWhichDay => 'Welcher Tag';

  @override
  String get tasksRepeatAfterDone => 'Ab dem Erledigen zählen';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'Der nächste Termin richtet sich nach dem Tag, an dem du fertig wirst, nicht nach dem geplanten.';

  @override
  String get tasksRepeatEndDate => 'Bis zu einem Datum';

  @override
  String get tasksRepeatEndTimes => 'Eine bestimmte Anzahl';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-mal',
      one: 'Einmal',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Nicht wiederholen';

  @override
  String get tasksComplete => 'Als erledigt markieren';

  @override
  String get tasksReopen => 'Wieder öffnen';

  @override
  String get tasksCompletedToast => 'Erledigt. Gut gemacht.';

  @override
  String tasksCompletedNext(String day) {
    return 'Erledigt. Nächstes Mal: $day';
  }

  @override
  String get tasksPostponedToast => 'Auf morgen verschoben';

  @override
  String get tasksDeleteTitle => 'Diese Aufgabe löschen?';

  @override
  String tasksSkippedToast(String day) {
    return 'Übersprungen. Nächster Termin: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Für heute ist nichts mehr offen';

  @override
  String get tasksEmptyTodayMessage => 'Genieß den Freiraum oder plan etwas Kleines.';

  @override
  String get tasksEmptyUpcomingTitle => 'Der Weg vor dir ist frei';

  @override
  String get tasksEmptyUpcomingMessage => 'Aufgaben mit späterem Datum warten hier.';

  @override
  String get tasksEmptyOverdueTitle => 'Alles aufgeholt';

  @override
  String get tasksEmptyOverdueMessage => 'Keine Aufgabe ist überfällig.';

  @override
  String get tasksEmptyUndatedTitle => 'Jede Aufgabe hat ein Datum';

  @override
  String get tasksEmptyUndatedMessage =>
      'Ideen und Aufgaben für irgendwann warten hier, solange sie kein Datum haben.';

  @override
  String get tasksEmptyAllTitle => 'Fang mit einer Aufgabe an';

  @override
  String get tasksEmptyAllMessage =>
      'Schreib auf, was dir durch den Kopf geht. Details kannst du später ergänzen.';

  @override
  String get tasksEmptyDoneTitle => 'Noch nichts erledigt';

  @override
  String get tasksEmptyDoneMessage => 'Erledigte Aufgaben sammeln sich hier.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done von $total Schritten';
  }

  @override
  String get tasksDetail => 'Aufgabe';

  @override
  String tasksCompletedOn(String day) {
    return 'Erledigt: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Erstellt: $day';
  }

  @override
  String get tasksStartFocus => 'Darauf fokussieren';

  @override
  String get tasksFilterTitle => 'Sortieren und filtern';

  @override
  String get tasksFilterReset => 'Filter zurücksetzen';

  @override
  String filterRemove(String name) {
    return 'Filter entfernen: $name';
  }

  @override
  String get tasksSavedFilters => 'Gespeicherte Filter';

  @override
  String get tasksFilterName => 'Diesen Filter speichern als …';

  @override
  String get tasksChange => 'Ändern';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben geändert',
      one: '$count Aufgabe geändert',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Geschätzte Dauer';

  @override
  String get tasksNoPlanned => 'Keine Schätzung';

  @override
  String get tasksSwipePostpone => 'Verschieben';

  @override
  String get tasksSwipeMove => 'Anderen Tag wählen';

  @override
  String get tasksSort => 'Sortieren nach';

  @override
  String get tasksSortOwn => 'Eigene Reihenfolge';

  @override
  String get tasksSortDue => 'Fällig am';

  @override
  String get tasksSortPriority => 'Priorität';

  @override
  String get tasksSortTitle => 'Titel';

  @override
  String get tasksSortNewest => 'Neueste zuerst';

  @override
  String get tasksSelect => 'Aufgaben auswählen';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Alle auswählen';

  @override
  String get tasksMove => 'Verschieben';

  @override
  String tasksMovedTo(String day) {
    return 'Verschoben auf: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben erledigt',
      one: '$count Aufgabe erledigt',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben löschen?',
      one: '$count Aufgabe löschen?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Überfällig';

  @override
  String get habitsTitle => 'Gewohnheiten';

  @override
  String get habitsNew => 'Neue Gewohnheit';

  @override
  String get habitsEdit => 'Gewohnheit bearbeiten';

  @override
  String get habitsDetail => 'Gewohnheit';

  @override
  String habitsProgressToday(String done, String total) {
    return '$done von $total erledigt';
  }

  @override
  String get habitsAllDone => 'Alle Gewohnheiten geschafft. Wunderbar.';

  @override
  String get habitsKeepGoing => 'Ein kleiner Schritt nach dem anderen.';

  @override
  String get habitsNoneDue => 'Für diesen Tag ist nichts geplant.';

  @override
  String get habitsEmptyTitle => 'Lass deine erste Gewohnheit wachsen';

  @override
  String get habitsEmptyMessage =>
      'Wähl etwas so Kleines, dass es auch an deinem schlechtesten Tag klappt.';

  @override
  String get habitsFieldName => 'Name';

  @override
  String get habitsFieldNameHint => 'Zum Beispiel 10 Seiten lesen';

  @override
  String get habitsFieldDescription => 'Warum es wichtig ist';

  @override
  String get habitsFieldDescriptionHint => 'Ein Grund, dranzubleiben';

  @override
  String get habitsFieldSchedule => 'Wie oft';

  @override
  String get habitsFieldTarget => 'Mal pro Tag';

  @override
  String get habitsFieldUnit => 'Einheit';

  @override
  String get habitsFieldUnitHint => 'Gläser, Minuten, Seiten …';

  @override
  String get habitsReachTarget => 'Bis zum Ziel auffüllen';

  @override
  String get habitsFocusMinutes => 'Fokus zählt in Minuten';

  @override
  String get habitsFocusMinutesDetail =>
      'Eine Fokuszeit zählt mit ihren Minuten. Sonst zählt sie einmal.';

  @override
  String get habitsFieldStart => 'Startdatum';

  @override
  String get habitsFieldReminder => 'Tägliche Erinnerung';

  @override
  String get habitsFieldColor => 'Farbe';

  @override
  String get habitsFieldIcon => 'Symbol';

  @override
  String get habitsScheduleDaily => 'Täglich';

  @override
  String get habitsScheduleWeekdays => 'Tage';

  @override
  String get habitsSchedulePerWeek => 'Wöchentlich';

  @override
  String get habitsScheduleInterval => 'Eigene';

  @override
  String get habitsScheduleTimesPerWeek => 'Mal pro Woche';

  @override
  String get habitsScheduleEveryDays => 'Abstand in Tagen';

  @override
  String get habitsLabelDaily => 'Jeden Tag';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mal pro Woche',
      one: 'Einmal pro Woche',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Alle $count Tage');
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'Am Wochenende';

  @override
  String get habitsLabelWorkdays => 'Unter der Woche';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '$count Tag',
      zero: 'Noch keine Serie',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wochen',
      one: '$count Woche',
      zero: 'Noch keine Serie',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Aktuelle Serie';

  @override
  String get habitsStatBest => 'Beste Serie';

  @override
  String get habitsStatMonth => 'Letzte 30 Tage';

  @override
  String get habitsStatWeek => 'Diese Woche';

  @override
  String get habitsStatTotal => 'Insgesamt';

  @override
  String get habitsHistoryHint => 'Tippe auf einen vergangenen Tag, um ihn zu ändern.';

  @override
  String get habitsWeeklyChart => 'Erfolg nach Wochen';

  @override
  String get habitsWeeklyChartLabel => 'Erfolgsquote für jede der letzten Wochen';

  @override
  String habitsMark(String name) {
    return '$name als erledigt markieren';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: heute $done von $total. Eins hinzufügen';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: heute $done von $total. Anzahl ändern';
  }

  @override
  String habitsUnmark(String name) {
    return '$name für diesen Tag zurücksetzen';
  }

  @override
  String get habitsArchive => 'Archivieren';

  @override
  String get habitsRestore => 'Wiederherstellen';

  @override
  String get habitsArchived => 'Archivierte Gewohnheiten';

  @override
  String get habitsArchivedToast => 'Gewohnheit archiviert';

  @override
  String get habitsRestoredToast => 'Gewohnheit wiederhergestellt';

  @override
  String get habitsArchivedEmpty => 'Keine archivierten Gewohnheiten';

  @override
  String get habitsArchivedEmptyMessage =>
      'Gewohnheiten, die du archivierst, ruhen hier mit ihrem Verlauf.';

  @override
  String get habitsDeleteTitle => 'Diese Gewohnheit löschen?';

  @override
  String get habitsDeleteMessage =>
      'Auch der gesamte Verlauf wird gelöscht. Archiviere sie, wenn du ihn behalten möchtest.';

  @override
  String get habitsDone => 'Erledigt';

  @override
  String get habitsNotDone => 'Nicht erledigt';

  @override
  String habitsWeekOf(String day) {
    return 'Woche ab $day';
  }

  @override
  String get habitsReorder => 'Reihenfolge ändern';

  @override
  String habitsPausedUntil(String day) {
    return 'Pausiert bis $day';
  }

  @override
  String get habitsPauseTitle => 'Wie lange möchtest du pausieren?';

  @override
  String get habitsPauseOpen => 'Bis ich sie fortsetze';

  @override
  String get habitsPauseDetail => 'Deine Serie bleibt, wie sie ist';

  @override
  String get goalsTitle => 'Ziele';

  @override
  String get goalsNew => 'Neues Ziel';

  @override
  String get goalsEdit => 'Ziel bearbeiten';

  @override
  String get goalsDetail => 'Ziel';

  @override
  String get goalsActive => 'Aktiv';

  @override
  String get goalsCompleted => 'Erreicht';

  @override
  String get goalsShortTerm => 'Kurzfristig';

  @override
  String get goalsLongTerm => 'Langfristig';

  @override
  String get goalsEmptyTitle => 'Benenne deinen nächsten Gipfel';

  @override
  String get goalsEmptyMessage =>
      'Setz dir ein Ziel, teil es in Etappen und sieh zu, wie es vorangeht.';

  @override
  String get goalsEmptyCompletedTitle => 'Dein Archiv wartet';

  @override
  String get goalsEmptyCompletedMessage => 'Erreichte Ziele werden hier aufbewahrt.';

  @override
  String get goalsFieldTitle => 'Titel';

  @override
  String get goalsFieldTitleHint => 'Zum Beispiel einen Halbmarathon laufen';

  @override
  String get goalsFieldDescription => 'Beschreibung';

  @override
  String get goalsFieldDescriptionHint => 'Was wird anders sein, wenn du dort bist?';

  @override
  String get goalsFieldHorizon => 'Zeithorizont';

  @override
  String get goalsFieldStart => 'Start';

  @override
  String get goalsFieldEnd => 'Zieldatum';

  @override
  String get goalsFieldNoEnd => 'Ohne Enddatum';

  @override
  String get goalsFieldTracking => 'Fortschritt messen an';

  @override
  String get goalsFieldTarget => 'Zielwert';

  @override
  String get goalsFieldUnit => 'Einheit';

  @override
  String get goalsFieldUnitHint => 'km, Seiten, …';

  @override
  String get goalsFieldMilestones => 'Etappen';

  @override
  String get goalsTrackMilestones => 'Etappen';

  @override
  String get goalsTrackTasks => 'Aufgaben';

  @override
  String get goalsTrackValue => 'Zahl';

  @override
  String get goalsMilestoneHint => 'Etappe hinzufügen';

  @override
  String get goalsMilestoneRemove => 'Etappe entfernen';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done von $total Etappen';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done von $total Aufgaben';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value von $target';
  }

  @override
  String get goalsTargetInvalid => 'Gib eine Zahl größer als null ein';

  @override
  String get goalsEndBeforeStart => 'Das Zieldatum liegt vor dem Start';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Noch $days Tage',
      one: 'Noch $days Tag',
      zero: 'Heute fällig',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage drüber',
      one: '$days Tag drüber',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Wert aktualisieren';

  @override
  String get goalsCurrentValue => 'Aktueller Wert';

  @override
  String get goalsComplete => 'Ziel abschließen';

  @override
  String get goalsReopen => 'Ziel wieder öffnen';

  @override
  String goalsCompletedOn(String day) {
    return 'Erreicht: $day';
  }

  @override
  String get goalsReadyTitle => 'Du hast es geschafft';

  @override
  String get goalsReadyMessage =>
      'Alles ist erledigt. Schließ das Ziel ab, um es im Archiv zu behalten.';

  @override
  String get goalsLinkedTasks => 'Verknüpfte Aufgaben';

  @override
  String get goalsAddTask => 'Aufgabe hinzufügen';

  @override
  String get goalsNoTasks => 'Noch keine Aufgaben. Füg den nächsten Schritt hinzu.';

  @override
  String get goalsNoMilestones =>
      'Noch keine Etappen. Bearbeite das Ziel, um welche hinzuzufügen.';

  @override
  String get goalsChart => 'Fortschritt im Lauf der Zeit';

  @override
  String get goalsDeleteTitle => 'Dieses Ziel löschen?';

  @override
  String get goalsDeleteMessage => 'Die Etappen werden gelöscht. Verknüpfte Aufgaben bleiben.';

  @override
  String get goalsCelebrate => 'Ziel erreicht. Das hat Charakter gebraucht.';

  @override
  String get goalsLinkedHabits => 'Verknüpfte Gewohnheiten';

  @override
  String get goalsNoHabits =>
      'Verknüpfe Gewohnheiten beim Bearbeiten, dann zählt hier jeder erledigte Tag.';

  @override
  String get goalsTargetSame => 'Start und Ziel dürfen nicht gleich sein';

  @override
  String get goalsFieldTimes => 'Erledigte Tage bis zum Ziel';

  @override
  String get goalsHabitsHint =>
      'Jeder Tag, an dem du eine verknüpfte Gewohnheit erledigst, zählt eins.';

  @override
  String get goalsFieldStartValue => 'Startwert';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done von $total Tagen';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, Ziel höchstens $target';
  }

  @override
  String get notesTitle => 'Notizen';

  @override
  String get notesNew => 'Neue Notiz';

  @override
  String get notesNewChecklist => 'Neue Checkliste';

  @override
  String get notesActive => 'Notizen';

  @override
  String get notesFavorites => 'Favoriten';

  @override
  String get notesArchived => 'Archiv';

  @override
  String get notesSearchHint => 'Notizen und Tags suchen';

  @override
  String get notesPinned => 'Angeheftet';

  @override
  String get notesOthers => 'Alles andere';

  @override
  String get notesSortEdited => 'Zuletzt bearbeitet';

  @override
  String get notesEmptyTitle => 'Eine stille Seite';

  @override
  String get notesEmptyMessage =>
      'Ideen, Listen und Dinge, die bleiben sollen. Vaelo speichert beim Tippen.';

  @override
  String get notesEmptyFavorites => 'Noch keine Favoriten';

  @override
  String get notesEmptyFavoritesMessage =>
      'Tippe in einer Notiz auf den Stern, damit sie griffbereit bleibt.';

  @override
  String get notesEmptyArchive => 'Das Archiv ist leer';

  @override
  String get notesEmptyArchiveMessage => 'Weggelegte Notizen bleiben hier auffindbar.';

  @override
  String get notesTitleHint => 'Titel';

  @override
  String get notesBodyHint => 'Schreib los…';

  @override
  String get notesItemHint => 'Punkt hinzufügen';

  @override
  String get notesItemRemove => 'Punkt entfernen';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erledigte Punkte entfernen',
      one: '$count erledigten Punkt entfernen',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Punkte entfernt',
      one: '$count Punkt entfernt',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Erledigtes nach unten';

  @override
  String get notesToChecklist => 'In eine Checkliste umwandeln';

  @override
  String get notesToText => 'In Text umwandeln';

  @override
  String get notesNowChecklist => 'Die Notiz ist jetzt eine Checkliste';

  @override
  String get notesNowText => 'Die Checkliste ist jetzt ein Text';

  @override
  String get notesMakeTask => 'Aufgabe daraus machen';

  @override
  String get notesMakeTasks => 'Aufgaben aus Punkten machen';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben hinzugefügt',
      one: '$count Aufgabe hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Es gibt keinen offenen Punkt';

  @override
  String get notesUntitled => 'Ohne Titel';

  @override
  String notesEditedAt(String when) {
    return 'Bearbeitet: $when';
  }

  @override
  String get notesSaving => 'Wird gespeichert…';

  @override
  String get notesPin => 'Anheften';

  @override
  String get notesUnpin => 'Loslösen';

  @override
  String get notesFavorite => 'Zu Favoriten hinzufügen';

  @override
  String get notesUnfavorite => 'Aus Favoriten entfernen';

  @override
  String get notesArchive => 'Archivieren';

  @override
  String get notesUnarchive => 'Aus dem Archiv holen';

  @override
  String get notesArchivedToast => 'Notiz archiviert';

  @override
  String get notesRestoredToast => 'Notiz wiederhergestellt';

  @override
  String get notesDetails => 'Details';

  @override
  String get notesColor => 'Farbe';

  @override
  String get notesNoColor => 'Keine Farbe';

  @override
  String get notesDeleteTitle => 'Diese Notiz löschen?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done von $total';
  }

  @override
  String get notesFormatBold => 'Fett';

  @override
  String get notesFormatItalic => 'Kursiv';

  @override
  String get notesFormatUnderline => 'Unterstrichen';

  @override
  String get notesFormatStrike => 'Durchgestrichen';

  @override
  String get notesFormatHighlight => 'Markieren';

  @override
  String get notesFormatHeading => 'Überschrift';

  @override
  String get notesFormatBullets => 'Aufzählung';

  @override
  String get notesSaveAs => 'Als Datei speichern';

  @override
  String get notesPhotosAdd => 'Fotos hinzufügen';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Foto $number von $count';
  }

  @override
  String get notesPhotoRemoved => 'Foto gelöscht';

  @override
  String photosFull(String count) {
    return 'Hier passen höchstens $count Fotos hinein';
  }

  @override
  String get notesPhotosFailed => 'Die Fotos konnten nicht hinzugefügt werden';

  @override
  String get notesFormatQuote => 'Zitat';

  @override
  String get financeTitle => 'Geld';

  @override
  String get financeAdd => 'Neuer Eintrag';

  @override
  String get financeEdit => 'Eintrag bearbeiten';

  @override
  String get financeNet => 'Diesen Monat übrig';

  @override
  String get financeNetPast => 'Übrig';

  @override
  String get financeIncome => 'Einnahme';

  @override
  String get financeExpense => 'Ausgabe';

  @override
  String get financeExpenses => 'Ausgaben';

  @override
  String get financeIncomes => 'Einnahmen';

  @override
  String get financeOverallBudget => 'Ganzer Monat';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$spent von $budget ausgegeben';
  }

  @override
  String financeBudgetLeft(String amount) {
    return '$amount übrig';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Enthält $amount Rest vom letzten Monat';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Enthält $amount Rest aus früheren Monaten';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount über dem Budget';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name liegt $amount über dem Monatsbudget.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name ist fast aufgebraucht. Noch $amount.';
  }

  @override
  String get financeBudgets => 'Budgets';

  @override
  String get financeBudgetsEdit => 'Bearbeiten';

  @override
  String get financeBudgetsEmpty =>
      'Setz ein Monatslimit, und Vaelo sagt dir, wenn es knapp wird.';

  @override
  String get financeBudgetsSet => 'Budgets festlegen';

  @override
  String get financeBudgetsIntro =>
      'Limits gelten für jeden Monat. Lass ein Feld leer, wenn es kein Limit geben soll.';

  @override
  String get financeMonthStart => 'Monatsbeginn';

  @override
  String get financeMonthStartDetail =>
      'Zum Beispiel am Zahltag. Alle Geldbeträge eines Monats richten sich danach.';

  @override
  String get financeCarryOver => 'Rest übertragen';

  @override
  String get financeCarryOverDetail =>
      'Was von einem Budget im letzten Monat übrig war, kommt in diesem Monat dazu.';

  @override
  String get financeCarryLast => 'Nur vom letzten Monat';

  @override
  String get financeCarryAll => 'Sammelt sich jeden Monat an';

  @override
  String financeBudgetField(String name) {
    return 'Monatslimit für $name';
  }

  @override
  String get financeBudgetRemove => 'Limit entfernen';

  @override
  String get financeNoLimit => 'Kein Limit';

  @override
  String get financeCategories => 'Wohin es ging';

  @override
  String get financeOther => 'Sonstiges';

  @override
  String get financeTrend => 'Ausgaben nach Monat';

  @override
  String get financeRecent => 'Letzte Einträge';

  @override
  String get financeHistory => 'Verlauf';

  @override
  String get financeHistorySearch => 'Beschreibungen durchsuchen';

  @override
  String get financeEmptyTitle => 'Ein klarer Anfang';

  @override
  String get financeEmptyMessage =>
      'Trag ein, was reinkommt und rausgeht. Der Monat rechnet sich von selbst.';

  @override
  String get financeFieldAmount => 'Betrag';

  @override
  String get financeAmountInvalid => 'Gib einen Betrag größer als null ein';

  @override
  String get financeFieldDescription => 'Beschreibung';

  @override
  String get financeFieldDescriptionHint => 'Wofür war das?';

  @override
  String get financeFieldDay => 'Datum';

  @override
  String get financeFieldStarred => 'Wichtig';

  @override
  String get financeFieldStarredDetail => 'Erscheint auch auf deiner Lebenslinie';

  @override
  String get financeFromSubscription => 'Aus einem Abo gebucht';

  @override
  String get financeDeleteTitle => 'Diesen Eintrag löschen?';

  @override
  String get financeDeleteMessage => 'Er verschwindet aus allen Summen.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Diesen Monat noch fällige Abos: $amount';
  }

  @override
  String get entryPartAdd => 'Einen Teil abspalten';

  @override
  String get entryPartAddDetail => 'Zum Beispiel die Seife zwischen den Lebensmitteln';

  @override
  String get entryPartsTooMuch => 'Die Teile sind mehr als der Betrag';

  @override
  String get entryReceipt => 'Beleg';

  @override
  String get rulesTitle => 'Kategorie-Regeln';

  @override
  String get rulesIntro =>
      'Zahlungen deiner Bank mit diesen Wörtern bekommen ihre Kategorie von selbst.';

  @override
  String get rulesNew => 'Neue Regel';

  @override
  String get rulesWords => 'Wörter in der Zahlung';

  @override
  String get rulesWordsHint => 'Zum Beispiel der Name eines Geschäfts';

  @override
  String get rangeAny => 'Jederzeit';

  @override
  String get rangeOwn => 'Tage wählen';

  @override
  String get rangeFirst => 'Erster Tag';

  @override
  String get rangeLast => 'Letzter Tag';

  @override
  String get accountsTitle => 'Konten';

  @override
  String get accountsField => 'Konto';

  @override
  String get accountsNone => 'Kein Konto';

  @override
  String get accountsNew => 'Neues Konto';

  @override
  String get accountsEdit => 'Konto bearbeiten';

  @override
  String get accountsTotal => 'Alle Konten zusammen';

  @override
  String get accountsBalance => 'Kontostand';

  @override
  String get accountsEmptyTitle => 'Wo dein Geld liegt';

  @override
  String get accountsEmptyMessage =>
      'Füge Bankkonten, Karten und Bargeld hinzu und sieh, was darauf ist.';

  @override
  String get accountsNameHint => 'Zum Beispiel Girokonto';

  @override
  String get accountsOpening => 'Was am Anfang darauf war';

  @override
  String get accountsOpeningDetail => 'Vor dem ersten Eintrag, den du in Vaelo machst.';

  @override
  String get accountsHas => 'Guthaben';

  @override
  String get accountsOwes => 'Schulden';

  @override
  String get accountsGone => 'Gelöschtes Konto';

  @override
  String get accountsNoMoves =>
      'Was von diesem Konto abgeht oder darauf eingeht, erscheint hier.';

  @override
  String get accountsDeleteTitle => 'Dieses Konto löschen?';

  @override
  String get accountsDeleteMessage =>
      'Seine Einträge bleiben, gehören aber zu keinem Konto mehr.';

  @override
  String get transfersTitle => 'Umbuchungen';

  @override
  String get transferNew => 'Geld umbuchen';

  @override
  String get transferEdit => 'Umbuchung bearbeiten';

  @override
  String get transferFrom => 'Von';

  @override
  String get transferTo => 'Nach';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return 'Von $name';
  }

  @override
  String transferToName(String name) {
    return 'Nach $name';
  }

  @override
  String get transferSame => 'Wähle zwei verschiedene Konten';

  @override
  String get transferNote => 'Eine Umbuchung zählt weder als Einnahme noch als Ausgabe.';

  @override
  String get transferDeleteTitle => 'Diese Umbuchung löschen?';

  @override
  String get statementTitle => 'Kontoauszug';

  @override
  String get statementImport => 'Kontoauszug importieren';

  @override
  String get statementImportDetail =>
      'Fügt die Zahlungen aus einer Datei deiner Bank hinzu: CSV, OFX, QIF, CAMT oder MT940';

  @override
  String get statementEmpty =>
      'Keine Zahlungen gefunden. Wähle eine CSV-, OFX-, QIF-, CAMT- oder MT940-Datei deiner Bank.';

  @override
  String get statementNothing => 'Keine Zahlungen mit diesen Spalten';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Zahlungen',
      one: '$count neue Zahlung',
      zero: 'Keine neuen Zahlungen',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zahlungen sind schon in Vaelo und werden ausgelassen.',
      one: '$count Zahlung ist schon in Vaelo und wird ausgelassen.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zahlungen hinzugefügt',
      one: '$count Zahlung hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Spalten in der Datei';

  @override
  String statementColumn(String number) {
    return 'Spalte $number';
  }

  @override
  String get statementOrder => 'Reihenfolge im Datum';

  @override
  String get statementDayFirst => 'Tag, dann Monat';

  @override
  String get statementMonthFirst => 'Monat, dann Tag';

  @override
  String get statementIncome => 'Eigene Spalte für Einnahmen';

  @override
  String get statementPlus => 'Beträge ohne Minus';

  @override
  String get subsTitle => 'Abos';

  @override
  String get subsNew => 'Neues Abo';

  @override
  String get subsEdit => 'Abo bearbeiten';

  @override
  String get subsPerMonth => 'Pro Monat';

  @override
  String get subsPerYear => 'Pro Jahr';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktive Abos',
      one: '$count aktives Abo',
      zero: 'Keine aktiven Abos',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Als Nächstes: $name, $day';
  }

  @override
  String get subsUpcoming => 'Demnächst';

  @override
  String get subsPaused => 'Pausiert';

  @override
  String get subsOver => 'Beendet';

  @override
  String subsInstalment(String number, String total) {
    return '$number von $total';
  }

  @override
  String get subsEmptyTitle => 'Noch verlängert sich nichts';

  @override
  String get subsEmptyMessage =>
      'Füg hinzu, was du regelmäßig bezahlst. Jede Verlängerung wird am Fälligkeitstag als eine Ausgabe gebucht.';

  @override
  String get subsFieldName => 'Name';

  @override
  String get subsFieldNameHint => 'Zum Beispiel Musikstreaming';

  @override
  String get subsFieldCycle => 'Abrechnung';

  @override
  String get subsWeekly => 'Wöchentlich';

  @override
  String get subsMonthly => 'Monatlich';

  @override
  String get subsQuarterly => 'Vierteljährlich';

  @override
  String get subsYearly => 'Jährlich';

  @override
  String get subsPerWeekShort => '/ Woche';

  @override
  String get subsPerMonthShort => '/ Monat';

  @override
  String get subsPerQuarterShort => '/ Quartal';

  @override
  String get subsPerYearShort => '/ Jahr';

  @override
  String get subsFieldStart => 'Erste Zahlung';

  @override
  String get subsFieldStartDetail => 'Verlängerungen vor heute werden nicht gebucht';

  @override
  String get subsFieldNote => 'Notiz';

  @override
  String get subsFieldNoteHint => 'Tarif, Konto oder Kündigungsweg';

  @override
  String get subsReminderDay => 'Am selben Tag';

  @override
  String get subsPause => 'Pausieren';

  @override
  String get subsResume => 'Fortsetzen';

  @override
  String get subsPausedToast => 'Pausiert. Keine Verlängerungen, bis du es fortsetzt.';

  @override
  String get subsResumedToast => 'Fortgesetzt';

  @override
  String get subsDeleteTitle => 'Dieses Abo löschen?';

  @override
  String get subsDeleteMessage => 'Bereits gebuchte Zahlungen bleiben im Verlauf.';

  @override
  String subsRenews(String day) {
    return 'Verlängert sich: $day';
  }

  @override
  String get subsBookedOnce =>
      'Verlängerungen kommen automatisch zu deinen Ausgaben, genau einmal.';

  @override
  String get subsIncome => 'Regelmäßige Einnahme';

  @override
  String get subsIncomeNew => 'Neue regelmäßige Einnahme';

  @override
  String get subsIncomeEdit => 'Regelmäßige Einnahme bearbeiten';

  @override
  String subsIncomeNext(String day) {
    return 'Nächste Zahlung: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Diese regelmäßige Einnahme löschen?';

  @override
  String get calendarTitle => 'Kalender';

  @override
  String get calendarMonth => 'Monat';

  @override
  String get calendarWeek => 'Woche';

  @override
  String get calendarDay => 'Tag';

  @override
  String get calendarPreviousDay => 'Vorheriger Tag';

  @override
  String get calendarNextDay => 'Nächster Tag';

  @override
  String get calendarNewEvent => 'Neuer Termin';

  @override
  String get calendarEditEvent => 'Termin bearbeiten';

  @override
  String get calendarToday => 'Zu heute springen';

  @override
  String get calendarEvents => 'Termine';

  @override
  String get calendarFilterTasks => 'Aufgaben';

  @override
  String get calendarFilterHabits => 'Gewohnheiten';

  @override
  String get calendarFilterGoals => 'Ziele';

  @override
  String get calendarFilterMoney => 'Verlängerungen';

  @override
  String get calendarNothing => 'Nichts geplant';

  @override
  String get calendarNothingMessage => 'Ein freier Tag. Genieß ihn oder füll ihn.';

  @override
  String get calendarUpcoming => 'Kommende Termine';

  @override
  String get calendarNoUpcoming => 'Keine Termine in den nächsten 60 Tagen.';

  @override
  String get calendarFieldTitle => 'Titel';

  @override
  String get calendarFieldTitleHint => 'Was steht an?';

  @override
  String get calendarFieldAllDay => 'Ganztägig';

  @override
  String get calendarFieldStarts => 'Beginn';

  @override
  String get calendarFieldEnds => 'Ende';

  @override
  String get calendarFieldLocation => 'Ort';

  @override
  String get calendarFieldLocationHint => 'Wo?';

  @override
  String get calendarFieldNotes => 'Notizen';

  @override
  String get calendarFieldNotesHint => 'Woran du denken möchtest';

  @override
  String get calendarEndInvalid => 'Das Ende liegt vor dem Beginn';

  @override
  String get calendarDeleteTitle => 'Diesen Termin löschen?';

  @override
  String get calendarDeleteMessage => 'Der Termin und seine Erinnerung werden entfernt.';

  @override
  String get calendarGoalDue => 'Zieldatum';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Etappe von $goal';
  }

  @override
  String get calendarHabitDone => 'Erledigt';

  @override
  String get calendarRenewal => 'Abo-Verlängerung';

  @override
  String get calendarPreviousWeek => 'Vorherige Woche';

  @override
  String get calendarNextWeek => 'Nächste Woche';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '$count Eintrag',
      zero: 'nichts geplant',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'bis $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Nur $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day und später';
  }

  @override
  String get calendarDeleteAll => 'Alle Termine';

  @override
  String get calendarFieldUntil => 'Wiederholen bis';

  @override
  String get calendarSaveTitle => 'Was soll sich ändern?';

  @override
  String get focusTitle => 'Fokus';

  @override
  String get focusToday => 'Heute fokussiert';

  @override
  String focusGoalOf(String goal) {
    return 'Ziel: $goal';
  }

  @override
  String get focusStart => 'Fokus starten';

  @override
  String get focusPhaseFocus => 'Fokus';

  @override
  String get focusPhaseShortBreak => 'Kurze Pause';

  @override
  String get focusPhaseLongBreak => 'Lange Pause';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Runde $round von $rounds';
  }

  @override
  String get focusPause => 'Pausieren';

  @override
  String get focusResume => 'Fortsetzen';

  @override
  String get focusFinish => 'Jetzt beenden';

  @override
  String get focusSkipBreak => 'Pause überspringen';

  @override
  String get focusFinishTitle => 'Diese Fokuszeit beenden?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Die bisher fokussierte Zeit bleibt erhalten: $minutes.';
  }

  @override
  String get focusFinishShortMessage =>
      'Es ist noch keine Minute vergangen, daher wird nichts gespeichert.';

  @override
  String get focusPausedState => 'Pausiert';

  @override
  String get focusReturn => 'Fokuszeit öffnen';

  @override
  String focusEndsAt(String time) {
    return 'Endet um $time';
  }

  @override
  String focusSince(String time) {
    return 'Seit $time';
  }

  @override
  String get focusPlanTitle => 'Rhythmus';

  @override
  String get focusPlanEdit => 'Rhythmus anpassen';

  @override
  String get focusFieldLength => 'Fokus';

  @override
  String get focusFieldShortBreak => 'Kurze Pause';

  @override
  String get focusFieldLongBreak => 'Lange Pause';

  @override
  String get focusFieldRounds => 'Runden bis zur langen Pause';

  @override
  String get focusFieldGoal => 'Tagesziel';

  @override
  String get focusOpenEnded => 'Stoppuhr';

  @override
  String get focusOpenEndedDetail => 'Zählt hoch, bis du fertig bist';

  @override
  String get focusPresets => 'Deine Rhythmen';

  @override
  String get focusPresetName => 'Diesen Rhythmus speichern als …';

  @override
  String get focusAutoStart => 'Von selbst weitermachen';

  @override
  String get focusAutoStartDetail =>
      'Pausen und Runden folgen ohne Tippen aufeinander, solange Vaelo offen ist';

  @override
  String get focusKeepAwake => 'Bildschirm anlassen';

  @override
  String get focusKeepAwakeDetail => 'Solange der Timer im Vordergrund läuft';

  @override
  String get focusTask => 'Du arbeitest an';

  @override
  String get focusTaskNone => 'Nichts Bestimmtes';

  @override
  String get focusTaskPick => 'Woran möchtest du arbeiten?';

  @override
  String get focusDoneTitle => 'Gut gemacht';

  @override
  String focusDoneMessage(String time) {
    return '$time ungeteilte Aufmerksamkeit.';
  }

  @override
  String get focusBreakDoneTitle => 'Erholt?';

  @override
  String get focusBreakDoneMessage => 'Deine Pause ist vorbei. Leg los, wenn du so weit bist.';

  @override
  String get focusStartShortBreak => 'Kurze Pause starten';

  @override
  String get focusStartLongBreak => 'Lange Pause starten';

  @override
  String get focusStartNext => 'Nächste Runde starten';

  @override
  String get focusLeave => 'Genug für jetzt';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Diese Woche';

  @override
  String get focusGoalLine => 'Ziel';

  @override
  String get focusHistory => 'Bisherige Fokuszeiten';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fokuszeiten',
      one: '$count Fokuszeit',
      zero: 'Keine Fokuszeiten',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Fokuszeit nachtragen';

  @override
  String get focusSessionEdit => 'Fokuszeit bearbeiten';

  @override
  String get focusSessionLength => 'Fokussiert für';

  @override
  String get focusSessionAhead => 'Diese Fokuszeit würde in der Zukunft enden';

  @override
  String get focusAverage => 'Schnitt pro aktivem Tag';

  @override
  String get focusBestDay => 'Bester Tag';

  @override
  String get focusSessionFull => 'Abgeschlossen';

  @override
  String get focusSessionPart => 'Früher beendet';

  @override
  String get focusDeleteTitle => 'Diese Fokuszeit löschen?';

  @override
  String get focusDeleteMessage => 'Ihre Zeit und XP werden entfernt.';

  @override
  String get focusEmptyTitle => 'Raum zum Denken';

  @override
  String get focusEmptyMessage => 'Wähl eine Sache, starte den Timer und lass den Rest warten.';

  @override
  String get focusExactTitle => 'Lass den Timer pünktlich klingeln';

  @override
  String get focusExactMessage =>
      'Android kann das Schlusssignal verzögern, wenn Vaelo keine genauen Alarme stellen darf.';

  @override
  String get focusExactAllow => 'Erlauben';

  @override
  String get focusMinimize => 'Minimieren';

  @override
  String get journalTitle => 'Tagebuch';

  @override
  String get journalToday => 'Wie war dein Tag?';

  @override
  String get journalWrite => 'Eintrag für heute schreiben';

  @override
  String get journalContinue => 'Heutigen Eintrag fortsetzen';

  @override
  String get journalSearch => 'Einträge durchsuchen';

  @override
  String get journalMoodQuestion => 'Wie fühlst du dich?';

  @override
  String get journalMoodRough => 'Mies';

  @override
  String get journalMoodLow => 'Matt';

  @override
  String get journalMoodSteady => 'Ruhig';

  @override
  String get journalMoodGood => 'Gut';

  @override
  String get journalMoodRadiant => 'Super';

  @override
  String get journalHighlight => 'Schönster Moment des Tages';

  @override
  String get journalHighlightHint => 'Auch Kleines zählt';

  @override
  String get journalRating => 'Wie war der Tag insgesamt?';

  @override
  String journalRatingValue(String rating) {
    return '$rating von 10';
  }

  @override
  String get journalQuestions => 'Drei Fragen';

  @override
  String get journalOwnQuestions => 'Deine eigenen Fragen';

  @override
  String get journalOwnIntro => 'Das Tagebuch stellt sie dir jeden Tag.';

  @override
  String get journalQuestionNew => 'Neue Frage';

  @override
  String get journalQuestionEdit => 'Frage bearbeiten';

  @override
  String get journalQuestionHint => 'Zum Beispiel: Was hat mich zum Lachen gebracht?';

  @override
  String get journalQuestionDrop => 'Nicht mehr fragen';

  @override
  String get journalQuestionsAside => 'Wird nicht mehr gefragt';

  @override
  String get journalQuestionAgain => 'Wieder fragen';

  @override
  String get journalVaeloQuestions => 'Fragen von Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Jeden Tag drei, immer wieder andere';

  @override
  String get journalAnswerHint => 'Deine Antwort';

  @override
  String get journalReflection => 'Beschäftigt dich noch etwas?';

  @override
  String get journalReflectionHint => 'Schreib einfach drauflos. Es bleibt auf deinem Gerät.';

  @override
  String get journalPromptGrateful => 'Wofür bist du heute dankbar?';

  @override
  String get journalPromptLearned => 'Was hast du heute gelernt?';

  @override
  String get journalPromptProud => 'Worauf bist du heute stolz?';

  @override
  String get journalPromptChallenge => 'Was war schwierig, und wie bist du damit umgegangen?';

  @override
  String get journalPromptEnergy => 'Was hat dir Energie gegeben, und was hat sie gekostet?';

  @override
  String get journalPromptKindness => 'Wer war nett zu dir, oder wem hast du geholfen?';

  @override
  String get journalPromptDifferently => 'Was würdest du anders machen?';

  @override
  String get journalPromptLookingForward => 'Worauf freust du dich?';

  @override
  String get journalPromptLetGo => 'Was kannst du heute Abend loslassen?';

  @override
  String get journalEmptyTitle => 'Deine Geschichte beginnt hier';

  @override
  String get journalEmptyMessage =>
      'Ein paar ehrliche Zeilen am Tag. Verschlüsselt und nur auf diesem Gerät.';

  @override
  String get journalEntries => 'Einträge';

  @override
  String get journalMonthEmpty => 'Keine Einträge in diesem Monat.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage in Folge',
      one: '$days Tag in Folge',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Diesen Eintrag löschen?';

  @override
  String get journalNoWords => 'Nur Stimmung';

  @override
  String get journalPrivate => 'Privat. Verlässt dieses Gerät nie.';

  @override
  String get journalFuture => 'Dieser Tag liegt noch vor dir.';

  @override
  String get reviewTitle => 'Wochenrückblick';

  @override
  String get reviewScore => 'Wochenwertung';

  @override
  String reviewScoreUp(String points) {
    return '$points Punkte mehr als in der Vorwoche';
  }

  @override
  String reviewScoreDown(String points) {
    return '$points Punkte weniger als in der Vorwoche';
  }

  @override
  String get reviewScoreSame => 'Genauso wie in der Vorwoche';

  @override
  String get reviewScoreNone =>
      'Noch nicht genug Daten. Die Wertung erscheint, sobald du planst, abhakst oder dich fokussierst.';

  @override
  String get reviewCompleted => 'Erledigt';

  @override
  String get reviewPostponed => 'Verschoben';

  @override
  String get reviewHabitRate => 'Gewohnheiten';

  @override
  String get reviewFocusTime => 'Fokuszeit';

  @override
  String get reviewCompletedTasks => 'Was du geschafft hast';

  @override
  String get reviewPostponedTasks => 'Was weitergewandert ist';

  @override
  String get reviewNoCompleted => 'Diese Woche keine Aufgaben erledigt.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'und $count weitere',
    );
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Gewohnheiten';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done von $expected';
  }

  @override
  String get reviewGoals => 'Ziele in Bewegung';

  @override
  String reviewGoalChange(String before, String after) {
    return '$before auf $after';
  }

  @override
  String get reviewNoGoals => 'Diese Woche hat sich kein Ziel bewegt.';

  @override
  String get reviewMoney => 'Geld';

  @override
  String get reviewMoneyNet => 'Übrig';

  @override
  String get reviewMood => 'Durchschnittliche Stimmung';

  @override
  String get reviewNotes => 'Deine Notizen';

  @override
  String get reviewWins => 'Was lief gut?';

  @override
  String get reviewWinsHint => 'Kleine und große Erfolge';

  @override
  String get reviewLessons => 'Was nimmst du mit?';

  @override
  String get reviewLessonsHint => 'Etwas zum Beibehalten, Ändern oder Lassen';

  @override
  String get reviewIntentions => 'Vorsätze für diese Woche';

  @override
  String get reviewNextIntentions => 'Für nächste Woche festlegen';

  @override
  String get reviewIntentionHint => 'Eine Sache, die zählt';

  @override
  String get reviewIntentionRemove => 'Vorsatz entfernen';

  @override
  String get reviewIntention => 'Vorsatz';

  @override
  String get reviewNoIntentions => 'Für diese Woche ist nichts festgelegt.';

  @override
  String get achTitle => 'Erfolge';

  @override
  String achLevel(String level) {
    return 'Level $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP bis Level $level';
  }

  @override
  String get achBadges => 'Abzeichen';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked von $total';
  }

  @override
  String get achGroupTasks => 'Dinge geschafft';

  @override
  String get achGroupHabits => 'Gewohnheiten';

  @override
  String get achGroupFocus => 'Fokus';

  @override
  String get achGroupGoals => 'Ziele';

  @override
  String get achGroupReflection => 'Reflexion';

  @override
  String get achGroupConsistency => 'Beständigkeit';

  @override
  String achProgress(String value, String target) {
    return '$value von $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Verdient: $day';
  }

  @override
  String get achLocked => 'Noch nicht verdient';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Farbwelten';

  @override
  String get achRewardsMessage => 'Neue Level schalten neue Farben für die ganze App frei.';

  @override
  String achRewardLocked(String level) {
    return 'Ab Level $level';
  }

  @override
  String get achRewardApplied => 'Aktiv';

  @override
  String get achHistory => 'XP-Verlauf';

  @override
  String get achHistoryEmpty => 'XP erscheinen hier, sobald du etwas abschließt.';

  @override
  String get achXpWeek => 'XP in den letzten 7 Tagen';

  @override
  String get achSourceTask => 'Aufgabe erledigt';

  @override
  String get achSourceHabit => 'Gewohnheit gepflegt';

  @override
  String get achSourceFocus => 'Fokuszeit';

  @override
  String get achSourceGoal => 'Ziel erreicht';

  @override
  String get achSourceMilestone => 'Etappe erreicht';

  @override
  String get achSourceJournal => 'Tagebucheintrag';

  @override
  String get achSourceReview => 'Wochenrückblick';

  @override
  String get achSourceAchievement => 'Abzeichen verdient';

  @override
  String get achUnlockedTitle => 'Abzeichen verdient';

  @override
  String achLevelUpTitle(String level) {
    return 'Level $level';
  }

  @override
  String get achLevelUpMessage => 'Deine stetige Arbeit zahlt sich aus.';

  @override
  String achLevelUpReward(String name) {
    return '$name gibt es jetzt in den Farbwelten.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Abzeichen verdient',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Du warst fleißig. Du findest sie alle unter Erfolge.';

  @override
  String get achContinue => 'Weiter';

  @override
  String get achView => 'Alle ansehen';

  @override
  String get auraDawn => 'Morgenröte';

  @override
  String get auraTide => 'Gezeiten';

  @override
  String get auraPolar => 'Polarlicht';

  @override
  String get auraRosewood => 'Rosenholz';

  @override
  String get auraMeadow => 'Wiese';

  @override
  String get auraTwilight => 'Dämmerung';

  @override
  String get auraSolar => 'Sonne';

  @override
  String get badgeFirstStep => 'Erster Schritt';

  @override
  String get badgeFirstStepInfo => 'Erledige deine erste Aufgabe';

  @override
  String get badgeSteadyHands => 'Ruhige Hände';

  @override
  String get badgeSteadyHandsInfo => 'Erledige 25 Aufgaben';

  @override
  String get badgeCentury => 'Hundert voll';

  @override
  String get badgeCenturyInfo => 'Erledige 100 Aufgaben';

  @override
  String get badgeUnstoppable => 'Nicht zu bremsen';

  @override
  String get badgeUnstoppableInfo => 'Erledige 500 Aufgaben';

  @override
  String get badgeEyeOnTheBall => 'Das Wesentliche im Blick';

  @override
  String get badgeEyeOnTheBallInfo => 'Erledige 20 Aufgaben mit hoher Priorität';

  @override
  String get badgeThreeInARow => 'Drei in Folge';

  @override
  String get badgeThreeInARowInfo => 'Erledige an 3 Tagen in Folge eine Aufgabe';

  @override
  String get badgeWeekOfWins => 'Woche der Erfolge';

  @override
  String get badgeWeekOfWinsInfo => 'Erledige an 7 Tagen in Folge eine Aufgabe';

  @override
  String get badgeMonthOfWins => 'Monat der Erfolge';

  @override
  String get badgeMonthOfWinsInfo => 'Erledige an 30 Tagen in Folge eine Aufgabe';

  @override
  String get badgeSeedPlanted => 'Samen gesät';

  @override
  String get badgeSeedPlantedInfo => 'Hak zum ersten Mal eine Gewohnheit ab';

  @override
  String get badgeWeekStreak => 'Rhythmus';

  @override
  String get badgeWeekStreakInfo => 'Erreiche mit einer Gewohnheit eine 7er-Serie';

  @override
  String get badgeTakingRoot => 'Wurzeln schlagen';

  @override
  String get badgeTakingRootInfo => 'Erreiche mit einer Gewohnheit eine 21er-Serie';

  @override
  String get badgeSecondNature => 'Zweite Natur';

  @override
  String get badgeSecondNatureInfo => 'Erreiche mit einer Gewohnheit eine 66er-Serie';

  @override
  String get badgeHundredCheckIns => 'Einhundert Mal';

  @override
  String get badgeHundredCheckInsInfo => 'Hak 100 Mal eine Gewohnheit ab';

  @override
  String get badgeDeepBreath => 'Tief durchatmen';

  @override
  String get badgeDeepBreathInfo => 'Schließ deine erste Fokuszeit ab';

  @override
  String get badgeInTheZone => 'Im Flow';

  @override
  String get badgeInTheZoneInfo => 'Fokussiere dich 2 Stunden an einem Tag';

  @override
  String get badgeTenHours => 'Zehn Stunden tief';

  @override
  String get badgeTenHoursInfo => 'Fokussiere dich insgesamt 10 Stunden';

  @override
  String get badgeFiftyHours => 'Meister der Stille';

  @override
  String get badgeFiftyHoursInfo => 'Fokussiere dich insgesamt 50 Stunden';

  @override
  String get badgeFirstMilestone => 'Auf der Karte';

  @override
  String get badgeFirstMilestoneInfo => 'Erreiche deine erste Etappe';

  @override
  String get badgeSummit => 'Gipfel';

  @override
  String get badgeSummitInfo => 'Schließ ein Ziel ab';

  @override
  String get badgeMountainRange => 'Gebirgskette';

  @override
  String get badgeMountainRangeInfo => 'Schließ 5 Ziele ab';

  @override
  String get badgeDearDiary => 'Liebes Tagebuch';

  @override
  String get badgeDearDiaryInfo => 'Schreib deinen ersten Tagebucheintrag';

  @override
  String get badgeHonestWeek => 'Ehrliche Woche';

  @override
  String get badgeHonestWeekInfo => 'Schreib an 7 Tagen in Folge Tagebuch';

  @override
  String get badgePenInHand => 'Stift in der Hand';

  @override
  String get badgePenInHandInfo => 'Schreib 25 Notizen';

  @override
  String get badgeLookingBack => 'Blick zurück';

  @override
  String get badgeLookingBackInfo => 'Schreib deinen ersten Wochenrückblick';

  @override
  String get badgeFourSundays => 'Vier Sonntage';

  @override
  String get badgeFourSundaysInfo => 'Schreib 4 Wochenrückblicke';

  @override
  String get badgeLevelFive => 'Im Aufstieg';

  @override
  String get badgeLevelFiveInfo => 'Erreiche Level 5';

  @override
  String get badgeLevelTen => 'Mittagssonne';

  @override
  String get badgeLevelTenInfo => 'Erreiche Level 10';

  @override
  String get badgeSaveTheDate => 'Rot im Kalender';

  @override
  String get badgeSaveTheDateInfo => 'Trag deinen ersten Termin in den Kalender ein';

  @override
  String get badgeWellPlanned => 'Gut geplant';

  @override
  String get badgeWellPlannedInfo => 'Trag 25 Termine in den Kalender ein';

  @override
  String get badgeEveryCoin => 'Jeder Cent zählt';

  @override
  String get badgeEveryCoinInfo => 'Trag deine erste Einnahme oder Ausgabe ein';

  @override
  String get badgeClearView => 'Klarer Blick';

  @override
  String get badgeClearViewInfo => 'Trag an 30 verschiedenen Tagen Einnahmen oder Ausgaben ein';

  @override
  String get badgeInThePlus => 'Im Plus';

  @override
  String get badgeInThePlusInfo => 'Schließ einen Monat mit mehr Einnahmen als Ausgaben ab';

  @override
  String get timelineTitle => 'Lebenslinie';

  @override
  String get timelineTasks => 'Aufgaben';

  @override
  String get timelineHabits => 'Gewohnheiten';

  @override
  String get timelineGoals => 'Ziele';

  @override
  String get timelineFocus => 'Fokus';

  @override
  String get timelineJournal => 'Tagebuch';

  @override
  String get timelineNotes => 'Notizen';

  @override
  String get timelineMoney => 'Geld';

  @override
  String get timelineBadges => 'Abzeichen';

  @override
  String get timelineTaskDone => 'Aufgabe erledigt';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Serie von $days Tagen erreicht',
      one: 'Serie von $days Tag erreicht',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Etappe erreicht';

  @override
  String get timelineGoal => 'Ziel erreicht';

  @override
  String timelineFocused(String time) {
    return '$time fokussiert';
  }

  @override
  String get timelineJournalWritten => 'Tagebuch geschrieben';

  @override
  String get timelineNoteWritten => 'Notiz geschrieben';

  @override
  String get timelineEvent => 'Termin';

  @override
  String get timelineReview => 'Auf eine Woche zurückgeblickt';

  @override
  String timelineMoneyIn(String amount) {
    return '$amount erhalten';
  }

  @override
  String timelineMoneyOut(String amount) {
    return '$amount ausgegeben';
  }

  @override
  String get timelineBadge => 'Abzeichen verdient';

  @override
  String get timelineEmptyTitle => 'Deine Linie beginnt heute';

  @override
  String get timelineEmptyMessage =>
      'Erledigte Aufgaben, Serien, Notizen und Etappen sammeln sich hier.';

  @override
  String get timelineAllTime => 'Gesamte Zeit';

  @override
  String get statsTitle => 'Statistik';

  @override
  String get statsDay => 'Tag';

  @override
  String get statsWeek => 'Woche';

  @override
  String get statsMonth => 'Monat';

  @override
  String get statsYear => 'Jahr';

  @override
  String statsYearTitle(String year) {
    return 'Dein Jahr $year';
  }

  @override
  String get statsYearBest => 'Stärkster Monat';

  @override
  String get statsYearHabit => 'Treueste Gewohnheit';

  @override
  String get statsScore => 'Produktivität';

  @override
  String get statsScoreInfo => 'So funktioniert die Wertung';

  @override
  String get statsScoreExplain =>
      'Die Wertung gewichtet erledigte Aufgaben (40), gepflegte Gewohnheiten (30), Fokus im Verhältnis zu deinem Ziel (20) und Tagebuchtage (10). Bereiche, die du nicht nutzt, zählen nicht mit und ziehen sie nie nach unten.';

  @override
  String get statsNoData => 'In diesem Zeitraum ist nichts erfasst';

  @override
  String get statsNoDataMessage =>
      'Plan eine Aufgabe, hak eine Gewohnheit ab oder fokussiere dich eine Weile.';

  @override
  String get statsGrowth => 'Wachstum im Lauf der Zeit';

  @override
  String get statsTasks => 'Aufgaben';

  @override
  String get statsTaskRate => 'Erledigungsquote';

  @override
  String get statsTasksDone => 'Erledigt pro Tag';

  @override
  String get statsTasksDoneMonth => 'Erledigt pro Monat';

  @override
  String statsDoneOf(String done, String total) {
    return '$done von $total erledigt';
  }

  @override
  String get statsHabits => 'Gewohnheiten';

  @override
  String get statsHabitRate => 'Erfolgsquote';

  @override
  String statsHabitDone(String done, String expected) {
    return '$done von $expected gehalten';
  }

  @override
  String get statsFocus => 'Fokus';

  @override
  String get statsFocusPerDay => 'Fokuszeit pro Tag';

  @override
  String get statsFocusPerMonth => 'Fokuszeit pro Monat';

  @override
  String get statsGoals => 'Fortschritt der Ziele';

  @override
  String get statsMoney => 'Geld';

  @override
  String get statsMoneyPerDay => 'Ausgaben pro Tag';

  @override
  String get statsMood => 'Stimmung';

  @override
  String get statsPrevious => 'Vorheriger Zeitraum';

  @override
  String get statsNext => 'Nächster Zeitraum';

  @override
  String statsPoints(String points) {
    return '$points Pkt.';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points gegenüber dem Zeitraum davor';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points gegenüber dem Zeitraum davor';
  }

  @override
  String get statsVersusSame => 'Keine Änderung zum Zeitraum davor';

  @override
  String get dashMorning => 'Guten Morgen';

  @override
  String get dashAfternoon => 'Guten Tag';

  @override
  String get dashEvening => 'Guten Abend';

  @override
  String get dashNight => 'Gute Nacht';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'von heute erledigt';

  @override
  String get dashNothingPlanned => 'Noch nichts geplant';

  @override
  String get dashClear => 'Für heute alles erledigt';

  @override
  String get dashArcLabel => 'Fortschritt heute';

  @override
  String get dashAgenda => 'Als Nächstes';

  @override
  String get dashAgendaEmpty => 'Dein Tag ist offen. Füg hinzu, was am wichtigsten ist.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Prioritäten',
      one: '$count Priorität',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Demnächst';

  @override
  String get dashOverdue => 'Überfällig';

  @override
  String get dashOverdueMove => 'Alle auf heute verschieben';

  @override
  String get dashOverdueMoved => 'Auf heute verschoben';

  @override
  String get dashHabits => 'Gewohnheiten';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done von $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gewohnheiten gestern ausgelassen',
      one: '$count Gewohnheit gestern ausgelassen',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Fang mit einer kleinen Gewohnheit an.';

  @override
  String get dashGoals => 'Ziele';

  @override
  String get dashGoalsEmpty => 'Was möchtest du erreichen?';

  @override
  String get dashFocus => 'Fokus heute';

  @override
  String get dashFocusStart => 'Starten';

  @override
  String get dashMoney => 'Geld diesen Monat';

  @override
  String dashMoneySpent(String month) {
    return 'im $month ausgegeben';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Erfasse die erste Ausgabe im $month.';
  }

  @override
  String get dashMood => 'Wie geht es dir?';

  @override
  String get dashReviewReady => 'Dein Wochenrückblick ist bereit';

  @override
  String get dashReviewReadyMessage => 'Sieh dir an, wie die Woche lief, und plan die nächste.';

  @override
  String get dashIntentions => 'Vorsätze dieser Woche';

  @override
  String get dashIntentionsEmpty => 'Wähl, was diese Woche zählt.';

  @override
  String get dashSpark => 'Ein Gedanke für heute';

  @override
  String get dashMemories => 'An diesem Tag';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vor $count Monaten',
      one: 'Vor 1 Monat',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vor $count Jahren',
      one: 'Vor 1 Jahr',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Heute anpassen';

  @override
  String get dashCustomizeMessage =>
      'Zum Sortieren ziehen. Schalte aus, was du nicht brauchst.';

  @override
  String get dashQuickTask => 'Aufgabe';

  @override
  String get dashQuickHabit => 'Gewohnheit';

  @override
  String get dashQuickGoal => 'Ziel';

  @override
  String get dashQuickNote => 'Notiz';

  @override
  String get dashQuickExpense => 'Ausgabe';

  @override
  String get dashQuickIncome => 'Einnahme';

  @override
  String get dashQuickEvent => 'Termin';

  @override
  String get dashQuickFocus => 'Fokus';

  @override
  String get dashQuickJournal => 'Tagebuch';

  @override
  String get dashCreateTitle => 'Was hast du im Kopf?';

  @override
  String get shareTitle => 'Was soll daraus werden?';

  @override
  String get shareUnknown => 'Vaelo kann diese Datei nicht öffnen.';

  @override
  String get spark1 => 'Eine fertige Sache schlägt fünf angefangene.';

  @override
  String get spark2 => 'Kleine Schritte, täglich gegangen, werden zu einer Strecke.';

  @override
  String get spark3 => 'Fang an, bevor du dich bereit fühlst.';

  @override
  String get spark4 => 'Ausruhen gehört zur Arbeit, es ist keine Unterbrechung.';

  @override
  String get spark5 => 'Erledige das Schwere, solange der Tag jung ist.';

  @override
  String get spark6 => 'Was du wiederholst, das wirst du.';

  @override
  String get spark7 => 'Lass im Tag etwas Platz für das Glück.';

  @override
  String get spark8 =>
      'Fortschritt mag Gesellschaft. Verbinde eine Gewohnheit mit etwas, das du schon tust.';

  @override
  String get spark9 => 'Ein klarer Plan ist eine Form von Ruhe.';

  @override
  String get spark10 => 'Du musst nicht alles tun. Nur das Nächste.';

  @override
  String get spark11 => 'Aufmerksamkeit ist das seltenste Geschenk. Schenk sie einer Sache.';

  @override
  String get spark12 => 'Gestern ist eine Lektion, kein Urteil.';

  @override
  String get spark13 => 'Mach das Anfangen leicht und das Auslassen schwer.';

  @override
  String get spark14 => 'Sag einmal Nein, und du sagst Ja zu etwas Besserem.';

  @override
  String get spark15 => 'Langsam ist ruhig, und ruhig kommt an.';

  @override
  String get spark16 => 'Feiere die gewöhnlichen Tage. Sie tragen den Rest.';

  @override
  String get spark17 => 'Wenn es zwei Minuten dauert, dann nimm dir die zwei Minuten jetzt.';

  @override
  String get spark18 => 'Die Sonne geht leise auf. Gute Arbeit auch.';

  @override
  String get spark19 => 'Beende den Tag und lass ihn gut sein.';

  @override
  String get spark20 => 'Neugier bringt dich weiter als Druck.';

  @override
  String get spark21 => 'Schreib es auf, dann kann dein Kopf es loslassen.';

  @override
  String get hubTitle => 'Bereiche';

  @override
  String get hubPlan => 'Planen';

  @override
  String get hubReflect => 'Reflektieren';

  @override
  String get hubGrow => 'Wachsen';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Termine heute',
      one: '$count Termin heute',
      zero: 'Heute keine Termine',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktive Ziele',
      one: '$count aktives Ziel',
      zero: 'Keine aktiven Ziele',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Notizen',
      one: '$count Notiz',
      zero: 'Noch keine Notizen',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '$amount diesen Monat ausgegeben';
  }

  @override
  String hubFocus(String time) {
    return '$time heute';
  }

  @override
  String get hubFocusRunning => 'Fokuszeit läuft';

  @override
  String get hubJournalToday => 'Heute geschrieben';

  @override
  String get hubJournalOpen => 'Heute noch nichts geschrieben';

  @override
  String hubReview(String day) {
    return 'Woche ab $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Level $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Seit $date';
  }

  @override
  String get hubStatistics => 'Berichte und Wachstum';

  @override
  String get hubSettings => 'Aussehen, Erinnerungen, Backup';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsName => 'Dein Name';

  @override
  String get settingsNameHint => 'So begrüßt dich Vaelo';

  @override
  String get settingsNameNone => 'Nicht festgelegt';

  @override
  String get settingsAppearance => 'Darstellung';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Hell';

  @override
  String get settingsThemeDark => 'Dunkel';

  @override
  String get settingsPureBlack => 'Reines Schwarz';

  @override
  String get settingsPureBlackDetail => 'Spart Strom auf OLED-Bildschirmen';

  @override
  String get settingsReducedEffects => 'Effekte reduzieren';

  @override
  String get settingsReducedEffectsDetail =>
      'Weniger Unschärfe und Bewegung, flüssiger auf älteren Handys';

  @override
  String get settingsCelebrations => 'Feiern';

  @override
  String get settingsCelebrationsDetail =>
      'Zeigt eine Nachricht bei jedem neuen Level und Abzeichen';

  @override
  String get settingsRegion => 'Sprache und Region';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageName => 'Deutsch';

  @override
  String get settingsLanguageSystem => 'Wie auf dem Gerät';

  @override
  String get settingsCurrency => 'Währung';

  @override
  String get settingsCurrencyDetail => 'Ändert das Symbol, Beträge bleiben gleich';

  @override
  String get settingsOrganize => 'Ordnen';

  @override
  String get settingsNotifications => 'Mitteilungen';

  @override
  String get settingsNotificationsOn => 'An';

  @override
  String get settingsNotificationsOff => 'Aus';

  @override
  String get settingsData => 'Daten und Backup';

  @override
  String get settingsAbout => 'Über Vaelo';

  @override
  String get settingsMore => 'Mehr';

  @override
  String get settingsFirstWeekday => 'Wochenbeginn';

  @override
  String get settingsDayHours => 'Mein Tag';

  @override
  String get settingsDayHoursDetail =>
      'Der Bogen auf der Seite Heute läuft von der ersten bis zur zweiten Uhrzeit.';

  @override
  String get settingsSwipeRight => 'Aufgaben nach rechts wischen';

  @override
  String get settingsSwipeLeft => 'Aufgaben nach links wischen';

  @override
  String get settingsDayStart => 'Mein Tag beginnt um';

  @override
  String get settingsDayEnd => 'Mein Tag endet um';

  @override
  String get settingsLock => 'App-Sperre';

  @override
  String get settingsLockDetail =>
      'Öffnet mit Fingerabdruck, Gesicht oder der PIN deines Handys';

  @override
  String get settingsLockMissing => 'Richte zuerst eine Bildschirmsperre für dein Handy ein.';

  @override
  String get settingsLockAfter => 'Sperren nach';

  @override
  String get settingsHideButtons => 'Erinnerungen ohne Tasten';

  @override
  String get settingsHideButtonsDetail =>
      'Wer die App nicht öffnet, kann nichts abhaken und nichts verschieben.';

  @override
  String get settingsLockAtOnce => 'Sofort';

  @override
  String get settingsHide => 'In der App-Übersicht verbergen';

  @override
  String get settingsHideDetail =>
      'Zeigt dort eine leere Karte. Bis Android 12 sind damit auch keine Screenshots möglich.';

  @override
  String get settingsHideTitles => 'Titel in Erinnerungen und Widgets verbergen';

  @override
  String get settingsHideTitlesDetail => 'Sie sagen nur, dass etwas ansteht, nicht was.';

  @override
  String get settingsPromise => 'So sind deine Daten geschützt';

  @override
  String get notifTitle => 'Mitteilungen';

  @override
  String get notifBlockedTitle => 'Mitteilungen sind aus';

  @override
  String get notifBlockedMessage => 'Android lässt Vaelo derzeit keine Mitteilungen senden.';

  @override
  String get notifAllow => 'Erlauben';

  @override
  String get notifTopics => 'Erinnere mich an';

  @override
  String get notifTopicTasks => 'Aufgaben';

  @override
  String get notifTopicHabits => 'Gewohnheiten';

  @override
  String get notifTopicEvents => 'Termine';

  @override
  String get notifTopicSubscriptions => 'Abo-Verlängerungen';

  @override
  String get notifTopicFocus => 'Fokuszeiten und Pausen';

  @override
  String get notifTopicBudgets => 'Budgets, die knapp werden';

  @override
  String get notifTopicGoals => 'Ziele und Etappen';

  @override
  String get notifSummary => 'Tagesüberblick';

  @override
  String get notifSummaryDetail => 'Was ansteht, jeden Tag um diese Zeit';

  @override
  String get notifSnooze => 'Schlummerdauer';

  @override
  String get notifSnoozeDetail => 'Wenn du eine Erinnerung verschiebst';

  @override
  String get notifAllDay => 'Uhrzeit für Ganztägiges';

  @override
  String get notifAllDayDetail => 'Aufgaben und Termine ohne Uhrzeit sowie Verlängerungen';

  @override
  String get notifExact => 'Genaue Zeiten';

  @override
  String get notifExactOn => 'Erinnerungen klingeln auf die Minute';

  @override
  String get notifExactOff => 'Android kann Erinnerungen um einige Minuten verzögern';

  @override
  String get notifLocal =>
      'Jede Erinnerung entsteht auf diesem Gerät. Nichts wird über das Internet gesendet.';

  @override
  String get notifJournalDetail => 'Jeden Tag, außer du hast schon geschrieben';

  @override
  String get notifReviewDetail => 'Am letzten Tag der Woche';

  @override
  String get notifBackupDetail => '30 Tage nach dem letzten';

  @override
  String get dataTitle => 'Daten und Backup';

  @override
  String get dataBackup => 'Backup';

  @override
  String get dataBackupCreate => 'Backup erstellen';

  @override
  String get dataBackupPlain => 'Ohne Passwort kann jeder die Datei lesen, der sie hat.';

  @override
  String get dataBackupSaved => 'Backup gespeichert';

  @override
  String get dataRestore => 'Backup einspielen';

  @override
  String get dataRestoreDetail => 'Ersetzt, was auf diesem Gerät ist';

  @override
  String get dataRestoreParts => 'Was soll zurückkommen?';

  @override
  String get dataRestoreTitle => 'Dieses Backup einspielen?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Backup vom $date ($rows). Alles, was jetzt in Vaelo ist, wird ersetzt.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Was das Backup vom $date für diese Bereiche enthält, ersetzt, was jetzt dort ist: $parts. Alles andere bleibt, wie es ist.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Datensätze',
      one: '$count Datensatz',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Einspielen';

  @override
  String get dataRestored => 'Backup eingespielt';

  @override
  String get dataExport => 'Exportieren';

  @override
  String get dataExportDetail => 'CSV-Dateien für Tabellen';

  @override
  String get dataExportTasks => 'Aufgaben';

  @override
  String get dataExportHabits => 'Verlauf der Gewohnheiten';

  @override
  String get dataExportMoney => 'Geldeinträge';

  @override
  String get dataExportFocus => 'Fokuszeiten';

  @override
  String get dataExportSaved => 'Datei gespeichert';

  @override
  String get dataExportPages => 'PDF- oder Textdateien';

  @override
  String get dataExportNotesPhotos =>
      'Ohne Fotos. Eine einzelne Notiz lässt sich mit ihren Fotos speichern.';

  @override
  String get exportFormat => 'Speichern als';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Sieht auf Papier und auf jedem Bildschirm gut aus';

  @override
  String get exportText => 'Textdatei';

  @override
  String get exportTextDetail => 'Nur die Worte, überall lesbar';

  @override
  String get exportNothing => 'Es gibt noch nichts zu speichern.';

  @override
  String get calendarFileExport => 'Kalender exportieren';

  @override
  String get calendarFileExportDetail =>
      'Termine und offene Aufgaben für andere Kalender-Apps (.ics)';

  @override
  String get calendarFileImport => 'Kalender importieren';

  @override
  String get calendarFileImportDetail => 'Fügt die Termine und Aufgaben einer .ics-Datei hinzu';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge hinzufügen?',
      one: '$count Eintrag hinzufügen?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Was schon in Vaelo ist, bleibt, wie es ist.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge sind schon da und werden ausgelassen.',
      one: '$count Eintrag ist schon da und wird ausgelassen.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Einträge wiederholen sich auf eine Weise, die Vaelo nicht kennt. Nur das jeweils erste Datum wird hinzugefügt.',
      one:
          '$count Eintrag wiederholt sich auf eine Weise, die Vaelo nicht kennt. Nur das erste Datum wird hinzugefügt.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge hinzugefügt',
      one: '$count Eintrag hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'Diese Datei enthält nichts Neues.';

  @override
  String get calendarFileError => 'Diese Datei ist kein Kalender.';

  @override
  String get dataReset => 'Neu anfangen';

  @override
  String get dataResetAction => 'Alle Daten löschen';

  @override
  String get dataResetDetail => 'Entfernt alle Aufgaben, Notizen, Einträge und Einstellungen';

  @override
  String get dataResetTitle => 'Alles löschen?';

  @override
  String get dataResetMessage =>
      'Alle Daten in Vaelo werden endgültig von diesem Gerät entfernt. Erstelle vorher ein Backup, falls du sie noch brauchen könntest.';

  @override
  String get dataResetAgainTitle => 'Bist du sicher?';

  @override
  String get dataResetAgainMessage =>
      'Das ist der letzte Schritt. Er lässt sich nicht rückgängig machen.';

  @override
  String get dataResetConfirm => 'Alles löschen';

  @override
  String get dataErrorNotJson => 'Diese Datei ist kein Vaelo-Backup.';

  @override
  String get dataErrorNewer =>
      'Dieses Backup stammt aus einer neueren Version von Vaelo. Bitte aktualisiere zuerst die App.';

  @override
  String get dataErrorCorrupted =>
      'Dieses Backup ist beschädigt. Deine aktuellen Daten wurden nicht verändert.';

  @override
  String get dataErrorSave => 'Die Datei konnte nicht gespeichert werden.';

  @override
  String get dataErrorRead => 'Die Datei konnte nicht gelesen werden.';

  @override
  String get dataErrorPassword => 'Dieses Passwort öffnet das Backup nicht.';

  @override
  String get dataErrorTooLarge => 'Diese Datei ist zu groß für Vaelo.';

  @override
  String get passwordField => 'Passwort';

  @override
  String get passwordRepeat => 'Passwort wiederholen';

  @override
  String get passwordShow => 'Passwort anzeigen';

  @override
  String get passwordHide => 'Passwort verbergen';

  @override
  String passwordShort(int count) {
    return 'Mindestens $count Zeichen';
  }

  @override
  String get passwordDiffers => 'Die beiden Passwörter sind verschieden';

  @override
  String get dataBackupWithPassword => 'Mit Passwort speichern';

  @override
  String get dataBackupWithout => 'Ohne Passwort speichern';

  @override
  String get dataBackupPasswordNote =>
      'Das Backup öffnet sich nur mit diesem Passwort. Niemand kann es wiederherstellen, also bewahre es gut auf.';

  @override
  String get dataBackupNone => 'Noch kein Backup';

  @override
  String dataBackupLast(String date) {
    return 'Letztes Backup: $date';
  }

  @override
  String get autoBackup => 'Automatisches Backup';

  @override
  String get autoBackupOff => 'Speichert jeden Tag eine Kopie in einem Ordner deiner Wahl';

  @override
  String autoBackupOn(String folder) {
    return 'Jeden Tag in „$folder“. Kopien der letzten Tage, Wochen und Monate bleiben erhalten.';
  }

  @override
  String get autoBackupFailed => 'Die letzte Kopie konnte nicht gespeichert werden';

  @override
  String get autoBackupNow => 'Jetzt eine Kopie speichern';

  @override
  String get autoBackupChange => 'Ordner oder Passwort ändern';

  @override
  String get autoBackupStop => 'Ausschalten';

  @override
  String get autoBackupStarted => 'Automatisches Backup ist an';

  @override
  String get autoBackupFolderError =>
      'Vaelo kann in diesem Ordner nichts speichern. Bitte wähle einen anderen.';

  @override
  String get autoBackupToast =>
      'Das automatische Backup konnte nicht gespeichert werden. Bitte prüfe den Ordner.';

  @override
  String get autoBackupLost =>
      'Das automatische Backup läuft nicht mehr. Bitte richte es neu ein.';

  @override
  String get dataPasswordTitle => 'Dieses Backup hat ein Passwort';

  @override
  String get dataPasswordOpen => 'Öffnen';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Das lässt sich $days Tage lang rückgängig machen.';
  }

  @override
  String get dataUndoRestore => 'Letztes Einspielen rückgängig machen';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Eingespielt: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Was vor dem Einspielen in Vaelo war, kommt zurück und ersetzt, was jetzt da ist.';

  @override
  String get vaultAside => 'Daten, die sich nicht öffnen ließen';

  @override
  String vaultAsideDetail(String day) {
    return 'Beiseitegelegt: $day. Tippe, um es erneut zu versuchen.';
  }

  @override
  String get vaultAsideTitle => 'Diese Daten zurückholen?';

  @override
  String get vaultAsideMessage => 'Sie ersetzen alles, was gerade in Vaelo ist.';

  @override
  String get vaultAsideFailed => 'Diese Daten lassen sich immer noch nicht öffnen.';

  @override
  String get dataSamples => 'Beispieldaten löschen';

  @override
  String get dataSamplesDetail => 'Was du selbst hinzugefügt oder geändert hast, bleibt';

  @override
  String get dataSamplesTitle => 'Beispieldaten löschen?';

  @override
  String get dataSamplesMessage =>
      'Alle Beispiele, die du nicht geändert hast, werden endgültig gelöscht, auch ihre XP und Abzeichen. Deine eigenen Sachen bleiben.';

  @override
  String get dataSamplesDone => 'Beispieldaten gelöscht';

  @override
  String get searchHint => 'Überall suchen';

  @override
  String get searchIdleTitle => 'Was suchst du?';

  @override
  String get searchIdleMessage =>
      'Aufgaben, Gewohnheiten, Ziele, Notizen, Termine, Geld und Tagebuch an einem Ort.';

  @override
  String get searchNothingMessage => 'Versuche ein anderes oder kürzeres Wort.';

  @override
  String get searchRecent => 'Letzte Suchen';

  @override
  String get searchForget => 'Löschen';

  @override
  String get widgetAllDone => 'Für heute alles erledigt';

  @override
  String get widgetFree => 'Nichts geplant';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sachen zu tun',
      one: '1 Sache zu tun',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Öffne Vaelo, um deinen Tag zu sehen';

  @override
  String get lockTitle => 'Vaelo ist gesperrt';

  @override
  String get lockOpen => 'Entsperren';

  @override
  String get lockReason => 'Vaelo entsperren';

  @override
  String get lockGone =>
      'Die App-Sperre ist aus, weil dieses Handy keine Bildschirmsperre mehr hat.';

  @override
  String get trashToast => 'Gelöscht';

  @override
  String get trashRestored => 'Zurückgeholt';

  @override
  String get trashTitle => 'Zuletzt gelöscht';

  @override
  String trashNote(int days) {
    return 'Du kannst es $days Tage lang unter „Daten und Backup“ zurückholen.';
  }

  @override
  String get trashDayTaken =>
      'Für diesen Tag gibt es schon einen Eintrag. Lösche zuerst diesen.';

  @override
  String get trashEventGone =>
      'Den Termin, zu dem dieses Datum gehört, gibt es nicht mehr. Hol zuerst ihn zurück.';

  @override
  String get trashEmptyAction => 'Leeren';

  @override
  String get trashEmptyTitle => 'Hier ist nichts';

  @override
  String trashEmptyMessage(int days) {
    return 'Was du löschst, bleibt $days Tage hier, bevor es endgültig weg ist.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Gelöscht: $day';
  }

  @override
  String get csvDate => 'Datum';

  @override
  String get csvTitle => 'Titel';

  @override
  String get csvDone => 'Erledigt';

  @override
  String get csvDue => 'Fällig';

  @override
  String get csvPriority => 'Priorität';

  @override
  String get csvCategory => 'Kategorie';

  @override
  String get csvTags => 'Tags';

  @override
  String get csvHabit => 'Gewohnheit';

  @override
  String get csvCount => 'Anzahl';

  @override
  String get csvTarget => 'Ziel';

  @override
  String get csvProgress => 'Fortschritt in Prozent';

  @override
  String get csvRating => 'Bewertung';

  @override
  String get csvText => 'Text';

  @override
  String get csvType => 'Art';

  @override
  String get csvAmount => 'Betrag';

  @override
  String get csvCurrency => 'Währung';

  @override
  String get csvDescription => 'Beschreibung';

  @override
  String get csvStart => 'Beginn';

  @override
  String get csvEnd => 'Ende';

  @override
  String get csvMinutes => 'Minuten';

  @override
  String get csvTask => 'Aufgabe';

  @override
  String get csvYes => 'ja';

  @override
  String get csvNo => 'nein';

  @override
  String get aboutTitle => 'Über';

  @override
  String get aboutTagline => 'Dein Tag, im richtigen Licht.';

  @override
  String aboutVersion(String version, String build) {
    return 'Version $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo vereint Aufgaben, Gewohnheiten, Ziele, Notizen, Geld und Fokus an einem ruhigen Ort. Ganz ohne Konto und ohne Internet.';

  @override
  String get aboutPrivacy => 'Datenschutz';

  @override
  String get aboutLicenses => 'Open-Source-Lizenzen';

  @override
  String get errorsTitle => 'Fehlerliste';

  @override
  String get errorsNote =>
      'Diese Liste bleibt auf deinem Handy. Sie nennt nur die Stelle in der App, an der etwas schiefging, und enthält nichts, was du geschrieben hast. Wenn du ein Problem meldest, kannst du sie speichern und mitschicken.';

  @override
  String get errorsEmptyTitle => 'Keine Fehler';

  @override
  String get errorsEmptyMessage => 'Wenn etwas schiefgeht, wird es hier notiert.';

  @override
  String get errorsClear => 'Liste leeren';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lizenzen',
      one: '$count Lizenz',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Kostenlos und quelloffen unter der MIT-Lizenz';

  @override
  String get creditsTitle => 'Mitwirkende';

  @override
  String get creditsRole => 'Entwicklung';

  @override
  String creditsText(String name) {
    return 'Vaelo wurde von $name gestaltet und entwickelt.';
  }

  @override
  String get creditsOpen => 'GitHub-Profil öffnen';

  @override
  String get creditsFailed => 'Keine App konnte den Link öffnen.';

  @override
  String get privacyTitle => 'Datenschutz';

  @override
  String get privacyIntro => 'Vaelo ist so gebaut, dass dein Leben deins bleibt.';

  @override
  String get privacyLocalTitle => 'Alles bleibt hier';

  @override
  String get privacyLocal =>
      'Deine Daten liegen nur auf diesem Gerät. Kein Konto, kein Server, keine Cloud.';

  @override
  String get privacyEncryptedTitle => 'Verschlüsselt gespeichert';

  @override
  String get privacyEncrypted =>
      'Die Datenbank ist mit einem zufälligen Schlüssel verschlüsselt, den der Android Keystore schützt.';

  @override
  String get privacyOfflineTitle => 'Kein Zugriff aufs Internet';

  @override
  String get privacyOffline =>
      'Vaelo kann nicht online gehen. Keine Analyse, keine Werbung, kein Tracking.';

  @override
  String get privacyRemindersTitle => 'Lokale Erinnerungen';

  @override
  String get privacyReminders =>
      'Mitteilungen entstehen auf deinem Gerät und verbergen ihren Inhalt auf dem Sperrbildschirm, wenn du Android so eingestellt hast. Für Erinnerungen und das Widget liegen die Titel, die angezeigt werden, auch außerhalb der verschlüsselten Datenbank, in einem Ordner, den andere Apps nicht lesen können.';

  @override
  String get privacyBackupTitle => 'Du entscheidest über Kopien';

  @override
  String get privacyBackup =>
      'Daten verlassen Vaelo nur, wenn du ein Backup erstellst, einen Ordner für automatische Backups wählst oder etwas als Datei speicherst. Das automatische Cloud-Backup von Android ist für diese App abgeschaltet.';

  @override
  String get welcomeTitle => 'Willkommen bei Vaelo';

  @override
  String get welcomeMessage =>
      'Aufgaben, Gewohnheiten, Ziele, Notizen, Geld und Fokus. Ein ruhiger Ort, ganz auf deinem Handy.';

  @override
  String get welcomeStart => 'Los geht\'s';

  @override
  String get welcomePointOffline => 'Funktioniert ohne Internet und Konto';

  @override
  String get welcomePointPrivate => 'Verschlüsselt und nur auf diesem Gerät';

  @override
  String get welcomePointTogether => 'Alles verbunden in einer Ansicht';

  @override
  String get setupTitle => 'Mach es zu deinem';

  @override
  String get setupName => 'Wie soll Vaelo dich nennen?';

  @override
  String get setupNameHint => 'Dein Name (freiwillig)';

  @override
  String get setupTheme => 'Welches Licht magst du lieber?';

  @override
  String get setupCurrency => 'Deine Währung';

  @override
  String get setupContinue => 'Weiter';

  @override
  String get readyTitle => 'Bereit, wenn du es bist';

  @override
  String get readyMessage =>
      'Beginne mit einer leeren Seite oder sieh dich erst mit Beispieldaten um.';

  @override
  String get readyFresh => 'Leer beginnen';

  @override
  String get readySample => 'Mit Beispieldaten erkunden';

  @override
  String get readySampleNote =>
      'Du kannst die Beispieldaten jederzeit unter Einstellungen, Daten und Backup löschen.';

  @override
  String get readyRestore => 'Ich habe ein Backup';

  @override
  String get readyLoading => 'Dein Tag wird vorbereitet…';

  @override
  String get sampleHabitWalk => 'Morgenspaziergang';

  @override
  String get sampleHabitRead => '20 Seiten lesen';

  @override
  String get sampleHabitWater => 'Wasser trinken';

  @override
  String get sampleHabitStrength => 'Krafttraining';

  @override
  String get sampleHabitMeditate => 'Meditieren';

  @override
  String get sampleHabitPlan => 'Morgen planen';

  @override
  String get sampleGoalRun => '10 Kilometer laufen';

  @override
  String get sampleGoalRunInfo =>
      'Langsam steigern: zwei lockere Läufe und ein langer pro Woche.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Mein Portfolio veröffentlichen';

  @override
  String get sampleGoalPortfolioInfo =>
      'Eine kleine Seite mit fünf Projekten, auf die ich stolz bin.';

  @override
  String get sampleGoalPortfolioStep1 => 'Fünf Projekte auswählen';

  @override
  String get sampleGoalPortfolioStep2 => 'Die Fallstudien schreiben';

  @override
  String get sampleGoalPortfolioStep3 => 'Die Startseite gestalten';

  @override
  String get sampleGoalPortfolioStep4 => 'Bauen und auf dem Handy testen';

  @override
  String get sampleGoalPortfolioStep5 => 'Veröffentlichen und teilen';

  @override
  String get sampleGoalTrip => 'Für Japan sparen';

  @override
  String get sampleGoalTripInfo => 'Zwei Wochen im Frühling: Tokio, Kyoto und die Küste.';

  @override
  String get sampleGoalPhoto => 'Den Fotokurs abschließen';

  @override
  String get sampleGoalPhotoStep1 => 'Licht und Komposition';

  @override
  String get sampleGoalPhotoStep2 => 'Straßenfotografie';

  @override
  String get sampleGoalPhotoStep3 => 'Abschlussprojekt';

  @override
  String get sampleTaskSlides => 'Quartalspräsentation fertigstellen';

  @override
  String get sampleTaskSlidesInfo =>
      'Höchstens zehn Folien. Mit der Kundengeschichte beginnen.';

  @override
  String get sampleTaskSlidesStep1 => 'Zahlen aktualisieren';

  @override
  String get sampleTaskSlidesStep2 => 'Diagramme vereinfachen';

  @override
  String get sampleTaskSlidesStep3 => 'Einmal laut proben';

  @override
  String get sampleTaskInbox => 'Drei wichtige E-Mails beantworten';

  @override
  String get sampleTaskStandup => 'Team-Besprechung';

  @override
  String get sampleTaskCase => 'Die zweite Fallstudie schreiben';

  @override
  String get sampleTaskGroceries => 'Wocheneinkauf erledigen';

  @override
  String get sampleTaskPlants => 'Pflanzen gießen';

  @override
  String get sampleTaskCall => 'Oma anrufen';

  @override
  String get sampleTaskDentist => 'TÜV-Termin vereinbaren';

  @override
  String get sampleTaskBill => 'Rechnung verschicken';

  @override
  String get sampleTaskHero => 'Startseite des Portfolios skizzieren';

  @override
  String get sampleTaskShoes => 'Neue Laufschuhe kaufen';

  @override
  String get sampleTaskHotel => 'Hotels in Kyoto vergleichen';

  @override
  String get sampleTaskReport => 'Teambericht durchsehen';

  @override
  String get sampleTaskPassport => 'Reisepass verlängern';

  @override
  String get samplePast1 => 'Tagesordnung vorbereiten';

  @override
  String get samplePast2 => 'Schreibtisch am PC aufräumen';

  @override
  String get samplePast3 => 'Stromrechnung bezahlen';

  @override
  String get samplePast4 => 'Blogbeitrag gliedern';

  @override
  String get samplePast5 => 'Küchenlampe reparieren';

  @override
  String get samplePast6 => 'Fotos sichern';

  @override
  String get samplePast7 => 'Feedback an das Designteam senden';

  @override
  String get samplePast8 => 'Paket abholen';

  @override
  String get samplePast9 => 'Wochenendausflug planen';

  @override
  String get samplePast10 => 'Projektplan aktualisieren';

  @override
  String get samplePast11 => 'Arbeitsplatz aufräumen';

  @override
  String get samplePast12 => 'Zehn neue Wörter lernen';

  @override
  String get samplePast13 => 'Mittagessen für morgen vorbereiten';

  @override
  String get samplePast14 => 'Versionshinweise schreiben';

  @override
  String get samplePast15 => 'Bücher zurückgeben';

  @override
  String get samplePast16 => 'Zehn Minuten dehnen';

  @override
  String get sampleTagDeep => 'Deep Work';

  @override
  String get sampleTagQuick => 'schnell';

  @override
  String get sampleTagTravel => 'Reise';

  @override
  String get sampleTagKitchen => 'Küche';

  @override
  String get sampleNoteKyotoTitle => 'Kyoto in vier Tagen';

  @override
  String get sampleNoteKyoto =>
      'Früh losgehen\n• Fushimi Inari vor acht Uhr\n• Tee in Uji am zweiten Tag\n• Einen Nachmittag ohne Plan lassen\nDas Schönste sind die stillen Straßen hinter den Tempeln.';

  @override
  String get sampleNoteIdeasTitle => 'Portfolio-Ideen';

  @override
  String get sampleNoteIdeas =>
      'Den Weg zeigen, nicht nur das Ergebnis.\nEine Seite pro Projekt, ein Satz dazu, warum es wichtig war.';

  @override
  String get sampleNoteMarketTitle => 'Wochenmarkt';

  @override
  String get sampleNoteMarket1 => 'Tomaten';

  @override
  String get sampleNoteMarket2 => 'Frisches Basilikum';

  @override
  String get sampleNoteMarket3 => 'Sauerteigbrot';

  @override
  String get sampleNoteMarket4 => 'Oliven';

  @override
  String get sampleNotePastaTitle => 'Zitronenpasta';

  @override
  String get sampleNotePasta =>
      'Erst die Schale, zuletzt der Saft. Eine Tasse Nudelwasser aufheben und alles in der Pfanne fertig machen.';

  @override
  String get sampleNoteBooksTitle => 'Bücher, die ich lesen will';

  @override
  String get sampleNoteBooks1 => 'Ein Roman am Meer';

  @override
  String get sampleNoteBooks2 => 'Etwas über Architektur';

  @override
  String get sampleNoteBooks3 => 'Essays für die Bahn';

  @override
  String get sampleNoteMeetingTitle => 'Team-Workshop';

  @override
  String get sampleNoteMeeting =>
      'Entscheidungen\n• Zuerst den neuen Einstieg ausliefern\n• Bis Monatsende mit fünf Personen testen';

  @override
  String get sampleNoteQuoteTitle => 'Merkenswert';

  @override
  String get sampleNoteQuote => 'Klarheit kommt vom Tun, nicht vom Nachdenken über das Tun.';

  @override
  String get sampleMoneySalary => 'Gehalt';

  @override
  String get sampleMoneyFreelance => 'Logo-Gestaltung';

  @override
  String get sampleMoneyRent => 'Miete';

  @override
  String get sampleMoneyMarket => 'Bauernmarkt';

  @override
  String get sampleMoneySupermarket => 'Supermarkt';

  @override
  String get sampleMoneyTrain => 'Zugticket';

  @override
  String get sampleMoneyFuel => 'Tanken';

  @override
  String get sampleMoneyCoffee => 'Kaffee mit Freunden';

  @override
  String get sampleMoneyDinner => 'Abendessen im Restaurant';

  @override
  String get sampleMoneyLunch => 'Mittagessen um die Ecke';

  @override
  String get sampleMoneyCinema => 'Kino';

  @override
  String get sampleMoneyBooks => 'Buchladen';

  @override
  String get sampleMoneyPharmacy => 'Apotheke';

  @override
  String get sampleMoneyShoes => 'Winterjacke';

  @override
  String get sampleSubMusic => 'Musikstreaming';

  @override
  String get sampleSubCloud => 'Cloud-Speicher';

  @override
  String get sampleSubGym => 'Kletterhalle';

  @override
  String get sampleSubMagazine => 'Designmagazin';

  @override
  String get sampleAccountBank => 'Girokonto';

  @override
  String get sampleAccountCash => 'Bargeld';

  @override
  String get sampleAccountSavings => 'Erspartes';

  @override
  String get sampleEventDinner => 'Abendessen mit Maya';

  @override
  String get sampleEventDinnerPlace => 'Kleiner Garten';

  @override
  String get sampleEventWorkshop => 'Team-Workshop';

  @override
  String get sampleEventWorkshopPlace => 'Raum 4';

  @override
  String get sampleEventDentist => 'Zahnarzt';

  @override
  String get sampleEventTrip => 'Wochenende in den Bergen';

  @override
  String get sampleEventConcert => 'Open-Air-Konzert';

  @override
  String get sampleDay1 => 'Kaffee in der Sonne, bevor alle anderen wach waren.';

  @override
  String get sampleDay2 => 'Die Präsentation lief besser als erwartet.';

  @override
  String get sampleDay3 => 'Ein langes Telefonat mit einem alten Freund.';

  @override
  String get sampleDay4 => 'Den Fehler gefunden, der uns eine Woche geplagt hat.';

  @override
  String get sampleDay5 => 'Etwas Neues gekocht, und es ist gelungen.';

  @override
  String get sampleDay6 => 'Weiter gelaufen als je zuvor.';

  @override
  String get sampleDay7 => 'Ein Abend ganz ohne Bildschirm.';

  @override
  String get sampleDay8 =>
      'Jemand hat sich für etwas Kleines bedankt, das ich längst vergessen hatte.';

  @override
  String get sampleDay9 => 'Die erste Seite eines sehr guten Buchs.';

  @override
  String get sampleDay10 => 'Regen am Fenster und nirgends sein müssen.';

  @override
  String get sampleReflection1 =>
      'Ruhiger Tag. Mir ist aufgefallen, dass ich besser arbeite, wenn das Handy im anderen Zimmer liegt.';

  @override
  String get sampleReflection2 =>
      'Zu viele Besprechungen, aber der Heimweg zu Fuß hat alles wieder zurechtgerückt.';

  @override
  String get sampleReflection3 =>
      'Ich möchte die Morgen langsam angehen. Sie entscheiden, wie der Rest wird.';

  @override
  String get sampleAnswer1 => 'Dass heute genug Zeit war.';

  @override
  String get sampleAnswer2 => 'Anfangen ist der größte Teil der Arbeit.';

  @override
  String get sampleWin1 =>
      'Die Spaziergang-Serie gehalten und die Präsentation fertiggestellt.';

  @override
  String get sampleWin2 => 'Drei Abende echter Fokus auf das Portfolio.';

  @override
  String get sampleLesson1 => 'Montags weniger vornehmen.';

  @override
  String get sampleLesson2 => 'Morgens Fokus, nachmittags Besprechungen.';

  @override
  String get sampleIntention1 => 'Die zweite Fallstudie fertig schreiben';

  @override
  String get sampleIntention2 => 'Zwei Läufe und ein langer Spaziergang';

  @override
  String get sampleIntention3 => 'Ein Abend offline';
}

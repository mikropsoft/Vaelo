// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Chiudi';

  @override
  String get commonBack => 'Indietro';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonSave => 'Salva';

  @override
  String get commonDone => 'Fatto';

  @override
  String get commonDelete => 'Elimina';

  @override
  String get commonEdit => 'Modifica';

  @override
  String get commonClear => 'Cancella';

  @override
  String get commonUndo => 'Annulla';

  @override
  String get commonRedo => 'Ripeti';

  @override
  String get commonAdd => 'Aggiungi';

  @override
  String get tasksDuplicate => 'Duplica';

  @override
  String get commonNone => 'Nessuno';

  @override
  String get commonAll => 'Tutto';

  @override
  String get commonMore => 'Altre opzioni';

  @override
  String get commonSearch => 'Cerca';

  @override
  String get commonFilter => 'Filtra';

  @override
  String get commonLoading => 'Caricamento';

  @override
  String get commonSeeAll => 'Vedi tutto';

  @override
  String get commonOff => 'Disattivato';

  @override
  String get commonOn => 'Attivato';

  @override
  String get commonDecrease => 'Riduci';

  @override
  String get commonIncrease => 'Aumenta';

  @override
  String get commonRequired => 'Questo campo è obbligatorio';

  @override
  String get commonDiscardTitle => 'Scartare le modifiche?';

  @override
  String get commonDiscardMessage => 'Ciò che hai cambiato qui non verrà salvato.';

  @override
  String get commonDiscard => 'Scarta';

  @override
  String get commonNoResults => 'Nessun risultato';

  @override
  String get commonNoResultsMessage => 'Prova con un\'altra parola o con meno filtri.';

  @override
  String get errorTitle => 'Non ha funzionato';

  @override
  String get errorMessage => 'I tuoi dati sono al sicuro su questo dispositivo. Riprova.';

  @override
  String get errorRetry => 'Riprova';

  @override
  String get vaultTitle => 'Vaelo non riesce ad aprire i tuoi dati';

  @override
  String get vaultMessage =>
      'Non è stato possibile leggere la chiave che protegge i tuoi dati. Nulla è stato eliminato. Spesso basta riavviare il telefono.';

  @override
  String get vaultMessageKeyGone =>
      'La chiave che protegge i tuoi dati non esiste più, quindi nessuno può più aprirli. Solo un backup può riportarli indietro.';

  @override
  String get vaultMessageFull =>
      'Non c\'è più spazio su questo telefono. Nulla è stato eliminato. Libera un po\' di spazio, poi riprova.';

  @override
  String get vaultMessageUpgrade =>
      'Non è stato possibile preparare i tuoi dati per questa versione di Vaelo. Sono ancora lì, così com\'erano. Riavvia il telefono, poi riprova.';

  @override
  String get vaultMessageOther =>
      'Qualcosa è andato storto nell\'aprire i tuoi dati. Nulla è stato eliminato. Spesso basta riavviare il telefono.';

  @override
  String get vaultRetry => 'Riprova';

  @override
  String get saveFailed => 'Impossibile salvare. Riprova.';

  @override
  String get saveRetrying => 'Non ancora salvato. Vaelo continua a provare.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count testi che non erano stati salvati ora sono note.',
      one: 'Un testo che non era stato salvato ora è una nota.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'I dati che non si possono aprire vengono eliminati e sostituiti dal backup del $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'I dati che non si possono aprire vengono messi da parte per $days giorni e sostituiti dal backup del $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'I dati che non si possono aprire vengono eliminati per sempre e Vaelo riparte vuoto.';

  @override
  String vaultResetAside(int days) {
    return 'I dati che non si possono aprire vengono messi da parte per $days giorni e Vaelo riparte vuoto. In Impostazioni → Dati e backup puoi provare ad aprirli di nuovo.';
  }

  @override
  String get dayToday => 'Oggi';

  @override
  String get dayTomorrow => 'Domani';

  @override
  String get dayYesterday => 'Ieri';

  @override
  String get dayNextWeek => 'Settimana prossima';

  @override
  String get timeAllDay => 'Tutto il giorno';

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
  String get pickerDate => 'Scegli una data';

  @override
  String get pickerTime => 'Scegli un\'ora';

  @override
  String get pickerHour => 'Ora';

  @override
  String get pickerMinute => 'Minuto';

  @override
  String pickerUseTime(String time) {
    return 'Usa $time';
  }

  @override
  String get pickerPreviousMonth => 'Mese precedente';

  @override
  String get pickerNextMonth => 'Mese successivo';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Icona $_temp0';
  }

  @override
  String get hueDawn => 'Arancio alba';

  @override
  String get hueTide => 'Verde marea';

  @override
  String get hueGold => 'Oro';

  @override
  String get hueSky => 'Azzurro cielo';

  @override
  String get hueLeaf => 'Verde foglia';

  @override
  String get hueRose => 'Rosa';

  @override
  String get hueIris => 'Viola iris';

  @override
  String get hueClay => 'Argilla';

  @override
  String get navToday => 'Oggi';

  @override
  String get navTasks => 'Attività';

  @override
  String get navHabits => 'Abitudini';

  @override
  String get navSpaces => 'Spazi';

  @override
  String get navCreate => 'Crea qualcosa di nuovo';

  @override
  String get moduleCalendar => 'Calendario';

  @override
  String get moduleGoals => 'Obiettivi';

  @override
  String get moduleNotes => 'Note';

  @override
  String get moduleFinance => 'Denaro';

  @override
  String get moduleFocus => 'Focus';

  @override
  String get moduleJournal => 'Diario';

  @override
  String get moduleReview => 'Riepilogo settimanale';

  @override
  String get moduleAchievements => 'Traguardi';

  @override
  String get moduleTimeline => 'Linea della vita';

  @override
  String get moduleStatistics => 'Statistiche';

  @override
  String get moduleSettings => 'Impostazioni';

  @override
  String get categoryPersonal => 'Personale';

  @override
  String get categoryWork => 'Lavoro';

  @override
  String get categoryHome => 'Casa';

  @override
  String get categoryErrands => 'Commissioni';

  @override
  String get categoryStudy => 'Studio';

  @override
  String get categoryHealth => 'Salute';

  @override
  String get categoryMind => 'Mente';

  @override
  String get categoryMovement => 'Movimento';

  @override
  String get categoryGrowth => 'Crescita';

  @override
  String get categoryCareer => 'Carriera';

  @override
  String get categoryWellbeing => 'Benessere';

  @override
  String get categoryLearning => 'Apprendimento';

  @override
  String get categoryFinances => 'Finanze';

  @override
  String get categoryRelationships => 'Relazioni';

  @override
  String get categoryIdeas => 'Idee';

  @override
  String get categoryReference => 'Riferimenti';

  @override
  String get categoryGroceries => 'Spesa';

  @override
  String get categoryHousing => 'Abitazione';

  @override
  String get categoryTransport => 'Trasporti';

  @override
  String get categoryDining => 'Mangiare fuori';

  @override
  String get categoryLeisure => 'Tempo libero';

  @override
  String get categoryShopping => 'Acquisti';

  @override
  String get categorySubscriptions => 'Abbonamenti';

  @override
  String get categorySalary => 'Stipendio';

  @override
  String get categoryFreelance => 'Freelance';

  @override
  String get categoryGifts => 'Regali';

  @override
  String get categoryOtherIncome => 'Altre entrate';

  @override
  String get categoryNone => 'Nessuna categoria';

  @override
  String get categoryField => 'Categoria';

  @override
  String get categoryNew => 'Nuova categoria';

  @override
  String get categoryEdit => 'Modifica categoria';

  @override
  String get categoryName => 'Nome';

  @override
  String get categoryNameHint => 'Per esempio Giardino';

  @override
  String get categoryColor => 'Colore';

  @override
  String get categoryIcon => 'Icona';

  @override
  String get categoryDeleteTitle => 'Eliminare questa categoria?';

  @override
  String get categoryDeleteMessage =>
      'Gli elementi restano e perdono solo la categoria. L\'eventuale budget viene rimosso.';

  @override
  String get categoriesTitle => 'Categorie';

  @override
  String get categoriesTasks => 'Attività';

  @override
  String get categoriesHabits => 'Abitudini';

  @override
  String get categoriesGoals => 'Obiettivi';

  @override
  String get categoriesNotes => 'Note';

  @override
  String get reminderField => 'Promemoria';

  @override
  String get reminderAdd => 'Aggiungi un orario';

  @override
  String get reminderNone => 'Nessun promemoria';

  @override
  String get reminderAtTime => 'All\'ora esatta';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuti prima',
      one: '$minutes minuto prima',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ore prima',
      one: '$hours ora prima',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni prima',
      one: '$days giorno prima',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Consentire le notifiche?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo ha bisogno del tuo permesso per avvisarti. I promemoria vengono creati solo su questo dispositivo.';

  @override
  String get reminderPermissionAllow => 'Consenti';

  @override
  String get reminderBlocked =>
      'Le notifiche di Vaelo sono bloccate nelle impostazioni di Android.';

  @override
  String get reminderOpenSettings => 'Apri impostazioni';

  @override
  String get tagsField => 'Etichette';

  @override
  String get tagsHint => 'Aggiungi un\'etichetta';

  @override
  String tagsRemove(String name) {
    return 'Rimuovi l\'etichetta $name';
  }

  @override
  String get tagsEmptyTitle => 'Ancora nessuna etichetta';

  @override
  String get tagsEmptyMessage => 'Le etichette che dai ad attività e note si raccolgono qui.';

  @override
  String get tagsPageDetail => 'Rinominale, uniscile o rimuovile';

  @override
  String get tagsEdit => 'Modifica etichetta';

  @override
  String tagsMerge(String name) {
    return 'Unisci a #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Tutto ciò che ha #$tag riceve invece #$name.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Rimuovere #$name ovunque?';
  }

  @override
  String get tagsRemoveMessage => 'Le attività e le note restano.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attività',
      one: '$count attività',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Questo non è più qui';

  @override
  String get commonMissingMessage =>
      'Forse è stato eliminato. Torna indietro per vedere tutto il resto.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Scadenza: $when';
  }

  @override
  String get notifyHabitBody => 'Anche un piccolo passo conta. Quando vuoi tu.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'La tua serie di $days giorni aspetta oggi.',
      one: 'La tua serie di $days giorno aspetta oggi.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name si rinnova presto';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Budget raggiunto';

  @override
  String get notifyBudgetCloseTitle => 'Budget quasi esaurito';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: $spent su $budget spesi questo mese.';
  }

  @override
  String get notifyFocusDoneTitle => 'Sessione di focus completata';

  @override
  String get notifyFocusDoneBody => 'Ben fatto. È ora di una pausa.';

  @override
  String get notifyBreakDoneTitle => 'La pausa è finita';

  @override
  String get notifyBreakDoneBody => 'Pronti per il prossimo giro?';

  @override
  String get notifyFocusRunning => 'Focus in corso';

  @override
  String get notifyBreakRunning => 'In pausa';

  @override
  String get notifyFocusLiveBody => 'Tocca per tornare a Vaelo.';

  @override
  String get channelTasks => 'Promemoria attività';

  @override
  String get channelHabits => 'Promemoria abitudini';

  @override
  String get channelEvents => 'Promemoria eventi';

  @override
  String get channelSubscriptions => 'Rinnovi degli abbonamenti';

  @override
  String get channelFocus => 'Focus e pause';

  @override
  String get channelFocusLive => 'Timer in corso';

  @override
  String get channelBudgets => 'Avvisi di budget';

  @override
  String get channelJournal => 'Promemoria del diario';

  @override
  String get channelReview => 'Promemoria del riepilogo settimanale';

  @override
  String get channelBackup => 'Promemoria di backup';

  @override
  String get channelGoals => 'Promemoria obiettivi';

  @override
  String get channelSummary => 'Panoramica del giorno';

  @override
  String get notifyActionDone => 'Fatto';

  @override
  String notifyActionSnooze(String time) {
    return 'Tra $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name arriva presto';
  }

  @override
  String get notifyJournalTitle => 'Com\'è andata la giornata?';

  @override
  String get notifyJournalBody => 'Bastano poche parole nel diario.';

  @override
  String get notifyReviewTitle => 'È ora di guardare indietro';

  @override
  String get notifyReviewBody => 'La tua settimana è pronta per il riepilogo.';

  @override
  String get notifyBackupTitle => 'È ora di un backup';

  @override
  String get notifyBackupNever => 'Non hai ancora un backup.';

  @override
  String notifyBackupLast(String date) {
    return 'Il tuo ultimo backup è del $date.';
  }

  @override
  String get notifySummaryTitle => 'La tua giornata';

  @override
  String get notifyHidden => 'Apri Vaelo per vederlo.';

  @override
  String get tasksTitle => 'Attività';

  @override
  String get tasksViewToday => 'Oggi';

  @override
  String get tasksViewUpcoming => 'In arrivo';

  @override
  String get tasksViewOverdue => 'In ritardo';

  @override
  String get tasksViewAll => 'Aperte';

  @override
  String get tasksViewDone => 'Fatte';

  @override
  String get tasksSearchHint => 'Cerca attività, etichette e passi';

  @override
  String get tasksQuickAdd => 'Aggiungi un\'attività per oggi';

  @override
  String get tasksQuickAddAny => 'Aggiungi un\'attività';

  @override
  String tasksQuickHelp(String time) {
    return 'Scrivi un giorno come «domani», un ritmo come «ogni lunedì», un orario come $time, #parola per un\'etichetta oppure !, !! e !!! per la priorità';
  }

  @override
  String get tasksQuickDays =>
      'ogni, scorso, scorsa, prossimo, prossima, di, il, la | scorso, scorsa, prossimo, prossima, santo | oggi | domani | dopodomani, dopo domani | lunedì, questo lunedì | martedì, questo martedì | mercoledì, questo mercoledì | giovedì, questo giovedì | venerdì, questo venerdì | sabato, questo sabato | domenica, questa domenica';

  @override
  String get tasksQuickRepeats =>
      'ogni giorno, tutti i giorni | ogni settimana, tutte le settimane | ogni mese, tutti i mesi | ogni anno, tutti gli anni | ogni giorno feriale, dal lunedì al venerdì | ogni lunedì, tutti i lunedì | ogni martedì, tutti i martedì | ogni mercoledì, tutti i mercoledì | ogni giovedì, tutti i giovedì | ogni venerdì, tutti i venerdì | ogni sabato, tutti i sabati | ogni domenica, tutte le domeniche | ogni # giorni | ogni # settimane | ogni # mesi';

  @override
  String tasksQuickAdded(String day) {
    return 'Attività aggiunta: $day';
  }

  @override
  String get tasksNew => 'Nuova attività';

  @override
  String get tasksEdit => 'Modifica attività';

  @override
  String get tasksFieldTitle => 'Titolo';

  @override
  String get tasksFieldTitleHint => 'Che cosa c\'è da fare?';

  @override
  String get tasksFieldDescription => 'Descrizione';

  @override
  String get tasksFieldDescriptionHint => 'Dettagli, link, contesto';

  @override
  String get tasksFieldPriority => 'Priorità';

  @override
  String get tasksFieldDue => 'Scadenza';

  @override
  String get tasksFieldTime => 'Ora';

  @override
  String get tasksFieldRepeat => 'Ripeti';

  @override
  String get tasksFieldGoal => 'Obiettivo';

  @override
  String get tasksFieldSteps => 'Passi';

  @override
  String get tasksNoGoal => 'Nessun obiettivo collegato';

  @override
  String get tasksNoDate => 'Senza data';

  @override
  String get tasksNoTime => 'A qualsiasi ora';

  @override
  String get tasksStepHint => 'Aggiungi un passo';

  @override
  String get tasksStepRemove => 'Rimuovi passo';

  @override
  String get tasksPriorityNone => 'Nessuna';

  @override
  String get tasksPriorityLow => 'Bassa';

  @override
  String get tasksPriorityMedium => 'Media';

  @override
  String get tasksPriorityHigh => 'Alta';

  @override
  String tasksPriorityLabel(String level) {
    return 'Priorità: $level';
  }

  @override
  String get tasksRepeatNever => 'Non si ripete';

  @override
  String get tasksRepeatDaily => 'Ogni giorno';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count giorni',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Ogni settimana';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count settimane',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Ogni mese';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Ogni $count mesi');
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Ogni anno';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Ogni $count anni');
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule: $days';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(day, {'sun': 'prima', 'other': 'primo'});
    String _temp1 = intl.Intl.selectLogic(day, {'sun': 'seconda', 'other': 'secondo'});
    String _temp2 = intl.Intl.selectLogic(day, {'sun': 'terza', 'other': 'terzo'});
    String _temp3 = intl.Intl.selectLogic(day, {'sun': 'quarta', 'other': 'quarto'});
    String _temp4 = intl.Intl.selectLogic(day, {'sun': 'ultima', 'other': 'ultimo'});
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
    return 'Giorno $day';
  }

  @override
  String get tasksRepeatFromDone => 'dopo il completamento';

  @override
  String get tasksRepeatUnitDay => 'Giorno';

  @override
  String get tasksRepeatUnitWeek => 'Settimana';

  @override
  String get tasksRepeatUnitMonth => 'Mese';

  @override
  String get tasksRepeatUnitYear => 'Anno';

  @override
  String get tasksRepeatEvery => 'Ogni';

  @override
  String get tasksRepeatWeekdays => 'In questi giorni';

  @override
  String get tasksRepeatWhichDay => 'Quale giorno';

  @override
  String get tasksRepeatAfterDone => 'Conta dal completamento';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'La data successiva dipende dal giorno in cui finisci, non da quello previsto.';

  @override
  String get tasksRepeatEndDate => 'Fino a una data';

  @override
  String get tasksRepeatEndTimes => 'Un numero di volte';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count volte',
      one: 'Una volta',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Non ripetere';

  @override
  String get tasksComplete => 'Segna come fatta';

  @override
  String get tasksReopen => 'Riapri';

  @override
  String get tasksCompletedToast => 'Fatto. Ottimo lavoro.';

  @override
  String tasksCompletedNext(String day) {
    return 'Fatto. La prossima: $day';
  }

  @override
  String get tasksPostponedToast => 'Spostata a domani';

  @override
  String get tasksDeleteTitle => 'Eliminare questa attività?';

  @override
  String tasksSkippedToast(String day) {
    return 'Saltata. La prossima: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Per oggi non resta nulla';

  @override
  String get tasksEmptyTodayMessage => 'Goditi lo spazio, o pianifica qualcosa di piccolo.';

  @override
  String get tasksEmptyUpcomingTitle => 'La strada è libera';

  @override
  String get tasksEmptyUpcomingMessage => 'Le attività con una data futura aspetteranno qui.';

  @override
  String get tasksEmptyOverdueTitle => 'Tutto in pari';

  @override
  String get tasksEmptyOverdueMessage => 'Nessuna attività è in ritardo.';

  @override
  String get tasksEmptyUndatedTitle => 'Ogni attività ha una data';

  @override
  String get tasksEmptyUndatedMessage =>
      'Le idee e le attività per un giorno o l\'altro aspettano qui, senza data.';

  @override
  String get tasksEmptyAllTitle => 'Inizia da una sola attività';

  @override
  String get tasksEmptyAllMessage =>
      'Scrivi quello che hai in mente. I dettagli puoi aggiungerli dopo.';

  @override
  String get tasksEmptyDoneTitle => 'Ancora nulla di finito';

  @override
  String get tasksEmptyDoneMessage => 'Le attività completate si raccolgono qui.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done passi su $total';
  }

  @override
  String get tasksDetail => 'Attività';

  @override
  String tasksCompletedOn(String day) {
    return 'Completata: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Creata: $day';
  }

  @override
  String get tasksStartFocus => 'Concentrati su questa';

  @override
  String get tasksFilterTitle => 'Ordina e filtra';

  @override
  String get tasksFilterReset => 'Azzera filtri';

  @override
  String filterRemove(String name) {
    return 'Rimuovi filtro: $name';
  }

  @override
  String get tasksSavedFilters => 'Filtri salvati';

  @override
  String get tasksFilterName => 'Salva questo filtro come…';

  @override
  String get tasksChange => 'Modifica';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attività modificate',
      one: '$count attività modificata',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Durata stimata';

  @override
  String get tasksNoPlanned => 'Nessuna stima';

  @override
  String get tasksSwipePostpone => 'Rimanda';

  @override
  String get tasksSwipeMove => 'Scegli un altro giorno';

  @override
  String get tasksSort => 'Ordina per';

  @override
  String get tasksSortOwn => 'Il mio ordine';

  @override
  String get tasksSortDue => 'Scadenza';

  @override
  String get tasksSortPriority => 'Priorità';

  @override
  String get tasksSortTitle => 'Titolo';

  @override
  String get tasksSortNewest => 'Prima le più recenti';

  @override
  String get tasksSelect => 'Seleziona attività';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selezionate',
      one: '$count selezionata',
    );
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Seleziona tutto';

  @override
  String get tasksMove => 'Sposta';

  @override
  String tasksMovedTo(String day) {
    return 'Nuova data: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attività completate',
      one: '$count attività completata',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminare $count attività?',
      one: 'Eliminare $count attività?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'In ritardo';

  @override
  String get habitsTitle => 'Abitudini';

  @override
  String get habitsNew => 'Nuova abitudine';

  @override
  String get habitsEdit => 'Modifica abitudine';

  @override
  String get habitsDetail => 'Abitudine';

  @override
  String habitsProgressToday(String done, String total) {
    return '$done su $total fatte';
  }

  @override
  String get habitsAllDone => 'Tutte le abitudini fatte. Splendido.';

  @override
  String get habitsKeepGoing => 'Un piccolo passo alla volta.';

  @override
  String get habitsNoneDue => 'Nulla in programma per questo giorno.';

  @override
  String get habitsEmptyTitle => 'Coltiva la tua prima abitudine';

  @override
  String get habitsEmptyMessage =>
      'Scegli qualcosa di così piccolo da riuscirci anche nel giorno peggiore.';

  @override
  String get habitsFieldName => 'Nome';

  @override
  String get habitsFieldNameHint => 'Per esempio Leggere 10 pagine';

  @override
  String get habitsFieldDescription => 'Perché è importante';

  @override
  String get habitsFieldDescriptionHint => 'Un motivo a cui tornare';

  @override
  String get habitsFieldSchedule => 'Quanto spesso';

  @override
  String get habitsFieldTarget => 'Volte al giorno';

  @override
  String get habitsFieldUnit => 'Unità';

  @override
  String get habitsFieldUnitHint => 'bicchieri, minuti, pagine…';

  @override
  String get habitsReachTarget => 'Completa fino all\'obiettivo';

  @override
  String get habitsFocusMinutes => 'Il focus conta in minuti';

  @override
  String get habitsFocusMinutesDetail =>
      'Una sessione di focus aggiunge i suoi minuti. Altrimenti conta una volta.';

  @override
  String get habitsFieldStart => 'Data di inizio';

  @override
  String get habitsFieldReminder => 'Promemoria quotidiano';

  @override
  String get habitsFieldColor => 'Colore';

  @override
  String get habitsFieldIcon => 'Icona';

  @override
  String get habitsScheduleDaily => 'Ogni giorno';

  @override
  String get habitsScheduleWeekdays => 'Giorni';

  @override
  String get habitsSchedulePerWeek => 'Settimana';

  @override
  String get habitsScheduleInterval => 'Altro';

  @override
  String get habitsScheduleTimesPerWeek => 'Volte a settimana';

  @override
  String get habitsScheduleEveryDays => 'Intervallo in giorni';

  @override
  String get habitsLabelDaily => 'Ogni giorno';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count volte a settimana',
      one: 'Una volta a settimana',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count giorni',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'Nel fine settimana';

  @override
  String get habitsLabelWorkdays => 'Nei giorni feriali';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '$count giorno',
      zero: 'Ancora nessuna serie',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count settimane',
      one: '$count settimana',
      zero: 'Ancora nessuna serie',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Serie attuale';

  @override
  String get habitsStatBest => 'Serie migliore';

  @override
  String get habitsStatMonth => 'Ultimi 30 giorni';

  @override
  String get habitsStatWeek => 'Questa settimana';

  @override
  String get habitsStatTotal => 'Totale';

  @override
  String get habitsHistoryHint => 'Tocca un giorno passato per cambiarlo.';

  @override
  String get habitsWeeklyChart => 'Successo per settimana';

  @override
  String get habitsWeeklyChartLabel =>
      'Percentuale di successo di ognuna delle ultime settimane';

  @override
  String habitsMark(String name) {
    return 'Segna $name come fatta';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: $done su $total oggi. Aggiungi uno';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: $done di $total oggi. Cambia il numero';
  }

  @override
  String habitsUnmark(String name) {
    return 'Azzera $name per questo giorno';
  }

  @override
  String get habitsArchive => 'Archivia';

  @override
  String get habitsRestore => 'Ripristina';

  @override
  String get habitsArchived => 'Abitudini archiviate';

  @override
  String get habitsArchivedToast => 'Abitudine archiviata';

  @override
  String get habitsRestoredToast => 'Abitudine ripristinata';

  @override
  String get habitsArchivedEmpty => 'Nessuna abitudine archiviata';

  @override
  String get habitsArchivedEmptyMessage =>
      'Le abitudini archiviate riposano qui con la loro cronologia.';

  @override
  String get habitsDeleteTitle => 'Eliminare questa abitudine?';

  @override
  String get habitsDeleteMessage =>
      'Viene eliminata anche tutta la cronologia. Archiviala se vuoi conservarla.';

  @override
  String get habitsDone => 'Fatto';

  @override
  String get habitsNotDone => 'Non fatto';

  @override
  String habitsWeekOf(String day) {
    return 'Settimana del $day';
  }

  @override
  String get habitsReorder => 'Cambia ordine';

  @override
  String habitsPausedUntil(String day) {
    return 'In pausa fino al $day';
  }

  @override
  String get habitsPauseTitle => 'Per quanto tempo vuoi fare una pausa?';

  @override
  String get habitsPauseOpen => 'Finché non la riprendo';

  @override
  String get habitsPauseDetail => 'La tua serie resta com\'è';

  @override
  String get goalsTitle => 'Obiettivi';

  @override
  String get goalsNew => 'Nuovo obiettivo';

  @override
  String get goalsEdit => 'Modifica obiettivo';

  @override
  String get goalsDetail => 'Obiettivo';

  @override
  String get goalsActive => 'Attivi';

  @override
  String get goalsCompleted => 'Raggiunti';

  @override
  String get goalsShortTerm => 'Breve termine';

  @override
  String get goalsLongTerm => 'Lungo termine';

  @override
  String get goalsEmptyTitle => 'Dai un nome alla prossima vetta';

  @override
  String get goalsEmptyMessage => 'Fissa un obiettivo, dividilo in tappe e guardalo avanzare.';

  @override
  String get goalsEmptyCompletedTitle => 'Il tuo archivio aspetta';

  @override
  String get goalsEmptyCompletedMessage => 'Gli obiettivi raggiunti restano qui.';

  @override
  String get goalsFieldTitle => 'Titolo';

  @override
  String get goalsFieldTitleHint => 'Per esempio Correre una mezza maratona';

  @override
  String get goalsFieldDescription => 'Descrizione';

  @override
  String get goalsFieldDescriptionHint => 'Che cosa sarà diverso quando ci arriverai?';

  @override
  String get goalsFieldHorizon => 'Orizzonte';

  @override
  String get goalsFieldStart => 'Inizio';

  @override
  String get goalsFieldEnd => 'Data obiettivo';

  @override
  String get goalsFieldNoEnd => 'Senza fine';

  @override
  String get goalsFieldTracking => 'Misura i progressi con';

  @override
  String get goalsFieldTarget => 'Valore obiettivo';

  @override
  String get goalsFieldUnit => 'Unità';

  @override
  String get goalsFieldUnitHint => 'km, pagine, …';

  @override
  String get goalsFieldMilestones => 'Tappe';

  @override
  String get goalsTrackMilestones => 'Tappe';

  @override
  String get goalsTrackTasks => 'Attività';

  @override
  String get goalsTrackValue => 'Un numero';

  @override
  String get goalsMilestoneHint => 'Aggiungi una tappa';

  @override
  String get goalsMilestoneRemove => 'Rimuovi tappa';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done tappe su $total';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done attività su $total';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value su $target';
  }

  @override
  String get goalsTargetInvalid => 'Inserisci un numero maggiore di zero';

  @override
  String get goalsEndBeforeStart => 'La data obiettivo è prima dell\'inizio';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni rimasti',
      one: '$days giorno rimasto',
      zero: 'Scade oggi',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni di ritardo',
      one: '$days giorno di ritardo',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Aggiorna valore';

  @override
  String get goalsCurrentValue => 'Valore attuale';

  @override
  String get goalsComplete => 'Completa obiettivo';

  @override
  String get goalsReopen => 'Riapri obiettivo';

  @override
  String goalsCompletedOn(String day) {
    return 'Raggiunto: $day';
  }

  @override
  String get goalsReadyTitle => 'Ce l\'hai fatta';

  @override
  String get goalsReadyMessage =>
      'È tutto fatto. Completa l\'obiettivo per conservarlo nell\'archivio.';

  @override
  String get goalsLinkedTasks => 'Attività collegate';

  @override
  String get goalsAddTask => 'Aggiungi attività';

  @override
  String get goalsNoTasks => 'Ancora nessuna attività. Aggiungi il prossimo passo.';

  @override
  String get goalsNoMilestones =>
      'Ancora nessuna tappa. Modifica l\'obiettivo per aggiungerne.';

  @override
  String get goalsChart => 'Progressi nel tempo';

  @override
  String get goalsDeleteTitle => 'Eliminare questo obiettivo?';

  @override
  String get goalsDeleteMessage =>
      'Le sue tappe vengono eliminate. Le attività collegate restano.';

  @override
  String get goalsCelebrate => 'Obiettivo raggiunto. Ci voleva carattere.';

  @override
  String get goalsLinkedHabits => 'Abitudini collegate';

  @override
  String get goalsNoHabits =>
      'Collega le abitudini quando le modifichi: ogni giorno completato conta qui.';

  @override
  String get goalsTargetSame => 'Inizio e obiettivo non possono essere uguali';

  @override
  String get goalsFieldTimes => 'Giorni completati da raggiungere';

  @override
  String get goalsHabitsHint =>
      'Ogni giorno in cui completi un\'abitudine collegata conta come uno.';

  @override
  String get goalsFieldStartValue => 'Valore iniziale';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done giorni su $total';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, scendere a $target';
  }

  @override
  String get notesTitle => 'Note';

  @override
  String get notesNew => 'Nuova nota';

  @override
  String get notesNewChecklist => 'Nuova lista';

  @override
  String get notesActive => 'Note';

  @override
  String get notesFavorites => 'Preferite';

  @override
  String get notesArchived => 'Archivio';

  @override
  String get notesSearchHint => 'Cerca note ed etichette';

  @override
  String get notesPinned => 'Fissate';

  @override
  String get notesOthers => 'Tutto il resto';

  @override
  String get notesSortEdited => 'Ultima modifica';

  @override
  String get notesEmptyTitle => 'Una pagina tranquilla';

  @override
  String get notesEmptyMessage =>
      'Idee, liste e cose che vale la pena conservare. Vaelo salva mentre scrivi.';

  @override
  String get notesEmptyFavorites => 'Ancora nessuna preferita';

  @override
  String get notesEmptyFavoritesMessage => 'Tocca la stella in una nota per tenerla vicina.';

  @override
  String get notesEmptyArchive => 'L\'archivio è vuoto';

  @override
  String get notesEmptyArchiveMessage => 'Le note che metti via restano ricercabili qui.';

  @override
  String get notesTitleHint => 'Titolo';

  @override
  String get notesBodyHint => 'Inizia a scrivere…';

  @override
  String get notesItemHint => 'Aggiungi una voce';

  @override
  String get notesItemRemove => 'Rimuovi voce';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rimuovi $count voci completate',
      one: 'Rimuovi $count voce completata',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voci rimosse',
      one: '$count voce rimossa',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Sposta in basso le voci completate';

  @override
  String get notesToChecklist => 'Trasforma in lista';

  @override
  String get notesToText => 'Trasforma in testo';

  @override
  String get notesNowChecklist => 'La nota ora è una lista';

  @override
  String get notesNowText => 'La lista ora è un testo';

  @override
  String get notesMakeTask => 'Fanne un\'attività';

  @override
  String get notesMakeTasks => 'Crea attività dalle voci';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attività aggiunte',
      one: '$count attività aggiunta',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Non ci sono voci aperte';

  @override
  String get notesUntitled => 'Senza titolo';

  @override
  String notesEditedAt(String when) {
    return 'Modificata: $when';
  }

  @override
  String get notesSaving => 'Salvataggio…';

  @override
  String get notesPin => 'Fissa';

  @override
  String get notesUnpin => 'Non fissare più';

  @override
  String get notesFavorite => 'Aggiungi alle preferite';

  @override
  String get notesUnfavorite => 'Togli dalle preferite';

  @override
  String get notesArchive => 'Archivia';

  @override
  String get notesUnarchive => 'Togli dall\'archivio';

  @override
  String get notesArchivedToast => 'Nota archiviata';

  @override
  String get notesRestoredToast => 'Nota ripristinata';

  @override
  String get notesDetails => 'Dettagli';

  @override
  String get notesColor => 'Colore';

  @override
  String get notesNoColor => 'Nessun colore';

  @override
  String get notesDeleteTitle => 'Eliminare questa nota?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done su $total';
  }

  @override
  String get notesFormatBold => 'Grassetto';

  @override
  String get notesFormatItalic => 'Corsivo';

  @override
  String get notesFormatUnderline => 'Sottolineato';

  @override
  String get notesFormatStrike => 'Barrato';

  @override
  String get notesFormatHighlight => 'Evidenziato';

  @override
  String get notesFormatHeading => 'Titolo';

  @override
  String get notesFormatBullets => 'Elenco puntato';

  @override
  String get notesSaveAs => 'Salva come file';

  @override
  String get notesPhotosAdd => 'Aggiungi foto';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Foto $number di $count';
  }

  @override
  String get notesPhotoRemoved => 'Foto eliminata';

  @override
  String photosFull(String count) {
    return 'Qui entrano al massimo $count foto';
  }

  @override
  String get notesPhotosFailed => 'Non è stato possibile aggiungere le foto';

  @override
  String get notesFormatQuote => 'Citazione';

  @override
  String get financeTitle => 'Denaro';

  @override
  String get financeAdd => 'Nuovo movimento';

  @override
  String get financeEdit => 'Modifica movimento';

  @override
  String get financeNet => 'Resta questo mese';

  @override
  String get financeNetPast => 'Rimanente';

  @override
  String get financeIncome => 'Entrata';

  @override
  String get financeExpense => 'Uscita';

  @override
  String get financeExpenses => 'Uscite';

  @override
  String get financeIncomes => 'Entrate';

  @override
  String get financeOverallBudget => 'Mese intero';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$spent su $budget spesi';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'Restano $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Include $amount rimasti dal mese scorso';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Include $amount rimasti dai mesi precedenti';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount oltre il budget';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name supera il budget mensile di $amount.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name è quasi esaurito. Restano $amount.';
  }

  @override
  String get financeBudgets => 'Budget';

  @override
  String get financeBudgetsEdit => 'Modifica';

  @override
  String get financeBudgetsEmpty =>
      'Fissa un limite mensile e Vaelo ti avvisa quando si avvicina.';

  @override
  String get financeBudgetsSet => 'Imposta i budget';

  @override
  String get financeBudgetsIntro =>
      'I limiti valgono per ogni mese. Lascia vuoto un campo per non avere limiti.';

  @override
  String get financeMonthStart => 'Il mese inizia il';

  @override
  String get financeMonthStartDetail =>
      'Per esempio il giorno di paga. Tutte le cifre di un mese lo seguono.';

  @override
  String get financeCarryOver => 'Riporta quello che resta';

  @override
  String get financeCarryOverDetail =>
      'Quello che è rimasto di un budget il mese scorso si aggiunge a questo mese.';

  @override
  String get financeCarryLast => 'Solo dal mese scorso';

  @override
  String get financeCarryAll => 'Si accumula ogni mese';

  @override
  String financeBudgetField(String name) {
    return 'Limite mensile per $name';
  }

  @override
  String get financeBudgetRemove => 'Rimuovi limite';

  @override
  String get financeNoLimit => 'Nessun limite';

  @override
  String get financeCategories => 'Dove sono andati';

  @override
  String get financeOther => 'Altro';

  @override
  String get financeTrend => 'Spese per mese';

  @override
  String get financeRecent => 'Movimenti recenti';

  @override
  String get financeHistory => 'Cronologia';

  @override
  String get financeHistorySearch => 'Cerca nelle descrizioni';

  @override
  String get financeEmptyTitle => 'Un inizio pulito';

  @override
  String get financeEmptyMessage =>
      'Aggiungi ciò che entra e ciò che esce. Il mese si somma da solo.';

  @override
  String get financeFieldAmount => 'Importo';

  @override
  String get financeAmountInvalid => 'Inserisci un importo maggiore di zero';

  @override
  String get financeFieldDescription => 'Descrizione';

  @override
  String get financeFieldDescriptionHint => 'Per che cosa era?';

  @override
  String get financeFieldDay => 'Data';

  @override
  String get financeFieldStarred => 'Importante';

  @override
  String get financeFieldStarredDetail => 'Compare anche nella tua linea della vita';

  @override
  String get financeFromSubscription => 'Registrato da un abbonamento';

  @override
  String get financeDeleteTitle => 'Eliminare questo movimento?';

  @override
  String get financeDeleteMessage => 'Sparisce da tutti i totali.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Rinnovi ancora attesi questo mese: $amount';
  }

  @override
  String get entryPartAdd => 'Separa una parte';

  @override
  String get entryPartAddDetail => 'Per esempio il sapone tra la spesa';

  @override
  String get entryPartsTooMuch => 'Le parti superano l\'importo';

  @override
  String get entryReceipt => 'Scontrino';

  @override
  String get rulesTitle => 'Regole per le categorie';

  @override
  String get rulesIntro =>
      'I pagamenti della tua banca con queste parole ricevono la categoria da soli.';

  @override
  String get rulesNew => 'Nuova regola';

  @override
  String get rulesWords => 'Parole nel pagamento';

  @override
  String get rulesWordsHint => 'Per esempio il nome di un negozio';

  @override
  String get rangeAny => 'Qualsiasi data';

  @override
  String get rangeOwn => 'Scegli i giorni';

  @override
  String get rangeFirst => 'Primo giorno';

  @override
  String get rangeLast => 'Ultimo giorno';

  @override
  String get accountsTitle => 'Conti';

  @override
  String get accountsField => 'Conto';

  @override
  String get accountsNone => 'Nessun conto';

  @override
  String get accountsNew => 'Nuovo conto';

  @override
  String get accountsEdit => 'Modifica conto';

  @override
  String get accountsTotal => 'Tutti i conti insieme';

  @override
  String get accountsBalance => 'Saldo';

  @override
  String get accountsEmptyTitle => 'Dove si trova il tuo denaro';

  @override
  String get accountsEmptyMessage =>
      'Aggiungi conti bancari, carte e contanti per vedere quanto c\'è sopra.';

  @override
  String get accountsNameHint => 'Per esempio Conto corrente';

  @override
  String get accountsOpening => 'Quanto c\'era all\'inizio';

  @override
  String get accountsOpeningDetail => 'Prima del primo movimento che aggiungi in Vaelo.';

  @override
  String get accountsHas => 'Denaro';

  @override
  String get accountsOwes => 'Debito';

  @override
  String get accountsGone => 'Conto eliminato';

  @override
  String get accountsNoMoves => 'Qui compare ciò che esce da questo conto o vi entra.';

  @override
  String get accountsDeleteTitle => 'Eliminare questo conto?';

  @override
  String get accountsDeleteMessage =>
      'I suoi movimenti restano, ma non appartengono più a nessun conto.';

  @override
  String get transfersTitle => 'Trasferimenti';

  @override
  String get transferNew => 'Trasferisci denaro';

  @override
  String get transferEdit => 'Modifica trasferimento';

  @override
  String get transferFrom => 'Da';

  @override
  String get transferTo => 'A';

  @override
  String transferWay(String from, String to) {
    return 'Da $from a $to';
  }

  @override
  String transferFromName(String name) {
    return 'Da $name';
  }

  @override
  String transferToName(String name) {
    return 'A $name';
  }

  @override
  String get transferSame => 'Scegli due conti diversi';

  @override
  String get transferNote => 'Un trasferimento non conta né come entrata né come uscita.';

  @override
  String get transferDeleteTitle => 'Eliminare questo trasferimento?';

  @override
  String get statementTitle => 'Estratto conto';

  @override
  String get statementImport => 'Importa estratto conto';

  @override
  String get statementImportDetail =>
      'Aggiunge i pagamenti da un file della tua banca: CSV, OFX, QIF, CAMT o MT940';

  @override
  String get statementEmpty =>
      'Nessun pagamento trovato. Scegli un file CSV, OFX, QIF, CAMT o MT940 della tua banca.';

  @override
  String get statementNothing => 'Nessun pagamento con queste colonne';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagamenti nuovi',
      one: '$count pagamento nuovo',
      zero: 'Nessun pagamento nuovo',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagamenti sono già in Vaelo e vengono saltati.',
      one: '$count pagamento è già in Vaelo e viene saltato.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagamenti aggiunti',
      one: '$count pagamento aggiunto',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Colonne nel file';

  @override
  String statementColumn(String number) {
    return 'Colonna $number';
  }

  @override
  String get statementOrder => 'Ordine nella data';

  @override
  String get statementDayFirst => 'Giorno, poi mese';

  @override
  String get statementMonthFirst => 'Mese, poi giorno';

  @override
  String get statementIncome => 'Colonna a parte per le entrate';

  @override
  String get statementPlus => 'Importi senza segno meno';

  @override
  String get subsTitle => 'Abbonamenti';

  @override
  String get subsNew => 'Nuovo abbonamento';

  @override
  String get subsEdit => 'Modifica abbonamento';

  @override
  String get subsPerMonth => 'Al mese';

  @override
  String get subsPerYear => 'All\'anno';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count abbonamenti attivi',
      one: '$count abbonamento attivo',
      zero: 'Nessun abbonamento attivo',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Prossimo: $name, $day';
  }

  @override
  String get subsUpcoming => 'In arrivo';

  @override
  String get subsPaused => 'In pausa';

  @override
  String get subsOver => 'Concluso';

  @override
  String subsInstalment(String number, String total) {
    return '$number di $total';
  }

  @override
  String get subsEmptyTitle => 'Ancora nulla da rinnovare';

  @override
  String get subsEmptyMessage =>
      'Aggiungi ciò che paghi regolarmente. Ogni rinnovo viene registrato come uscita nel giorno previsto.';

  @override
  String get subsFieldName => 'Nome';

  @override
  String get subsFieldNameHint => 'Per esempio Musica in streaming';

  @override
  String get subsFieldCycle => 'Ciclo di pagamento';

  @override
  String get subsWeekly => 'Settimanale';

  @override
  String get subsMonthly => 'Mensile';

  @override
  String get subsQuarterly => 'Trimestrale';

  @override
  String get subsYearly => 'Annuale';

  @override
  String get subsPerWeekShort => '/ settimana';

  @override
  String get subsPerMonthShort => '/ mese';

  @override
  String get subsPerQuarterShort => '/ trimestre';

  @override
  String get subsPerYearShort => '/ anno';

  @override
  String get subsFieldStart => 'Primo pagamento';

  @override
  String get subsFieldStartDetail => 'I rinnovi prima di oggi non vengono registrati';

  @override
  String get subsFieldNote => 'Nota';

  @override
  String get subsFieldNoteHint => 'Piano, account o come disdire';

  @override
  String get subsReminderDay => 'Il giorno stesso';

  @override
  String get subsPause => 'Sospendi';

  @override
  String get subsResume => 'Riprendi';

  @override
  String get subsPausedToast => 'In pausa. Nessun rinnovo finché non lo riprendi.';

  @override
  String get subsResumedToast => 'Ripreso';

  @override
  String get subsDeleteTitle => 'Eliminare questo abbonamento?';

  @override
  String get subsDeleteMessage => 'I pagamenti già registrati restano nella cronologia.';

  @override
  String subsRenews(String day) {
    return 'Si rinnova: $day';
  }

  @override
  String get subsBookedOnce => 'I rinnovi si aggiungono da soli alle uscite, una volta sola.';

  @override
  String get subsIncome => 'Entrata regolare';

  @override
  String get subsIncomeNew => 'Nuova entrata regolare';

  @override
  String get subsIncomeEdit => 'Modifica entrata regolare';

  @override
  String subsIncomeNext(String day) {
    return 'Prossimo pagamento: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Eliminare questa entrata regolare?';

  @override
  String get calendarTitle => 'Calendario';

  @override
  String get calendarMonth => 'Mese';

  @override
  String get calendarWeek => 'Settimana';

  @override
  String get calendarDay => 'Giorno';

  @override
  String get calendarPreviousDay => 'Giorno precedente';

  @override
  String get calendarNextDay => 'Giorno successivo';

  @override
  String get calendarNewEvent => 'Nuovo evento';

  @override
  String get calendarEditEvent => 'Modifica evento';

  @override
  String get calendarToday => 'Vai a oggi';

  @override
  String get calendarEvents => 'Eventi';

  @override
  String get calendarFilterTasks => 'Attività';

  @override
  String get calendarFilterHabits => 'Abitudini';

  @override
  String get calendarFilterGoals => 'Obiettivi';

  @override
  String get calendarFilterMoney => 'Rinnovi';

  @override
  String get calendarNothing => 'Nulla in programma';

  @override
  String get calendarNothingMessage => 'Una giornata libera. Goditela o riempila.';

  @override
  String get calendarUpcoming => 'Prossimi eventi';

  @override
  String get calendarNoUpcoming => 'Nessun evento nei prossimi 60 giorni.';

  @override
  String get calendarFieldTitle => 'Titolo';

  @override
  String get calendarFieldTitleHint => 'Che cosa succede?';

  @override
  String get calendarFieldAllDay => 'Tutto il giorno';

  @override
  String get calendarFieldStarts => 'Inizio';

  @override
  String get calendarFieldEnds => 'Fine';

  @override
  String get calendarFieldLocation => 'Luogo';

  @override
  String get calendarFieldLocationHint => 'Dove?';

  @override
  String get calendarFieldNotes => 'Note';

  @override
  String get calendarFieldNotesHint => 'Cose da ricordare';

  @override
  String get calendarEndInvalid => 'La fine è prima dell\'inizio';

  @override
  String get calendarDeleteTitle => 'Eliminare questo evento?';

  @override
  String get calendarDeleteMessage => 'L\'evento e il suo promemoria vengono rimossi.';

  @override
  String get calendarGoalDue => 'Data dell\'obiettivo';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Tappa di $goal';
  }

  @override
  String get calendarHabitDone => 'Fatto';

  @override
  String get calendarRenewal => 'Rinnovo abbonamento';

  @override
  String get calendarPreviousWeek => 'Settimana precedente';

  @override
  String get calendarNextWeek => 'Settimana successiva';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi',
      one: '$count elemento',
      zero: 'nulla in programma',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'fino al $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Solo il $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return 'Dal $day in poi';
  }

  @override
  String get calendarDeleteAll => 'Tutte le date';

  @override
  String get calendarFieldUntil => 'Ripeti fino al';

  @override
  String get calendarSaveTitle => 'Che cosa vuoi cambiare?';

  @override
  String get focusTitle => 'Focus';

  @override
  String get focusToday => 'Focus di oggi';

  @override
  String focusGoalOf(String goal) {
    return 'obiettivo: $goal';
  }

  @override
  String get focusStart => 'Inizia';

  @override
  String get focusPhaseFocus => 'Focus';

  @override
  String get focusPhaseShortBreak => 'Pausa breve';

  @override
  String get focusPhaseLongBreak => 'Pausa lunga';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Giro $round di $rounds';
  }

  @override
  String get focusPause => 'Pausa';

  @override
  String get focusResume => 'Riprendi';

  @override
  String get focusFinish => 'Termina ora';

  @override
  String get focusSkipBreak => 'Salta la pausa';

  @override
  String get focusFinishTitle => 'Terminare questa sessione?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Il tempo dedicato finora viene conservato: $minutes.';
  }

  @override
  String get focusFinishShortMessage =>
      'È passato meno di un minuto, quindi non viene registrato nulla.';

  @override
  String get focusPausedState => 'In pausa';

  @override
  String get focusReturn => 'Apri sessione';

  @override
  String focusEndsAt(String time) {
    return 'Fine alle $time';
  }

  @override
  String focusSince(String time) {
    return 'Dalle $time';
  }

  @override
  String get focusPlanTitle => 'Ritmo';

  @override
  String get focusPlanEdit => 'Regola il ritmo';

  @override
  String get focusFieldLength => 'Focus';

  @override
  String get focusFieldShortBreak => 'Pausa breve';

  @override
  String get focusFieldLongBreak => 'Pausa lunga';

  @override
  String get focusFieldRounds => 'Giri prima della pausa lunga';

  @override
  String get focusFieldGoal => 'Obiettivo giornaliero';

  @override
  String get focusOpenEnded => 'Cronometro';

  @override
  String get focusOpenEndedDetail => 'Conta in avanti finché non hai finito';

  @override
  String get focusPresets => 'I tuoi ritmi';

  @override
  String get focusPresetName => 'Salva questo ritmo come…';

  @override
  String get focusAutoStart => 'Continua da solo';

  @override
  String get focusAutoStartDetail =>
      'Pause e giri si susseguono senza toccare nulla finché Vaelo è aperto';

  @override
  String get focusKeepAwake => 'Tieni acceso lo schermo';

  @override
  String get focusKeepAwakeDetail => 'Mentre il timer è in primo piano';

  @override
  String get focusTask => 'Stai lavorando a';

  @override
  String get focusTaskNone => 'Nulla di preciso';

  @override
  String get focusTaskPick => 'A che cosa lavorerai?';

  @override
  String get focusDoneTitle => 'Ben fatto';

  @override
  String focusDoneMessage(String time) {
    return '$time di attenzione piena.';
  }

  @override
  String get focusBreakDoneTitle => 'Va meglio?';

  @override
  String get focusBreakDoneMessage => 'La pausa è finita. Quando vuoi tu.';

  @override
  String get focusStartShortBreak => 'Inizia la pausa breve';

  @override
  String get focusStartLongBreak => 'Inizia la pausa lunga';

  @override
  String get focusStartNext => 'Inizia il prossimo giro';

  @override
  String get focusLeave => 'Basta per ora';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Questa settimana';

  @override
  String get focusGoalLine => 'Obiettivo';

  @override
  String get focusHistory => 'Cronologia sessioni';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessioni',
      one: '$count sessione',
      zero: 'Nessuna sessione',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Aggiungi una sessione';

  @override
  String get focusSessionEdit => 'Modifica sessione';

  @override
  String get focusSessionLength => 'Durata della concentrazione';

  @override
  String get focusSessionAhead => 'Questa sessione finirebbe nel futuro';

  @override
  String get focusAverage => 'Media per giorno attivo';

  @override
  String get focusBestDay => 'Giorno migliore';

  @override
  String get focusSessionFull => 'Completa';

  @override
  String get focusSessionPart => 'Terminata prima';

  @override
  String get focusDeleteTitle => 'Eliminare questa sessione?';

  @override
  String get focusDeleteMessage => 'Il suo tempo e i suoi XP vengono rimossi.';

  @override
  String get focusEmptyTitle => 'Spazio per pensare';

  @override
  String get focusEmptyMessage =>
      'Scegli una cosa, avvia il timer e lascia che il resto aspetti.';

  @override
  String get focusExactTitle => 'Fai suonare il timer in orario';

  @override
  String get focusExactMessage =>
      'Android può ritardare il segnale finale se Vaelo non ha il permesso di impostare sveglie esatte.';

  @override
  String get focusExactAllow => 'Consenti';

  @override
  String get focusMinimize => 'Riduci';

  @override
  String get journalTitle => 'Diario';

  @override
  String get journalToday => 'Com\'è andata oggi?';

  @override
  String get journalWrite => 'Scrivi la pagina di oggi';

  @override
  String get journalContinue => 'Continua la pagina di oggi';

  @override
  String get journalSearch => 'Cerca nelle tue pagine';

  @override
  String get journalMoodQuestion => 'Come ti senti?';

  @override
  String get journalMoodRough => 'Male';

  @override
  String get journalMoodLow => 'Giù';

  @override
  String get journalMoodSteady => 'Stabile';

  @override
  String get journalMoodGood => 'Bene';

  @override
  String get journalMoodRadiant => 'Alla grande';

  @override
  String get journalHighlight => 'Il momento più bello del giorno';

  @override
  String get journalHighlightHint => 'Conta anche una piccola cosa';

  @override
  String get journalRating => 'Com\'è andata la giornata nel complesso?';

  @override
  String journalRatingValue(String rating) {
    return '$rating su 10';
  }

  @override
  String get journalQuestions => 'Tre domande';

  @override
  String get journalOwnQuestions => 'Le tue domande';

  @override
  String get journalOwnIntro => 'Il diario le fa ogni giorno.';

  @override
  String get journalQuestionNew => 'Nuova domanda';

  @override
  String get journalQuestionEdit => 'Modifica domanda';

  @override
  String get journalQuestionHint => 'Per esempio: che cosa mi ha fatto ridere?';

  @override
  String get journalQuestionDrop => 'Non chiedere più';

  @override
  String get journalQuestionsAside => 'Non più chieste';

  @override
  String get journalQuestionAgain => 'Chiedi di nuovo';

  @override
  String get journalVaeloQuestions => 'Domande di Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Tre al giorno, sempre diverse';

  @override
  String get journalAnswerHint => 'La tua risposta';

  @override
  String get journalReflection => 'C\'è altro che hai in mente?';

  @override
  String get journalReflectionHint => 'Scrivi liberamente. Resta sul tuo dispositivo.';

  @override
  String get journalPromptGrateful => 'Per che cosa provi gratitudine oggi?';

  @override
  String get journalPromptLearned => 'Che cosa hai imparato oggi?';

  @override
  String get journalPromptProud => 'Di che cosa vai fiero oggi?';

  @override
  String get journalPromptChallenge => 'Che cosa è stato difficile, e come l\'hai affrontato?';

  @override
  String get journalPromptEnergy => 'Che cosa ti ha dato energia, e che cosa te l\'ha tolta?';

  @override
  String get journalPromptKindness => 'Chi è stato gentile con te, o chi hai aiutato?';

  @override
  String get journalPromptDifferently => 'Che cosa faresti diversamente?';

  @override
  String get journalPromptLookingForward => 'Che cosa non vedi l\'ora di vivere?';

  @override
  String get journalPromptLetGo => 'Che cosa puoi lasciare andare stasera?';

  @override
  String get journalEmptyTitle => 'La tua storia inizia qui';

  @override
  String get journalEmptyMessage =>
      'Poche righe sincere al giorno. Cifrate, e solo su questo dispositivo.';

  @override
  String get journalEntries => 'Pagine';

  @override
  String get journalMonthEmpty => 'Nessuna pagina in questo mese.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni di fila',
      one: '$days giorno di fila',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Eliminare questa pagina?';

  @override
  String get journalNoWords => 'Solo umore';

  @override
  String get journalPrivate => 'Privato. Non lascia mai questo dispositivo.';

  @override
  String get journalFuture => 'Questo giorno non è ancora arrivato.';

  @override
  String get reviewTitle => 'Riepilogo settimanale';

  @override
  String get reviewScore => 'Punteggio della settimana';

  @override
  String reviewScoreUp(String points) {
    return '$points punti in più della settimana prima';
  }

  @override
  String reviewScoreDown(String points) {
    return '$points punti in meno della settimana prima';
  }

  @override
  String get reviewScoreSame => 'Uguale alla settimana prima';

  @override
  String get reviewScoreNone =>
      'Ancora pochi dati. Il punteggio compare quando pianifichi, registri o ti concentri.';

  @override
  String get reviewCompleted => 'Completate';

  @override
  String get reviewPostponed => 'Rimandate';

  @override
  String get reviewHabitRate => 'Abitudini mantenute';

  @override
  String get reviewFocusTime => 'Tempo di focus';

  @override
  String get reviewCompletedTasks => 'Che cosa hai portato a termine';

  @override
  String get reviewPostponedTasks => 'Che cosa è stato rimandato';

  @override
  String get reviewNoCompleted => 'Nessuna attività finita questa settimana.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'e altri $count',
      one: 'e un altro',
    );
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Abitudini';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done su $expected';
  }

  @override
  String get reviewGoals => 'Obiettivi in movimento';

  @override
  String reviewGoalChange(String before, String after) {
    return 'Da $before a $after';
  }

  @override
  String get reviewNoGoals => 'Nessun obiettivo si è mosso questa settimana.';

  @override
  String get reviewMoney => 'Denaro';

  @override
  String get reviewMoneyNet => 'Rimanente';

  @override
  String get reviewMood => 'Umore medio';

  @override
  String get reviewNotes => 'Le tue note';

  @override
  String get reviewWins => 'Che cosa è andato bene?';

  @override
  String get reviewWinsHint => 'Vittorie, grandi e piccole';

  @override
  String get reviewLessons => 'Che cosa porti con te?';

  @override
  String get reviewLessonsHint => 'Qualcosa da tenere, cambiare o smettere';

  @override
  String get reviewIntentions => 'Intenzioni di questa settimana';

  @override
  String get reviewNextIntentions => 'Imposta per la prossima settimana';

  @override
  String get reviewIntentionHint => 'Una cosa che conta';

  @override
  String get reviewIntentionRemove => 'Rimuovi intenzione';

  @override
  String get reviewIntention => 'Intenzione';

  @override
  String get reviewNoIntentions => 'Nulla di impostato per questa settimana.';

  @override
  String get achTitle => 'Traguardi';

  @override
  String achLevel(String level) {
    return 'Livello $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP al livello $level';
  }

  @override
  String get achBadges => 'Distintivi';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked su $total';
  }

  @override
  String get achGroupTasks => 'Cose portate a termine';

  @override
  String get achGroupHabits => 'Abitudini';

  @override
  String get achGroupFocus => 'Focus';

  @override
  String get achGroupGoals => 'Obiettivi';

  @override
  String get achGroupReflection => 'Riflessione';

  @override
  String get achGroupConsistency => 'Costanza';

  @override
  String achProgress(String value, String target) {
    return '$value su $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Ottenuto: $day';
  }

  @override
  String get achLocked => 'Non ancora ottenuto';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Mondi di colore';

  @override
  String get achRewardsMessage => 'I nuovi livelli sbloccano nuovi colori per tutta l\'app.';

  @override
  String achRewardLocked(String level) {
    return 'Dal livello $level';
  }

  @override
  String get achRewardApplied => 'In uso';

  @override
  String get achHistory => 'Cronologia XP';

  @override
  String get achHistoryEmpty => 'Gli XP compaiono qui appena finisci qualcosa.';

  @override
  String get achXpWeek => 'XP degli ultimi 7 giorni';

  @override
  String get achSourceTask => 'Attività completata';

  @override
  String get achSourceHabit => 'Abitudine mantenuta';

  @override
  String get achSourceFocus => 'Sessione di focus';

  @override
  String get achSourceGoal => 'Obiettivo raggiunto';

  @override
  String get achSourceMilestone => 'Tappa raggiunta';

  @override
  String get achSourceJournal => 'Pagina di diario';

  @override
  String get achSourceReview => 'Riepilogo settimanale';

  @override
  String get achSourceAchievement => 'Distintivo ottenuto';

  @override
  String get achUnlockedTitle => 'Distintivo ottenuto';

  @override
  String achLevelUpTitle(String level) {
    return 'Livello $level';
  }

  @override
  String get achLevelUpMessage => 'Il tuo lavoro costante si vede.';

  @override
  String achLevelUpReward(String name) {
    return '$name è ora disponibile in Mondi di colore.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count distintivi ottenuti',
      one: '$count distintivo ottenuto',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Quanta strada. Li trovi tutti in Traguardi.';

  @override
  String get achContinue => 'Continua';

  @override
  String get achView => 'Vedi tutti';

  @override
  String get auraDawn => 'Alba';

  @override
  String get auraTide => 'Marea';

  @override
  String get auraPolar => 'Polare';

  @override
  String get auraRosewood => 'Palissandro';

  @override
  String get auraMeadow => 'Prato';

  @override
  String get auraTwilight => 'Crepuscolo';

  @override
  String get auraSolar => 'Solare';

  @override
  String get badgeFirstStep => 'Primo passo';

  @override
  String get badgeFirstStepInfo => 'Completa la tua prima attività';

  @override
  String get badgeSteadyHands => 'Mani salde';

  @override
  String get badgeSteadyHandsInfo => 'Completa 25 attività';

  @override
  String get badgeCentury => 'Centinaio';

  @override
  String get badgeCenturyInfo => 'Completa 100 attività';

  @override
  String get badgeUnstoppable => 'Inarrestabile';

  @override
  String get badgeUnstoppableInfo => 'Completa 500 attività';

  @override
  String get badgeEyeOnTheBall => 'Occhio al bersaglio';

  @override
  String get badgeEyeOnTheBallInfo => 'Completa 20 attività ad alta priorità';

  @override
  String get badgeThreeInARow => 'Tre di fila';

  @override
  String get badgeThreeInARowInfo => 'Completa un\'attività per 3 giorni di fila';

  @override
  String get badgeWeekOfWins => 'Settimana di vittorie';

  @override
  String get badgeWeekOfWinsInfo => 'Completa un\'attività per 7 giorni di fila';

  @override
  String get badgeMonthOfWins => 'Mese di vittorie';

  @override
  String get badgeMonthOfWinsInfo => 'Completa un\'attività per 30 giorni di fila';

  @override
  String get badgeSeedPlanted => 'Seme piantato';

  @override
  String get badgeSeedPlantedInfo => 'Spunta un\'abitudine per la prima volta';

  @override
  String get badgeWeekStreak => 'Ritmo';

  @override
  String get badgeWeekStreakInfo => 'Raggiungi una serie di 7 con un\'abitudine';

  @override
  String get badgeTakingRoot => 'Mettere radici';

  @override
  String get badgeTakingRootInfo => 'Raggiungi una serie di 21 con un\'abitudine';

  @override
  String get badgeSecondNature => 'Seconda natura';

  @override
  String get badgeSecondNatureInfo => 'Raggiungi una serie di 66 con un\'abitudine';

  @override
  String get badgeHundredCheckIns => 'Cento volte';

  @override
  String get badgeHundredCheckInsInfo => 'Spunta le abitudini 100 volte';

  @override
  String get badgeDeepBreath => 'Respiro profondo';

  @override
  String get badgeDeepBreathInfo => 'Finisci la tua prima sessione di focus';

  @override
  String get badgeInTheZone => 'Nel flusso';

  @override
  String get badgeInTheZoneInfo => 'Concentrati per 2 ore in un giorno';

  @override
  String get badgeTenHours => 'Dieci ore in profondità';

  @override
  String get badgeTenHoursInfo => 'Concentrati per 10 ore in totale';

  @override
  String get badgeFiftyHours => 'Maestria del silenzio';

  @override
  String get badgeFiftyHoursInfo => 'Concentrati per 50 ore in totale';

  @override
  String get badgeFirstMilestone => 'Sulla mappa';

  @override
  String get badgeFirstMilestoneInfo => 'Raggiungi la tua prima tappa';

  @override
  String get badgeSummit => 'Vetta';

  @override
  String get badgeSummitInfo => 'Completa un obiettivo';

  @override
  String get badgeMountainRange => 'Catena montuosa';

  @override
  String get badgeMountainRangeInfo => 'Completa 5 obiettivi';

  @override
  String get badgeDearDiary => 'Caro diario';

  @override
  String get badgeDearDiaryInfo => 'Scrivi la tua prima pagina di diario';

  @override
  String get badgeHonestWeek => 'Settimana sincera';

  @override
  String get badgeHonestWeekInfo => 'Scrivi nel diario per 7 giorni di fila';

  @override
  String get badgePenInHand => 'Penna in mano';

  @override
  String get badgePenInHandInfo => 'Scrivi 25 note';

  @override
  String get badgeLookingBack => 'Sguardo indietro';

  @override
  String get badgeLookingBackInfo => 'Scrivi il tuo primo riepilogo settimanale';

  @override
  String get badgeFourSundays => 'Quattro domeniche';

  @override
  String get badgeFourSundaysInfo => 'Scrivi 4 riepiloghi settimanali';

  @override
  String get badgeLevelFive => 'In ascesa';

  @override
  String get badgeLevelFiveInfo => 'Raggiungi il livello 5';

  @override
  String get badgeLevelTen => 'Pieno mezzogiorno';

  @override
  String get badgeLevelTenInfo => 'Raggiungi il livello 10';

  @override
  String get badgeSaveTheDate => 'Segnato in agenda';

  @override
  String get badgeSaveTheDateInfo => 'Aggiungi il primo evento al calendario';

  @override
  String get badgeWellPlanned => 'Ben organizzato';

  @override
  String get badgeWellPlannedInfo => 'Aggiungi 25 eventi al calendario';

  @override
  String get badgeEveryCoin => 'Ogni centesimo conta';

  @override
  String get badgeEveryCoinInfo => 'Registra la tua prima entrata o uscita';

  @override
  String get badgeClearView => 'Conti chiari';

  @override
  String get badgeClearViewInfo => 'Registra entrate o uscite in 30 giorni diversi';

  @override
  String get badgeInThePlus => 'In attivo';

  @override
  String get badgeInThePlusInfo => 'Chiudi un mese con più entrate che uscite';

  @override
  String get timelineTitle => 'Linea della vita';

  @override
  String get timelineTasks => 'Attività';

  @override
  String get timelineHabits => 'Abitudini';

  @override
  String get timelineGoals => 'Obiettivi';

  @override
  String get timelineFocus => 'Focus';

  @override
  String get timelineJournal => 'Diario';

  @override
  String get timelineNotes => 'Note';

  @override
  String get timelineMoney => 'Denaro';

  @override
  String get timelineBadges => 'Distintivi';

  @override
  String get timelineTaskDone => 'Attività completata';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Raggiunta una serie di $days giorni',
      one: 'Raggiunta una serie di $days giorno',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Tappa raggiunta';

  @override
  String get timelineGoal => 'Obiettivo raggiunto';

  @override
  String timelineFocused(String time) {
    return 'Focus per $time';
  }

  @override
  String get timelineJournalWritten => 'Pagina di diario scritta';

  @override
  String get timelineNoteWritten => 'Nota scritta';

  @override
  String get timelineEvent => 'Evento';

  @override
  String get timelineReview => 'Sguardo a una settimana';

  @override
  String timelineMoneyIn(String amount) {
    return 'Ricevuti $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Spesi $amount';
  }

  @override
  String get timelineBadge => 'Distintivo ottenuto';

  @override
  String get timelineEmptyTitle => 'La tua linea inizia oggi';

  @override
  String get timelineEmptyMessage => 'Attività finite, serie, note e tappe si raccolgono qui.';

  @override
  String get timelineAllTime => 'Sempre';

  @override
  String get statsTitle => 'Statistiche';

  @override
  String get statsDay => 'Giorno';

  @override
  String get statsWeek => 'Settimana';

  @override
  String get statsMonth => 'Mese';

  @override
  String get statsYear => 'Anno';

  @override
  String statsYearTitle(String year) {
    return 'Il tuo $year';
  }

  @override
  String get statsYearBest => 'Mese più forte';

  @override
  String get statsYearHabit => 'Abitudine più costante';

  @override
  String get statsScore => 'Produttività';

  @override
  String get statsScoreInfo => 'Come funziona il punteggio';

  @override
  String get statsScoreExplain =>
      'Il punteggio pesa le attività completate (40), le abitudini mantenute (30), il focus rispetto al tuo obiettivo (20) e i giorni di diario (10). Le aree che non usi restano fuori, quindi non lo abbassano mai.';

  @override
  String get statsNoData => 'Nulla di registrato in questo periodo';

  @override
  String get statsNoDataMessage =>
      'Pianifica un\'attività, spunta un\'abitudine o concentrati per un po\'.';

  @override
  String get statsGrowth => 'Crescita nel tempo';

  @override
  String get statsTasks => 'Attività';

  @override
  String get statsTaskRate => 'Tasso di completamento';

  @override
  String get statsTasksDone => 'Completate al giorno';

  @override
  String get statsTasksDoneMonth => 'Completate al mese';

  @override
  String statsDoneOf(String done, String total) {
    return '$done su $total fatte';
  }

  @override
  String get statsHabits => 'Abitudini';

  @override
  String get statsHabitRate => 'Tasso di successo';

  @override
  String statsHabitDone(String done, String expected) {
    return '$done su $expected mantenute';
  }

  @override
  String get statsFocus => 'Focus';

  @override
  String get statsFocusPerDay => 'Focus al giorno';

  @override
  String get statsFocusPerMonth => 'Focus al mese';

  @override
  String get statsGoals => 'Progressi degli obiettivi';

  @override
  String get statsMoney => 'Denaro';

  @override
  String get statsMoneyPerDay => 'Spesa al giorno';

  @override
  String get statsMood => 'Umore';

  @override
  String get statsPrevious => 'Periodo precedente';

  @override
  String get statsNext => 'Periodo successivo';

  @override
  String statsPoints(String points) {
    return '$points pt';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points rispetto al periodo precedente';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points rispetto al periodo precedente';
  }

  @override
  String get statsVersusSame => 'Nessun cambiamento rispetto al periodo precedente';

  @override
  String get dashMorning => 'Buongiorno';

  @override
  String get dashAfternoon => 'Buon pomeriggio';

  @override
  String get dashEvening => 'Buonasera';

  @override
  String get dashNight => 'Buonanotte';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'della giornata fatto';

  @override
  String get dashNothingPlanned => 'Ancora nulla in programma';

  @override
  String get dashClear => 'Per oggi è tutto fatto';

  @override
  String get dashArcLabel => 'Progressi di oggi';

  @override
  String get dashAgenda => 'Tra poco';

  @override
  String get dashAgendaEmpty => 'La giornata è aperta. Aggiungi ciò che conta di più.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count priorità');
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'In arrivo';

  @override
  String get dashOverdue => 'In ritardo';

  @override
  String get dashOverdueMove => 'Sposta tutto a oggi';

  @override
  String get dashOverdueMoved => 'Spostato a oggi';

  @override
  String get dashHabits => 'Abitudini';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done su $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ieri sono saltate $count abitudini',
      one: 'Ieri è saltata $count abitudine',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Inizia con una piccola abitudine.';

  @override
  String get dashGoals => 'Obiettivi';

  @override
  String get dashGoalsEmpty => 'Che cosa vorresti raggiungere?';

  @override
  String get dashFocus => 'Focus di oggi';

  @override
  String get dashFocusStart => 'Inizia';

  @override
  String get dashMoney => 'Denaro questo mese';

  @override
  String dashMoneySpent(String month) {
    return 'spesi a $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Registra la prima spesa di $month.';
  }

  @override
  String get dashMood => 'Come stai?';

  @override
  String get dashReviewReady => 'Il tuo riepilogo settimanale è pronto';

  @override
  String get dashReviewReadyMessage =>
      'Guarda com\'è andata la settimana e prepara la prossima.';

  @override
  String get dashIntentions => 'Intenzioni della settimana';

  @override
  String get dashIntentionsEmpty => 'Scegli che cosa conta questa settimana.';

  @override
  String get dashSpark => 'Un pensiero per oggi';

  @override
  String get dashMemories => 'In questo giorno';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesi fa',
      one: '1 mese fa',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anni fa',
      one: '1 anno fa',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Personalizza Oggi';

  @override
  String get dashCustomizeMessage => 'Trascina per riordinare. Disattiva ciò che non ti serve.';

  @override
  String get dashQuickTask => 'Attività';

  @override
  String get dashQuickHabit => 'Abitudine';

  @override
  String get dashQuickGoal => 'Obiettivo';

  @override
  String get dashQuickNote => 'Nota';

  @override
  String get dashQuickExpense => 'Uscita';

  @override
  String get dashQuickIncome => 'Entrata';

  @override
  String get dashQuickEvent => 'Evento';

  @override
  String get dashQuickFocus => 'Focus';

  @override
  String get dashQuickJournal => 'Diario';

  @override
  String get dashCreateTitle => 'Che cosa hai in mente?';

  @override
  String get shareTitle => 'Che cosa deve diventare?';

  @override
  String get shareUnknown => 'Vaelo non può aprire questo file.';

  @override
  String get spark1 => 'Una cosa finita ne batte cinque iniziate.';

  @override
  String get spark2 => 'Piccoli passi, fatti ogni giorno, diventano distanza.';

  @override
  String get spark3 => 'Comincia prima di sentirti pronto.';

  @override
  String get spark4 => 'Il riposo fa parte del lavoro, non lo interrompe.';

  @override
  String get spark5 => 'Fai la cosa difficile finché il giorno è giovane.';

  @override
  String get spark6 => 'Ciò che ripeti è ciò che diventi.';

  @override
  String get spark7 => 'Lascia nella giornata un po\' di posto alla fortuna.';

  @override
  String get spark8 =>
      'Il progresso ama la compagnia. Lega un\'abitudine a qualcosa che fai già.';

  @override
  String get spark9 => 'Un piano chiaro è una forma di calma.';

  @override
  String get spark10 => 'Non devi fare tutto. Devi fare la prossima cosa.';

  @override
  String get spark11 => 'L\'attenzione è il dono più raro. Dalla a una cosa sola.';

  @override
  String get spark12 => 'Ieri è una lezione, non una condanna.';

  @override
  String get spark13 => 'Rendi facile iniziare e difficile saltare.';

  @override
  String get spark14 => 'Di\' no una volta, e dirai sì a qualcosa di meglio.';

  @override
  String get spark15 => 'Piano è fluido, e ciò che è fluido arriva.';

  @override
  String get spark16 => 'Festeggia i giorni normali. Reggono tutti gli altri.';

  @override
  String get spark17 => 'Se bastano due minuti, che siano due minuti adesso.';

  @override
  String get spark18 => 'Il sole sorge in silenzio. Anche il buon lavoro.';

  @override
  String get spark19 => 'Finisci la giornata e lasciala andare.';

  @override
  String get spark20 => 'La curiosità ti porterà più lontano della pressione.';

  @override
  String get spark21 => 'Scrivilo, e la mente potrà lasciarlo andare.';

  @override
  String get hubTitle => 'Spazi';

  @override
  String get hubPlan => 'Pianifica';

  @override
  String get hubReflect => 'Rifletti';

  @override
  String get hubGrow => 'Cresci';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventi oggi',
      one: '$count evento oggi',
      zero: 'Nessun evento oggi',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obiettivi attivi',
      one: '$count obiettivo attivo',
      zero: 'Nessun obiettivo attivo',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count note',
      one: '$count nota',
      zero: 'Ancora nessuna nota',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '$amount spesi questo mese';
  }

  @override
  String hubFocus(String time) {
    return '$time oggi';
  }

  @override
  String get hubFocusRunning => 'Sessione in corso';

  @override
  String get hubJournalToday => 'Scritto oggi';

  @override
  String get hubJournalOpen => 'Oggi ancora nulla';

  @override
  String hubReview(String day) {
    return 'Settimana del $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Livello $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Dal $date';
  }

  @override
  String get hubStatistics => 'Rapporti e crescita';

  @override
  String get hubSettings => 'Aspetto, promemoria, backup';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsName => 'Il tuo nome';

  @override
  String get settingsNameHint => 'Come ti saluta Vaelo';

  @override
  String get settingsNameNone => 'Non impostato';

  @override
  String get settingsAppearance => 'Aspetto';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeLight => 'Chiaro';

  @override
  String get settingsThemeDark => 'Scuro';

  @override
  String get settingsPureBlack => 'Nero puro';

  @override
  String get settingsPureBlackDetail => 'Risparmia energia sugli schermi OLED';

  @override
  String get settingsReducedEffects => 'Riduci gli effetti';

  @override
  String get settingsReducedEffectsDetail =>
      'Meno sfocatura e movimento, più fluido sui telefoni meno recenti';

  @override
  String get settingsCelebrations => 'Festeggiamenti';

  @override
  String get settingsCelebrationsDetail =>
      'Mostra un messaggio per ogni nuovo livello e distintivo';

  @override
  String get settingsRegion => 'Lingua e regione';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsLanguageName => 'Italiano';

  @override
  String get settingsLanguageSystem => 'Come il dispositivo';

  @override
  String get settingsCurrency => 'Valuta';

  @override
  String get settingsCurrencyDetail => 'Cambia il simbolo, gli importi restano uguali';

  @override
  String get settingsOrganize => 'Organizza';

  @override
  String get settingsNotifications => 'Notifiche';

  @override
  String get settingsNotificationsOn => 'Attive';

  @override
  String get settingsNotificationsOff => 'Disattivate';

  @override
  String get settingsData => 'Dati e backup';

  @override
  String get settingsAbout => 'Informazioni su Vaelo';

  @override
  String get settingsMore => 'Altro';

  @override
  String get settingsFirstWeekday => 'La settimana inizia di';

  @override
  String get settingsDayHours => 'La mia giornata';

  @override
  String get settingsDayHoursDetail =>
      'L\'arco nella pagina Oggi va dal primo al secondo orario.';

  @override
  String get settingsSwipeRight => 'Scorri le attività a destra';

  @override
  String get settingsSwipeLeft => 'Scorri le attività a sinistra';

  @override
  String get settingsDayStart => 'La mia giornata inizia alle';

  @override
  String get settingsDayEnd => 'La mia giornata finisce alle';

  @override
  String get settingsLock => 'Blocco app';

  @override
  String get settingsLockDetail => 'Si apre con l\'impronta, il volto o il PIN del telefono';

  @override
  String get settingsLockMissing => 'Imposta prima un blocco schermo sul telefono.';

  @override
  String get settingsLockAfter => 'Blocca dopo';

  @override
  String get settingsHideButtons => 'Promemoria senza pulsanti';

  @override
  String get settingsHideButtonsDetail =>
      'Chi non apre l\'app non può completare né rimandare nulla.';

  @override
  String get settingsLockAtOnce => 'Subito';

  @override
  String get settingsHide => 'Nascondi nelle app recenti';

  @override
  String get settingsHideDetail =>
      'Lì appare una scheda vuota. Su Android 12 e versioni precedenti blocca anche gli screenshot.';

  @override
  String get settingsHideTitles => 'Nascondi i titoli in promemoria e widget';

  @override
  String get settingsHideTitlesDetail => 'Dicono solo che c\'è qualcosa da fare, non cosa.';

  @override
  String get settingsPromise => 'Come sono protetti i tuoi dati';

  @override
  String get notifTitle => 'Notifiche';

  @override
  String get notifBlockedTitle => 'Le notifiche sono disattivate';

  @override
  String get notifBlockedMessage => 'Al momento Android non permette a Vaelo di avvisarti.';

  @override
  String get notifAllow => 'Consenti';

  @override
  String get notifTopics => 'Avvisami di';

  @override
  String get notifTopicTasks => 'Attività';

  @override
  String get notifTopicHabits => 'Abitudini';

  @override
  String get notifTopicEvents => 'Eventi';

  @override
  String get notifTopicSubscriptions => 'Rinnovi degli abbonamenti';

  @override
  String get notifTopicFocus => 'Sessioni di focus e pause';

  @override
  String get notifTopicBudgets => 'Budget quasi esauriti';

  @override
  String get notifTopicGoals => 'Obiettivi e tappe';

  @override
  String get notifSummary => 'Panoramica del giorno';

  @override
  String get notifSummaryDetail => 'Che cosa è previsto, ogni giorno a quest\'ora';

  @override
  String get notifSnooze => 'Durata del rinvio';

  @override
  String get notifSnoozeDetail => 'Quando rimandi un promemoria';

  @override
  String get notifAllDay => 'Ora per gli elementi di tutto il giorno';

  @override
  String get notifAllDayDetail => 'Attività ed eventi senza orario, e rinnovi';

  @override
  String get notifExact => 'Orario esatto';

  @override
  String get notifExactOn => 'I promemoria suonano al minuto';

  @override
  String get notifExactOff => 'Android può ritardare i promemoria di qualche minuto';

  @override
  String get notifLocal =>
      'Ogni promemoria viene creato su questo dispositivo. Nulla viene inviato su Internet.';

  @override
  String get notifJournalDetail => 'Ogni giorno, a meno che tu non abbia già scritto';

  @override
  String get notifReviewDetail => 'L\'ultimo giorno della settimana';

  @override
  String get notifBackupDetail => '30 giorni dopo l\'ultimo';

  @override
  String get dataTitle => 'Dati e backup';

  @override
  String get dataBackup => 'Backup';

  @override
  String get dataBackupCreate => 'Crea backup';

  @override
  String get dataBackupPlain => 'Senza password, chiunque abbia il file può leggerlo.';

  @override
  String get dataBackupSaved => 'Backup salvato';

  @override
  String get dataRestore => 'Ripristina backup';

  @override
  String get dataRestoreDetail => 'Sostituisce ciò che c\'è su questo dispositivo';

  @override
  String get dataRestoreParts => 'Che cosa vuoi recuperare?';

  @override
  String get dataRestoreTitle => 'Ripristinare questo backup?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Backup del $date ($rows). Tutto ciò che è ora in Vaelo viene sostituito.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Quello che il backup del $date ha per queste parti sostituisce ciò che c\'è ora: $parts. Tutto il resto resta com\'è.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voci',
      one: '$count voce',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Ripristina';

  @override
  String get dataRestored => 'Backup ripristinato';

  @override
  String get dataExport => 'Esporta';

  @override
  String get dataExportDetail => 'File CSV per fogli di calcolo';

  @override
  String get dataExportTasks => 'Attività';

  @override
  String get dataExportHabits => 'Registro delle abitudini';

  @override
  String get dataExportMoney => 'Movimenti di denaro';

  @override
  String get dataExportFocus => 'Sessioni di focus';

  @override
  String get dataExportSaved => 'File salvato';

  @override
  String get dataExportPages => 'File PDF o di testo';

  @override
  String get dataExportNotesPhotos =>
      'Senza foto. Una singola nota si può salvare insieme alle sue foto.';

  @override
  String get exportFormat => 'Salva come';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Bello su carta e su ogni schermo';

  @override
  String get exportText => 'File di testo';

  @override
  String get exportTextDetail => 'Solo le parole, si apre ovunque';

  @override
  String get exportNothing => 'Non c\'è ancora nulla da salvare.';

  @override
  String get calendarFileExport => 'Esporta calendario';

  @override
  String get calendarFileExportDetail =>
      'Eventi e attività aperte per altre app di calendario (.ics)';

  @override
  String get calendarFileImport => 'Importa calendario';

  @override
  String get calendarFileImportDetail => 'Aggiunge gli eventi e le attività di un file .ics';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aggiungere $count voci?',
      one: 'Aggiungere $count voce?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Quello che è già in Vaelo resta com\'è.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voci ci sono già e vengono saltate.',
      one: '$count voce c\'è già e viene saltata.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count voci si ripetono in un modo che Vaelo non conosce. Vengono aggiunte solo le prime date.',
      one:
          '$count voce si ripete in un modo che Vaelo non conosce. Viene aggiunta solo la prima data.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voci aggiunte',
      one: '$count voce aggiunta',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'In questo file non c\'è nulla di nuovo.';

  @override
  String get calendarFileError => 'Questo file non è un calendario.';

  @override
  String get dataReset => 'Ricomincia da capo';

  @override
  String get dataResetAction => 'Elimina tutti i dati';

  @override
  String get dataResetDetail => 'Cancella ogni attività, nota, movimento e impostazione';

  @override
  String get dataResetTitle => 'Eliminare tutto?';

  @override
  String get dataResetMessage =>
      'Tutti i dati di Vaelo vengono rimossi per sempre da questo dispositivo. Crea prima un backup se potresti averne bisogno.';

  @override
  String get dataResetAgainTitle => 'Confermi?';

  @override
  String get dataResetAgainMessage => 'Questo è l\'ultimo passo. Non si può annullare.';

  @override
  String get dataResetConfirm => 'Elimina tutto';

  @override
  String get dataErrorNotJson => 'Questo file non è un backup di Vaelo.';

  @override
  String get dataErrorNewer =>
      'Questo backup viene da una versione più recente di Vaelo. Aggiorna prima l\'app.';

  @override
  String get dataErrorCorrupted =>
      'Questo backup è danneggiato. I tuoi dati attuali non sono cambiati.';

  @override
  String get dataErrorSave => 'Non è stato possibile salvare il file.';

  @override
  String get dataErrorRead => 'Non è stato possibile leggere il file.';

  @override
  String get dataErrorPassword => 'Questa password non apre il backup.';

  @override
  String get dataErrorTooLarge => 'Questo file è troppo grande per Vaelo.';

  @override
  String get passwordField => 'Password';

  @override
  String get passwordRepeat => 'Ripeti la password';

  @override
  String get passwordShow => 'Mostra password';

  @override
  String get passwordHide => 'Nascondi password';

  @override
  String passwordShort(int count) {
    return 'Usa almeno $count caratteri';
  }

  @override
  String get passwordDiffers => 'Le due password sono diverse';

  @override
  String get dataBackupWithPassword => 'Salva con password';

  @override
  String get dataBackupWithout => 'Salva senza password';

  @override
  String get dataBackupPasswordNote =>
      'Il backup si apre solo con questa password. Nessuno può recuperarla, quindi conservala in un posto sicuro.';

  @override
  String get dataBackupNone => 'Ancora nessun backup';

  @override
  String dataBackupLast(String date) {
    return 'Ultimo backup: $date';
  }

  @override
  String get autoBackup => 'Backup automatico';

  @override
  String get autoBackupOff => 'Salva ogni giorno una copia in una cartella a tua scelta';

  @override
  String autoBackupOn(String folder) {
    return 'Ogni giorno in “$folder”. Restano le copie degli ultimi giorni, settimane e mesi.';
  }

  @override
  String get autoBackupFailed => 'Non è stato possibile salvare l\'ultima copia';

  @override
  String get autoBackupNow => 'Salva una copia adesso';

  @override
  String get autoBackupChange => 'Cambia cartella o password';

  @override
  String get autoBackupStop => 'Disattiva';

  @override
  String get autoBackupStarted => 'Il backup automatico è attivo';

  @override
  String get autoBackupFolderError =>
      'Vaelo non può salvare nulla in questa cartella. Scegline un\'altra.';

  @override
  String get autoBackupToast =>
      'Non è stato possibile salvare il backup automatico. Controlla la cartella.';

  @override
  String get autoBackupLost => 'Il backup automatico si è fermato. Configuralo di nuovo.';

  @override
  String get dataPasswordTitle => 'Questo backup ha una password';

  @override
  String get dataPasswordOpen => 'Apri';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Puoi annullare per $days giorni.';
  }

  @override
  String get dataUndoRestore => 'Annulla l\'ultimo ripristino';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Ripristinato: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Ciò che era in Vaelo prima del ripristino torna e sostituisce ciò che c\'è ora.';

  @override
  String get vaultAside => 'Dati che non si sono aperti';

  @override
  String vaultAsideDetail(String day) {
    return 'Messi da parte: $day. Tocca per riprovare.';
  }

  @override
  String get vaultAsideTitle => 'Recuperare questi dati?';

  @override
  String get vaultAsideMessage => 'Sostituiscono tutto ciò che c\'è ora in Vaelo.';

  @override
  String get vaultAsideFailed => 'Questi dati non si aprono ancora.';

  @override
  String get dataSamples => 'Elimina gli esempi';

  @override
  String get dataSamplesDetail => 'Ciò che hai aggiunto o modificato tu resta';

  @override
  String get dataSamplesTitle => 'Eliminare gli esempi?';

  @override
  String get dataSamplesMessage =>
      'Tutti gli esempi che non hai modificato vengono eliminati per sempre, con gli XP e i distintivi che hanno dato. Le tue cose restano.';

  @override
  String get dataSamplesDone => 'Esempi eliminati';

  @override
  String get searchHint => 'Cerca ovunque';

  @override
  String get searchIdleTitle => 'Che cosa cerchi?';

  @override
  String get searchIdleMessage =>
      'Attività, abitudini, obiettivi, note, eventi, denaro e diario in un unico posto.';

  @override
  String get searchNothingMessage => 'Prova una parola diversa o più corta.';

  @override
  String get searchRecent => 'Ricerche recenti';

  @override
  String get searchForget => 'Cancella';

  @override
  String get widgetAllDone => 'Tutto fatto per oggi';

  @override
  String get widgetFree => 'Niente in programma';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cose da fare',
      one: '1 cosa da fare',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Apri Vaelo per vedere la tua giornata';

  @override
  String get lockTitle => 'Vaelo è bloccato';

  @override
  String get lockOpen => 'Sblocca';

  @override
  String get lockReason => 'Sblocca Vaelo';

  @override
  String get lockGone =>
      'Il blocco app è disattivato perché questo telefono non ha più un blocco schermo.';

  @override
  String get trashToast => 'Eliminato';

  @override
  String get trashRestored => 'Ripristinato';

  @override
  String get trashTitle => 'Eliminati di recente';

  @override
  String trashNote(int days) {
    return 'Puoi recuperarlo per $days giorni in Dati e backup.';
  }

  @override
  String get trashDayTaken => 'C\'è già una voce per questo giorno. Elimina prima quella.';

  @override
  String get trashEventGone =>
      'L\'evento a cui appartiene questa data non c\'è più. Ripristina prima quello.';

  @override
  String get trashEmptyAction => 'Svuota';

  @override
  String get trashEmptyTitle => 'Qui non c\'è niente';

  @override
  String trashEmptyMessage(int days) {
    return 'Ciò che elimini resta qui $days giorni prima di sparire per sempre.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Eliminato: $day';
  }

  @override
  String get csvDate => 'Data';

  @override
  String get csvTitle => 'Titolo';

  @override
  String get csvDone => 'Fatto';

  @override
  String get csvDue => 'Scadenza';

  @override
  String get csvPriority => 'Priorità';

  @override
  String get csvCategory => 'Categoria';

  @override
  String get csvTags => 'Etichette';

  @override
  String get csvHabit => 'Abitudine';

  @override
  String get csvCount => 'Numero';

  @override
  String get csvTarget => 'Obiettivo';

  @override
  String get csvProgress => 'Progresso in percentuale';

  @override
  String get csvRating => 'Valutazione';

  @override
  String get csvText => 'Testo';

  @override
  String get csvType => 'Tipo';

  @override
  String get csvAmount => 'Importo';

  @override
  String get csvCurrency => 'Valuta';

  @override
  String get csvDescription => 'Descrizione';

  @override
  String get csvStart => 'Inizio';

  @override
  String get csvEnd => 'Fine';

  @override
  String get csvMinutes => 'Minuti';

  @override
  String get csvTask => 'Attività';

  @override
  String get csvYes => 'sì';

  @override
  String get csvNo => 'no';

  @override
  String get aboutTitle => 'Informazioni';

  @override
  String get aboutTagline => 'La tua giornata, nella giusta luce.';

  @override
  String aboutVersion(String version, String build) {
    return 'Versione $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo riunisce attività, abitudini, obiettivi, note, denaro e focus in un unico posto tranquillo. Funziona senza account e senza Internet.';

  @override
  String get aboutPrivacy => 'Privacy';

  @override
  String get aboutLicenses => 'Licenze open source';

  @override
  String get errorsTitle => 'Elenco degli errori';

  @override
  String get errorsNote =>
      'Questo elenco resta sul tuo telefono. Indica solo il punto dell\'app in cui qualcosa è andato storto e non contiene nulla di ciò che hai scritto. Se segnali un problema, puoi salvarlo e allegarlo.';

  @override
  String get errorsEmptyTitle => 'Nessun errore';

  @override
  String get errorsEmptyMessage => 'Se qualcosa va storto, viene annotato qui.';

  @override
  String get errorsClear => 'Svuota l\'elenco';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licenze',
      one: '$count licenza',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Gratuito e open source con licenza MIT';

  @override
  String get creditsTitle => 'Riconoscimenti';

  @override
  String get creditsRole => 'Sviluppo';

  @override
  String creditsText(String name) {
    return 'Vaelo è stato progettato e sviluppato da $name.';
  }

  @override
  String get creditsOpen => 'Apri il profilo GitHub';

  @override
  String get creditsFailed => 'Nessuna app è riuscita ad aprire il link.';

  @override
  String get privacyTitle => 'Privacy';

  @override
  String get privacyIntro => 'Vaelo è fatto perché la tua vita resti tua.';

  @override
  String get privacyLocalTitle => 'Tutto resta qui';

  @override
  String get privacyLocal =>
      'I tuoi dati sono salvati solo su questo dispositivo. Nessun account, nessun server, nessun cloud.';

  @override
  String get privacyEncryptedTitle => 'Archiviazione cifrata';

  @override
  String get privacyEncrypted =>
      'Il database è cifrato con una chiave casuale protetta dall\'Android Keystore.';

  @override
  String get privacyOfflineTitle => 'Nessun accesso a Internet';

  @override
  String get privacyOffline =>
      'Vaelo non può andare online. Niente analisi, niente pubblicità, niente tracciamento.';

  @override
  String get privacyRemindersTitle => 'Promemoria locali';

  @override
  String get privacyReminders =>
      'Le notifiche vengono create sul tuo dispositivo e nascondono il contenuto nella schermata di blocco se Android è impostato così. Per i promemoria e il widget, i titoli da mostrare vengono conservati anche fuori dal database cifrato, in una cartella che le altre app non possono leggere.';

  @override
  String get privacyBackupTitle => 'Decidi tu sulle copie';

  @override
  String get privacyBackup =>
      'I dati lasciano Vaelo solo quando crei un backup, scegli una cartella per i backup automatici o salvi qualcosa come file. Il backup automatico di Android nel cloud è disattivato per questa app.';

  @override
  String get welcomeTitle => 'Ti diamo il benvenuto in Vaelo';

  @override
  String get welcomeMessage =>
      'Attività, abitudini, obiettivi, note, denaro e focus. Un solo posto tranquillo, tutto sul tuo telefono.';

  @override
  String get welcomeStart => 'Inizia';

  @override
  String get welcomePointOffline => 'Funziona senza Internet e senza account';

  @override
  String get welcomePointPrivate => 'Cifrato e solo su questo dispositivo';

  @override
  String get welcomePointTogether => 'Tutto collegato in un\'unica vista';

  @override
  String get setupTitle => 'Rendilo tuo';

  @override
  String get setupName => 'Come deve chiamarti Vaelo?';

  @override
  String get setupNameHint => 'Il tuo nome (facoltativo)';

  @override
  String get setupTheme => 'Quale luce preferisci?';

  @override
  String get setupCurrency => 'La tua valuta';

  @override
  String get setupContinue => 'Continua';

  @override
  String get readyTitle => 'Quando vuoi tu';

  @override
  String get readyMessage =>
      'Inizia da una pagina bianca, o dai prima un\'occhiata con dei dati di esempio.';

  @override
  String get readyFresh => 'Inizia da zero';

  @override
  String get readySample => 'Esplora con gli esempi';

  @override
  String get readySampleNote =>
      'Puoi eliminare gli esempi quando vuoi in Impostazioni, Dati e backup.';

  @override
  String get readyRestore => 'Ho un backup';

  @override
  String get readyLoading => 'Preparo la tua giornata…';

  @override
  String get sampleHabitWalk => 'Passeggiata del mattino';

  @override
  String get sampleHabitRead => 'Leggere 20 pagine';

  @override
  String get sampleHabitWater => 'Bere acqua';

  @override
  String get sampleHabitStrength => 'Allenamento di forza';

  @override
  String get sampleHabitMeditate => 'Meditare';

  @override
  String get sampleHabitPlan => 'Pianificare domani';

  @override
  String get sampleGoalRun => 'Correre 10 chilometri';

  @override
  String get sampleGoalRunInfo => 'Aumentare piano: due corse facili e una lunga a settimana.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Pubblicare il mio portfolio';

  @override
  String get sampleGoalPortfolioInfo =>
      'Un piccolo sito con cinque progetti a cui tengo molto.';

  @override
  String get sampleGoalPortfolioStep1 => 'Scegliere cinque progetti';

  @override
  String get sampleGoalPortfolioStep2 => 'Scrivere i casi di studio';

  @override
  String get sampleGoalPortfolioStep3 => 'Disegnare la pagina iniziale';

  @override
  String get sampleGoalPortfolioStep4 => 'Costruire e provare sul telefono';

  @override
  String get sampleGoalPortfolioStep5 => 'Pubblicare e condividere';

  @override
  String get sampleGoalTrip => 'Risparmiare per il Giappone';

  @override
  String get sampleGoalTripInfo => 'Due settimane in primavera: Tokyo, Kyoto e la costa.';

  @override
  String get sampleGoalPhoto => 'Finire il corso di fotografia';

  @override
  String get sampleGoalPhotoStep1 => 'Luce e composizione';

  @override
  String get sampleGoalPhotoStep2 => 'Fotografia di strada';

  @override
  String get sampleGoalPhotoStep3 => 'Progetto finale';

  @override
  String get sampleTaskSlides => 'Finire la presentazione trimestrale';

  @override
  String get sampleTaskSlidesInfo =>
      'Massimo dieci diapositive. Iniziare dalla storia del cliente.';

  @override
  String get sampleTaskSlidesStep1 => 'Aggiornare i numeri';

  @override
  String get sampleTaskSlidesStep2 => 'Semplificare i grafici';

  @override
  String get sampleTaskSlidesStep3 => 'Provare una volta ad alta voce';

  @override
  String get sampleTaskInbox => 'Rispondere a tre e-mail importanti';

  @override
  String get sampleTaskStandup => 'Riunione del team';

  @override
  String get sampleTaskCase => 'Scrivere il secondo caso di studio';

  @override
  String get sampleTaskGroceries => 'Fare la spesa della settimana';

  @override
  String get sampleTaskPlants => 'Annaffiare le piante';

  @override
  String get sampleTaskCall => 'Chiamare la nonna';

  @override
  String get sampleTaskDentist => 'Prenotare la revisione dell\'auto';

  @override
  String get sampleTaskBill => 'Inviare la fattura';

  @override
  String get sampleTaskHero => 'Abbozzare la pagina del portfolio';

  @override
  String get sampleTaskShoes => 'Comprare le scarpe da corsa';

  @override
  String get sampleTaskHotel => 'Confrontare gli hotel a Kyoto';

  @override
  String get sampleTaskReport => 'Rileggere il rapporto del team';

  @override
  String get sampleTaskPassport => 'Rinnovare il passaporto';

  @override
  String get samplePast1 => 'Preparare l\'ordine del giorno';

  @override
  String get samplePast2 => 'Mettere in ordine il desktop';

  @override
  String get samplePast3 => 'Pagare la bolletta della luce';

  @override
  String get samplePast4 => 'Fare la scaletta dell\'articolo';

  @override
  String get samplePast5 => 'Riparare la lampada in cucina';

  @override
  String get samplePast6 => 'Fare il backup delle foto';

  @override
  String get samplePast7 => 'Inviare un feedback al team design';

  @override
  String get samplePast8 => 'Ritirare il pacco';

  @override
  String get samplePast9 => 'Organizzare la gita del weekend';

  @override
  String get samplePast10 => 'Aggiornare il piano del progetto';

  @override
  String get samplePast11 => 'Riordinare la postazione';

  @override
  String get samplePast12 => 'Imparare dieci parole nuove';

  @override
  String get samplePast13 => 'Preparare il pranzo per domani';

  @override
  String get samplePast14 => 'Scrivere le note di rilascio';

  @override
  String get samplePast15 => 'Restituire i libri in biblioteca';

  @override
  String get samplePast16 => 'Fare stretching per dieci minuti';

  @override
  String get sampleTagDeep => 'lavoro profondo';

  @override
  String get sampleTagQuick => 'veloce';

  @override
  String get sampleTagTravel => 'viaggio';

  @override
  String get sampleTagKitchen => 'cucina';

  @override
  String get sampleNoteKyotoTitle => 'Kyoto in quattro giorni';

  @override
  String get sampleNoteKyoto =>
      'Partire presto\n• Fushimi Inari prima delle otto\n• Tè a Uji il secondo giorno\n• Lasciare un pomeriggio senza programmi\nLe strade silenziose dietro i templi sono la parte migliore.';

  @override
  String get sampleNoteIdeasTitle => 'Idee per il portfolio';

  @override
  String get sampleNoteIdeas =>
      'Mostrare il percorso, non solo il risultato.\nUna pagina per progetto, una frase che spieghi perché contava.';

  @override
  String get sampleNoteMarketTitle => 'Mercato del weekend';

  @override
  String get sampleNoteMarket1 => 'Pomodori';

  @override
  String get sampleNoteMarket2 => 'Basilico fresco';

  @override
  String get sampleNoteMarket3 => 'Pane a lievito madre';

  @override
  String get sampleNoteMarket4 => 'Olive';

  @override
  String get sampleNotePastaTitle => 'Pasta al limone';

  @override
  String get sampleNotePasta =>
      'Prima la scorza, alla fine il succo. Tenere da parte una tazza di acqua di cottura e finire tutto in padella.';

  @override
  String get sampleNoteBooksTitle => 'Libri da leggere';

  @override
  String get sampleNoteBooks1 => 'Un romanzo ambientato al mare';

  @override
  String get sampleNoteBooks2 => 'Qualcosa sull\'architettura';

  @override
  String get sampleNoteBooks3 => 'Saggi per il treno';

  @override
  String get sampleNoteMeetingTitle => 'Workshop del team';

  @override
  String get sampleNoteMeeting =>
      'Decisioni\n• Pubblicare prima il nuovo benvenuto\n• Provarlo con cinque persone entro fine mese';

  @override
  String get sampleNoteQuoteTitle => 'Da ricordare';

  @override
  String get sampleNoteQuote => 'La chiarezza viene dal fare, non dal pensare di fare.';

  @override
  String get sampleMoneySalary => 'Stipendio';

  @override
  String get sampleMoneyFreelance => 'Progetto di un logo';

  @override
  String get sampleMoneyRent => 'Affitto';

  @override
  String get sampleMoneyMarket => 'Mercato contadino';

  @override
  String get sampleMoneySupermarket => 'Supermercato';

  @override
  String get sampleMoneyTrain => 'Biglietto del treno';

  @override
  String get sampleMoneyFuel => 'Carburante';

  @override
  String get sampleMoneyCoffee => 'Caffè con un amico';

  @override
  String get sampleMoneyDinner => 'Cena fuori';

  @override
  String get sampleMoneyLunch => 'Pranzo all\'angolo';

  @override
  String get sampleMoneyCinema => 'Cinema';

  @override
  String get sampleMoneyBooks => 'Libreria';

  @override
  String get sampleMoneyPharmacy => 'Farmacia';

  @override
  String get sampleMoneyShoes => 'Giacca invernale';

  @override
  String get sampleSubMusic => 'Musica in streaming';

  @override
  String get sampleSubCloud => 'Spazio cloud';

  @override
  String get sampleSubGym => 'Palestra di arrampicata';

  @override
  String get sampleSubMagazine => 'Rivista di design';

  @override
  String get sampleAccountBank => 'Conto corrente';

  @override
  String get sampleAccountCash => 'Contanti';

  @override
  String get sampleAccountSavings => 'Risparmi';

  @override
  String get sampleEventDinner => 'Cena con Maya';

  @override
  String get sampleEventDinnerPlace => 'Il Giardinetto';

  @override
  String get sampleEventWorkshop => 'Workshop del team';

  @override
  String get sampleEventWorkshopPlace => 'Sala 4';

  @override
  String get sampleEventDentist => 'Dentista';

  @override
  String get sampleEventTrip => 'Weekend in montagna';

  @override
  String get sampleEventConcert => 'Concerto all\'aperto';

  @override
  String get sampleDay1 => 'Un caffè al sole prima che si svegliassero tutti.';

  @override
  String get sampleDay2 => 'La presentazione è andata meglio del previsto.';

  @override
  String get sampleDay3 => 'Una lunga telefonata con un vecchio amico.';

  @override
  String get sampleDay4 => 'Trovato l\'errore che ci tormentava da una settimana.';

  @override
  String get sampleDay5 => 'Cucinato qualcosa di nuovo, ed è venuto bene.';

  @override
  String get sampleDay6 => 'Corso più lontano che mai.';

  @override
  String get sampleDay7 => 'Una serata senza schermi.';

  @override
  String get sampleDay8 =>
      'Qualcuno mi ha ringraziato per una piccola cosa che avevo dimenticato.';

  @override
  String get sampleDay9 => 'La prima pagina di un libro davvero bello.';

  @override
  String get sampleDay10 => 'Pioggia alla finestra e nessun posto dove andare.';

  @override
  String get sampleReflection1 =>
      'Giornata tranquilla. Ho notato che lavoro meglio quando il telefono è in un\'altra stanza.';

  @override
  String get sampleReflection2 =>
      'Troppe riunioni, ma tornare a casa a piedi ha rimesso tutto a posto.';

  @override
  String get sampleReflection3 => 'Voglio mattine lente. Decidono come va il resto.';

  @override
  String get sampleAnswer1 => 'Che oggi ci sia stato abbastanza tempo.';

  @override
  String get sampleAnswer2 => 'Iniziare è gran parte del lavoro.';

  @override
  String get sampleWin1 => 'Mantenuta la serie di passeggiate e finita la presentazione.';

  @override
  String get sampleWin2 => 'Tre serate di vera concentrazione sul portfolio.';

  @override
  String get sampleLesson1 => 'Pianificare meno cose il lunedì.';

  @override
  String get sampleLesson2 => 'Concentrazione al mattino, riunioni al pomeriggio.';

  @override
  String get sampleIntention1 => 'Finire il secondo caso di studio';

  @override
  String get sampleIntention2 => 'Due corse e una lunga passeggiata';

  @override
  String get sampleIntention3 => 'Una serata offline';
}

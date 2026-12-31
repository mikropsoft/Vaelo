// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonBack => 'Retour';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonDone => 'Terminé';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get commonEdit => 'Modifier';

  @override
  String get commonClear => 'Effacer';

  @override
  String get commonUndo => 'Annuler';

  @override
  String get commonRedo => 'Rétablir';

  @override
  String get commonAdd => 'Ajouter';

  @override
  String get tasksDuplicate => 'Dupliquer';

  @override
  String get commonNone => 'Aucune';

  @override
  String get commonAll => 'Tout';

  @override
  String get commonMore => 'Plus d\'options';

  @override
  String get commonSearch => 'Rechercher';

  @override
  String get commonFilter => 'Filtrer';

  @override
  String get commonLoading => 'Chargement';

  @override
  String get commonSeeAll => 'Tout voir';

  @override
  String get commonOff => 'Désactivé';

  @override
  String get commonOn => 'Activé';

  @override
  String get commonDecrease => 'Diminuer';

  @override
  String get commonIncrease => 'Augmenter';

  @override
  String get commonRequired => 'Ce champ est obligatoire';

  @override
  String get commonDiscardTitle => 'Abandonner les modifications ?';

  @override
  String get commonDiscardMessage => 'Ce que vous avez modifié ici ne sera pas enregistré.';

  @override
  String get commonDiscard => 'Abandonner';

  @override
  String get commonNoResults => 'Aucun résultat';

  @override
  String get commonNoResultsMessage => 'Essayez un autre mot ou moins de filtres.';

  @override
  String get errorTitle => 'Cela n\'a pas fonctionné';

  @override
  String get errorMessage =>
      'Vos données sont en sécurité sur cet appareil. Veuillez réessayer.';

  @override
  String get errorRetry => 'Réessayer';

  @override
  String get vaultTitle => 'Vaelo ne peut pas ouvrir vos données';

  @override
  String get vaultMessage =>
      'La clé qui protège vos données n\'a pas pu être lue. Rien n\'a été supprimé. Redémarrer le téléphone suffit souvent.';

  @override
  String get vaultMessageKeyGone =>
      'La clé qui protège vos données n\'existe plus : plus personne ne peut ouvrir ces données. Seule une sauvegarde peut les ramener.';

  @override
  String get vaultMessageFull =>
      'Il n\'y a plus de place sur ce téléphone. Rien n\'a été supprimé. Libérez de l\'espace, puis réessayez.';

  @override
  String get vaultMessageUpgrade =>
      'Vos données n\'ont pas pu être préparées pour cette version de Vaelo. Elles sont toujours là, intactes. Redémarrez le téléphone, puis réessayez.';

  @override
  String get vaultMessageOther =>
      'Un problème est survenu à l\'ouverture de vos données. Rien n\'a été supprimé. Redémarrer le téléphone suffit souvent.';

  @override
  String get vaultRetry => 'Réessayer';

  @override
  String get saveFailed => 'L\'enregistrement a échoué. Veuillez réessayer.';

  @override
  String get saveRetrying => 'Pas encore enregistré. Vaelo continue d\'essayer.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count textes qui n\'avaient pas été enregistrés sont maintenant des notes.',
      one: 'Un texte qui n\'avait pas été enregistré est maintenant une note.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Les données impossibles à ouvrir sont supprimées et remplacées par la sauvegarde du $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Les données impossibles à ouvrir sont mises de côté pendant $days jours et remplacées par la sauvegarde du $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'Les données impossibles à ouvrir sont supprimées définitivement et Vaelo repart de zéro.';

  @override
  String vaultResetAside(int days) {
    return 'Les données impossibles à ouvrir sont mises de côté pendant $days jours et Vaelo repart de zéro. Dans Réglages → Données et sauvegarde, vous pourrez essayer de les rouvrir.';
  }

  @override
  String get dayToday => 'Aujourd\'hui';

  @override
  String get dayTomorrow => 'Demain';

  @override
  String get dayYesterday => 'Hier';

  @override
  String get dayNextWeek => 'Semaine prochaine';

  @override
  String get timeAllDay => 'Toute la journée';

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
  String get pickerDate => 'Choisir une date';

  @override
  String get pickerTime => 'Choisir une heure';

  @override
  String get pickerHour => 'Heure';

  @override
  String get pickerMinute => 'Minute';

  @override
  String pickerUseTime(String time) {
    return 'Choisir $time';
  }

  @override
  String get pickerPreviousMonth => 'Mois précédent';

  @override
  String get pickerNextMonth => 'Mois suivant';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Icône $_temp0';
  }

  @override
  String get hueDawn => 'Orange aurore';

  @override
  String get hueTide => 'Vert marée';

  @override
  String get hueGold => 'Or';

  @override
  String get hueSky => 'Bleu ciel';

  @override
  String get hueLeaf => 'Vert feuille';

  @override
  String get hueRose => 'Rose';

  @override
  String get hueIris => 'Violet iris';

  @override
  String get hueClay => 'Argile';

  @override
  String get navToday => 'Aujourd\'hui';

  @override
  String get navTasks => 'Tâches';

  @override
  String get navHabits => 'Habitudes';

  @override
  String get navSpaces => 'Espaces';

  @override
  String get navCreate => 'Créer quelque chose';

  @override
  String get moduleCalendar => 'Calendrier';

  @override
  String get moduleGoals => 'Objectifs';

  @override
  String get moduleNotes => 'Notes';

  @override
  String get moduleFinance => 'Argent';

  @override
  String get moduleFocus => 'Focus';

  @override
  String get moduleJournal => 'Journal';

  @override
  String get moduleReview => 'Bilan de la semaine';

  @override
  String get moduleAchievements => 'Succès';

  @override
  String get moduleTimeline => 'Ligne de vie';

  @override
  String get moduleStatistics => 'Statistiques';

  @override
  String get moduleSettings => 'Réglages';

  @override
  String get categoryPersonal => 'Personnel';

  @override
  String get categoryWork => 'Travail';

  @override
  String get categoryHome => 'Maison';

  @override
  String get categoryErrands => 'Courses';

  @override
  String get categoryStudy => 'Études';

  @override
  String get categoryHealth => 'Santé';

  @override
  String get categoryMind => 'Esprit';

  @override
  String get categoryMovement => 'Mouvement';

  @override
  String get categoryGrowth => 'Progression';

  @override
  String get categoryCareer => 'Carrière';

  @override
  String get categoryWellbeing => 'Bien-être';

  @override
  String get categoryLearning => 'Apprentissage';

  @override
  String get categoryFinances => 'Finances';

  @override
  String get categoryRelationships => 'Relations';

  @override
  String get categoryIdeas => 'Idées';

  @override
  String get categoryReference => 'Référence';

  @override
  String get categoryGroceries => 'Alimentation';

  @override
  String get categoryHousing => 'Logement';

  @override
  String get categoryTransport => 'Transports';

  @override
  String get categoryDining => 'Restaurants';

  @override
  String get categoryLeisure => 'Loisirs';

  @override
  String get categoryShopping => 'Achats';

  @override
  String get categorySubscriptions => 'Abonnements';

  @override
  String get categorySalary => 'Salaire';

  @override
  String get categoryFreelance => 'Freelance';

  @override
  String get categoryGifts => 'Cadeaux';

  @override
  String get categoryOtherIncome => 'Autres revenus';

  @override
  String get categoryNone => 'Sans catégorie';

  @override
  String get categoryField => 'Catégorie';

  @override
  String get categoryNew => 'Nouvelle catégorie';

  @override
  String get categoryEdit => 'Modifier la catégorie';

  @override
  String get categoryName => 'Nom';

  @override
  String get categoryNameHint => 'Par exemple Jardin';

  @override
  String get categoryColor => 'Couleur';

  @override
  String get categoryIcon => 'Icône';

  @override
  String get categoryDeleteTitle => 'Supprimer cette catégorie ?';

  @override
  String get categoryDeleteMessage =>
      'Les éléments qu\'elle contient restent et perdent simplement leur catégorie. Son budget est supprimé.';

  @override
  String get categoriesTitle => 'Catégories';

  @override
  String get categoriesTasks => 'Tâches';

  @override
  String get categoriesHabits => 'Habitudes';

  @override
  String get categoriesGoals => 'Objectifs';

  @override
  String get categoriesNotes => 'Notes';

  @override
  String get reminderField => 'Rappel';

  @override
  String get reminderAdd => 'Ajouter une heure';

  @override
  String get reminderNone => 'Aucun rappel';

  @override
  String get reminderAtTime => 'À l\'heure prévue';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes avant',
      one: '$minutes minute avant',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures avant',
      one: '$hours heure avant',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours avant',
      one: '$days jour avant',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Autoriser les notifications ?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo a besoin de votre autorisation pour vous rappeler les choses. Les rappels sont créés uniquement sur cet appareil.';

  @override
  String get reminderPermissionAllow => 'Autoriser';

  @override
  String get reminderBlocked =>
      'Les notifications de Vaelo sont bloquées dans les paramètres Android.';

  @override
  String get reminderOpenSettings => 'Ouvrir les paramètres';

  @override
  String get tagsField => 'Étiquettes';

  @override
  String get tagsHint => 'Ajouter une étiquette';

  @override
  String tagsRemove(String name) {
    return 'Retirer l\'étiquette $name';
  }

  @override
  String get tagsEmptyTitle => 'Aucune étiquette';

  @override
  String get tagsEmptyMessage =>
      'Les étiquettes que vous donnez aux tâches et aux notes se retrouvent ici.';

  @override
  String get tagsPageDetail => 'Les renommer, les fusionner ou les retirer';

  @override
  String get tagsEdit => 'Modifier l\'étiquette';

  @override
  String tagsMerge(String name) {
    return 'Fusionner avec #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Tout ce qui porte #$tag portera #$name à la place.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Retirer #$name partout ?';
  }

  @override
  String get tagsRemoveMessage => 'Les tâches et les notes elles-mêmes restent.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches',
      one: '$count tâche',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Cet élément n\'est plus là';

  @override
  String get commonMissingMessage =>
      'Il a peut-être été supprimé. Revenez en arrière pour voir tout le reste.';

  @override
  String dayAtTime(String day, String time) {
    return '$day à $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Échéance : $when';
  }

  @override
  String get notifyHabitBody => 'Un petit pas compte aussi. C\'est quand vous voulez.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Votre série de $days jours n\'attend plus qu\'aujourd\'hui.',
      one: 'Votre série de $days jour n\'attend plus qu\'aujourd\'hui.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name se renouvelle bientôt';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Budget atteint';

  @override
  String get notifyBudgetCloseTitle => 'Budget presque épuisé';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name : $spent sur $budget dépensés ce mois-ci.';
  }

  @override
  String get notifyFocusDoneTitle => 'Session de focus terminée';

  @override
  String get notifyFocusDoneBody => 'Bien joué. C\'est l\'heure d\'une pause.';

  @override
  String get notifyBreakDoneTitle => 'La pause est finie';

  @override
  String get notifyBreakDoneBody => 'On repart pour un tour ?';

  @override
  String get notifyFocusRunning => 'Focus en cours';

  @override
  String get notifyBreakRunning => 'En pause';

  @override
  String get notifyFocusLiveBody => 'Touchez pour revenir à Vaelo.';

  @override
  String get channelTasks => 'Rappels de tâches';

  @override
  String get channelHabits => 'Rappels d\'habitudes';

  @override
  String get channelEvents => 'Rappels d\'événements';

  @override
  String get channelSubscriptions => 'Renouvellements d\'abonnements';

  @override
  String get channelFocus => 'Focus et pauses';

  @override
  String get channelFocusLive => 'Minuteur en cours';

  @override
  String get channelBudgets => 'Alertes de budget';

  @override
  String get channelJournal => 'Rappel du journal';

  @override
  String get channelReview => 'Rappel du bilan de la semaine';

  @override
  String get channelBackup => 'Rappel de sauvegarde';

  @override
  String get channelGoals => 'Rappels d\'objectifs';

  @override
  String get channelSummary => 'Aperçu de la journée';

  @override
  String get notifyActionDone => 'Fait';

  @override
  String notifyActionSnooze(String time) {
    return 'Dans $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name arrive bientôt';
  }

  @override
  String get notifyJournalTitle => 'Comment s\'est passée votre journée ?';

  @override
  String get notifyJournalBody => 'Quelques mots dans votre journal suffisent.';

  @override
  String get notifyReviewTitle => 'L\'heure du bilan';

  @override
  String get notifyReviewBody => 'Votre semaine est prête pour son bilan.';

  @override
  String get notifyBackupTitle => 'Pensez à la sauvegarde';

  @override
  String get notifyBackupNever => 'Vous n\'avez pas encore de sauvegarde.';

  @override
  String notifyBackupLast(String date) {
    return 'Votre dernière sauvegarde date du $date.';
  }

  @override
  String get notifySummaryTitle => 'Votre journée';

  @override
  String get notifyHidden => 'Ouvrez Vaelo pour le voir.';

  @override
  String get tasksTitle => 'Tâches';

  @override
  String get tasksViewToday => 'Aujourd\'hui';

  @override
  String get tasksViewUpcoming => 'À venir';

  @override
  String get tasksViewOverdue => 'En retard';

  @override
  String get tasksViewAll => 'Ouvertes';

  @override
  String get tasksViewDone => 'Terminées';

  @override
  String get tasksSearchHint => 'Chercher tâches, étiquettes, étapes';

  @override
  String get tasksQuickAdd => 'Ajouter une tâche pour aujourd\'hui';

  @override
  String get tasksQuickAddAny => 'Ajouter une tâche';

  @override
  String tasksQuickHelp(String time) {
    return 'Écrivez un jour comme « demain », un rythme comme « chaque lundi », une heure comme $time, #mot pour une étiquette, ou !, !! et !!! pour la priorité';
  }

  @override
  String get tasksQuickDays =>
      'chaque, le, les, un | dernier, prochain, saint | aujourd\'hui | demain | après-demain, après demain | lundi, ce lundi | mardi, ce mardi | mercredi, ce mercredi | jeudi, ce jeudi | vendredi, ce vendredi | samedi, ce samedi | dimanche, ce dimanche';

  @override
  String get tasksQuickRepeats =>
      'chaque jour, tous les jours | chaque semaine, toutes les semaines | chaque mois, tous les mois | chaque année, tous les ans | chaque jour ouvré, du lundi au vendredi | chaque lundi, tous les lundis | chaque mardi, tous les mardis | chaque mercredi, tous les mercredis | chaque jeudi, tous les jeudis | chaque vendredi, tous les vendredis | chaque samedi, tous les samedis | chaque dimanche, tous les dimanches | tous les # jours | toutes les # semaines | tous les # mois';

  @override
  String tasksQuickAdded(String day) {
    return 'Tâche ajoutée : $day';
  }

  @override
  String get tasksNew => 'Nouvelle tâche';

  @override
  String get tasksEdit => 'Modifier la tâche';

  @override
  String get tasksFieldTitle => 'Titre';

  @override
  String get tasksFieldTitleHint => 'Que faut-il faire ?';

  @override
  String get tasksFieldDescription => 'Description';

  @override
  String get tasksFieldDescriptionHint => 'Détails, liens, contexte';

  @override
  String get tasksFieldPriority => 'Priorité';

  @override
  String get tasksFieldDue => 'Échéance';

  @override
  String get tasksFieldTime => 'Heure';

  @override
  String get tasksFieldRepeat => 'Répétition';

  @override
  String get tasksFieldGoal => 'Objectif';

  @override
  String get tasksFieldSteps => 'Étapes';

  @override
  String get tasksNoGoal => 'Aucun objectif associé';

  @override
  String get tasksNoDate => 'Sans date';

  @override
  String get tasksNoTime => 'N\'importe quand';

  @override
  String get tasksStepHint => 'Ajouter une étape';

  @override
  String get tasksStepRemove => 'Retirer l\'étape';

  @override
  String get tasksPriorityNone => 'Aucune';

  @override
  String get tasksPriorityLow => 'Basse';

  @override
  String get tasksPriorityMedium => 'Moyenne';

  @override
  String get tasksPriorityHigh => 'Haute';

  @override
  String tasksPriorityLabel(String level) {
    return 'Priorité : $level';
  }

  @override
  String get tasksRepeatNever => 'Ne se répète pas';

  @override
  String get tasksRepeatDaily => 'Tous les jours';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count jours',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Toutes les semaines';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toutes les $count semaines',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Tous les mois';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count mois',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Tous les ans';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count ans',
    );
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule : $days';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(nth, {
      'first': 'premier $name',
      'second': 'deuxième $name',
      'third': 'troisième $name',
      'fourth': 'quatrième $name',
      'other': 'dernier $name',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return 'Le $day';
  }

  @override
  String get tasksRepeatFromDone => 'après exécution';

  @override
  String get tasksRepeatUnitDay => 'Jour';

  @override
  String get tasksRepeatUnitWeek => 'Semaine';

  @override
  String get tasksRepeatUnitMonth => 'Mois';

  @override
  String get tasksRepeatUnitYear => 'An';

  @override
  String get tasksRepeatEvery => 'Intervalle';

  @override
  String get tasksRepeatWeekdays => 'Ces jours-là';

  @override
  String get tasksRepeatWhichDay => 'Quel jour';

  @override
  String get tasksRepeatAfterDone => 'Compter à partir de la fin';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'La prochaine date dépend du jour où vous terminez, pas du jour prévu.';

  @override
  String get tasksRepeatEndDate => 'Jusqu\'à une date';

  @override
  String get tasksRepeatEndTimes => 'Un nombre de fois';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fois',
      one: 'Une fois',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Ne pas répéter';

  @override
  String get tasksComplete => 'Marquer comme terminée';

  @override
  String get tasksReopen => 'Rouvrir';

  @override
  String get tasksCompletedToast => 'C\'est fait. Bravo.';

  @override
  String tasksCompletedNext(String day) {
    return 'C\'est fait. La prochaine : $day';
  }

  @override
  String get tasksPostponedToast => 'Reportée à demain';

  @override
  String get tasksDeleteTitle => 'Supprimer cette tâche ?';

  @override
  String tasksSkippedToast(String day) {
    return 'Passée. Prochaine : $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Plus rien pour aujourd\'hui';

  @override
  String get tasksEmptyTodayMessage => 'Profitez de cet espace, ou prévoyez une petite chose.';

  @override
  String get tasksEmptyUpcomingTitle => 'La voie est libre';

  @override
  String get tasksEmptyUpcomingMessage => 'Les tâches prévues plus tard attendront ici.';

  @override
  String get tasksEmptyOverdueTitle => 'Tout est à jour';

  @override
  String get tasksEmptyOverdueMessage => 'Aucune tâche n\'est en retard.';

  @override
  String get tasksEmptyUndatedTitle => 'Chaque tâche a une date';

  @override
  String get tasksEmptyUndatedMessage =>
      'Les idées et les tâches pour un jour ou l\'autre, sans date, attendront ici.';

  @override
  String get tasksEmptyAllTitle => 'Commencez par une tâche';

  @override
  String get tasksEmptyAllMessage =>
      'Notez ce que vous avez en tête. Les détails peuvent attendre.';

  @override
  String get tasksEmptyDoneTitle => 'Rien de terminé pour l\'instant';

  @override
  String get tasksEmptyDoneMessage => 'Les tâches terminées se retrouvent ici.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done étapes sur $total';
  }

  @override
  String get tasksDetail => 'Tâche';

  @override
  String tasksCompletedOn(String day) {
    return 'Terminée : $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Créée : $day';
  }

  @override
  String get tasksStartFocus => 'Se concentrer dessus';

  @override
  String get tasksFilterTitle => 'Trier et filtrer';

  @override
  String get tasksFilterReset => 'Réinitialiser les filtres';

  @override
  String filterRemove(String name) {
    return 'Retirer le filtre : $name';
  }

  @override
  String get tasksSavedFilters => 'Filtres enregistrés';

  @override
  String get tasksFilterName => 'Enregistrer ce filtre sous…';

  @override
  String get tasksChange => 'Modifier';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches modifiées',
      one: '$count tâche modifiée',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Durée estimée';

  @override
  String get tasksNoPlanned => 'Aucune estimation';

  @override
  String get tasksSwipePostpone => 'Reporter';

  @override
  String get tasksSwipeMove => 'Choisir un autre jour';

  @override
  String get tasksSort => 'Trier par';

  @override
  String get tasksSortOwn => 'Mon ordre';

  @override
  String get tasksSortDue => 'Échéance';

  @override
  String get tasksSortPriority => 'Priorité';

  @override
  String get tasksSortTitle => 'Titre';

  @override
  String get tasksSortNewest => 'Plus récentes d\'abord';

  @override
  String get tasksSelect => 'Sélectionner des tâches';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sélectionnées',
      one: '$count sélectionnée',
    );
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Tout sélectionner';

  @override
  String get tasksMove => 'Déplacer';

  @override
  String tasksMovedTo(String day) {
    return 'Déplacé : $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches terminées',
      one: '$count tâche terminée',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer $count tâches ?',
      one: 'Supprimer $count tâche ?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'En retard';

  @override
  String get habitsTitle => 'Habitudes';

  @override
  String get habitsNew => 'Nouvelle habitude';

  @override
  String get habitsEdit => 'Modifier l\'habitude';

  @override
  String get habitsDetail => 'Habitude';

  @override
  String habitsProgressToday(String done, String total) {
    return '$done sur $total faites';
  }

  @override
  String get habitsAllDone => 'Toutes les habitudes sont faites. Magnifique.';

  @override
  String get habitsKeepGoing => 'Un petit pas à la fois.';

  @override
  String get habitsNoneDue => 'Rien de prévu pour ce jour.';

  @override
  String get habitsEmptyTitle => 'Faites pousser votre première habitude';

  @override
  String get habitsEmptyMessage =>
      'Choisissez une chose assez petite pour y arriver même le pire des jours.';

  @override
  String get habitsFieldName => 'Nom';

  @override
  String get habitsFieldNameHint => 'Par exemple Lire 10 pages';

  @override
  String get habitsFieldDescription => 'Pourquoi c\'est important';

  @override
  String get habitsFieldDescriptionHint => 'Une raison d\'y revenir';

  @override
  String get habitsFieldSchedule => 'Fréquence';

  @override
  String get habitsFieldTarget => 'Fois par jour';

  @override
  String get habitsFieldUnit => 'Unité';

  @override
  String get habitsFieldUnitHint => 'verres, minutes, pages…';

  @override
  String get habitsReachTarget => 'Compléter jusqu\'à l\'objectif';

  @override
  String get habitsFocusMinutes => 'Le focus compte en minutes';

  @override
  String get habitsFocusMinutesDetail =>
      'Une session de focus ajoute ses minutes. Sinon, elle compte une fois.';

  @override
  String get habitsFieldStart => 'Date de début';

  @override
  String get habitsFieldReminder => 'Rappel quotidien';

  @override
  String get habitsFieldColor => 'Couleur';

  @override
  String get habitsFieldIcon => 'Icône';

  @override
  String get habitsScheduleDaily => 'Par jour';

  @override
  String get habitsScheduleWeekdays => 'Jours';

  @override
  String get habitsSchedulePerWeek => 'Semaine';

  @override
  String get habitsScheduleInterval => 'Autre';

  @override
  String get habitsScheduleTimesPerWeek => 'Fois par semaine';

  @override
  String get habitsScheduleEveryDays => 'Intervalle en jours';

  @override
  String get habitsLabelDaily => 'Tous les jours';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fois par semaine',
      one: 'Une fois par semaine',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tous les $count jours',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'Le week-end';

  @override
  String get habitsLabelWorkdays => 'En semaine';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '$count jour',
      zero: 'Pas encore de série',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semaines',
      one: '$count semaine',
      zero: 'Pas encore de série',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Série en cours';

  @override
  String get habitsStatBest => 'Meilleure série';

  @override
  String get habitsStatMonth => '30 derniers jours';

  @override
  String get habitsStatWeek => 'Cette semaine';

  @override
  String get habitsStatTotal => 'Total';

  @override
  String get habitsHistoryHint => 'Touchez un jour passé pour le modifier.';

  @override
  String get habitsWeeklyChart => 'Réussite par semaine';

  @override
  String get habitsWeeklyChartLabel => 'Taux de réussite de chacune des dernières semaines';

  @override
  String habitsMark(String name) {
    return 'Marquer $name comme fait';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name : $done sur $total aujourd\'hui. Ajouter un';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name : $done sur $total aujourd\'hui. Modifier le nombre';
  }

  @override
  String habitsUnmark(String name) {
    return 'Effacer $name pour ce jour';
  }

  @override
  String get habitsArchive => 'Archiver';

  @override
  String get habitsRestore => 'Restaurer';

  @override
  String get habitsArchived => 'Habitudes archivées';

  @override
  String get habitsArchivedToast => 'Habitude archivée';

  @override
  String get habitsRestoredToast => 'Habitude restaurée';

  @override
  String get habitsArchivedEmpty => 'Aucune habitude archivée';

  @override
  String get habitsArchivedEmptyMessage =>
      'Les habitudes archivées se reposent ici avec leur historique.';

  @override
  String get habitsDeleteTitle => 'Supprimer cette habitude ?';

  @override
  String get habitsDeleteMessage =>
      'Tout son historique est supprimé aussi. Archivez-la plutôt pour le garder.';

  @override
  String get habitsDone => 'Fait';

  @override
  String get habitsNotDone => 'Pas fait';

  @override
  String habitsWeekOf(String day) {
    return 'Semaine du $day';
  }

  @override
  String get habitsReorder => 'Changer l\'ordre';

  @override
  String habitsPausedUntil(String day) {
    return 'En pause jusqu\'au $day';
  }

  @override
  String get habitsPauseTitle => 'Combien de temps voulez-vous faire une pause ?';

  @override
  String get habitsPauseOpen => 'Jusqu\'à ce que je reprenne';

  @override
  String get habitsPauseDetail => 'Votre série reste telle quelle';

  @override
  String get goalsTitle => 'Objectifs';

  @override
  String get goalsNew => 'Nouvel objectif';

  @override
  String get goalsEdit => 'Modifier l\'objectif';

  @override
  String get goalsDetail => 'Objectif';

  @override
  String get goalsActive => 'En cours';

  @override
  String get goalsCompleted => 'Atteints';

  @override
  String get goalsShortTerm => 'Court terme';

  @override
  String get goalsLongTerm => 'Long terme';

  @override
  String get goalsEmptyTitle => 'Nommez votre prochain sommet';

  @override
  String get goalsEmptyMessage =>
      'Fixez un objectif, découpez-le en étapes et regardez-le avancer.';

  @override
  String get goalsEmptyCompletedTitle => 'Vos archives attendent';

  @override
  String get goalsEmptyCompletedMessage => 'Les objectifs atteints sont conservés ici.';

  @override
  String get goalsFieldTitle => 'Titre';

  @override
  String get goalsFieldTitleHint => 'Par exemple Courir un semi-marathon';

  @override
  String get goalsFieldDescription => 'Description';

  @override
  String get goalsFieldDescriptionHint => 'Qu\'est-ce qui sera différent une fois arrivé ?';

  @override
  String get goalsFieldHorizon => 'Horizon';

  @override
  String get goalsFieldStart => 'Début';

  @override
  String get goalsFieldEnd => 'Date cible';

  @override
  String get goalsFieldNoEnd => 'Sans fin';

  @override
  String get goalsFieldTracking => 'Mesurer la progression par';

  @override
  String get goalsFieldTarget => 'Valeur cible';

  @override
  String get goalsFieldUnit => 'Unité';

  @override
  String get goalsFieldUnitHint => 'km, pages, …';

  @override
  String get goalsFieldMilestones => 'Étapes';

  @override
  String get goalsTrackMilestones => 'Étapes';

  @override
  String get goalsTrackTasks => 'Tâches';

  @override
  String get goalsTrackValue => 'Un nombre';

  @override
  String get goalsMilestoneHint => 'Ajouter une étape';

  @override
  String get goalsMilestoneRemove => 'Retirer l\'étape';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done étapes sur $total';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done tâches sur $total';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value sur $target';
  }

  @override
  String get goalsTargetInvalid => 'Saisissez un nombre supérieur à zéro';

  @override
  String get goalsEndBeforeStart => 'La date cible précède le début';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours restants',
      one: '$days jour restant',
      zero: 'Dernier jour',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours de retard',
      one: '$days jour de retard',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Mettre à jour la valeur';

  @override
  String get goalsCurrentValue => 'Valeur actuelle';

  @override
  String get goalsComplete => 'Terminer l\'objectif';

  @override
  String get goalsReopen => 'Rouvrir l\'objectif';

  @override
  String goalsCompletedOn(String day) {
    return 'Atteint : $day';
  }

  @override
  String get goalsReadyTitle => 'Vous y êtes';

  @override
  String get goalsReadyMessage =>
      'Tout est fait. Terminez l\'objectif pour le garder dans vos archives.';

  @override
  String get goalsLinkedTasks => 'Tâches associées';

  @override
  String get goalsAddTask => 'Ajouter une tâche';

  @override
  String get goalsNoTasks => 'Aucune tâche. Ajoutez la prochaine étape.';

  @override
  String get goalsNoMilestones => 'Aucune étape. Modifiez l\'objectif pour en ajouter.';

  @override
  String get goalsChart => 'Progression dans le temps';

  @override
  String get goalsDeleteTitle => 'Supprimer cet objectif ?';

  @override
  String get goalsDeleteMessage => 'Ses étapes sont supprimées. Les tâches associées restent.';

  @override
  String get goalsCelebrate => 'Objectif atteint. Il fallait du caractère.';

  @override
  String get goalsLinkedHabits => 'Habitudes liées';

  @override
  String get goalsNoHabits =>
      'Liez des habitudes en les modifiant et chaque jour accompli comptera ici.';

  @override
  String get goalsTargetSame => 'Le départ et la cible ne peuvent pas être identiques';

  @override
  String get goalsFieldTimes => 'Jours accomplis à atteindre';

  @override
  String get goalsHabitsHint =>
      'Chaque jour où vous accomplissez une habitude liée compte pour un.';

  @override
  String get goalsFieldStartValue => 'Valeur de départ';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done jours sur $total';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, descendre à $target';
  }

  @override
  String get notesTitle => 'Notes';

  @override
  String get notesNew => 'Nouvelle note';

  @override
  String get notesNewChecklist => 'Nouvelle liste';

  @override
  String get notesActive => 'Notes';

  @override
  String get notesFavorites => 'Favoris';

  @override
  String get notesArchived => 'Archives';

  @override
  String get notesSearchHint => 'Rechercher des notes et étiquettes';

  @override
  String get notesPinned => 'Épinglées';

  @override
  String get notesOthers => 'Tout le reste';

  @override
  String get notesSortEdited => 'Dernières modifications';

  @override
  String get notesEmptyTitle => 'Une page tranquille';

  @override
  String get notesEmptyMessage =>
      'Des idées, des listes, des choses à garder. Vaelo enregistre pendant que vous écrivez.';

  @override
  String get notesEmptyFavorites => 'Pas encore de favoris';

  @override
  String get notesEmptyFavoritesMessage =>
      'Touchez l\'étoile d\'une note pour la garder sous la main.';

  @override
  String get notesEmptyArchive => 'Les archives sont vides';

  @override
  String get notesEmptyArchiveMessage => 'Les notes rangées restent consultables ici.';

  @override
  String get notesTitleHint => 'Titre';

  @override
  String get notesBodyHint => 'Écrivez ici…';

  @override
  String get notesItemHint => 'Ajouter un élément';

  @override
  String get notesItemRemove => 'Retirer l\'élément';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Retirer $count éléments terminés',
      one: 'Retirer $count élément terminé',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments retirés',
      one: '$count élément retiré',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Placer les éléments terminés en bas';

  @override
  String get notesToChecklist => 'Transformer en liste à cocher';

  @override
  String get notesToText => 'Transformer en texte';

  @override
  String get notesNowChecklist => 'La note est maintenant une liste à cocher';

  @override
  String get notesNowText => 'La liste à cocher est maintenant un texte';

  @override
  String get notesMakeTask => 'En faire une tâche';

  @override
  String get notesMakeTasks => 'Faire des tâches des éléments';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches ajoutées',
      one: '$count tâche ajoutée',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Il n\'y a aucun élément ouvert';

  @override
  String get notesUntitled => 'Sans titre';

  @override
  String notesEditedAt(String when) {
    return 'Modifiée : $when';
  }

  @override
  String get notesSaving => 'Enregistrement…';

  @override
  String get notesPin => 'Épingler';

  @override
  String get notesUnpin => 'Désépingler';

  @override
  String get notesFavorite => 'Ajouter aux favoris';

  @override
  String get notesUnfavorite => 'Retirer des favoris';

  @override
  String get notesArchive => 'Archiver';

  @override
  String get notesUnarchive => 'Sortir des archives';

  @override
  String get notesArchivedToast => 'Note archivée';

  @override
  String get notesRestoredToast => 'Note restaurée';

  @override
  String get notesDetails => 'Détails';

  @override
  String get notesColor => 'Couleur';

  @override
  String get notesNoColor => 'Sans couleur';

  @override
  String get notesDeleteTitle => 'Supprimer cette note ?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done sur $total';
  }

  @override
  String get notesFormatBold => 'Gras';

  @override
  String get notesFormatItalic => 'Italique';

  @override
  String get notesFormatUnderline => 'Souligné';

  @override
  String get notesFormatStrike => 'Barré';

  @override
  String get notesFormatHighlight => 'Surligné';

  @override
  String get notesFormatHeading => 'Titre';

  @override
  String get notesFormatBullets => 'Liste à puces';

  @override
  String get notesSaveAs => 'Enregistrer dans un fichier';

  @override
  String get notesPhotosAdd => 'Ajouter des photos';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Photo $number sur $count';
  }

  @override
  String get notesPhotoRemoved => 'Photo supprimée';

  @override
  String photosFull(String count) {
    return 'Pas plus de $count photos ici';
  }

  @override
  String get notesPhotosFailed => 'Les photos n\'ont pas pu être ajoutées';

  @override
  String get notesFormatQuote => 'Citation';

  @override
  String get financeTitle => 'Argent';

  @override
  String get financeAdd => 'Nouvelle entrée';

  @override
  String get financeEdit => 'Modifier l\'entrée';

  @override
  String get financeNet => 'Reste ce mois-ci';

  @override
  String get financeNetPast => 'Reste';

  @override
  String get financeIncome => 'Revenu';

  @override
  String get financeExpense => 'Dépense';

  @override
  String get financeExpenses => 'Dépenses';

  @override
  String get financeIncomes => 'Revenus';

  @override
  String get financeOverallBudget => 'Mois entier';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$spent sur $budget dépensés';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'Reste $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Dont $amount restant du mois dernier';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Dont $amount restant des mois précédents';
  }

  @override
  String financeBudgetOver(String amount) {
    return 'Dépassé de $amount';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name dépasse son budget mensuel de $amount.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name arrive au bout de son budget. Reste $amount.';
  }

  @override
  String get financeBudgets => 'Budgets';

  @override
  String get financeBudgetsEdit => 'Modifier';

  @override
  String get financeBudgetsEmpty =>
      'Fixez une limite mensuelle et Vaelo vous prévient quand elle approche.';

  @override
  String get financeBudgetsSet => 'Définir les budgets';

  @override
  String get financeBudgetsIntro =>
      'Les limites valent pour chaque mois. Laissez un champ vide pour ne pas en fixer.';

  @override
  String get financeMonthStart => 'Début du mois';

  @override
  String get financeMonthStartDetail =>
      'Par exemple le jour de paie. Tous les montants d\'un mois en dépendent.';

  @override
  String get financeCarryOver => 'Reporter le reste';

  @override
  String get financeCarryOverDetail =>
      'Ce qui restait d\'un budget le mois dernier s\'ajoute à ce mois-ci.';

  @override
  String get financeCarryLast => 'Du mois dernier seulement';

  @override
  String get financeCarryAll => 'S\'accumule chaque mois';

  @override
  String financeBudgetField(String name) {
    return 'Limite mensuelle pour $name';
  }

  @override
  String get financeBudgetRemove => 'Retirer la limite';

  @override
  String get financeNoLimit => 'Sans limite';

  @override
  String get financeCategories => 'Où c\'est parti';

  @override
  String get financeOther => 'Autre';

  @override
  String get financeTrend => 'Dépenses par mois';

  @override
  String get financeRecent => 'Entrées récentes';

  @override
  String get financeHistory => 'Historique';

  @override
  String get financeHistorySearch => 'Chercher dans les descriptions';

  @override
  String get financeEmptyTitle => 'Un départ clair';

  @override
  String get financeEmptyMessage =>
      'Ajoutez ce qui rentre et ce qui sort. Le mois se calcule tout seul.';

  @override
  String get financeFieldAmount => 'Montant';

  @override
  String get financeAmountInvalid => 'Saisissez un montant supérieur à zéro';

  @override
  String get financeFieldDescription => 'Description';

  @override
  String get financeFieldDescriptionHint => 'C\'était pour quoi ?';

  @override
  String get financeFieldDay => 'Date';

  @override
  String get financeFieldStarred => 'Important';

  @override
  String get financeFieldStarredDetail => 'Apparaît aussi sur votre ligne de vie';

  @override
  String get financeFromSubscription => 'Issue d\'un abonnement';

  @override
  String get financeDeleteTitle => 'Supprimer cette entrée ?';

  @override
  String get financeDeleteMessage => 'Elle disparaît de tous les totaux.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Renouvellements encore attendus ce mois-ci : $amount';
  }

  @override
  String get entryPartAdd => 'Séparer une partie';

  @override
  String get entryPartAddDetail => 'Par exemple le savon parmi les courses';

  @override
  String get entryPartsTooMuch => 'Les parties dépassent le montant';

  @override
  String get entryReceipt => 'Reçu';

  @override
  String get rulesTitle => 'Règles de catégorie';

  @override
  String get rulesIntro =>
      'Les paiements de votre banque qui contiennent ces mots reçoivent leur catégorie tout seuls.';

  @override
  String get rulesNew => 'Nouvelle règle';

  @override
  String get rulesWords => 'Mots dans le paiement';

  @override
  String get rulesWordsHint => 'Par exemple le nom d\'un magasin';

  @override
  String get rangeAny => 'Toutes les dates';

  @override
  String get rangeOwn => 'Choisir les jours';

  @override
  String get rangeFirst => 'Premier jour';

  @override
  String get rangeLast => 'Dernier jour';

  @override
  String get accountsTitle => 'Comptes';

  @override
  String get accountsField => 'Compte';

  @override
  String get accountsNone => 'Aucun compte';

  @override
  String get accountsNew => 'Nouveau compte';

  @override
  String get accountsEdit => 'Modifier le compte';

  @override
  String get accountsTotal => 'Tous les comptes réunis';

  @override
  String get accountsBalance => 'Solde';

  @override
  String get accountsEmptyTitle => 'Où se trouve votre argent';

  @override
  String get accountsEmptyMessage =>
      'Ajoutez vos comptes bancaires, cartes et espèces pour voir ce qu\'il y a dessus.';

  @override
  String get accountsNameHint => 'Par exemple Compte courant';

  @override
  String get accountsOpening => 'Ce qu\'il y avait au départ';

  @override
  String get accountsOpeningDetail => 'Avant la première entrée que vous ajoutez dans Vaelo.';

  @override
  String get accountsHas => 'Avoir';

  @override
  String get accountsOwes => 'Dette';

  @override
  String get accountsGone => 'Compte supprimé';

  @override
  String get accountsNoMoves => 'Ce qui sort de ce compte ou y arrive s\'affiche ici.';

  @override
  String get accountsDeleteTitle => 'Supprimer ce compte ?';

  @override
  String get accountsDeleteMessage =>
      'Ses entrées restent, mais n\'appartiennent plus à aucun compte.';

  @override
  String get transfersTitle => 'Virements';

  @override
  String get transferNew => 'Transférer de l\'argent';

  @override
  String get transferEdit => 'Modifier le virement';

  @override
  String get transferFrom => 'De';

  @override
  String get transferTo => 'Vers';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return 'De : $name';
  }

  @override
  String transferToName(String name) {
    return 'Vers : $name';
  }

  @override
  String get transferSame => 'Choisissez deux comptes différents';

  @override
  String get transferNote => 'Un virement ne compte ni comme revenu ni comme dépense.';

  @override
  String get transferDeleteTitle => 'Supprimer ce virement ?';

  @override
  String get statementTitle => 'Relevé bancaire';

  @override
  String get statementImport => 'Importer un relevé bancaire';

  @override
  String get statementImportDetail =>
      'Ajoute les paiements d\'un fichier de votre banque : CSV, OFX, QIF, CAMT ou MT940';

  @override
  String get statementEmpty =>
      'Aucun paiement trouvé. Choisissez un fichier CSV, OFX, QIF, CAMT ou MT940 de votre banque.';

  @override
  String get statementNothing => 'Aucun paiement avec ces colonnes';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouveaux paiements',
      one: '$count nouveau paiement',
      zero: 'Aucun nouveau paiement',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paiements sont déjà dans Vaelo et seront ignorés.',
      one: '$count paiement est déjà dans Vaelo et sera ignoré.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paiements ajoutés',
      one: '$count paiement ajouté',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Colonnes du fichier';

  @override
  String statementColumn(String number) {
    return 'Colonne $number';
  }

  @override
  String get statementOrder => 'Ordre dans la date';

  @override
  String get statementDayFirst => 'Jour, puis mois';

  @override
  String get statementMonthFirst => 'Mois, puis jour';

  @override
  String get statementIncome => 'Colonne à part pour les revenus';

  @override
  String get statementPlus => 'Montants sans signe moins';

  @override
  String get subsTitle => 'Abonnements';

  @override
  String get subsNew => 'Nouvel abonnement';

  @override
  String get subsEdit => 'Modifier l\'abonnement';

  @override
  String get subsPerMonth => 'Par mois';

  @override
  String get subsPerYear => 'Par an';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count abonnements actifs',
      one: '$count abonnement actif',
      zero: 'Aucun abonnement actif',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Prochain : $name, $day';
  }

  @override
  String get subsUpcoming => 'À venir';

  @override
  String get subsPaused => 'En pause';

  @override
  String get subsOver => 'Terminé';

  @override
  String subsInstalment(String number, String total) {
    return '$number sur $total';
  }

  @override
  String get subsEmptyTitle => 'Rien ne se renouvelle encore';

  @override
  String get subsEmptyMessage =>
      'Ajoutez ce que vous payez régulièrement. Chaque renouvellement devient une dépense le jour prévu.';

  @override
  String get subsFieldName => 'Nom';

  @override
  String get subsFieldNameHint => 'Par exemple Musique en streaming';

  @override
  String get subsFieldCycle => 'Facturation';

  @override
  String get subsWeekly => 'Par semaine';

  @override
  String get subsMonthly => 'Par mois';

  @override
  String get subsQuarterly => 'Par trimestre';

  @override
  String get subsYearly => 'Par an';

  @override
  String get subsPerWeekShort => '/ semaine';

  @override
  String get subsPerMonthShort => '/ mois';

  @override
  String get subsPerQuarterShort => '/ trimestre';

  @override
  String get subsPerYearShort => '/ an';

  @override
  String get subsFieldStart => 'Premier paiement';

  @override
  String get subsFieldStartDetail => 'Les renouvellements passés ne sont pas ajoutés';

  @override
  String get subsFieldNote => 'Note';

  @override
  String get subsFieldNoteHint => 'Formule, compte ou façon de résilier';

  @override
  String get subsReminderDay => 'Le jour même';

  @override
  String get subsPause => 'Suspendre';

  @override
  String get subsResume => 'Reprendre';

  @override
  String get subsPausedToast => 'En pause. Aucun renouvellement avant la reprise.';

  @override
  String get subsResumedToast => 'Abonnement repris';

  @override
  String get subsDeleteTitle => 'Supprimer cet abonnement ?';

  @override
  String get subsDeleteMessage => 'Les paiements déjà ajoutés restent dans l\'historique.';

  @override
  String subsRenews(String day) {
    return 'Se renouvelle : $day';
  }

  @override
  String get subsBookedOnce =>
      'Les renouvellements s\'ajoutent automatiquement à vos dépenses, une seule fois.';

  @override
  String get subsIncome => 'Revenu régulier';

  @override
  String get subsIncomeNew => 'Nouveau revenu régulier';

  @override
  String get subsIncomeEdit => 'Modifier le revenu régulier';

  @override
  String subsIncomeNext(String day) {
    return 'Prochain versement : $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Supprimer ce revenu régulier ?';

  @override
  String get calendarTitle => 'Calendrier';

  @override
  String get calendarMonth => 'Mois';

  @override
  String get calendarWeek => 'Semaine';

  @override
  String get calendarDay => 'Jour';

  @override
  String get calendarPreviousDay => 'Jour précédent';

  @override
  String get calendarNextDay => 'Jour suivant';

  @override
  String get calendarNewEvent => 'Nouvel événement';

  @override
  String get calendarEditEvent => 'Modifier l\'événement';

  @override
  String get calendarToday => 'Aller à aujourd\'hui';

  @override
  String get calendarEvents => 'Événements';

  @override
  String get calendarFilterTasks => 'Tâches';

  @override
  String get calendarFilterHabits => 'Habitudes';

  @override
  String get calendarFilterGoals => 'Objectifs';

  @override
  String get calendarFilterMoney => 'Abonnements';

  @override
  String get calendarNothing => 'Rien de prévu';

  @override
  String get calendarNothingMessage => 'Une journée libre. Profitez-en ou remplissez-la.';

  @override
  String get calendarUpcoming => 'Événements à venir';

  @override
  String get calendarNoUpcoming => 'Aucun événement dans les 60 prochains jours.';

  @override
  String get calendarFieldTitle => 'Titre';

  @override
  String get calendarFieldTitleHint => 'Que se passe-t-il ?';

  @override
  String get calendarFieldAllDay => 'Toute la journée';

  @override
  String get calendarFieldStarts => 'Début';

  @override
  String get calendarFieldEnds => 'Fin';

  @override
  String get calendarFieldLocation => 'Lieu';

  @override
  String get calendarFieldLocationHint => 'Où ?';

  @override
  String get calendarFieldNotes => 'Notes';

  @override
  String get calendarFieldNotesHint => 'Ce qu\'il ne faut pas oublier';

  @override
  String get calendarEndInvalid => 'La fin précède le début';

  @override
  String get calendarDeleteTitle => 'Supprimer cet événement ?';

  @override
  String get calendarDeleteMessage => 'L\'événement et son rappel sont supprimés.';

  @override
  String get calendarGoalDue => 'Date cible de l\'objectif';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Étape de : $goal';
  }

  @override
  String get calendarHabitDone => 'Fait';

  @override
  String get calendarRenewal => 'Renouvellement d\'abonnement';

  @override
  String get calendarPreviousWeek => 'Semaine précédente';

  @override
  String get calendarNextWeek => 'Semaine suivante';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '$count élément',
      zero: 'rien de prévu',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'jusqu\'au $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Seulement le $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return 'Le $day et après';
  }

  @override
  String get calendarDeleteAll => 'Toutes les dates';

  @override
  String get calendarFieldUntil => 'Répéter jusqu\'au';

  @override
  String get calendarSaveTitle => 'Que faut-il modifier ?';

  @override
  String get focusTitle => 'Focus';

  @override
  String get focusToday => 'Temps de focus aujourd\'hui';

  @override
  String focusGoalOf(String goal) {
    return 'objectif : $goal';
  }

  @override
  String get focusStart => 'Commencer';

  @override
  String get focusPhaseFocus => 'Focus';

  @override
  String get focusPhaseShortBreak => 'Pause courte';

  @override
  String get focusPhaseLongBreak => 'Pause longue';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Tour $round sur $rounds';
  }

  @override
  String get focusPause => 'Pause';

  @override
  String get focusResume => 'Reprendre';

  @override
  String get focusFinish => 'Terminer maintenant';

  @override
  String get focusSkipBreak => 'Passer la pause';

  @override
  String get focusFinishTitle => 'Terminer cette session ?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Le temps déjà passé est conservé : $minutes.';
  }

  @override
  String get focusFinishShortMessage =>
      'Moins d\'une minute s\'est écoulée, rien n\'est donc enregistré.';

  @override
  String get focusPausedState => 'En pause';

  @override
  String get focusReturn => 'Ouvrir la session';

  @override
  String focusEndsAt(String time) {
    return 'Fin à $time';
  }

  @override
  String focusSince(String time) {
    return 'Depuis $time';
  }

  @override
  String get focusPlanTitle => 'Rythme';

  @override
  String get focusPlanEdit => 'Ajuster le rythme';

  @override
  String get focusFieldLength => 'Focus';

  @override
  String get focusFieldShortBreak => 'Pause courte';

  @override
  String get focusFieldLongBreak => 'Pause longue';

  @override
  String get focusFieldRounds => 'Tours avant une pause longue';

  @override
  String get focusFieldGoal => 'Objectif quotidien';

  @override
  String get focusOpenEnded => 'Chronomètre';

  @override
  String get focusOpenEndedDetail => 'Compte jusqu\'à ce que vous ayez fini';

  @override
  String get focusPresets => 'Vos rythmes';

  @override
  String get focusPresetName => 'Enregistrer ce rythme sous…';

  @override
  String get focusAutoStart => 'Enchaîner tout seul';

  @override
  String get focusAutoStartDetail =>
      'Pauses et tours se suivent sans toucher l\'écran tant que Vaelo est ouvert';

  @override
  String get focusKeepAwake => 'Garder l\'écran allumé';

  @override
  String get focusKeepAwakeDetail => 'Pendant que le minuteur est affiché';

  @override
  String get focusTask => 'Vous travaillez sur';

  @override
  String get focusTaskNone => 'Rien de précis';

  @override
  String get focusTaskPick => 'Sur quoi allez-vous travailler ?';

  @override
  String get focusDoneTitle => 'Bien joué';

  @override
  String focusDoneMessage(String time) {
    return '$time d\'attention sans partage.';
  }

  @override
  String get focusBreakDoneTitle => 'Ça va mieux ?';

  @override
  String get focusBreakDoneMessage => 'Votre pause est finie. C\'est quand vous voulez.';

  @override
  String get focusStartShortBreak => 'Lancer la pause courte';

  @override
  String get focusStartLongBreak => 'Lancer la pause longue';

  @override
  String get focusStartNext => 'Lancer le tour suivant';

  @override
  String get focusLeave => 'Fini pour l\'instant';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Cette semaine';

  @override
  String get focusGoalLine => 'Objectif';

  @override
  String get focusHistory => 'Historique des sessions';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions',
      one: '$count session',
      zero: 'Aucune session',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Ajouter une session';

  @override
  String get focusSessionEdit => 'Modifier la session';

  @override
  String get focusSessionLength => 'Durée de concentration';

  @override
  String get focusSessionAhead => 'Cette session se terminerait dans le futur';

  @override
  String get focusAverage => 'Moyenne par jour actif';

  @override
  String get focusBestDay => 'Meilleur jour';

  @override
  String get focusSessionFull => 'Complète';

  @override
  String get focusSessionPart => 'Arrêtée avant la fin';

  @override
  String get focusDeleteTitle => 'Supprimer cette session ?';

  @override
  String get focusDeleteMessage => 'Son temps et ses XP sont supprimés.';

  @override
  String get focusEmptyTitle => 'De la place pour penser';

  @override
  String get focusEmptyMessage =>
      'Choisissez une chose, lancez le minuteur et laissez le reste attendre.';

  @override
  String get focusExactTitle => 'Un minuteur qui sonne à l\'heure';

  @override
  String get focusExactMessage =>
      'Android peut retarder le signal de fin si Vaelo n\'a pas le droit de programmer des alarmes exactes.';

  @override
  String get focusExactAllow => 'Autoriser';

  @override
  String get focusMinimize => 'Réduire';

  @override
  String get journalTitle => 'Journal';

  @override
  String get journalToday => 'Comment était la journée ?';

  @override
  String get journalWrite => 'Écrire la page du jour';

  @override
  String get journalContinue => 'Continuer la page du jour';

  @override
  String get journalSearch => 'Chercher dans vos pages';

  @override
  String get journalMoodQuestion => 'Comment vous sentez-vous ?';

  @override
  String get journalMoodRough => 'Rude';

  @override
  String get journalMoodLow => 'Morose';

  @override
  String get journalMoodSteady => 'Stable';

  @override
  String get journalMoodGood => 'Bien';

  @override
  String get journalMoodRadiant => 'Radieux';

  @override
  String get journalHighlight => 'Le meilleur moment du jour';

  @override
  String get journalHighlightHint => 'Une petite chose compte aussi';

  @override
  String get journalRating => 'Comment s\'est passée la journée ?';

  @override
  String journalRatingValue(String rating) {
    return '$rating sur 10';
  }

  @override
  String get journalQuestions => 'Trois questions';

  @override
  String get journalOwnQuestions => 'Vos propres questions';

  @override
  String get journalOwnIntro => 'Le journal les pose chaque jour.';

  @override
  String get journalQuestionNew => 'Nouvelle question';

  @override
  String get journalQuestionEdit => 'Modifier la question';

  @override
  String get journalQuestionHint => 'Par exemple : qu\'est-ce qui m\'a fait rire ?';

  @override
  String get journalQuestionDrop => 'Ne plus poser';

  @override
  String get journalQuestionsAside => 'Plus posées';

  @override
  String get journalQuestionAgain => 'Poser à nouveau';

  @override
  String get journalVaeloQuestions => 'Questions de Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Trois par jour, toujours différentes';

  @override
  String get journalAnswerHint => 'Votre réponse';

  @override
  String get journalReflection => 'Autre chose en tête ?';

  @override
  String get journalReflectionHint => 'Écrivez librement. Tout reste sur votre appareil.';

  @override
  String get journalPromptGrateful => 'Pour quoi ressentez-vous de la gratitude aujourd\'hui ?';

  @override
  String get journalPromptLearned => 'Qu\'avez-vous appris aujourd\'hui ?';

  @override
  String get journalPromptProud => 'Quelle est votre fierté du jour ?';

  @override
  String get journalPromptChallenge =>
      'Qu\'est-ce qui a été difficile, et comment y avez-vous fait face ?';

  @override
  String get journalPromptEnergy =>
      'Qu\'est-ce qui vous a donné de l\'énergie, et qu\'est-ce qui vous en a pris ?';

  @override
  String get journalPromptKindness => 'Qui a été gentil avec vous, ou qui avez-vous aidé ?';

  @override
  String get journalPromptDifferently => 'Que feriez-vous autrement ?';

  @override
  String get journalPromptLookingForward => 'Qu\'attendez-vous avec impatience ?';

  @override
  String get journalPromptLetGo => 'Que pouvez-vous laisser derrière vous ce soir ?';

  @override
  String get journalEmptyTitle => 'Votre histoire commence ici';

  @override
  String get journalEmptyMessage =>
      'Quelques lignes sincères par jour. Chiffrées, et uniquement sur cet appareil.';

  @override
  String get journalEntries => 'Pages';

  @override
  String get journalMonthEmpty => 'Aucune page ce mois-ci.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours d\'affilée',
      one: '$days jour d\'affilée',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Supprimer cette page ?';

  @override
  String get journalNoWords => 'Humeur seule';

  @override
  String get journalPrivate => 'Privé. Ne quitte jamais cet appareil.';

  @override
  String get journalFuture => 'Ce jour n\'est pas encore arrivé.';

  @override
  String get reviewTitle => 'Bilan de la semaine';

  @override
  String get reviewScore => 'Score de la semaine';

  @override
  String reviewScoreUp(String points) {
    return '$points points de plus que la semaine d\'avant';
  }

  @override
  String reviewScoreDown(String points) {
    return '$points points de moins que la semaine d\'avant';
  }

  @override
  String get reviewScoreSame => 'Comme la semaine d\'avant';

  @override
  String get reviewScoreNone =>
      'Pas encore assez de données. Le score apparaît dès que vous planifiez, suivez ou vous concentrez.';

  @override
  String get reviewCompleted => 'Terminées';

  @override
  String get reviewPostponed => 'Reportées';

  @override
  String get reviewHabitRate => 'Habitudes tenues';

  @override
  String get reviewFocusTime => 'Temps de focus';

  @override
  String get reviewCompletedTasks => 'Ce que vous avez accompli';

  @override
  String get reviewPostponedTasks => 'Ce qui a été reporté';

  @override
  String get reviewNoCompleted => 'Aucune tâche terminée cette semaine.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'et $count de plus',
    );
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Habitudes';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done sur $expected';
  }

  @override
  String get reviewGoals => 'Objectifs en mouvement';

  @override
  String reviewGoalChange(String before, String after) {
    return 'De $before à $after';
  }

  @override
  String get reviewNoGoals => 'Aucun objectif n\'a avancé cette semaine.';

  @override
  String get reviewMoney => 'Argent';

  @override
  String get reviewMoneyNet => 'Reste';

  @override
  String get reviewMood => 'Humeur moyenne';

  @override
  String get reviewNotes => 'Vos notes';

  @override
  String get reviewWins => 'Qu\'est-ce qui s\'est bien passé ?';

  @override
  String get reviewWinsHint => 'Les victoires, petites et grandes';

  @override
  String get reviewLessons => 'Que retenez-vous ?';

  @override
  String get reviewLessonsHint => 'Une chose à garder, à changer ou à arrêter';

  @override
  String get reviewIntentions => 'Intentions de la semaine';

  @override
  String get reviewNextIntentions => 'Prévoir pour la semaine prochaine';

  @override
  String get reviewIntentionHint => 'Une chose qui compte';

  @override
  String get reviewIntentionRemove => 'Retirer l\'intention';

  @override
  String get reviewIntention => 'Intention';

  @override
  String get reviewNoIntentions => 'Rien de prévu pour cette semaine.';

  @override
  String get achTitle => 'Succès';

  @override
  String achLevel(String level) {
    return 'Niveau $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP avant le niveau $level';
  }

  @override
  String get achBadges => 'Badges';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked sur $total';
  }

  @override
  String get achGroupTasks => 'Choses accomplies';

  @override
  String get achGroupHabits => 'Habitudes';

  @override
  String get achGroupFocus => 'Focus';

  @override
  String get achGroupGoals => 'Objectifs';

  @override
  String get achGroupReflection => 'Réflexion';

  @override
  String get achGroupConsistency => 'Constance';

  @override
  String achProgress(String value, String target) {
    return '$value sur $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Obtenu : $day';
  }

  @override
  String get achLocked => 'Pas encore obtenu';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Mondes de couleur';

  @override
  String get achRewardsMessage =>
      'De nouveaux niveaux débloquent de nouvelles couleurs pour toute l\'application.';

  @override
  String achRewardLocked(String level) {
    return 'Au niveau $level';
  }

  @override
  String get achRewardApplied => 'Appliqué';

  @override
  String get achHistory => 'Historique des XP';

  @override
  String get achHistoryEmpty => 'Les XP apparaissent ici dès que vous terminez quelque chose.';

  @override
  String get achXpWeek => 'XP des 7 derniers jours';

  @override
  String get achSourceTask => 'Tâche terminée';

  @override
  String get achSourceHabit => 'Habitude tenue';

  @override
  String get achSourceFocus => 'Session de focus';

  @override
  String get achSourceGoal => 'Objectif atteint';

  @override
  String get achSourceMilestone => 'Étape atteinte';

  @override
  String get achSourceJournal => 'Page de journal';

  @override
  String get achSourceReview => 'Bilan de la semaine';

  @override
  String get achSourceAchievement => 'Badge obtenu';

  @override
  String get achUnlockedTitle => 'Badge obtenu';

  @override
  String achLevelUpTitle(String level) {
    return 'Niveau $level';
  }

  @override
  String get achLevelUpMessage => 'Votre travail régulier porte ses fruits.';

  @override
  String achLevelUpReward(String name) {
    return '$name est maintenant disponible dans Mondes de couleur.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count badges obtenus',
      one: '$count badge obtenu',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Vous n\'avez pas chômé. Retrouvez-les tous dans Succès.';

  @override
  String get achContinue => 'Continuer';

  @override
  String get achView => 'Tout voir';

  @override
  String get auraDawn => 'Aurore';

  @override
  String get auraTide => 'Marée';

  @override
  String get auraPolar => 'Polaire';

  @override
  String get auraRosewood => 'Bois de rose';

  @override
  String get auraMeadow => 'Prairie';

  @override
  String get auraTwilight => 'Crépuscule';

  @override
  String get auraSolar => 'Solaire';

  @override
  String get badgeFirstStep => 'Premier pas';

  @override
  String get badgeFirstStepInfo => 'Terminez votre première tâche';

  @override
  String get badgeSteadyHands => 'Mains sûres';

  @override
  String get badgeSteadyHandsInfo => 'Terminez 25 tâches';

  @override
  String get badgeCentury => 'Centaine';

  @override
  String get badgeCenturyInfo => 'Terminez 100 tâches';

  @override
  String get badgeUnstoppable => 'Inarrêtable';

  @override
  String get badgeUnstoppableInfo => 'Terminez 500 tâches';

  @override
  String get badgeEyeOnTheBall => 'L\'œil sur l\'essentiel';

  @override
  String get badgeEyeOnTheBallInfo => 'Terminez 20 tâches de haute priorité';

  @override
  String get badgeThreeInARow => 'Trois d\'affilée';

  @override
  String get badgeThreeInARowInfo => 'Terminez une tâche 3 jours d\'affilée';

  @override
  String get badgeWeekOfWins => 'Semaine de victoires';

  @override
  String get badgeWeekOfWinsInfo => 'Terminez une tâche 7 jours d\'affilée';

  @override
  String get badgeMonthOfWins => 'Mois de victoires';

  @override
  String get badgeMonthOfWinsInfo => 'Terminez une tâche 30 jours d\'affilée';

  @override
  String get badgeSeedPlanted => 'Graine plantée';

  @override
  String get badgeSeedPlantedInfo => 'Cochez une habitude pour la première fois';

  @override
  String get badgeWeekStreak => 'Rythme';

  @override
  String get badgeWeekStreakInfo => 'Atteignez une série de 7 pour une habitude';

  @override
  String get badgeTakingRoot => 'Prendre racine';

  @override
  String get badgeTakingRootInfo => 'Atteignez une série de 21 pour une habitude';

  @override
  String get badgeSecondNature => 'Seconde nature';

  @override
  String get badgeSecondNatureInfo => 'Atteignez une série de 66 pour une habitude';

  @override
  String get badgeHundredCheckIns => 'Cent fois';

  @override
  String get badgeHundredCheckInsInfo => 'Cochez des habitudes 100 fois';

  @override
  String get badgeDeepBreath => 'Grande inspiration';

  @override
  String get badgeDeepBreathInfo => 'Terminez votre première session de focus';

  @override
  String get badgeInTheZone => 'Dans le flux';

  @override
  String get badgeInTheZoneInfo => 'Concentrez-vous 2 heures en un jour';

  @override
  String get badgeTenHours => 'Dix heures au calme';

  @override
  String get badgeTenHoursInfo => 'Concentrez-vous 10 heures au total';

  @override
  String get badgeFiftyHours => 'Maître du silence';

  @override
  String get badgeFiftyHoursInfo => 'Concentrez-vous 50 heures au total';

  @override
  String get badgeFirstMilestone => 'Sur la carte';

  @override
  String get badgeFirstMilestoneInfo => 'Atteignez votre première étape';

  @override
  String get badgeSummit => 'Sommet';

  @override
  String get badgeSummitInfo => 'Atteignez un objectif';

  @override
  String get badgeMountainRange => 'Chaîne de montagnes';

  @override
  String get badgeMountainRangeInfo => 'Atteignez 5 objectifs';

  @override
  String get badgeDearDiary => 'Cher journal';

  @override
  String get badgeDearDiaryInfo => 'Écrivez votre première page de journal';

  @override
  String get badgeHonestWeek => 'Semaine sincère';

  @override
  String get badgeHonestWeekInfo => 'Écrivez votre journal 7 jours d\'affilée';

  @override
  String get badgePenInHand => 'Plume en main';

  @override
  String get badgePenInHandInfo => 'Écrivez 25 notes';

  @override
  String get badgeLookingBack => 'Regard en arrière';

  @override
  String get badgeLookingBackInfo => 'Écrivez votre premier bilan de la semaine';

  @override
  String get badgeFourSundays => 'Quatre dimanches';

  @override
  String get badgeFourSundaysInfo => 'Écrivez 4 bilans de la semaine';

  @override
  String get badgeLevelFive => 'En ascension';

  @override
  String get badgeLevelFiveInfo => 'Atteignez le niveau 5';

  @override
  String get badgeLevelTen => 'Plein soleil';

  @override
  String get badgeLevelTenInfo => 'Atteignez le niveau 10';

  @override
  String get badgeSaveTheDate => 'Date retenue';

  @override
  String get badgeSaveTheDateInfo => 'Ajoutez votre premier événement à l\'agenda';

  @override
  String get badgeWellPlanned => 'Bien organisé';

  @override
  String get badgeWellPlannedInfo => 'Ajoutez 25 événements à l\'agenda';

  @override
  String get badgeEveryCoin => 'Chaque sou compte';

  @override
  String get badgeEveryCoinInfo => 'Notez votre premier revenu ou votre première dépense';

  @override
  String get badgeClearView => 'Vue claire';

  @override
  String get badgeClearViewInfo => 'Notez des revenus ou des dépenses sur 30 jours différents';

  @override
  String get badgeInThePlus => 'Dans le vert';

  @override
  String get badgeInThePlusInfo => 'Terminez un mois avec plus de revenus que de dépenses';

  @override
  String get timelineTitle => 'Ligne de vie';

  @override
  String get timelineTasks => 'Tâches';

  @override
  String get timelineHabits => 'Habitudes';

  @override
  String get timelineGoals => 'Objectifs';

  @override
  String get timelineFocus => 'Focus';

  @override
  String get timelineJournal => 'Journal';

  @override
  String get timelineNotes => 'Notes';

  @override
  String get timelineMoney => 'Argent';

  @override
  String get timelineBadges => 'Badges';

  @override
  String get timelineTaskDone => 'Tâche terminée';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Série de $days jours atteinte',
      one: 'Série de $days jour atteinte',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Étape atteinte';

  @override
  String get timelineGoal => 'Objectif atteint';

  @override
  String timelineFocused(String time) {
    return 'Focus pendant $time';
  }

  @override
  String get timelineJournalWritten => 'Page de journal écrite';

  @override
  String get timelineNoteWritten => 'Note écrite';

  @override
  String get timelineEvent => 'Événement';

  @override
  String get timelineReview => 'Retour sur une semaine';

  @override
  String timelineMoneyIn(String amount) {
    return 'Reçu : $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Dépensé : $amount';
  }

  @override
  String get timelineBadge => 'Badge obtenu';

  @override
  String get timelineEmptyTitle => 'Votre ligne commence aujourd\'hui';

  @override
  String get timelineEmptyMessage =>
      'Tâches terminées, séries, notes et étapes se rassemblent ici.';

  @override
  String get timelineAllTime => 'Depuis le début';

  @override
  String get statsTitle => 'Statistiques';

  @override
  String get statsDay => 'Jour';

  @override
  String get statsWeek => 'Semaine';

  @override
  String get statsMonth => 'Mois';

  @override
  String get statsYear => 'Année';

  @override
  String statsYearTitle(String year) {
    return 'Votre année $year';
  }

  @override
  String get statsYearBest => 'Meilleur mois';

  @override
  String get statsYearHabit => 'Habitude la plus suivie';

  @override
  String get statsScore => 'Score de productivité';

  @override
  String get statsScoreInfo => 'Comment fonctionne le score';

  @override
  String get statsScoreExplain =>
      'Le score tient compte des tâches terminées (40), des habitudes tenues (30), du focus par rapport à votre objectif (20) et des jours de journal (10). Ce que vous n\'utilisez pas n\'est pas compté et ne fait donc jamais baisser le score.';

  @override
  String get statsNoData => 'Rien d\'enregistré sur cette période';

  @override
  String get statsNoDataMessage =>
      'Prévoyez une tâche, cochez une habitude ou concentrez-vous un moment.';

  @override
  String get statsGrowth => 'Évolution dans le temps';

  @override
  String get statsTasks => 'Tâches';

  @override
  String get statsTaskRate => 'Taux d\'achèvement';

  @override
  String get statsTasksDone => 'Terminées par jour';

  @override
  String get statsTasksDoneMonth => 'Terminées par mois';

  @override
  String statsDoneOf(String done, String total) {
    return '$done sur $total terminées';
  }

  @override
  String get statsHabits => 'Habitudes';

  @override
  String get statsHabitRate => 'Taux de réussite';

  @override
  String statsHabitDone(String done, String expected) {
    return '$done sur $expected tenues';
  }

  @override
  String get statsFocus => 'Focus';

  @override
  String get statsFocusPerDay => 'Focus par jour';

  @override
  String get statsFocusPerMonth => 'Focus par mois';

  @override
  String get statsGoals => 'Progression des objectifs';

  @override
  String get statsMoney => 'Argent';

  @override
  String get statsMoneyPerDay => 'Dépenses par jour';

  @override
  String get statsMood => 'Humeur';

  @override
  String get statsPrevious => 'Période précédente';

  @override
  String get statsNext => 'Période suivante';

  @override
  String statsPoints(String points) {
    return '$points pts';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points par rapport à la période d\'avant';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points par rapport à la période d\'avant';
  }

  @override
  String get statsVersusSame => 'Aucun changement par rapport à la période d\'avant';

  @override
  String get dashMorning => 'Bonjour';

  @override
  String get dashAfternoon => 'Bon après-midi';

  @override
  String get dashEvening => 'Bonsoir';

  @override
  String get dashNight => 'Bonne nuit';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'de la journée accompli';

  @override
  String get dashNothingPlanned => 'Rien de prévu pour l\'instant';

  @override
  String get dashClear => 'Tout est fait pour aujourd\'hui';

  @override
  String get dashArcLabel => 'Progression du jour';

  @override
  String get dashAgenda => 'À suivre';

  @override
  String get dashAgendaEmpty => 'Votre journée est ouverte. Ajoutez ce qui compte le plus.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count priorités',
      one: '$count priorité',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'À venir';

  @override
  String get dashOverdue => 'En retard';

  @override
  String get dashOverdueMove => 'Tout déplacer à aujourd\'hui';

  @override
  String get dashOverdueMoved => 'Déplacé à aujourd\'hui';

  @override
  String get dashHabits => 'Habitudes';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done sur $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count habitudes manquées hier',
      one: '$count habitude manquée hier',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Commencez par une petite habitude.';

  @override
  String get dashGoals => 'Objectifs';

  @override
  String get dashGoalsEmpty => 'Qu\'aimeriez-vous atteindre ?';

  @override
  String get dashFocus => 'Focus du jour';

  @override
  String get dashFocusStart => 'Commencer';

  @override
  String get dashMoney => 'Argent ce mois-ci';

  @override
  String dashMoneySpent(String month) {
    return 'dépensés en $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Notez la première dépense de ce mois ($month).';
  }

  @override
  String get dashMood => 'Comment allez-vous ?';

  @override
  String get dashReviewReady => 'Le bilan de votre semaine est prêt';

  @override
  String get dashReviewReadyMessage =>
      'Regardez comment s\'est passée la semaine et préparez la suivante.';

  @override
  String get dashIntentions => 'Intentions de la semaine';

  @override
  String get dashIntentionsEmpty => 'Choisissez ce qui compte cette semaine.';

  @override
  String get dashSpark => 'Une pensée pour aujourd\'hui';

  @override
  String get dashMemories => 'Ce jour-là';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il y a $count mois',
      one: 'Il y a 1 mois',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il y a $count ans',
      one: 'Il y a 1 an',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Personnaliser Aujourd\'hui';

  @override
  String get dashCustomizeMessage =>
      'Glissez pour réordonner. Désactivez ce dont vous n\'avez pas besoin.';

  @override
  String get dashQuickTask => 'Tâche';

  @override
  String get dashQuickHabit => 'Habitude';

  @override
  String get dashQuickGoal => 'Objectif';

  @override
  String get dashQuickNote => 'Note';

  @override
  String get dashQuickExpense => 'Dépense';

  @override
  String get dashQuickIncome => 'Revenu';

  @override
  String get dashQuickEvent => 'Événement';

  @override
  String get dashQuickFocus => 'Focus';

  @override
  String get dashQuickJournal => 'Journal';

  @override
  String get dashCreateTitle => 'Qu\'avez-vous en tête ?';

  @override
  String get shareTitle => 'Que voulez-vous en faire ?';

  @override
  String get shareUnknown => 'Vaelo ne peut pas ouvrir ce fichier.';

  @override
  String get spark1 => 'Une chose finie vaut mieux que cinq commencées.';

  @override
  String get spark2 => 'De petits pas, chaque jour, finissent par faire du chemin.';

  @override
  String get spark3 => 'Commencez avant de vous sentir prêt.';

  @override
  String get spark4 => 'Le repos fait partie du travail, il ne l\'interrompt pas.';

  @override
  String get spark5 => 'Faites le plus dur tant que la journée est jeune.';

  @override
  String get spark6 => 'Ce que vous répétez, vous le devenez.';

  @override
  String get spark7 => 'Laissez dans la journée un peu de place à la chance.';

  @override
  String get spark8 =>
      'Le progrès aime la compagnie. Associez une habitude à ce que vous faites déjà.';

  @override
  String get spark9 => 'Un plan clair est une forme de calme.';

  @override
  String get spark10 => 'Vous n\'avez pas à tout faire. Juste la prochaine chose.';

  @override
  String get spark11 =>
      'L\'attention est le plus rare des cadeaux. Offrez-la à une seule chose.';

  @override
  String get spark12 => 'Hier est une leçon, pas une condamnation.';

  @override
  String get spark13 => 'Rendez le départ facile et l\'abandon difficile.';

  @override
  String get spark14 => 'Dites non une fois, et vous direz oui à mieux.';

  @override
  String get spark15 => 'Lentement, c\'est fluide, et le fluide arrive à bon port.';

  @override
  String get spark16 => 'Fêtez les jours ordinaires. Ils portent tous les autres.';

  @override
  String get spark17 => 'Si cela prend deux minutes, prenez ces deux minutes maintenant.';

  @override
  String get spark18 => 'Le soleil se lève sans bruit. Le bon travail aussi.';

  @override
  String get spark19 => 'Finissez la journée, puis laissez-la partir.';

  @override
  String get spark20 => 'La curiosité vous mènera plus loin que la pression.';

  @override
  String get spark21 => 'Écrivez-le, et votre esprit pourra le lâcher.';

  @override
  String get hubTitle => 'Espaces';

  @override
  String get hubPlan => 'Planifier';

  @override
  String get hubReflect => 'Réfléchir';

  @override
  String get hubGrow => 'Grandir';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count événements ce jour',
      one: '$count événement ce jour',
      zero: 'Aucun événement ce jour',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objectifs en cours',
      one: '$count objectif en cours',
      zero: 'Aucun objectif en cours',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes',
      one: '$count note',
      zero: 'Pas encore de notes',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '$amount dépensés ce mois-ci';
  }

  @override
  String hubFocus(String time) {
    return '$time aujourd\'hui';
  }

  @override
  String get hubFocusRunning => 'Session en cours';

  @override
  String get hubJournalToday => 'Écrit aujourd\'hui';

  @override
  String get hubJournalOpen => 'Rien d\'écrit aujourd\'hui';

  @override
  String hubReview(String day) {
    return 'Semaine du $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Niveau $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Depuis le $date';
  }

  @override
  String get hubStatistics => 'Rapports et évolution';

  @override
  String get hubSettings => 'Apparence, rappels, sauvegarde';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get settingsName => 'Votre nom';

  @override
  String get settingsNameHint => 'Comment Vaelo vous salue';

  @override
  String get settingsNameNone => 'Non défini';

  @override
  String get settingsAppearance => 'Apparence';

  @override
  String get settingsThemeSystem => 'Système';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsPureBlack => 'Noir pur';

  @override
  String get settingsPureBlackDetail => 'Économise la batterie sur les écrans OLED';

  @override
  String get settingsReducedEffects => 'Réduire les effets';

  @override
  String get settingsReducedEffectsDetail =>
      'Moins de flou et de mouvement, plus fluide sur les anciens téléphones';

  @override
  String get settingsCelebrations => 'Célébrations';

  @override
  String get settingsCelebrationsDetail =>
      'Affiche un message à chaque nouveau niveau et badge';

  @override
  String get settingsRegion => 'Langue et région';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageName => 'Français';

  @override
  String get settingsLanguageSystem => 'Comme l\'appareil';

  @override
  String get settingsCurrency => 'Devise';

  @override
  String get settingsCurrencyDetail => 'Change le symbole, les montants restent identiques';

  @override
  String get settingsOrganize => 'Organiser';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsNotificationsOn => 'Activées';

  @override
  String get settingsNotificationsOff => 'Désactivées';

  @override
  String get settingsData => 'Données et sauvegarde';

  @override
  String get settingsAbout => 'À propos de Vaelo';

  @override
  String get settingsMore => 'Plus';

  @override
  String get settingsFirstWeekday => 'La semaine commence le';

  @override
  String get settingsDayHours => 'Ma journée';

  @override
  String get settingsDayHoursDetail =>
      'L\'arc de la page Aujourd\'hui va de la première à la seconde heure.';

  @override
  String get settingsSwipeRight => 'Balayer une tâche vers la droite';

  @override
  String get settingsSwipeLeft => 'Balayer une tâche vers la gauche';

  @override
  String get settingsDayStart => 'Ma journée commence à';

  @override
  String get settingsDayEnd => 'Ma journée finit à';

  @override
  String get settingsLock => 'Verrouillage de l\'app';

  @override
  String get settingsLockDetail =>
      'S\'ouvre avec votre empreinte, votre visage ou le code du téléphone';

  @override
  String get settingsLockMissing =>
      'Configurez d\'abord un verrouillage d\'écran sur votre téléphone.';

  @override
  String get settingsLockAfter => 'Verrouiller après';

  @override
  String get settingsHideButtons => 'Rappels sans boutons';

  @override
  String get settingsHideButtonsDetail =>
      'Sans ouvrir l\'application, personne ne peut rien cocher ni reporter.';

  @override
  String get settingsLockAtOnce => 'Immédiatement';

  @override
  String get settingsHide => 'Masquer dans les apps récentes';

  @override
  String get settingsHideDetail =>
      'Une carte vide s\'y affiche. Sous Android 12 et versions antérieures, cela bloque aussi les captures d\'écran.';

  @override
  String get settingsHideTitles => 'Masquer les titres des rappels et des widgets';

  @override
  String get settingsHideTitlesDetail =>
      'Ils disent seulement que quelque chose est prévu, pas quoi.';

  @override
  String get settingsPromise => 'Comment vos données sont protégées';

  @override
  String get notifTitle => 'Notifications';

  @override
  String get notifBlockedTitle => 'Les notifications sont désactivées';

  @override
  String get notifBlockedMessage =>
      'Android ne permet pas à Vaelo de vous avertir pour le moment.';

  @override
  String get notifAllow => 'Autoriser';

  @override
  String get notifTopics => 'Me rappeler';

  @override
  String get notifTopicTasks => 'Tâches';

  @override
  String get notifTopicHabits => 'Habitudes';

  @override
  String get notifTopicEvents => 'Événements';

  @override
  String get notifTopicSubscriptions => 'Renouvellements d\'abonnements';

  @override
  String get notifTopicFocus => 'Sessions de focus et pauses';

  @override
  String get notifTopicBudgets => 'Budgets presque épuisés';

  @override
  String get notifTopicGoals => 'Objectifs et étapes';

  @override
  String get notifSummary => 'Aperçu de la journée';

  @override
  String get notifSummaryDetail => 'Ce qui est prévu, chaque jour à cette heure';

  @override
  String get notifSnooze => 'Durée du report';

  @override
  String get notifSnoozeDetail => 'Quand vous reportez un rappel';

  @override
  String get notifAllDay => 'Heure des éléments sur la journée';

  @override
  String get notifAllDayDetail => 'Tâches et événements sans heure, et renouvellements';

  @override
  String get notifExact => 'Heure exacte';

  @override
  String get notifExactOn => 'Les rappels sonnent à la minute près';

  @override
  String get notifExactOff => 'Android peut retarder les rappels de quelques minutes';

  @override
  String get notifLocal =>
      'Chaque rappel est créé sur cet appareil. Rien n\'est envoyé sur Internet.';

  @override
  String get notifJournalDetail => 'Chaque jour, sauf si vous avez déjà écrit';

  @override
  String get notifReviewDetail => 'Le dernier jour de la semaine';

  @override
  String get notifBackupDetail => '30 jours après la dernière';

  @override
  String get dataTitle => 'Données et sauvegarde';

  @override
  String get dataBackup => 'Sauvegarde';

  @override
  String get dataBackupCreate => 'Créer une sauvegarde';

  @override
  String get dataBackupPlain =>
      'Sans mot de passe, toute personne qui a le fichier peut le lire.';

  @override
  String get dataBackupSaved => 'Sauvegarde enregistrée';

  @override
  String get dataRestore => 'Restaurer une sauvegarde';

  @override
  String get dataRestoreDetail => 'Remplace ce qui est sur cet appareil';

  @override
  String get dataRestoreParts => 'Que faut-il récupérer ?';

  @override
  String get dataRestoreTitle => 'Restaurer cette sauvegarde ?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Sauvegarde du $date ($rows). Tout ce qui se trouve actuellement dans Vaelo est remplacé.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Ce que la sauvegarde du $date contient pour ces parties remplace ce qui s\'y trouve maintenant : $parts. Tout le reste ne change pas.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '$count élément',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Restaurer';

  @override
  String get dataRestored => 'Sauvegarde restaurée';

  @override
  String get dataExport => 'Exporter';

  @override
  String get dataExportDetail => 'Fichiers CSV pour tableurs';

  @override
  String get dataExportTasks => 'Tâches';

  @override
  String get dataExportHabits => 'Suivi des habitudes';

  @override
  String get dataExportMoney => 'Entrées d\'argent';

  @override
  String get dataExportFocus => 'Sessions de focus';

  @override
  String get dataExportSaved => 'Fichier enregistré';

  @override
  String get dataExportPages => 'Fichiers PDF ou texte';

  @override
  String get dataExportNotesPhotos =>
      'Sans les photos. Une note seule peut être enregistrée avec ses photos.';

  @override
  String get exportFormat => 'Enregistrer en';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Agréable sur papier et sur tous les écrans';

  @override
  String get exportText => 'Fichier texte';

  @override
  String get exportTextDetail => 'Seulement les mots, s\'ouvre partout';

  @override
  String get exportNothing => 'Il n\'y a encore rien à enregistrer.';

  @override
  String get calendarFileExport => 'Exporter le calendrier';

  @override
  String get calendarFileExportDetail =>
      'Événements et tâches ouvertes pour d\'autres applications de calendrier (.ics)';

  @override
  String get calendarFileImport => 'Importer un calendrier';

  @override
  String get calendarFileImportDetail =>
      'Ajoute les événements et les tâches d\'un fichier .ics';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ajouter $count éléments ?',
      one: 'Ajouter $count élément ?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Ce qui est déjà dans Vaelo ne change pas.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments existent déjà et seront ignorés.',
      one: '$count élément existe déjà et sera ignoré.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count éléments se répètent d\'une façon que Vaelo ne connaît pas. Seules leurs premières dates sont ajoutées.',
      one:
          '$count élément se répète d\'une façon que Vaelo ne connaît pas. Seule sa première date est ajoutée.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments ajoutés',
      one: '$count élément ajouté',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'Ce fichier ne contient rien de nouveau.';

  @override
  String get calendarFileError => 'Ce fichier n\'est pas un calendrier.';

  @override
  String get dataReset => 'Repartir de zéro';

  @override
  String get dataResetAction => 'Supprimer toutes les données';

  @override
  String get dataResetDetail => 'Efface chaque tâche, note, entrée et réglage';

  @override
  String get dataResetTitle => 'Tout supprimer ?';

  @override
  String get dataResetMessage =>
      'Toutes les données de Vaelo sont supprimées définitivement de cet appareil. Créez d\'abord une sauvegarde si vous pouvez en avoir besoin.';

  @override
  String get dataResetAgainTitle => 'En êtes-vous sûr ?';

  @override
  String get dataResetAgainMessage => 'C\'est la dernière étape. Elle est irréversible.';

  @override
  String get dataResetConfirm => 'Tout supprimer';

  @override
  String get dataErrorNotJson => 'Ce fichier n\'est pas une sauvegarde Vaelo.';

  @override
  String get dataErrorNewer =>
      'Cette sauvegarde vient d\'une version plus récente de Vaelo. Mettez d\'abord l\'application à jour.';

  @override
  String get dataErrorCorrupted =>
      'Cette sauvegarde est endommagée. Vos données actuelles n\'ont pas été modifiées.';

  @override
  String get dataErrorSave => 'Le fichier n\'a pas pu être enregistré.';

  @override
  String get dataErrorRead => 'Le fichier n\'a pas pu être lu.';

  @override
  String get dataErrorPassword => 'Ce mot de passe n\'ouvre pas cette sauvegarde.';

  @override
  String get dataErrorTooLarge => 'Ce fichier est trop volumineux pour Vaelo.';

  @override
  String get passwordField => 'Mot de passe';

  @override
  String get passwordRepeat => 'Répéter le mot de passe';

  @override
  String get passwordShow => 'Afficher le mot de passe';

  @override
  String get passwordHide => 'Masquer le mot de passe';

  @override
  String passwordShort(int count) {
    return 'Utilisez au moins $count caractères';
  }

  @override
  String get passwordDiffers => 'Les deux mots de passe sont différents';

  @override
  String get dataBackupWithPassword => 'Enregistrer avec mot de passe';

  @override
  String get dataBackupWithout => 'Enregistrer sans mot de passe';

  @override
  String get dataBackupPasswordNote =>
      'La sauvegarde ne s\'ouvre qu\'avec ce mot de passe. Personne ne peut le retrouver, gardez-le en lieu sûr.';

  @override
  String get dataBackupNone => 'Aucune sauvegarde pour l\'instant';

  @override
  String dataBackupLast(String date) {
    return 'Dernière sauvegarde : $date';
  }

  @override
  String get autoBackup => 'Sauvegarde automatique';

  @override
  String get autoBackupOff => 'Enregistre chaque jour une copie dans un dossier de votre choix';

  @override
  String autoBackupOn(String folder) {
    return 'Chaque jour dans « $folder ». Des copies des derniers jours, semaines et mois sont conservées.';
  }

  @override
  String get autoBackupFailed => 'La dernière copie n\'a pas pu être enregistrée';

  @override
  String get autoBackupNow => 'Enregistrer une copie maintenant';

  @override
  String get autoBackupChange => 'Changer le dossier ou le mot de passe';

  @override
  String get autoBackupStop => 'Désactiver';

  @override
  String get autoBackupStarted => 'La sauvegarde automatique est activée';

  @override
  String get autoBackupFolderError =>
      'Vaelo ne peut rien enregistrer dans ce dossier. Veuillez en choisir un autre.';

  @override
  String get autoBackupToast =>
      'La sauvegarde automatique n\'a pas pu être enregistrée. Vérifiez le dossier.';

  @override
  String get autoBackupLost =>
      'La sauvegarde automatique s\'est arrêtée. Configurez-la de nouveau.';

  @override
  String get dataPasswordTitle => 'Cette sauvegarde a un mot de passe';

  @override
  String get dataPasswordOpen => 'Ouvrir';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Vous pouvez annuler pendant $days jours.';
  }

  @override
  String get dataUndoRestore => 'Annuler la dernière restauration';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Restaurée : $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Ce qui se trouvait dans Vaelo avant la restauration revient et remplace ce qui s\'y trouve maintenant.';

  @override
  String get vaultAside => 'Données qui n\'ont pas pu être ouvertes';

  @override
  String vaultAsideDetail(String day) {
    return 'Mises de côté : $day. Touchez pour réessayer.';
  }

  @override
  String get vaultAsideTitle => 'Récupérer ces données ?';

  @override
  String get vaultAsideMessage =>
      'Elles remplacent tout ce qui se trouve actuellement dans Vaelo.';

  @override
  String get vaultAsideFailed => 'Ces données ne s\'ouvrent toujours pas.';

  @override
  String get dataSamples => 'Supprimer les exemples';

  @override
  String get dataSamplesDetail => 'Ce que vous avez ajouté ou modifié reste';

  @override
  String get dataSamplesTitle => 'Supprimer les exemples ?';

  @override
  String get dataSamplesMessage =>
      'Tous les exemples que vous n\'avez pas modifiés sont supprimés définitivement, avec les XP et les badges qu\'ils ont rapportés. Ce qui est à vous reste.';

  @override
  String get dataSamplesDone => 'Exemples supprimés';

  @override
  String get searchHint => 'Rechercher partout';

  @override
  String get searchIdleTitle => 'Que cherchez-vous ?';

  @override
  String get searchIdleMessage =>
      'Tâches, habitudes, objectifs, notes, événements, argent et journal au même endroit.';

  @override
  String get searchNothingMessage => 'Essayez un autre mot ou un mot plus court.';

  @override
  String get searchRecent => 'Recherches récentes';

  @override
  String get searchForget => 'Effacer';

  @override
  String get widgetAllDone => 'Tout est fait pour aujourd\'hui';

  @override
  String get widgetFree => 'Rien de prévu';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count choses à faire',
      one: '1 chose à faire',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Ouvrez Vaelo pour voir votre journée';

  @override
  String get lockTitle => 'Vaelo est verrouillé';

  @override
  String get lockOpen => 'Déverrouiller';

  @override
  String get lockReason => 'Déverrouiller Vaelo';

  @override
  String get lockGone =>
      'Le verrouillage de l\'app est désactivé, car ce téléphone n\'a plus de verrouillage d\'écran.';

  @override
  String get trashToast => 'Supprimé';

  @override
  String get trashRestored => 'Récupéré';

  @override
  String get trashTitle => 'Supprimés récemment';

  @override
  String trashNote(int days) {
    return 'Vous pouvez le récupérer pendant $days jours dans Données et sauvegarde.';
  }

  @override
  String get trashDayTaken => 'Il y a déjà une entrée pour ce jour. Supprimez-la d\'abord.';

  @override
  String get trashEventGone =>
      'L\'événement auquel cette date appartient n\'existe plus. Restaurez-le d\'abord.';

  @override
  String get trashEmptyAction => 'Vider';

  @override
  String get trashEmptyTitle => 'Rien ici';

  @override
  String trashEmptyMessage(int days) {
    return 'Ce que vous supprimez reste ici $days jours avant de disparaître définitivement.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Supprimé : $day';
  }

  @override
  String get csvDate => 'Date';

  @override
  String get csvTitle => 'Titre';

  @override
  String get csvDone => 'Terminé';

  @override
  String get csvDue => 'Échéance';

  @override
  String get csvPriority => 'Priorité';

  @override
  String get csvCategory => 'Catégorie';

  @override
  String get csvTags => 'Étiquettes';

  @override
  String get csvHabit => 'Habitude';

  @override
  String get csvCount => 'Nombre';

  @override
  String get csvTarget => 'Cible';

  @override
  String get csvProgress => 'Progression en pour cent';

  @override
  String get csvRating => 'Note du jour';

  @override
  String get csvText => 'Texte';

  @override
  String get csvType => 'Type';

  @override
  String get csvAmount => 'Montant';

  @override
  String get csvCurrency => 'Devise';

  @override
  String get csvDescription => 'Description';

  @override
  String get csvStart => 'Début';

  @override
  String get csvEnd => 'Fin';

  @override
  String get csvMinutes => 'Minutes';

  @override
  String get csvTask => 'Tâche';

  @override
  String get csvYes => 'oui';

  @override
  String get csvNo => 'non';

  @override
  String get aboutTitle => 'À propos';

  @override
  String get aboutTagline => 'Votre journée, sous la bonne lumière.';

  @override
  String aboutVersion(String version, String build) {
    return 'Version $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo réunit tâches, habitudes, objectifs, notes, argent et focus dans un seul endroit calme. L\'application fonctionne sans compte et sans Internet.';

  @override
  String get aboutPrivacy => 'Confidentialité';

  @override
  String get aboutLicenses => 'Licences open source';

  @override
  String get errorsTitle => 'Liste des erreurs';

  @override
  String get errorsNote =>
      'Cette liste reste sur votre téléphone. Elle indique seulement l\'endroit de l\'application où quelque chose s\'est mal passé et ne contient rien de ce que vous avez écrit. Si vous signalez un problème, vous pouvez l\'enregistrer et la joindre.';

  @override
  String get errorsEmptyTitle => 'Aucune erreur';

  @override
  String get errorsEmptyMessage => 'Si quelque chose se passe mal, c\'est noté ici.';

  @override
  String get errorsClear => 'Vider la liste';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licences',
      one: '$count licence',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Gratuit et open source sous licence MIT';

  @override
  String get creditsTitle => 'Crédits';

  @override
  String get creditsRole => 'Développement';

  @override
  String creditsText(String name) {
    return 'Vaelo a été conçu et développé par $name.';
  }

  @override
  String get creditsOpen => 'Ouvrir le profil GitHub';

  @override
  String get creditsFailed => 'Aucune application n\'a pu ouvrir le lien.';

  @override
  String get privacyTitle => 'Confidentialité';

  @override
  String get privacyIntro => 'Vaelo est conçu pour que votre vie reste la vôtre.';

  @override
  String get privacyLocalTitle => 'Tout reste ici';

  @override
  String get privacyLocal =>
      'Vos données sont stockées uniquement sur cet appareil. Pas de compte, pas de serveur, pas de cloud.';

  @override
  String get privacyEncryptedTitle => 'Stockage chiffré';

  @override
  String get privacyEncrypted =>
      'La base de données est chiffrée avec une clé aléatoire que protège l\'Android Keystore.';

  @override
  String get privacyOfflineTitle => 'Aucun accès à Internet';

  @override
  String get privacyOffline =>
      'Vaelo ne peut pas se connecter. Pas d\'analyse, pas de publicité, pas de suivi.';

  @override
  String get privacyRemindersTitle => 'Rappels locaux';

  @override
  String get privacyReminders =>
      'Les notifications sont créées sur votre appareil et masquent leur contenu sur l\'écran de verrouillage si Android est réglé ainsi. Pour les rappels et le widget, les titres à afficher sont aussi conservés hors de la base de données chiffrée, dans un dossier que les autres applications ne peuvent pas lire.';

  @override
  String get privacyBackupTitle => 'Vous décidez des copies';

  @override
  String get privacyBackup =>
      'Les données ne quittent Vaelo que lorsque vous créez une sauvegarde, choisissez un dossier pour les sauvegardes automatiques ou enregistrez quelque chose dans un fichier. La sauvegarde automatique d\'Android dans le cloud est désactivée pour cette application.';

  @override
  String get welcomeTitle => 'Bienvenue dans Vaelo';

  @override
  String get welcomeMessage =>
      'Tâches, habitudes, objectifs, notes, argent et focus. Un seul endroit calme, entièrement sur votre téléphone.';

  @override
  String get welcomeStart => 'Commencer';

  @override
  String get welcomePointOffline => 'Fonctionne sans Internet ni compte';

  @override
  String get welcomePointPrivate => 'Chiffré et uniquement sur cet appareil';

  @override
  String get welcomePointTogether => 'Tout est relié dans une seule vue';

  @override
  String get setupTitle => 'À votre image';

  @override
  String get setupName => 'Comment Vaelo doit-il vous appeler ?';

  @override
  String get setupNameHint => 'Votre nom (facultatif)';

  @override
  String get setupTheme => 'Quelle lumière préférez-vous ?';

  @override
  String get setupCurrency => 'Votre devise';

  @override
  String get setupContinue => 'Continuer';

  @override
  String get readyTitle => 'C\'est quand vous voulez';

  @override
  String get readyMessage =>
      'Commencez avec une page blanche, ou explorez d\'abord avec des données d\'exemple.';

  @override
  String get readyFresh => 'Page blanche';

  @override
  String get readySample => 'Explorer avec des exemples';

  @override
  String get readySampleNote =>
      'Vous pouvez supprimer les exemples à tout moment dans Réglages, Données et sauvegarde.';

  @override
  String get readyRestore => 'J\'ai une sauvegarde';

  @override
  String get readyLoading => 'Préparation de votre journée…';

  @override
  String get sampleHabitWalk => 'Marche du matin';

  @override
  String get sampleHabitRead => 'Lire 20 pages';

  @override
  String get sampleHabitWater => 'Boire de l\'eau';

  @override
  String get sampleHabitStrength => 'Musculation';

  @override
  String get sampleHabitMeditate => 'Méditer';

  @override
  String get sampleHabitPlan => 'Préparer demain';

  @override
  String get sampleGoalRun => 'Courir 10 kilomètres';

  @override
  String get sampleGoalRunInfo =>
      'Progresser doucement : deux sorties faciles et une longue par semaine.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Lancer mon portfolio';

  @override
  String get sampleGoalPortfolioInfo =>
      'Un petit site avec cinq projets qui me tiennent à cœur.';

  @override
  String get sampleGoalPortfolioStep1 => 'Choisir cinq projets';

  @override
  String get sampleGoalPortfolioStep2 => 'Rédiger les études de cas';

  @override
  String get sampleGoalPortfolioStep3 => 'Dessiner la page d\'accueil';

  @override
  String get sampleGoalPortfolioStep4 => 'Construire et tester sur mobile';

  @override
  String get sampleGoalPortfolioStep5 => 'Publier et partager';

  @override
  String get sampleGoalTrip => 'Épargner pour le Japon';

  @override
  String get sampleGoalTripInfo => 'Deux semaines au printemps : Tokyo, Kyoto et la côte.';

  @override
  String get sampleGoalPhoto => 'Finir le cours de photographie';

  @override
  String get sampleGoalPhotoStep1 => 'Lumière et composition';

  @override
  String get sampleGoalPhotoStep2 => 'Photographie de rue';

  @override
  String get sampleGoalPhotoStep3 => 'Projet final';

  @override
  String get sampleTaskSlides => 'Finir la présentation trimestrielle';

  @override
  String get sampleTaskSlidesInfo =>
      'Dix diapositives maximum. Commencer par l\'histoire du client.';

  @override
  String get sampleTaskSlidesStep1 => 'Mettre à jour les chiffres';

  @override
  String get sampleTaskSlidesStep2 => 'Simplifier les graphiques';

  @override
  String get sampleTaskSlidesStep3 => 'Répéter une fois à voix haute';

  @override
  String get sampleTaskInbox => 'Répondre à trois e-mails importants';

  @override
  String get sampleTaskStandup => 'Point d\'équipe';

  @override
  String get sampleTaskCase => 'Écrire la deuxième étude de cas';

  @override
  String get sampleTaskGroceries => 'Faire les courses de la semaine';

  @override
  String get sampleTaskPlants => 'Arroser les plantes';

  @override
  String get sampleTaskCall => 'Appeler mamie';

  @override
  String get sampleTaskDentist => 'Réserver le contrôle technique';

  @override
  String get sampleTaskBill => 'Envoyer la facture';

  @override
  String get sampleTaskHero => 'Esquisser l\'accueil du portfolio';

  @override
  String get sampleTaskShoes => 'Acheter des chaussures de course';

  @override
  String get sampleTaskHotel => 'Comparer les hôtels à Kyoto';

  @override
  String get sampleTaskReport => 'Relire le rapport d\'équipe';

  @override
  String get sampleTaskPassport => 'Renouveler mon passeport';

  @override
  String get samplePast1 => 'Préparer l\'ordre du jour';

  @override
  String get samplePast2 => 'Ranger le bureau de l\'ordinateur';

  @override
  String get samplePast3 => 'Payer la facture d\'électricité';

  @override
  String get samplePast4 => 'Faire le plan de l\'article';

  @override
  String get samplePast5 => 'Réparer la lampe de la cuisine';

  @override
  String get samplePast6 => 'Sauvegarder les photos';

  @override
  String get samplePast7 => 'Envoyer un retour à l\'équipe design';

  @override
  String get samplePast8 => 'Récupérer le colis';

  @override
  String get samplePast9 => 'Organiser l\'escapade du week-end';

  @override
  String get samplePast10 => 'Mettre à jour le planning du projet';

  @override
  String get samplePast11 => 'Ranger l\'espace de travail';

  @override
  String get samplePast12 => 'Apprendre dix mots nouveaux';

  @override
  String get samplePast13 => 'Préparer le déjeuner de demain';

  @override
  String get samplePast14 => 'Rédiger les notes de version';

  @override
  String get samplePast15 => 'Rendre les livres à la bibliothèque';

  @override
  String get samplePast16 => 'S\'étirer dix minutes';

  @override
  String get sampleTagDeep => 'travail profond';

  @override
  String get sampleTagQuick => 'rapide';

  @override
  String get sampleTagTravel => 'voyage';

  @override
  String get sampleTagKitchen => 'cuisine';

  @override
  String get sampleNoteKyotoTitle => 'Kyoto en quatre jours';

  @override
  String get sampleNoteKyoto =>
      'Partir tôt\n• Fushimi Inari avant huit heures\n• Thé à Uji le deuxième jour\n• Garder un après-midi sans programme\nLes rues calmes derrière les temples sont le plus beau.';

  @override
  String get sampleNoteIdeasTitle => 'Idées pour le portfolio';

  @override
  String get sampleNoteIdeas =>
      'Montrer le chemin, pas seulement le résultat.\nUne page par projet, une phrase qui dit pourquoi il a compté.';

  @override
  String get sampleNoteMarketTitle => 'Marché du week-end';

  @override
  String get sampleNoteMarket1 => 'Tomates';

  @override
  String get sampleNoteMarket2 => 'Basilic frais';

  @override
  String get sampleNoteMarket3 => 'Pain au levain';

  @override
  String get sampleNoteMarket4 => 'Olives';

  @override
  String get sampleNotePastaTitle => 'Pâtes au citron';

  @override
  String get sampleNotePasta =>
      'Le zeste d\'abord, le jus à la fin. Garder une tasse d\'eau de cuisson et tout finir dans la poêle.';

  @override
  String get sampleNoteBooksTitle => 'Livres à lire';

  @override
  String get sampleNoteBooks1 => 'Un roman au bord de la mer';

  @override
  String get sampleNoteBooks2 => 'Quelque chose sur l\'architecture';

  @override
  String get sampleNoteBooks3 => 'Des essais pour le train';

  @override
  String get sampleNoteMeetingTitle => 'Atelier d\'équipe';

  @override
  String get sampleNoteMeeting =>
      'Décisions\n• Livrer d\'abord le nouvel accueil\n• Tester avec cinq personnes avant la fin du mois';

  @override
  String get sampleNoteQuoteTitle => 'À retenir';

  @override
  String get sampleNoteQuote => 'La clarté vient en faisant, pas en pensant à faire.';

  @override
  String get sampleMoneySalary => 'Salaire';

  @override
  String get sampleMoneyFreelance => 'Création de logo';

  @override
  String get sampleMoneyRent => 'Loyer';

  @override
  String get sampleMoneyMarket => 'Marché des producteurs';

  @override
  String get sampleMoneySupermarket => 'Supermarché';

  @override
  String get sampleMoneyTrain => 'Billet de train';

  @override
  String get sampleMoneyFuel => 'Carburant';

  @override
  String get sampleMoneyCoffee => 'Café entre amis';

  @override
  String get sampleMoneyDinner => 'Dîner au restaurant';

  @override
  String get sampleMoneyLunch => 'Déjeuner au coin de la rue';

  @override
  String get sampleMoneyCinema => 'Cinéma';

  @override
  String get sampleMoneyBooks => 'Librairie';

  @override
  String get sampleMoneyPharmacy => 'Pharmacie';

  @override
  String get sampleMoneyShoes => 'Veste d\'hiver';

  @override
  String get sampleSubMusic => 'Musique en streaming';

  @override
  String get sampleSubCloud => 'Stockage en ligne';

  @override
  String get sampleSubGym => 'Salle d\'escalade';

  @override
  String get sampleSubMagazine => 'Magazine de design';

  @override
  String get sampleAccountBank => 'Compte courant';

  @override
  String get sampleAccountCash => 'Espèces';

  @override
  String get sampleAccountSavings => 'Épargne';

  @override
  String get sampleEventDinner => 'Dîner avec Maya';

  @override
  String get sampleEventDinnerPlace => 'Le Petit Jardin';

  @override
  String get sampleEventWorkshop => 'Atelier d\'équipe';

  @override
  String get sampleEventWorkshopPlace => 'Salle 4';

  @override
  String get sampleEventDentist => 'Dentiste';

  @override
  String get sampleEventTrip => 'Week-end à la montagne';

  @override
  String get sampleEventConcert => 'Concert en plein air';

  @override
  String get sampleDay1 => 'Un café au soleil avant que tout le monde se réveille.';

  @override
  String get sampleDay2 => 'La présentation s\'est mieux passée que prévu.';

  @override
  String get sampleDay3 => 'Un long appel avec un vieil ami.';

  @override
  String get sampleDay4 => 'Trouvé le bug qui nous embêtait depuis une semaine.';

  @override
  String get sampleDay5 => 'Cuisiné quelque chose de nouveau, et c\'était réussi.';

  @override
  String get sampleDay6 => 'Couru plus loin que jamais.';

  @override
  String get sampleDay7 => 'Une soirée sans aucun écran.';

  @override
  String get sampleDay8 =>
      'Quelqu\'un m\'a dit merci pour une petite chose que j\'avais oubliée.';

  @override
  String get sampleDay9 => 'La première page d\'un très bon livre.';

  @override
  String get sampleDay10 => 'La pluie sur la vitre et nulle part où aller.';

  @override
  String get sampleReflection1 =>
      'Journée calme. J\'ai remarqué que je travaille mieux quand le téléphone est dans une autre pièce.';

  @override
  String get sampleReflection2 =>
      'Trop de réunions, mais rentrer à pied a tout remis en place.';

  @override
  String get sampleReflection3 => 'Je veux garder des matins lents. Ils décident de la suite.';

  @override
  String get sampleAnswer1 => 'Qu\'il y ait eu assez de temps aujourd\'hui.';

  @override
  String get sampleAnswer2 => 'Commencer, c\'est l\'essentiel du travail.';

  @override
  String get sampleWin1 => 'Série de marche tenue et présentation terminée.';

  @override
  String get sampleWin2 => 'Trois soirées de vraie concentration sur le portfolio.';

  @override
  String get sampleLesson1 => 'Prévoir moins de choses le lundi.';

  @override
  String get sampleLesson2 => 'Se concentrer le matin, les réunions l\'après-midi.';

  @override
  String get sampleIntention1 => 'Finir la deuxième étude de cas';

  @override
  String get sampleIntention2 => 'Deux sorties course et une longue marche';

  @override
  String get sampleIntention3 => 'Une soirée hors ligne';
}

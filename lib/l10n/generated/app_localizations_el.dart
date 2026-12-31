// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Κλείσιμο';

  @override
  String get commonBack => 'Πίσω';

  @override
  String get commonCancel => 'Άκυρο';

  @override
  String get commonSave => 'Αποθήκευση';

  @override
  String get commonDone => 'Έτοιμο';

  @override
  String get commonDelete => 'Διαγραφή';

  @override
  String get commonEdit => 'Επεξεργασία';

  @override
  String get commonClear => 'Εκκαθάριση';

  @override
  String get commonUndo => 'Αναίρεση';

  @override
  String get commonRedo => 'Επανάληψη';

  @override
  String get commonAdd => 'Προσθήκη';

  @override
  String get tasksDuplicate => 'Δημιουργία αντιγράφου';

  @override
  String get commonNone => 'Κανένα';

  @override
  String get commonAll => 'Όλα';

  @override
  String get commonMore => 'Περισσότερες επιλογές';

  @override
  String get commonSearch => 'Αναζήτηση';

  @override
  String get commonFilter => 'Φίλτρο';

  @override
  String get commonLoading => 'Φόρτωση';

  @override
  String get commonSeeAll => 'Δες τα όλα';

  @override
  String get commonOff => 'Ανενεργό';

  @override
  String get commonOn => 'Ενεργό';

  @override
  String get commonDecrease => 'Μείωση';

  @override
  String get commonIncrease => 'Αύξηση';

  @override
  String get commonRequired => 'Αυτό το πεδίο είναι απαραίτητο';

  @override
  String get commonDiscardTitle => 'Απόρριψη αλλαγών;';

  @override
  String get commonDiscardMessage => 'Όσα άλλαξες εδώ δεν θα αποθηκευτούν.';

  @override
  String get commonDiscard => 'Απόρριψη';

  @override
  String get commonNoResults => 'Δεν βρέθηκε τίποτα';

  @override
  String get commonNoResultsMessage => 'Δοκίμασε άλλη λέξη ή λιγότερα φίλτρα.';

  @override
  String get errorTitle => 'Αυτό δεν πέτυχε';

  @override
  String get errorMessage => 'Τα δεδομένα σου είναι ασφαλή σε αυτή τη συσκευή. Δοκίμασε ξανά.';

  @override
  String get errorRetry => 'Ξανά';

  @override
  String get vaultTitle => 'Το Vaelo δεν μπορεί να ανοίξει τα δεδομένα σου';

  @override
  String get vaultMessage =>
      'Δεν ήταν δυνατή η ανάγνωση του κλειδιού που προστατεύει τα δεδομένα σου. Τίποτα δεν διαγράφηκε. Συχνά βοηθά μια επανεκκίνηση του τηλεφώνου.';

  @override
  String get vaultMessageKeyGone =>
      'Το κλειδί που προστατεύει τα δεδομένα σου δεν υπάρχει πια, οπότε κανείς δεν μπορεί να τα ανοίξει. Μόνο ένα αντίγραφο ασφαλείας μπορεί να τα φέρει πίσω.';

  @override
  String get vaultMessageFull =>
      'Δεν υπάρχει άλλος χώρος στο τηλέφωνο. Τίποτα δεν διαγράφηκε. Ελευθέρωσε λίγο χώρο και δοκίμασε ξανά.';

  @override
  String get vaultMessageUpgrade =>
      'Τα δεδομένα σου δεν μπόρεσαν να ετοιμαστούν για αυτή την έκδοση του Vaelo. Είναι ακόμα εκεί, ακριβώς όπως ήταν. Κάνε επανεκκίνηση του τηλεφώνου και δοκίμασε ξανά.';

  @override
  String get vaultMessageOther =>
      'Κάτι πήγε στραβά στο άνοιγμα των δεδομένων σου. Τίποτα δεν διαγράφηκε. Συχνά βοηθά μια επανεκκίνηση του τηλεφώνου.';

  @override
  String get vaultRetry => 'Δοκίμασε ξανά';

  @override
  String get saveFailed => 'Δεν ήταν δυνατή η αποθήκευση. Δοκίμασε ξανά.';

  @override
  String get saveRetrying => 'Δεν αποθηκεύτηκε ακόμα. Το Vaelo συνεχίζει να προσπαθεί.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κείμενα που δεν είχαν αποθηκευτεί είναι τώρα σημειώσεις.',
      one: 'Ένα κείμενο που δεν είχε αποθηκευτεί είναι τώρα σημείωση.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Τα δεδομένα που δεν ανοίγουν διαγράφονται και αντικαθίστανται από το αντίγραφο της $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Τα δεδομένα που δεν ανοίγουν μπαίνουν στην άκρη για $days μέρες και αντικαθίστανται από το αντίγραφο της $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'Τα δεδομένα που δεν ανοίγουν διαγράφονται οριστικά και το Vaelo ξεκινά άδειο.';

  @override
  String vaultResetAside(int days) {
    return 'Τα δεδομένα που δεν ανοίγουν μπαίνουν στην άκρη για $days μέρες και το Vaelo ξεκινά άδειο. Στο Ρυθμίσεις → Δεδομένα και αντίγραφο μπορείς να δοκιμάσεις να τα ανοίξεις ξανά.';
  }

  @override
  String get dayToday => 'Σήμερα';

  @override
  String get dayTomorrow => 'Αύριο';

  @override
  String get dayYesterday => 'Χθες';

  @override
  String get dayNextWeek => 'Επόμενη εβδομάδα';

  @override
  String get timeAllDay => 'Όλη μέρα';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes λεπ.');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds δευτ.');
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ώρες',
      one: '$hours ώρα',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours ώ.');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes λ.');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => 'Επίλεξε ημερομηνία';

  @override
  String get pickerTime => 'Επίλεξε ώρα';

  @override
  String get pickerHour => 'Ώρα';

  @override
  String get pickerMinute => 'Λεπτό';

  @override
  String pickerUseTime(String time) {
    return 'Ορισμός: $time';
  }

  @override
  String get pickerPreviousMonth => 'Προηγούμενος μήνας';

  @override
  String get pickerNextMonth => 'Επόμενος μήνας';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Εικονίδιο $_temp0';
  }

  @override
  String get hueDawn => 'Πορτοκαλί της αυγής';

  @override
  String get hueTide => 'Πράσινο της θάλασσας';

  @override
  String get hueGold => 'Χρυσό';

  @override
  String get hueSky => 'Γαλάζιο του ουρανού';

  @override
  String get hueLeaf => 'Πράσινο του φύλλου';

  @override
  String get hueRose => 'Ροζ';

  @override
  String get hueIris => 'Βιολετί της ίριδας';

  @override
  String get hueClay => 'Πηλός';

  @override
  String get navToday => 'Σήμερα';

  @override
  String get navTasks => 'Εργασίες';

  @override
  String get navHabits => 'Συνήθειες';

  @override
  String get navSpaces => 'Χώροι';

  @override
  String get navCreate => 'Δημιουργία νέου';

  @override
  String get moduleCalendar => 'Ημερολόγιο';

  @override
  String get moduleGoals => 'Στόχοι';

  @override
  String get moduleNotes => 'Σημειώσεις';

  @override
  String get moduleFinance => 'Χρήματα';

  @override
  String get moduleFocus => 'Εστίαση';

  @override
  String get moduleJournal => 'Σελίδες μου';

  @override
  String get moduleReview => 'Ανασκόπηση εβδομάδας';

  @override
  String get moduleAchievements => 'Επιτεύγματα';

  @override
  String get moduleTimeline => 'Γραμμή ζωής';

  @override
  String get moduleStatistics => 'Στατιστικά';

  @override
  String get moduleSettings => 'Ρυθμίσεις';

  @override
  String get categoryPersonal => 'Προσωπικά';

  @override
  String get categoryWork => 'Δουλειά';

  @override
  String get categoryHome => 'Σπίτι';

  @override
  String get categoryErrands => 'Εξωτερικές δουλειές';

  @override
  String get categoryStudy => 'Σπουδές';

  @override
  String get categoryHealth => 'Υγεία';

  @override
  String get categoryMind => 'Νους';

  @override
  String get categoryMovement => 'Κίνηση';

  @override
  String get categoryGrowth => 'Εξέλιξη';

  @override
  String get categoryCareer => 'Καριέρα';

  @override
  String get categoryWellbeing => 'Ευεξία';

  @override
  String get categoryLearning => 'Μάθηση';

  @override
  String get categoryFinances => 'Οικονομικά';

  @override
  String get categoryRelationships => 'Σχέσεις';

  @override
  String get categoryIdeas => 'Ιδέες';

  @override
  String get categoryReference => 'Χρήσιμα';

  @override
  String get categoryGroceries => 'Τρόφιμα';

  @override
  String get categoryHousing => 'Στέγη';

  @override
  String get categoryTransport => 'Μετακινήσεις';

  @override
  String get categoryDining => 'Φαγητό έξω';

  @override
  String get categoryLeisure => 'Ελεύθερος χρόνος';

  @override
  String get categoryShopping => 'Αγορές';

  @override
  String get categorySubscriptions => 'Συνδρομές';

  @override
  String get categorySalary => 'Μισθός';

  @override
  String get categoryFreelance => 'Ελεύθερη εργασία';

  @override
  String get categoryGifts => 'Δώρα';

  @override
  String get categoryOtherIncome => 'Άλλα έσοδα';

  @override
  String get categoryNone => 'Χωρίς κατηγορία';

  @override
  String get categoryField => 'Κατηγορία';

  @override
  String get categoryNew => 'Νέα κατηγορία';

  @override
  String get categoryEdit => 'Επεξεργασία κατηγορίας';

  @override
  String get categoryName => 'Όνομα';

  @override
  String get categoryNameHint => 'Για παράδειγμα Κήπος';

  @override
  String get categoryColor => 'Χρώμα';

  @override
  String get categoryIcon => 'Εικονίδιο';

  @override
  String get categoryDeleteTitle => 'Διαγραφή αυτής της κατηγορίας;';

  @override
  String get categoryDeleteMessage =>
      'Το περιεχόμενο μένει και χάνει μόνο την κατηγορία του. Ο προϋπολογισμός της αφαιρείται.';

  @override
  String get categoriesTitle => 'Κατηγορίες';

  @override
  String get categoriesTasks => 'Εργασίες';

  @override
  String get categoriesHabits => 'Συνήθειες';

  @override
  String get categoriesGoals => 'Στόχοι';

  @override
  String get categoriesNotes => 'Σημειώσεις';

  @override
  String get reminderField => 'Υπενθύμιση';

  @override
  String get reminderAdd => 'Προσθήκη ώρας';

  @override
  String get reminderNone => 'Χωρίς υπενθύμιση';

  @override
  String get reminderAtTime => 'Ακριβώς στην ώρα';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes λεπτά πριν',
      one: '$minutes λεπτό πριν',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ώρες πριν',
      one: '$hours ώρα πριν',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days μέρες πριν',
      one: '$days μέρα πριν',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Να επιτρέπονται οι ειδοποιήσεις;';

  @override
  String get reminderPermissionMessage =>
      'Το Vaelo χρειάζεται την άδειά σου για να σου θυμίζει. Οι υπενθυμίσεις δημιουργούνται μόνο σε αυτή τη συσκευή.';

  @override
  String get reminderPermissionAllow => 'Να επιτρέπεται';

  @override
  String get reminderBlocked =>
      'Οι ειδοποιήσεις του Vaelo είναι αποκλεισμένες στις ρυθμίσεις του Android.';

  @override
  String get reminderOpenSettings => 'Άνοιγμα ρυθμίσεων';

  @override
  String get tagsField => 'Ετικέτες';

  @override
  String get tagsHint => 'Προσθήκη ετικέτας';

  @override
  String tagsRemove(String name) {
    return 'Αφαίρεση ετικέτας $name';
  }

  @override
  String get tagsEmptyTitle => 'Δεν υπάρχουν ακόμη ετικέτες';

  @override
  String get tagsEmptyMessage =>
      'Οι ετικέτες που δίνεις σε εργασίες και σημειώσεις μαζεύονται εδώ.';

  @override
  String get tagsPageDetail => 'Μετονομασία, συγχώνευση ή αφαίρεση';

  @override
  String get tagsEdit => 'Επεξεργασία ετικέτας';

  @override
  String tagsMerge(String name) {
    return 'Συγχώνευση με #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Ό,τι έχει #$tag παίρνει στη θέση της #$name.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Αφαίρεση του #$name από παντού;';
  }

  @override
  String get tagsRemoveMessage => 'Οι εργασίες και οι σημειώσεις μένουν.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εργασίες',
      one: '$count εργασία',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Αυτό δεν είναι πια εδώ';

  @override
  String get commonMissingMessage => 'Ίσως διαγράφηκε. Γύρνα πίσω για να δεις όλα τα υπόλοιπα.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Προθεσμία: $when';
  }

  @override
  String get notifyHabitBody => 'Ακόμα κι ένα μικρό βήμα μετράει. Ξεκίνα όποτε θέλεις.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Το σερί σου των $days ημερών περιμένει το σήμερα.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name: ανανεώνεται σύντομα';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Ο προϋπολογισμός εξαντλήθηκε';

  @override
  String get notifyBudgetCloseTitle => 'Ο προϋπολογισμός τελειώνει';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: ξοδεύτηκαν $spent από $budget αυτόν τον μήνα.';
  }

  @override
  String get notifyFocusDoneTitle => 'Η εστίαση ολοκληρώθηκε';

  @override
  String get notifyFocusDoneBody => 'Μπράβο. Ώρα για ένα διάλειμμα.';

  @override
  String get notifyBreakDoneTitle => 'Το διάλειμμα τελείωσε';

  @override
  String get notifyBreakDoneBody => 'Πάμε για τον επόμενο γύρο;';

  @override
  String get notifyFocusRunning => 'Εστίαση σε εξέλιξη';

  @override
  String get notifyBreakRunning => 'Διάλειμμα σε εξέλιξη';

  @override
  String get notifyFocusLiveBody => 'Πάτησε για να επιστρέψεις στο Vaelo.';

  @override
  String get channelTasks => 'Υπενθυμίσεις εργασιών';

  @override
  String get channelHabits => 'Υπενθυμίσεις συνηθειών';

  @override
  String get channelEvents => 'Υπενθυμίσεις συμβάντων';

  @override
  String get channelSubscriptions => 'Ανανεώσεις συνδρομών';

  @override
  String get channelFocus => 'Εστίαση και διαλείμματα';

  @override
  String get channelFocusLive => 'Χρονόμετρο σε εξέλιξη';

  @override
  String get channelBudgets => 'Ειδοποιήσεις προϋπολογισμού';

  @override
  String get channelJournal => 'Υπενθύμιση για τις σελίδες σου';

  @override
  String get channelReview => 'Υπενθύμιση ανασκόπησης εβδομάδας';

  @override
  String get channelBackup => 'Υπενθύμιση αντιγράφου';

  @override
  String get channelGoals => 'Υπενθυμίσεις στόχων';

  @override
  String get channelSummary => 'Σύνοψη της μέρας';

  @override
  String get notifyActionDone => 'Έγινε';

  @override
  String notifyActionSnooze(String time) {
    return 'Σε $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name: έρχεται σύντομα';
  }

  @override
  String get notifyJournalTitle => 'Πώς ήταν η μέρα σου;';

  @override
  String get notifyJournalBody => 'Λίγα λόγια στις σελίδες σου αρκούν.';

  @override
  String get notifyReviewTitle => 'Ώρα να κοιτάξεις πίσω';

  @override
  String get notifyReviewBody => 'Η εβδομάδα σου είναι έτοιμη για ανασκόπηση.';

  @override
  String get notifyBackupTitle => 'Ώρα για αντίγραφο';

  @override
  String get notifyBackupNever => 'Δεν έχεις ακόμα αντίγραφο.';

  @override
  String notifyBackupLast(String date) {
    return 'Το τελευταίο σου αντίγραφο είναι από $date.';
  }

  @override
  String get notifySummaryTitle => 'Η μέρα σου';

  @override
  String get notifyHidden => 'Άνοιξε το Vaelo για να το δεις.';

  @override
  String get tasksTitle => 'Εργασίες';

  @override
  String get tasksViewToday => 'Σήμερα';

  @override
  String get tasksViewUpcoming => 'Επόμενες';

  @override
  String get tasksViewOverdue => 'Εκπρόθεσμες';

  @override
  String get tasksViewAll => 'Ανοιχτές';

  @override
  String get tasksViewDone => 'Έτοιμες';

  @override
  String get tasksSearchHint => 'Αναζήτηση σε εργασίες, ετικέτες και βήματα';

  @override
  String get tasksQuickAdd => 'Προσθήκη εργασίας για σήμερα';

  @override
  String get tasksQuickAddAny => 'Προσθήκη εργασίας';

  @override
  String tasksQuickHelp(String time) {
    return 'Γράψε μια μέρα όπως «αύριο», έναν ρυθμό όπως «κάθε Δευτέρα», μια ώρα όπως $time, #λέξη για ετικέτα ή !, !! και !!! για την προτεραιότητα';
  }

  @override
  String get tasksQuickDays =>
      'κάθε, επόμενη, επόμενο, προηγούμενη, περασμένη, περασμένο, η, μεγάλη, μεγάλο, μαύρη | φορά, τάξη, έκδοση, δόση, θέση | σήμερα | αύριο | μεθαύριο | Δευτέρα, τη Δευτέρα, την Δευτέρα | Τρίτη, την Τρίτη | Τετάρτη, την Τετάρτη | Πέμπτη, την Πέμπτη | Παρασκευή, την Παρασκευή | Σάββατο, το Σάββατο | Κυριακή, την Κυριακή';

  @override
  String get tasksQuickRepeats =>
      'κάθε μέρα, κάθε ημέρα, καθημερινά | κάθε εβδομάδα, εβδομαδιαία | κάθε μήνα, μηνιαία | κάθε χρόνο, κάθε έτος, ετήσια | κάθε εργάσιμη, κάθε εργάσιμη μέρα, τις εργάσιμες | κάθε δευτέρα | κάθε τρίτη | κάθε τετάρτη | κάθε πέμπτη | κάθε παρασκευή | κάθε σάββατο | κάθε κυριακή | κάθε # μέρες, κάθε # ημέρες | κάθε # εβδομάδες | κάθε # μήνες';

  @override
  String tasksQuickAdded(String day) {
    return 'Η εργασία προστέθηκε: $day';
  }

  @override
  String get tasksNew => 'Νέα εργασία';

  @override
  String get tasksEdit => 'Επεξεργασία εργασίας';

  @override
  String get tasksFieldTitle => 'Τίτλος';

  @override
  String get tasksFieldTitleHint => 'Τι πρέπει να γίνει;';

  @override
  String get tasksFieldDescription => 'Περιγραφή';

  @override
  String get tasksFieldDescriptionHint => 'Λεπτομέρειες, σύνδεσμοι, πλαίσιο';

  @override
  String get tasksFieldPriority => 'Προτεραιότητα';

  @override
  String get tasksFieldDue => 'Προθεσμία';

  @override
  String get tasksFieldTime => 'Ώρα';

  @override
  String get tasksFieldRepeat => 'Επανάληψη';

  @override
  String get tasksFieldGoal => 'Στόχος';

  @override
  String get tasksFieldSteps => 'Βήματα';

  @override
  String get tasksNoGoal => 'Δεν συνδέεται με στόχο';

  @override
  String get tasksNoDate => 'Χωρίς ημερομηνία';

  @override
  String get tasksNoTime => 'Οποιαδήποτε ώρα';

  @override
  String get tasksStepHint => 'Προσθήκη βήματος';

  @override
  String get tasksStepRemove => 'Αφαίρεση βήματος';

  @override
  String get tasksPriorityNone => 'Καμία';

  @override
  String get tasksPriorityLow => 'Χαμηλή';

  @override
  String get tasksPriorityMedium => 'Μεσαία';

  @override
  String get tasksPriorityHigh => 'Υψηλή';

  @override
  String tasksPriorityLabel(String level) {
    return 'Προτεραιότητα: $level';
  }

  @override
  String get tasksRepeatNever => 'Δεν επαναλαμβάνεται';

  @override
  String get tasksRepeatDaily => 'Κάθε μέρα';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Κάθε $count μέρες',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Κάθε εβδομάδα';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Κάθε $count εβδομάδες',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Κάθε μήνα';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Κάθε $count μήνες',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Κάθε χρόνο';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Κάθε $count χρόνια',
    );
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule: $days';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(day, {'sat': 'πρώτο', 'other': 'πρώτη'});
    String _temp1 = intl.Intl.selectLogic(day, {'sat': 'δεύτερο', 'other': 'δεύτερη'});
    String _temp2 = intl.Intl.selectLogic(day, {'sat': 'τρίτο', 'other': 'τρίτη'});
    String _temp3 = intl.Intl.selectLogic(day, {'sat': 'τέταρτο', 'other': 'τέταρτη'});
    String _temp4 = intl.Intl.selectLogic(day, {'sat': 'τελευταίο', 'other': 'τελευταία'});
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
    return 'Ημέρα $day';
  }

  @override
  String get tasksRepeatFromDone => 'μετά την ολοκλήρωση';

  @override
  String get tasksRepeatUnitDay => 'Μέρα';

  @override
  String get tasksRepeatUnitWeek => 'Εβδομάδα';

  @override
  String get tasksRepeatUnitMonth => 'Μήνας';

  @override
  String get tasksRepeatUnitYear => 'Έτος';

  @override
  String get tasksRepeatEvery => 'Κάθε';

  @override
  String get tasksRepeatWeekdays => 'Αυτές τις μέρες';

  @override
  String get tasksRepeatWhichDay => 'Ποια μέρα';

  @override
  String get tasksRepeatAfterDone => 'Μέτρηση από την ολοκλήρωση';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'Η επόμενη ημερομηνία εξαρτάται από τη μέρα που τελειώνεις, όχι από την προγραμματισμένη.';

  @override
  String get tasksRepeatEndDate => 'Μέχρι μια ημερομηνία';

  @override
  String get tasksRepeatEndTimes => 'Ορισμένες φορές';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count φορές',
      one: 'Μία φορά',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Χωρίς επανάληψη';

  @override
  String get tasksComplete => 'Σήμανση ως έτοιμη';

  @override
  String get tasksReopen => 'Άνοιγμα ξανά';

  @override
  String get tasksCompletedToast => 'Έτοιμο. Ωραία δουλειά.';

  @override
  String tasksCompletedNext(String day) {
    return 'Έτοιμο. Επόμενη: $day';
  }

  @override
  String get tasksPostponedToast => 'Μεταφέρθηκε για αύριο';

  @override
  String get tasksDeleteTitle => 'Διαγραφή αυτής της εργασίας;';

  @override
  String tasksSkippedToast(String day) {
    return 'Παραλείφθηκε. Επόμενη φορά: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Δεν έμεινε τίποτα για σήμερα';

  @override
  String get tasksEmptyTodayMessage => 'Απόλαυσε τον χρόνο ή σχεδίασε κάτι μικρό.';

  @override
  String get tasksEmptyUpcomingTitle => 'Ο δρόμος είναι ανοιχτός';

  @override
  String get tasksEmptyUpcomingMessage =>
      'Εργασίες με μεταγενέστερη ημερομηνία θα περιμένουν εδώ.';

  @override
  String get tasksEmptyOverdueTitle => 'Όλα στην ώρα τους';

  @override
  String get tasksEmptyOverdueMessage => 'Καμία εργασία δεν ξέφυγε.';

  @override
  String get tasksEmptyUndatedTitle => 'Κάθε εργασία έχει ημερομηνία';

  @override
  String get tasksEmptyUndatedMessage =>
      'Ιδέες και εργασίες για κάποτε περιμένουν εδώ χωρίς ημερομηνία.';

  @override
  String get tasksEmptyAllTitle => 'Ξεκίνα με μία εργασία';

  @override
  String get tasksEmptyAllMessage =>
      'Γράψε ό,τι έχεις στο μυαλό σου. Οι λεπτομέρειες έρχονται αργότερα.';

  @override
  String get tasksEmptyDoneTitle => 'Τίποτα έτοιμο ακόμα';

  @override
  String get tasksEmptyDoneMessage => 'Οι ολοκληρωμένες εργασίες μαζεύονται εδώ.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done από $total βήματα';
  }

  @override
  String get tasksDetail => 'Εργασία';

  @override
  String tasksCompletedOn(String day) {
    return 'Ολοκληρώθηκε: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Δημιουργήθηκε: $day';
  }

  @override
  String get tasksStartFocus => 'Εστίασε σε αυτό';

  @override
  String get tasksFilterTitle => 'Ταξινόμηση και φίλτρο';

  @override
  String get tasksFilterReset => 'Επαναφορά φίλτρων';

  @override
  String filterRemove(String name) {
    return 'Αφαίρεση φίλτρου: $name';
  }

  @override
  String get tasksSavedFilters => 'Αποθηκευμένα φίλτρα';

  @override
  String get tasksFilterName => 'Αποθήκευση φίλτρου ως…';

  @override
  String get tasksChange => 'Αλλαγή';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Άλλαξαν $count εργασίες',
      one: 'Άλλαξε $count εργασία',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Εκτιμώμενος χρόνος';

  @override
  String get tasksNoPlanned => 'Χωρίς εκτίμηση';

  @override
  String get tasksSwipePostpone => 'Αναβολή';

  @override
  String get tasksSwipeMove => 'Επιλογή άλλης μέρας';

  @override
  String get tasksSort => 'Ταξινόμηση κατά';

  @override
  String get tasksSortOwn => 'Η δική μου σειρά';

  @override
  String get tasksSortDue => 'Προθεσμία';

  @override
  String get tasksSortPriority => 'Προτεραιότητα';

  @override
  String get tasksSortTitle => 'Τίτλος';

  @override
  String get tasksSortNewest => 'Πρώτα τα νεότερα';

  @override
  String get tasksSelect => 'Επιλογή εργασιών';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count επιλεγμένες',
      one: '$count επιλεγμένη',
    );
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Επιλογή όλων';

  @override
  String get tasksMove => 'Μετακίνηση';

  @override
  String tasksMovedTo(String day) {
    return 'Νέα ημερομηνία: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εργασίες έγιναν',
      one: '$count εργασία έγινε',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Διαγραφή $count εργασιών;',
      one: 'Διαγραφή $count εργασίας;',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Εκπρόθεσμη';

  @override
  String get habitsTitle => 'Συνήθειες';

  @override
  String get habitsNew => 'Νέα συνήθεια';

  @override
  String get habitsEdit => 'Επεξεργασία συνήθειας';

  @override
  String get habitsDetail => 'Συνήθεια';

  @override
  String habitsProgressToday(String done, String total) {
    return '$done από $total έγιναν';
  }

  @override
  String get habitsAllDone => 'Όλες οι συνήθειες έγιναν. Υπέροχα.';

  @override
  String get habitsKeepGoing => 'Ένα μικρό βήμα τη φορά.';

  @override
  String get habitsNoneDue => 'Τίποτα στο πρόγραμμα για αυτή τη μέρα.';

  @override
  String get habitsEmptyTitle => 'Καλλιέργησε την πρώτη σου συνήθεια';

  @override
  String get habitsEmptyMessage =>
      'Διάλεξε κάτι τόσο μικρό που να βγαίνει και στη χειρότερη μέρα.';

  @override
  String get habitsFieldName => 'Όνομα';

  @override
  String get habitsFieldNameHint => 'Για παράδειγμα Διάβασε 10 σελίδες';

  @override
  String get habitsFieldDescription => 'Γιατί μετράει';

  @override
  String get habitsFieldDescriptionHint => 'Ένας λόγος για να επιστρέφεις';

  @override
  String get habitsFieldSchedule => 'Πόσο συχνά';

  @override
  String get habitsFieldTarget => 'Φορές τη μέρα';

  @override
  String get habitsFieldUnit => 'Μονάδα';

  @override
  String get habitsFieldUnitHint => 'ποτήρια, λεπτά, σελίδες…';

  @override
  String get habitsReachTarget => 'Συμπλήρωση ως τον στόχο';

  @override
  String get habitsFocusMinutes => 'Η εστίαση μετρά σε λεπτά';

  @override
  String get habitsFocusMinutesDetail =>
      'Μια περίοδος εστίασης προσθέτει τα λεπτά της. Αλλιώς μετρά μία φορά.';

  @override
  String get habitsFieldStart => 'Ημερομηνία έναρξης';

  @override
  String get habitsFieldReminder => 'Καθημερινή υπενθύμιση';

  @override
  String get habitsFieldColor => 'Χρώμα';

  @override
  String get habitsFieldIcon => 'Εικονίδιο';

  @override
  String get habitsScheduleDaily => 'Κάθε μέρα';

  @override
  String get habitsScheduleWeekdays => 'Μέρες';

  @override
  String get habitsSchedulePerWeek => 'Εβδομάδα';

  @override
  String get habitsScheduleInterval => 'Άλλο';

  @override
  String get habitsScheduleTimesPerWeek => 'Φορές την εβδομάδα';

  @override
  String get habitsScheduleEveryDays => 'Κάθε πόσες μέρες';

  @override
  String get habitsLabelDaily => 'Κάθε μέρα';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count φορές την εβδομάδα',
      one: 'Μία φορά την εβδομάδα',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Κάθε $count μέρες',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'Σαββατοκύριακα';

  @override
  String get habitsLabelWorkdays => 'Καθημερινές';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count μέρες',
      one: '$count μέρα',
      zero: 'Χωρίς σερί ακόμα',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εβδομάδες',
      one: '$count εβδομάδα',
      zero: 'Χωρίς σερί ακόμα',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Τωρινό σερί';

  @override
  String get habitsStatBest => 'Καλύτερο σερί';

  @override
  String get habitsStatMonth => 'Τελευταίες 30 μέρες';

  @override
  String get habitsStatWeek => 'Αυτή την εβδομάδα';

  @override
  String get habitsStatTotal => 'Σύνολο';

  @override
  String get habitsHistoryHint => 'Πάτησε μια περασμένη μέρα για να την αλλάξεις.';

  @override
  String get habitsWeeklyChart => 'Επιτυχία ανά εβδομάδα';

  @override
  String get habitsWeeklyChartLabel =>
      'Ποσοστό επιτυχίας για καθεμία από τις τελευταίες εβδομάδες';

  @override
  String habitsMark(String name) {
    return 'Σήμανση ως έγινε: $name';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: $done από $total σήμερα. Πρόσθεσε ένα';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: $done από $total σήμερα. Αλλαγή αριθμού';
  }

  @override
  String habitsUnmark(String name) {
    return 'Εκκαθάριση για αυτή τη μέρα: $name';
  }

  @override
  String get habitsArchive => 'Αρχειοθέτηση';

  @override
  String get habitsRestore => 'Επαναφορά';

  @override
  String get habitsArchived => 'Αρχειοθετημένες συνήθειες';

  @override
  String get habitsArchivedToast => 'Η συνήθεια αρχειοθετήθηκε';

  @override
  String get habitsRestoredToast => 'Η συνήθεια επανήλθε';

  @override
  String get habitsArchivedEmpty => 'Καμία αρχειοθετημένη συνήθεια';

  @override
  String get habitsArchivedEmptyMessage =>
      'Οι συνήθειες που αρχειοθετείς ξεκουράζονται εδώ μαζί με το ιστορικό τους.';

  @override
  String get habitsDeleteTitle => 'Διαγραφή αυτής της συνήθειας;';

  @override
  String get habitsDeleteMessage =>
      'Διαγράφεται και όλο το ιστορικό της. Αρχειοθέτησέ την αν θέλεις να το κρατήσεις.';

  @override
  String get habitsDone => 'Έγινε';

  @override
  String get habitsNotDone => 'Δεν έγινε';

  @override
  String habitsWeekOf(String day) {
    return 'Εβδομάδα από $day';
  }

  @override
  String get habitsReorder => 'Αλλαγή σειράς';

  @override
  String habitsPausedUntil(String day) {
    return 'Σε παύση έως $day';
  }

  @override
  String get habitsPauseTitle => 'Για πόσο θέλεις παύση;';

  @override
  String get habitsPauseOpen => 'Μέχρι να τη συνεχίσω';

  @override
  String get habitsPauseDetail => 'Το σερί σου μένει όπως είναι';

  @override
  String get goalsTitle => 'Στόχοι';

  @override
  String get goalsNew => 'Νέος στόχος';

  @override
  String get goalsEdit => 'Επεξεργασία στόχου';

  @override
  String get goalsDetail => 'Στόχος';

  @override
  String get goalsActive => 'Ενεργοί';

  @override
  String get goalsCompleted => 'Επιτευγμένοι';

  @override
  String get goalsShortTerm => 'Βραχυπρόθεσμος';

  @override
  String get goalsLongTerm => 'Μακροπρόθεσμος';

  @override
  String get goalsEmptyTitle => 'Δώσε όνομα στην επόμενη κορυφή σου';

  @override
  String get goalsEmptyMessage =>
      'Βάλε έναν στόχο, μοίρασέ τον σε ορόσημα και δες τον να προχωρά.';

  @override
  String get goalsEmptyCompletedTitle => 'Το αρχείο σου περιμένει';

  @override
  String get goalsEmptyCompletedMessage => 'Οι στόχοι που πέτυχες μένουν εδώ.';

  @override
  String get goalsFieldTitle => 'Τίτλος';

  @override
  String get goalsFieldTitleHint => 'Για παράδειγμα Τρέξε ημιμαραθώνιο';

  @override
  String get goalsFieldDescription => 'Περιγραφή';

  @override
  String get goalsFieldDescriptionHint => 'Τι θα είναι διαφορετικό όταν φτάσεις εκεί;';

  @override
  String get goalsFieldHorizon => 'Ορίζοντας';

  @override
  String get goalsFieldStart => 'Έναρξη';

  @override
  String get goalsFieldEnd => 'Ημερομηνία στόχου';

  @override
  String get goalsFieldNoEnd => 'Χωρίς τέλος';

  @override
  String get goalsFieldTracking => 'Μέτρηση προόδου με';

  @override
  String get goalsFieldTarget => 'Τιμή στόχου';

  @override
  String get goalsFieldUnit => 'Μονάδα';

  @override
  String get goalsFieldUnitHint => 'χλμ., σελίδες, …';

  @override
  String get goalsFieldMilestones => 'Ορόσημα';

  @override
  String get goalsTrackMilestones => 'Ορόσημα';

  @override
  String get goalsTrackTasks => 'Εργασίες';

  @override
  String get goalsTrackValue => 'Αριθμός';

  @override
  String get goalsMilestoneHint => 'Προσθήκη ορόσημου';

  @override
  String get goalsMilestoneRemove => 'Αφαίρεση ορόσημου';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done από $total ορόσημα';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done από $total εργασίες';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value από $target';
  }

  @override
  String get goalsTargetInvalid => 'Γράψε αριθμό μεγαλύτερο από το μηδέν';

  @override
  String get goalsEndBeforeStart => 'Η ημερομηνία στόχου είναι πριν από την έναρξη';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Μένουν $days μέρες',
      one: 'Μένει $days μέρα',
      zero: 'Λήγει σήμερα',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days μέρες καθυστέρηση',
      one: '$days μέρα καθυστέρηση',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Ενημέρωση τιμής';

  @override
  String get goalsCurrentValue => 'Τωρινή τιμή';

  @override
  String get goalsComplete => 'Ολοκλήρωση στόχου';

  @override
  String get goalsReopen => 'Άνοιγμα στόχου ξανά';

  @override
  String goalsCompletedOn(String day) {
    return 'Επιτεύχθηκε: $day';
  }

  @override
  String get goalsReadyTitle => 'Τα κατάφερες';

  @override
  String get goalsReadyMessage =>
      'Όλα είναι έτοιμα. Ολοκλήρωσε τον στόχο για να μείνει στο αρχείο σου.';

  @override
  String get goalsLinkedTasks => 'Συνδεδεμένες εργασίες';

  @override
  String get goalsAddTask => 'Προσθήκη εργασίας';

  @override
  String get goalsNoTasks => 'Καμία εργασία ακόμα. Πρόσθεσε το επόμενο βήμα.';

  @override
  String get goalsNoMilestones =>
      'Κανένα ορόσημο ακόμα. Επεξεργάσου τον στόχο για να προσθέσεις.';

  @override
  String get goalsChart => 'Πρόοδος στον χρόνο';

  @override
  String get goalsDeleteTitle => 'Διαγραφή αυτού του στόχου;';

  @override
  String get goalsDeleteMessage =>
      'Τα ορόσημά του διαγράφονται. Οι συνδεδεμένες εργασίες μένουν.';

  @override
  String get goalsCelebrate => 'Ο στόχος επιτεύχθηκε. Ήθελε χαρακτήρα.';

  @override
  String get goalsLinkedHabits => 'Συνδεδεμένες συνήθειες';

  @override
  String get goalsNoHabits =>
      'Σύνδεσε συνήθειες όταν τις επεξεργάζεσαι και κάθε ολοκληρωμένη μέρα μετράει εδώ.';

  @override
  String get goalsTargetSame => 'Η αρχή και ο στόχος δεν μπορεί να είναι ίδια';

  @override
  String get goalsFieldTimes => 'Ολοκληρωμένες μέρες ως τον στόχο';

  @override
  String get goalsHabitsHint =>
      'Κάθε μέρα που ολοκληρώνεις μια συνδεδεμένη συνήθεια μετράει ως μία.';

  @override
  String get goalsFieldStartValue => 'Αρχική τιμή';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done από $total μέρες';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, μείωση σε $target';
  }

  @override
  String get notesTitle => 'Σημειώσεις';

  @override
  String get notesNew => 'Νέα σημείωση';

  @override
  String get notesNewChecklist => 'Νέα λίστα';

  @override
  String get notesActive => 'Σημειώσεις';

  @override
  String get notesFavorites => 'Αγαπημένες';

  @override
  String get notesArchived => 'Αρχείο';

  @override
  String get notesSearchHint => 'Αναζήτηση σε σημειώσεις και ετικέτες';

  @override
  String get notesPinned => 'Καρφιτσωμένες';

  @override
  String get notesOthers => 'Όλες οι άλλες';

  @override
  String get notesSortEdited => 'Τελευταία τροποποίηση';

  @override
  String get notesEmptyTitle => 'Μια ήσυχη σελίδα';

  @override
  String get notesEmptyMessage =>
      'Ιδέες, λίστες και πράγματα που αξίζει να κρατήσεις. Το Vaelo αποθηκεύει καθώς γράφεις.';

  @override
  String get notesEmptyFavorites => 'Καμία αγαπημένη ακόμα';

  @override
  String get notesEmptyFavoritesMessage =>
      'Πάτησε το αστέρι σε μια σημείωση για να την έχεις κοντά.';

  @override
  String get notesEmptyArchive => 'Το αρχείο είναι άδειο';

  @override
  String get notesEmptyArchiveMessage =>
      'Οι σημειώσεις που βάζεις στην άκρη βρίσκονται πάντα εδώ.';

  @override
  String get notesTitleHint => 'Τίτλος';

  @override
  String get notesBodyHint => 'Ξεκίνα να γράφεις…';

  @override
  String get notesItemHint => 'Προσθήκη στοιχείου';

  @override
  String get notesItemRemove => 'Αφαίρεση στοιχείου';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Αφαίρεση $count έτοιμων στοιχείων',
      one: 'Αφαίρεση $count έτοιμου στοιχείου',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Αφαιρέθηκαν $count στοιχεία',
      one: 'Αφαιρέθηκε $count στοιχείο',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Τα έτοιμα στοιχεία πάνε κάτω';

  @override
  String get notesToChecklist => 'Μετατροπή σε λίστα';

  @override
  String get notesToText => 'Μετατροπή σε κείμενο';

  @override
  String get notesNowChecklist => 'Η σημείωση είναι τώρα λίστα';

  @override
  String get notesNowText => 'Η λίστα είναι τώρα κείμενο';

  @override
  String get notesMakeTask => 'Να γίνει εργασία';

  @override
  String get notesMakeTasks => 'Εργασίες από στοιχεία';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Προστέθηκαν $count εργασίες',
      one: 'Προστέθηκε $count εργασία',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Δεν υπάρχει ανοιχτό στοιχείο';

  @override
  String get notesUntitled => 'Χωρίς τίτλο';

  @override
  String notesEditedAt(String when) {
    return 'Τροποποίηση: $when';
  }

  @override
  String get notesSaving => 'Αποθήκευση…';

  @override
  String get notesPin => 'Καρφίτσωμα';

  @override
  String get notesUnpin => 'Ξεκαρφίτσωμα';

  @override
  String get notesFavorite => 'Προσθήκη στις αγαπημένες';

  @override
  String get notesUnfavorite => 'Αφαίρεση από τις αγαπημένες';

  @override
  String get notesArchive => 'Αρχειοθέτηση';

  @override
  String get notesUnarchive => 'Έξοδος από το αρχείο';

  @override
  String get notesArchivedToast => 'Η σημείωση αρχειοθετήθηκε';

  @override
  String get notesRestoredToast => 'Η σημείωση επανήλθε';

  @override
  String get notesDetails => 'Λεπτομέρειες';

  @override
  String get notesColor => 'Χρώμα';

  @override
  String get notesNoColor => 'Χωρίς χρώμα';

  @override
  String get notesDeleteTitle => 'Διαγραφή αυτής της σημείωσης;';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done από $total';
  }

  @override
  String get notesFormatBold => 'Έντονα';

  @override
  String get notesFormatItalic => 'Πλάγια';

  @override
  String get notesFormatUnderline => 'Υπογράμμιση';

  @override
  String get notesFormatStrike => 'Διαγράμμιση';

  @override
  String get notesFormatHighlight => 'Επισήμανση';

  @override
  String get notesFormatHeading => 'Επικεφαλίδα';

  @override
  String get notesFormatBullets => 'Λίστα με κουκκίδες';

  @override
  String get notesSaveAs => 'Αποθήκευση ως αρχείο';

  @override
  String get notesPhotosAdd => 'Προσθήκη φωτογραφιών';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Φωτογραφία $number από $count';
  }

  @override
  String get notesPhotoRemoved => 'Η φωτογραφία διαγράφηκε';

  @override
  String photosFull(String count) {
    return 'Εδώ χωρούν έως $count φωτογραφίες';
  }

  @override
  String get notesPhotosFailed => 'Οι φωτογραφίες δεν προστέθηκαν';

  @override
  String get notesFormatQuote => 'Παράθεση';

  @override
  String get financeTitle => 'Χρήματα';

  @override
  String get financeAdd => 'Νέα εγγραφή';

  @override
  String get financeEdit => 'Επεξεργασία εγγραφής';

  @override
  String get financeNet => 'Υπόλοιπο αυτού του μήνα';

  @override
  String get financeNetPast => 'Υπόλοιπο';

  @override
  String get financeIncome => 'Έσοδο';

  @override
  String get financeExpense => 'Έξοδο';

  @override
  String get financeExpenses => 'Έξοδα';

  @override
  String get financeIncomes => 'Έσοδα';

  @override
  String get financeOverallBudget => 'Όλος ο μήνας';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return 'Ξοδεύτηκαν $spent από $budget';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'Μένουν $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Μαζί με $amount από τον προηγούμενο μήνα';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Μαζί με $amount από προηγούμενους μήνες';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount πάνω από τον προϋπολογισμό';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name: ξεπέρασες τον μηνιαίο προϋπολογισμό κατά $amount.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name: ο προϋπολογισμός κοντεύει να τελειώσει. Μένουν $amount.';
  }

  @override
  String get financeBudgets => 'Προϋπολογισμοί';

  @override
  String get financeBudgetsEdit => 'Επεξεργασία';

  @override
  String get financeBudgetsEmpty =>
      'Βάλε ένα μηνιαίο όριο και το Vaelo θα σου πει όταν πλησιάζεις.';

  @override
  String get financeBudgetsSet => 'Ορισμός προϋπολογισμών';

  @override
  String get financeBudgetsIntro =>
      'Τα όρια ισχύουν κάθε μήνα. Άφησε ένα πεδίο κενό για να μην έχει όριο.';

  @override
  String get financeMonthStart => 'Ο μήνας αρχίζει';

  @override
  String get financeMonthStartDetail =>
      'Για παράδειγμα, τη μέρα της πληρωμής. Όλα τα ποσά του μήνα την ακολουθούν.';

  @override
  String get financeCarryOver => 'Μεταφορά υπολοίπου';

  @override
  String get financeCarryOverDetail =>
      'Ό,τι έμεινε από έναν προϋπολογισμό τον προηγούμενο μήνα προστίθεται σε αυτόν.';

  @override
  String get financeCarryLast => 'Μόνο από τον προηγούμενο μήνα';

  @override
  String get financeCarryAll => 'Αθροίζεται κάθε μήνα';

  @override
  String financeBudgetField(String name) {
    return 'Μηνιαίο όριο: $name';
  }

  @override
  String get financeBudgetRemove => 'Αφαίρεση ορίου';

  @override
  String get financeNoLimit => 'Χωρίς όριο';

  @override
  String get financeCategories => 'Πού πήγαν';

  @override
  String get financeOther => 'Άλλα';

  @override
  String get financeTrend => 'Έξοδα ανά μήνα';

  @override
  String get financeRecent => 'Πρόσφατες εγγραφές';

  @override
  String get financeHistory => 'Ιστορικό';

  @override
  String get financeHistorySearch => 'Αναζήτηση στις περιγραφές';

  @override
  String get financeEmptyTitle => 'Μια καθαρή αρχή';

  @override
  String get financeEmptyMessage =>
      'Πρόσθεσε ό,τι μπαίνει και ό,τι βγαίνει. Ο μήνας αθροίζεται μόνος του.';

  @override
  String get financeFieldAmount => 'Ποσό';

  @override
  String get financeAmountInvalid => 'Γράψε ποσό μεγαλύτερο από το μηδέν';

  @override
  String get financeFieldDescription => 'Περιγραφή';

  @override
  String get financeFieldDescriptionHint => 'Για ποιο πράγμα ήταν;';

  @override
  String get financeFieldDay => 'Ημερομηνία';

  @override
  String get financeFieldStarred => 'Σημαντικό';

  @override
  String get financeFieldStarredDetail => 'Φαίνεται και στη γραμμή ζωής σου';

  @override
  String get financeFromSubscription => 'Καταγράφηκε από συνδρομή';

  @override
  String get financeDeleteTitle => 'Διαγραφή αυτής της εγγραφής;';

  @override
  String get financeDeleteMessage => 'Φεύγει από όλα τα σύνολα.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Ανανεώσεις που απομένουν αυτόν τον μήνα: $amount';
  }

  @override
  String get entryPartAdd => 'Διαχωρισμός μέρους';

  @override
  String get entryPartAddDetail => 'Για παράδειγμα το σαπούνι ανάμεσα στα τρόφιμα';

  @override
  String get entryPartsTooMuch => 'Τα μέρη ξεπερνούν το ποσό';

  @override
  String get entryReceipt => 'Απόδειξη';

  @override
  String get rulesTitle => 'Κανόνες κατηγοριών';

  @override
  String get rulesIntro =>
      'Οι πληρωμές από την τράπεζά σου με αυτές τις λέξεις παίρνουν μόνες τους την κατηγορία τους.';

  @override
  String get rulesNew => 'Νέος κανόνας';

  @override
  String get rulesWords => 'Λέξεις στην πληρωμή';

  @override
  String get rulesWordsHint => 'Για παράδειγμα το όνομα ενός καταστήματος';

  @override
  String get rangeAny => 'Οποτεδήποτε';

  @override
  String get rangeOwn => 'Επιλογή ημερών';

  @override
  String get rangeFirst => 'Πρώτη μέρα';

  @override
  String get rangeLast => 'Τελευταία μέρα';

  @override
  String get accountsTitle => 'Λογαριασμοί';

  @override
  String get accountsField => 'Λογαριασμός';

  @override
  String get accountsNone => 'Χωρίς λογαριασμό';

  @override
  String get accountsNew => 'Νέος λογαριασμός';

  @override
  String get accountsEdit => 'Επεξεργασία λογαριασμού';

  @override
  String get accountsTotal => 'Όλοι οι λογαριασμοί μαζί';

  @override
  String get accountsBalance => 'Υπόλοιπο';

  @override
  String get accountsEmptyTitle => 'Πού βρίσκονται τα χρήματά σου';

  @override
  String get accountsEmptyMessage =>
      'Πρόσθεσε λογαριασμούς, κάρτες και μετρητά για να βλέπεις πόσα έχουν.';

  @override
  String get accountsNameHint => 'Για παράδειγμα Τρεχούμενος';

  @override
  String get accountsOpening => 'Πόσα είχε στην αρχή';

  @override
  String get accountsOpeningDetail => 'Πριν από την πρώτη εγγραφή που προσθέτεις στο Vaelo.';

  @override
  String get accountsHas => 'Χρήματα';

  @override
  String get accountsOwes => 'Χρέος';

  @override
  String get accountsGone => 'Διαγραμμένος λογαριασμός';

  @override
  String get accountsNoMoves =>
      'Εδώ εμφανίζεται ό,τι φεύγει από αυτόν τον λογαριασμό ή μπαίνει σε αυτόν.';

  @override
  String get accountsDeleteTitle => 'Διαγραφή αυτού του λογαριασμού;';

  @override
  String get accountsDeleteMessage =>
      'Οι εγγραφές του μένουν, αλλά δεν ανήκουν πια σε λογαριασμό.';

  @override
  String get transfersTitle => 'Μεταφορές';

  @override
  String get transferNew => 'Μεταφορά χρημάτων';

  @override
  String get transferEdit => 'Επεξεργασία μεταφοράς';

  @override
  String get transferFrom => 'Από';

  @override
  String get transferTo => 'Προς';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return 'Από: $name';
  }

  @override
  String transferToName(String name) {
    return 'Προς: $name';
  }

  @override
  String get transferSame => 'Διάλεξε δύο διαφορετικούς λογαριασμούς';

  @override
  String get transferNote => 'Μια μεταφορά δεν μετρά ούτε ως έσοδο ούτε ως έξοδο.';

  @override
  String get transferDeleteTitle => 'Διαγραφή αυτής της μεταφοράς;';

  @override
  String get statementTitle => 'Κίνηση λογαριασμού';

  @override
  String get statementImport => 'Εισαγωγή κίνησης λογαριασμού';

  @override
  String get statementImportDetail =>
      'Προσθέτει τις πληρωμές από αρχείο της τράπεζάς σου: CSV, OFX, QIF, CAMT ή MT940';

  @override
  String get statementEmpty =>
      'Δεν βρέθηκαν πληρωμές. Διάλεξε ένα αρχείο CSV, OFX, QIF, CAMT ή MT940 της τράπεζάς σου.';

  @override
  String get statementNothing => 'Καμία πληρωμή με αυτές τις στήλες';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count νέες πληρωμές',
      one: '$count νέα πληρωμή',
      zero: 'Καμία νέα πληρωμή',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count πληρωμές υπάρχουν ήδη στο Vaelo και παραλείπονται.',
      one: '$count πληρωμή υπάρχει ήδη στο Vaelo και παραλείπεται.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Προστέθηκαν $count πληρωμές',
      one: 'Προστέθηκε $count πληρωμή',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Στήλες του αρχείου';

  @override
  String statementColumn(String number) {
    return 'Στήλη $number';
  }

  @override
  String get statementOrder => 'Σειρά στην ημερομηνία';

  @override
  String get statementDayFirst => 'Ημέρα, μετά μήνας';

  @override
  String get statementMonthFirst => 'Μήνας, μετά ημέρα';

  @override
  String get statementIncome => 'Ξεχωριστή στήλη για έσοδα';

  @override
  String get statementPlus => 'Ποσά χωρίς μείον';

  @override
  String get subsTitle => 'Συνδρομές';

  @override
  String get subsNew => 'Νέα συνδρομή';

  @override
  String get subsEdit => 'Επεξεργασία συνδρομής';

  @override
  String get subsPerMonth => 'Τον μήνα';

  @override
  String get subsPerYear => 'Τον χρόνο';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ενεργές συνδρομές',
      one: '$count ενεργή συνδρομή',
      zero: 'Καμία ενεργή συνδρομή',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Επόμενη: $name, $day';
  }

  @override
  String get subsUpcoming => 'Σύντομα';

  @override
  String get subsPaused => 'Σε παύση';

  @override
  String get subsOver => 'Έληξε';

  @override
  String subsInstalment(String number, String total) {
    return '$number από $total';
  }

  @override
  String get subsEmptyTitle => 'Δεν ανανεώνεται τίποτα ακόμα';

  @override
  String get subsEmptyMessage =>
      'Πρόσθεσε ό,τι πληρώνεις τακτικά. Κάθε ανανέωση καταγράφεται ως ένα έξοδο τη μέρα της.';

  @override
  String get subsFieldName => 'Όνομα';

  @override
  String get subsFieldNameHint => 'Για παράδειγμα Υπηρεσία μουσικής';

  @override
  String get subsFieldCycle => 'Περίοδος χρέωσης';

  @override
  String get subsWeekly => 'Εβδομαδιαία';

  @override
  String get subsMonthly => 'Μηνιαία';

  @override
  String get subsQuarterly => 'Τριμηνιαία';

  @override
  String get subsYearly => 'Ετήσια';

  @override
  String get subsPerWeekShort => '/ εβδομάδα';

  @override
  String get subsPerMonthShort => '/ μήνα';

  @override
  String get subsPerQuarterShort => '/ τρίμηνο';

  @override
  String get subsPerYearShort => '/ έτος';

  @override
  String get subsFieldStart => 'Πρώτη πληρωμή';

  @override
  String get subsFieldStartDetail => 'Ανανεώσεις πριν από σήμερα δεν καταγράφονται';

  @override
  String get subsFieldNote => 'Σημείωση';

  @override
  String get subsFieldNoteHint => 'Πακέτο, λογαριασμός ή τρόπος ακύρωσης';

  @override
  String get subsReminderDay => 'Την ίδια μέρα';

  @override
  String get subsPause => 'Παύση';

  @override
  String get subsResume => 'Συνέχιση';

  @override
  String get subsPausedToast => 'Σε παύση. Καμία ανανέωση μέχρι να τη συνεχίσεις.';

  @override
  String get subsResumedToast => 'Συνεχίζεται';

  @override
  String get subsDeleteTitle => 'Διαγραφή αυτής της συνδρομής;';

  @override
  String get subsDeleteMessage => 'Οι πληρωμές που έχουν καταγραφεί μένουν στο ιστορικό σου.';

  @override
  String subsRenews(String day) {
    return 'Ανανεώνεται: $day';
  }

  @override
  String get subsBookedOnce => 'Οι ανανεώσεις μπαίνουν μόνες τους στα έξοδα, ακριβώς μία φορά.';

  @override
  String get subsIncome => 'Τακτικό έσοδο';

  @override
  String get subsIncomeNew => 'Νέο τακτικό έσοδο';

  @override
  String get subsIncomeEdit => 'Επεξεργασία τακτικού εσόδου';

  @override
  String subsIncomeNext(String day) {
    return 'Επόμενη πληρωμή: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Διαγραφή αυτού του τακτικού εσόδου;';

  @override
  String get calendarTitle => 'Ημερολόγιο';

  @override
  String get calendarMonth => 'Μήνας';

  @override
  String get calendarWeek => 'Εβδομάδα';

  @override
  String get calendarDay => 'Ημέρα';

  @override
  String get calendarPreviousDay => 'Προηγούμενη ημέρα';

  @override
  String get calendarNextDay => 'Επόμενη ημέρα';

  @override
  String get calendarNewEvent => 'Νέο συμβάν';

  @override
  String get calendarEditEvent => 'Επεξεργασία συμβάντος';

  @override
  String get calendarToday => 'Μετάβαση στο σήμερα';

  @override
  String get calendarEvents => 'Συμβάντα';

  @override
  String get calendarFilterTasks => 'Εργασίες';

  @override
  String get calendarFilterHabits => 'Συνήθειες';

  @override
  String get calendarFilterGoals => 'Στόχοι';

  @override
  String get calendarFilterMoney => 'Ανανεώσεις';

  @override
  String get calendarNothing => 'Τίποτα στο πρόγραμμα';

  @override
  String get calendarNothingMessage => 'Μια ελεύθερη μέρα. Απόλαυσέ την ή γέμισέ την.';

  @override
  String get calendarUpcoming => 'Επόμενα συμβάντα';

  @override
  String get calendarNoUpcoming => 'Κανένα συμβάν τις επόμενες 60 μέρες.';

  @override
  String get calendarFieldTitle => 'Τίτλος';

  @override
  String get calendarFieldTitleHint => 'Τι συμβαίνει;';

  @override
  String get calendarFieldAllDay => 'Όλη μέρα';

  @override
  String get calendarFieldStarts => 'Έναρξη';

  @override
  String get calendarFieldEnds => 'Λήξη';

  @override
  String get calendarFieldLocation => 'Τόπος';

  @override
  String get calendarFieldLocationHint => 'Πού;';

  @override
  String get calendarFieldNotes => 'Σημειώσεις';

  @override
  String get calendarFieldNotesHint => 'Κάτι που θέλεις να θυμάσαι';

  @override
  String get calendarEndInvalid => 'Η λήξη είναι πριν από την έναρξη';

  @override
  String get calendarDeleteTitle => 'Διαγραφή αυτού του συμβάντος;';

  @override
  String get calendarDeleteMessage => 'Το συμβάν και η υπενθύμισή του αφαιρούνται.';

  @override
  String get calendarGoalDue => 'Ημερομηνία στόχου';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Ορόσημο του στόχου $goal';
  }

  @override
  String get calendarHabitDone => 'Έγινε';

  @override
  String get calendarRenewal => 'Ανανέωση συνδρομής';

  @override
  String get calendarPreviousWeek => 'Προηγούμενη εβδομάδα';

  @override
  String get calendarNextWeek => 'Επόμενη εβδομάδα';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count στοιχεία',
      one: '$count στοιχείο',
      zero: 'τίποτα στο πρόγραμμα',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'έως $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Μόνο $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day και μετά';
  }

  @override
  String get calendarDeleteAll => 'Όλες οι ημερομηνίες';

  @override
  String get calendarFieldUntil => 'Επανάληψη έως';

  @override
  String get calendarSaveTitle => 'Τι θέλεις να αλλάξει;';

  @override
  String get focusTitle => 'Εστίαση';

  @override
  String get focusToday => 'Εστίαση σήμερα';

  @override
  String focusGoalOf(String goal) {
    return 'στόχος: $goal';
  }

  @override
  String get focusStart => 'Έναρξη';

  @override
  String get focusPhaseFocus => 'Εστίαση';

  @override
  String get focusPhaseShortBreak => 'Μικρό διάλειμμα';

  @override
  String get focusPhaseLongBreak => 'Μεγάλο διάλειμμα';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Γύρος $round από $rounds';
  }

  @override
  String get focusPause => 'Παύση';

  @override
  String get focusResume => 'Συνέχιση';

  @override
  String get focusFinish => 'Τέλος τώρα';

  @override
  String get focusSkipBreak => 'Παράλειψη διαλείμματος';

  @override
  String get focusFinishTitle => 'Να τελειώσει αυτή η εστίαση;';

  @override
  String focusFinishMessage(String minutes) {
    return 'Ο χρόνος μέχρι τώρα διατηρείται: $minutes.';
  }

  @override
  String get focusFinishShortMessage =>
      'Πέρασε λιγότερο από ένα λεπτό, οπότε δεν καταγράφεται τίποτα.';

  @override
  String get focusPausedState => 'Σε παύση';

  @override
  String get focusReturn => 'Άνοιγμα εστίασης';

  @override
  String focusEndsAt(String time) {
    return 'Τελειώνει στις $time';
  }

  @override
  String focusSince(String time) {
    return 'Από $time';
  }

  @override
  String get focusPlanTitle => 'Ρυθμός';

  @override
  String get focusPlanEdit => 'Προσαρμογή ρυθμού';

  @override
  String get focusFieldLength => 'Εστίαση';

  @override
  String get focusFieldShortBreak => 'Μικρό διάλειμμα';

  @override
  String get focusFieldLongBreak => 'Μεγάλο διάλειμμα';

  @override
  String get focusFieldRounds => 'Γύροι πριν από το μεγάλο διάλειμμα';

  @override
  String get focusFieldGoal => 'Ημερήσιος στόχος';

  @override
  String get focusOpenEnded => 'Χρονόμετρο';

  @override
  String get focusOpenEndedDetail => 'Μετράει μέχρι να τελειώσεις';

  @override
  String get focusPresets => 'Οι ρυθμοί σου';

  @override
  String get focusPresetName => 'Αποθήκευση ρυθμού ως…';

  @override
  String get focusAutoStart => 'Συνέχεια από μόνο του';

  @override
  String get focusAutoStartDetail =>
      'Διαλείμματα και γύροι διαδέχονται το ένα τον άλλο χωρίς πάτημα όσο το Vaelo είναι ανοιχτό';

  @override
  String get focusKeepAwake => 'Η οθόνη να μένει αναμμένη';

  @override
  String get focusKeepAwakeDetail => 'Όσο το χρονόμετρο φαίνεται στην οθόνη';

  @override
  String get focusTask => 'Δουλεύεις σε';

  @override
  String get focusTaskNone => 'Τίποτα συγκεκριμένο';

  @override
  String get focusTaskPick => 'Σε τι θα δουλέψεις;';

  @override
  String get focusDoneTitle => 'Μπράβο';

  @override
  String focusDoneMessage(String time) {
    return '$time απόλυτης προσοχής.';
  }

  @override
  String get focusBreakDoneTitle => 'Καλύτερα τώρα;';

  @override
  String get focusBreakDoneMessage => 'Το διάλειμμα τελείωσε. Ξεκίνα όποτε θέλεις.';

  @override
  String get focusStartShortBreak => 'Έναρξη μικρού διαλείμματος';

  @override
  String get focusStartLongBreak => 'Έναρξη μεγάλου διαλείμματος';

  @override
  String get focusStartNext => 'Έναρξη επόμενου γύρου';

  @override
  String get focusLeave => 'Αρκετά για τώρα';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Αυτή την εβδομάδα';

  @override
  String get focusGoalLine => 'Στόχος';

  @override
  String get focusHistory => 'Ιστορικό εστίασης';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count φορές',
      one: '$count φορά',
      zero: 'Καμία φορά',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Προσθήκη φοράς';

  @override
  String get focusSessionEdit => 'Επεξεργασία φοράς';

  @override
  String get focusSessionLength => 'Χρόνος συγκέντρωσης';

  @override
  String get focusSessionAhead => 'Αυτή η φορά θα τελείωνε στο μέλλον';

  @override
  String get focusAverage => 'Μέσος όρος ανά ενεργή μέρα';

  @override
  String get focusBestDay => 'Καλύτερη μέρα';

  @override
  String get focusSessionFull => 'Ολόκληρη';

  @override
  String get focusSessionPart => 'Τελείωσε νωρίτερα';

  @override
  String get focusDeleteTitle => 'Διαγραφή αυτής της εστίασης;';

  @override
  String get focusDeleteMessage => 'Ο χρόνος και τα XP της αφαιρούνται.';

  @override
  String get focusEmptyTitle => 'Χώρος για σκέψη';

  @override
  String get focusEmptyMessage =>
      'Διάλεξε ένα πράγμα, βάλε το χρονόμετρο και άσε τα υπόλοιπα να περιμένουν.';

  @override
  String get focusExactTitle => 'Άσε το χρονόμετρο να χτυπά στην ώρα του';

  @override
  String get focusExactMessage =>
      'Το Android μπορεί να καθυστερήσει το σήμα λήξης αν το Vaelo δεν μπορεί να βάζει ακριβή ξυπνητήρια.';

  @override
  String get focusExactAllow => 'Να επιτρέπεται';

  @override
  String get focusMinimize => 'Ελαχιστοποίηση';

  @override
  String get journalTitle => 'Σελίδες μου';

  @override
  String get journalToday => 'Πώς ήταν η σημερινή μέρα;';

  @override
  String get journalWrite => 'Γράψε τη σημερινή σελίδα';

  @override
  String get journalContinue => 'Συνέχισε τη σημερινή σελίδα';

  @override
  String get journalSearch => 'Αναζήτηση στις σελίδες σου';

  @override
  String get journalMoodQuestion => 'Πώς είσαι;';

  @override
  String get journalMoodRough => 'Άσχημα';

  @override
  String get journalMoodLow => 'Πεσμένα';

  @override
  String get journalMoodSteady => 'Ήρεμα';

  @override
  String get journalMoodGood => 'Καλά';

  @override
  String get journalMoodRadiant => 'Τέλεια';

  @override
  String get journalHighlight => 'Η καλύτερη στιγμή της μέρας';

  @override
  String get journalHighlightHint => 'Και κάτι μικρό μετράει';

  @override
  String get journalRating => 'Πώς ήταν η μέρα συνολικά;';

  @override
  String journalRatingValue(String rating) {
    return '$rating από 10';
  }

  @override
  String get journalQuestions => 'Τρεις ερωτήσεις';

  @override
  String get journalOwnQuestions => 'Οι δικές σου ερωτήσεις';

  @override
  String get journalOwnIntro => 'Το ημερολόγιο τις ρωτά κάθε μέρα.';

  @override
  String get journalQuestionNew => 'Νέα ερώτηση';

  @override
  String get journalQuestionEdit => 'Επεξεργασία ερώτησης';

  @override
  String get journalQuestionHint => 'Για παράδειγμα: Τι με έκανε να γελάσω;';

  @override
  String get journalQuestionDrop => 'Να μη ρωτά πια';

  @override
  String get journalQuestionsAside => 'Δεν ρωτιούνται πια';

  @override
  String get journalQuestionAgain => 'Να ρωτά ξανά';

  @override
  String get journalVaeloQuestions => 'Ερωτήσεις από το Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Τρεις κάθε μέρα, πάντα διαφορετικές';

  @override
  String get journalAnswerHint => 'Η απάντησή σου';

  @override
  String get journalReflection => 'Κάτι άλλο στο μυαλό σου;';

  @override
  String get journalReflectionHint => 'Γράψε ελεύθερα. Μένει στη συσκευή σου.';

  @override
  String get journalPromptGrateful => 'Για ποιο πράγμα νιώθεις ευγνωμοσύνη σήμερα;';

  @override
  String get journalPromptLearned => 'Τι έμαθες σήμερα;';

  @override
  String get journalPromptProud => 'Για ποιο πράγμα νιώθεις περηφάνια σήμερα;';

  @override
  String get journalPromptChallenge => 'Τι ήταν δύσκολο και πώς το αντιμετώπισες;';

  @override
  String get journalPromptEnergy => 'Τι σου έδωσε ενέργεια και τι σου πήρε;';

  @override
  String get journalPromptKindness => 'Ποιος σου φέρθηκε καλά ή ποιον βοήθησες;';

  @override
  String get journalPromptDifferently => 'Τι θα έκανες αλλιώς;';

  @override
  String get journalPromptLookingForward => 'Τι περιμένεις με χαρά;';

  @override
  String get journalPromptLetGo => 'Τι μπορείς να αφήσεις πίσω απόψε;';

  @override
  String get journalEmptyTitle => 'Η ιστορία σου ξεκινά εδώ';

  @override
  String get journalEmptyMessage =>
      'Λίγες ειλικρινείς γραμμές τη μέρα. Κρυπτογραφημένες και μόνο σε αυτή τη συσκευή.';

  @override
  String get journalEntries => 'Σελίδες';

  @override
  String get journalMonthEmpty => 'Καμία σελίδα αυτόν τον μήνα.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days μέρες στη σειρά',
      one: '$days μέρα στη σειρά',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Διαγραφή αυτής της σελίδας;';

  @override
  String get journalNoWords => 'Μόνο διάθεση';

  @override
  String get journalPrivate => 'Ιδιωτικό. Δεν φεύγει ποτέ από αυτή τη συσκευή.';

  @override
  String get journalFuture => 'Αυτή η μέρα δεν ήρθε ακόμα.';

  @override
  String get reviewTitle => 'Ανασκόπηση εβδομάδας';

  @override
  String get reviewScore => 'Βαθμολογία εβδομάδας';

  @override
  String reviewScoreUp(String points) {
    return '$points βαθμοί πάνω από την προηγούμενη εβδομάδα';
  }

  @override
  String reviewScoreDown(String points) {
    return '$points βαθμοί κάτω από την προηγούμενη εβδομάδα';
  }

  @override
  String get reviewScoreSame => 'Ίδια με την προηγούμενη εβδομάδα';

  @override
  String get reviewScoreNone =>
      'Δεν υπάρχουν αρκετά δεδομένα ακόμα. Η βαθμολογία εμφανίζεται όταν σχεδιάζεις, σημειώνεις ή εστιάζεις.';

  @override
  String get reviewCompleted => 'Έτοιμες';

  @override
  String get reviewPostponed => 'Αναβολές';

  @override
  String get reviewHabitRate => 'Συνήθειες';

  @override
  String get reviewFocusTime => 'Χρόνος εστίασης';

  @override
  String get reviewCompletedTasks => 'Τι ολοκληρώθηκε';

  @override
  String get reviewPostponedTasks => 'Τι πήγε παρακάτω';

  @override
  String get reviewNoCompleted => 'Καμία ολοκληρωμένη εργασία αυτή την εβδομάδα.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'και $count ακόμα');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Συνήθειες';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done από $expected';
  }

  @override
  String get reviewGoals => 'Στόχοι που κινήθηκαν';

  @override
  String reviewGoalChange(String before, String after) {
    return 'Από $before σε $after';
  }

  @override
  String get reviewNoGoals => 'Κανένας στόχος δεν κινήθηκε αυτή την εβδομάδα.';

  @override
  String get reviewMoney => 'Χρήματα';

  @override
  String get reviewMoneyNet => 'Υπόλοιπο';

  @override
  String get reviewMood => 'Μέση διάθεση';

  @override
  String get reviewNotes => 'Οι σημειώσεις σου';

  @override
  String get reviewWins => 'Τι πήγε καλά;';

  @override
  String get reviewWinsHint => 'Νίκες, μεγάλες και μικρές';

  @override
  String get reviewLessons => 'Τι κρατάς μαζί σου;';

  @override
  String get reviewLessonsHint => 'Κάτι να κρατήσεις, να αλλάξεις ή να σταματήσεις';

  @override
  String get reviewIntentions => 'Προθέσεις για αυτή την εβδομάδα';

  @override
  String get reviewNextIntentions => 'Όρισε για την επόμενη εβδομάδα';

  @override
  String get reviewIntentionHint => 'Ένα πράγμα που μετράει';

  @override
  String get reviewIntentionRemove => 'Αφαίρεση πρόθεσης';

  @override
  String get reviewIntention => 'Πρόθεση';

  @override
  String get reviewNoIntentions => 'Δεν ορίστηκε τίποτα για αυτή την εβδομάδα.';

  @override
  String get achTitle => 'Επιτεύγματα';

  @override
  String achLevel(String level) {
    return 'Επίπεδο $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP για το επίπεδο $level';
  }

  @override
  String get achBadges => 'Διακριτικά';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked από $total';
  }

  @override
  String get achGroupTasks => 'Όσα έγιναν';

  @override
  String get achGroupHabits => 'Συνήθειες';

  @override
  String get achGroupFocus => 'Εστίαση';

  @override
  String get achGroupGoals => 'Στόχοι';

  @override
  String get achGroupReflection => 'Στοχασμός';

  @override
  String get achGroupConsistency => 'Συνέπεια';

  @override
  String achProgress(String value, String target) {
    return '$value από $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Κερδήθηκε: $day';
  }

  @override
  String get achLocked => 'Δεν κερδήθηκε ακόμα';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Κόσμοι χρωμάτων';

  @override
  String get achRewardsMessage =>
      'Τα νέα επίπεδα ξεκλειδώνουν νέα χρώματα για όλη την εφαρμογή.';

  @override
  String achRewardLocked(String level) {
    return 'Από το επίπεδο $level';
  }

  @override
  String get achRewardApplied => 'Σε χρήση';

  @override
  String get achHistory => 'Ιστορικό XP';

  @override
  String get achHistoryEmpty => 'Τα XP εμφανίζονται εδώ μόλις τελειώσεις κάτι.';

  @override
  String get achXpWeek => 'XP τις τελευταίες 7 μέρες';

  @override
  String get achSourceTask => 'Εργασία έτοιμη';

  @override
  String get achSourceHabit => 'Συνήθεια έγινε';

  @override
  String get achSourceFocus => 'Εστίαση';

  @override
  String get achSourceGoal => 'Στόχος επιτεύχθηκε';

  @override
  String get achSourceMilestone => 'Ορόσημο επιτεύχθηκε';

  @override
  String get achSourceJournal => 'Σελίδα γράφτηκε';

  @override
  String get achSourceReview => 'Ανασκόπηση εβδομάδας';

  @override
  String get achSourceAchievement => 'Κέρδισες διακριτικό';

  @override
  String get achUnlockedTitle => 'Κέρδισες διακριτικό';

  @override
  String achLevelUpTitle(String level) {
    return 'Επίπεδο $level';
  }

  @override
  String get achLevelUpMessage => 'Η σταθερή δουλειά σου φαίνεται.';

  @override
  String achLevelUpReward(String name) {
    return 'Το $name είναι τώρα διαθέσιμο στους Κόσμους χρωμάτων.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Κέρδισες $count διακριτικά',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Δεν κάθισες στιγμή. Θα τα βρεις όλα στα Επιτεύγματα.';

  @override
  String get achContinue => 'Συνέχεια';

  @override
  String get achView => 'Δες τα όλα';

  @override
  String get auraDawn => 'Αυγή';

  @override
  String get auraTide => 'Παλίρροια';

  @override
  String get auraPolar => 'Πολικό';

  @override
  String get auraRosewood => 'Ροδόξυλο';

  @override
  String get auraMeadow => 'Λιβάδι';

  @override
  String get auraTwilight => 'Σούρουπο';

  @override
  String get auraSolar => 'Ήλιος';

  @override
  String get badgeFirstStep => 'Πρώτο βήμα';

  @override
  String get badgeFirstStepInfo => 'Ολοκλήρωσε την πρώτη σου εργασία';

  @override
  String get badgeSteadyHands => 'Σταθερό χέρι';

  @override
  String get badgeSteadyHandsInfo => 'Ολοκλήρωσε 25 εργασίες';

  @override
  String get badgeCentury => 'Εκατοντάδα';

  @override
  String get badgeCenturyInfo => 'Ολοκλήρωσε 100 εργασίες';

  @override
  String get badgeUnstoppable => 'Ασταμάτητα';

  @override
  String get badgeUnstoppableInfo => 'Ολοκλήρωσε 500 εργασίες';

  @override
  String get badgeEyeOnTheBall => 'Το βλέμμα στον στόχο';

  @override
  String get badgeEyeOnTheBallInfo => 'Ολοκλήρωσε 20 εργασίες υψηλής προτεραιότητας';

  @override
  String get badgeThreeInARow => 'Τρεις στη σειρά';

  @override
  String get badgeThreeInARowInfo => 'Ολοκλήρωσε μια εργασία 3 μέρες στη σειρά';

  @override
  String get badgeWeekOfWins => 'Εβδομάδα με νίκες';

  @override
  String get badgeWeekOfWinsInfo => 'Ολοκλήρωσε μια εργασία 7 μέρες στη σειρά';

  @override
  String get badgeMonthOfWins => 'Μήνας με νίκες';

  @override
  String get badgeMonthOfWinsInfo => 'Ολοκλήρωσε μια εργασία 30 μέρες στη σειρά';

  @override
  String get badgeSeedPlanted => 'Ο σπόρος φυτεύτηκε';

  @override
  String get badgeSeedPlantedInfo => 'Σημείωσε μια συνήθεια για πρώτη φορά';

  @override
  String get badgeWeekStreak => 'Ρυθμός';

  @override
  String get badgeWeekStreakInfo => 'Φτάσε σερί 7 σε μια συνήθεια';

  @override
  String get badgeTakingRoot => 'Βγάζει ρίζες';

  @override
  String get badgeTakingRootInfo => 'Φτάσε σερί 21 σε μια συνήθεια';

  @override
  String get badgeSecondNature => 'Δεύτερη φύση';

  @override
  String get badgeSecondNatureInfo => 'Φτάσε σερί 66 σε μια συνήθεια';

  @override
  String get badgeHundredCheckIns => 'Εκατό φορές';

  @override
  String get badgeHundredCheckInsInfo => 'Σημείωσε συνήθειες 100 φορές';

  @override
  String get badgeDeepBreath => 'Βαθιά ανάσα';

  @override
  String get badgeDeepBreathInfo => 'Ολοκλήρωσε την πρώτη σου εστίαση';

  @override
  String get badgeInTheZone => 'Σε πλήρη ροή';

  @override
  String get badgeInTheZoneInfo => 'Εστίασε 2 ώρες σε μία μέρα';

  @override
  String get badgeTenHours => 'Δέκα ώρες βάθος';

  @override
  String get badgeTenHoursInfo => 'Εστίασε 10 ώρες συνολικά';

  @override
  String get badgeFiftyHours => 'Η τέχνη της ησυχίας';

  @override
  String get badgeFiftyHoursInfo => 'Εστίασε 50 ώρες συνολικά';

  @override
  String get badgeFirstMilestone => 'Στον χάρτη';

  @override
  String get badgeFirstMilestoneInfo => 'Φτάσε στο πρώτο σου ορόσημο';

  @override
  String get badgeSummit => 'Κορυφή';

  @override
  String get badgeSummitInfo => 'Πέτυχε έναν στόχο';

  @override
  String get badgeMountainRange => 'Οροσειρά';

  @override
  String get badgeMountainRangeInfo => 'Πέτυχε 5 στόχους';

  @override
  String get badgeDearDiary => 'Αγαπητό μου ημερολόγιο';

  @override
  String get badgeDearDiaryInfo => 'Γράψε την πρώτη σου σελίδα';

  @override
  String get badgeHonestWeek => 'Ειλικρινής εβδομάδα';

  @override
  String get badgeHonestWeekInfo => 'Γράψε σελίδα 7 μέρες στη σειρά';

  @override
  String get badgePenInHand => 'Στυλό στο χέρι';

  @override
  String get badgePenInHandInfo => 'Γράψε 25 σημειώσεις';

  @override
  String get badgeLookingBack => 'Ματιά πίσω';

  @override
  String get badgeLookingBackInfo => 'Γράψε την πρώτη ανασκόπηση εβδομάδας';

  @override
  String get badgeFourSundays => 'Τέσσερις Κυριακές';

  @override
  String get badgeFourSundaysInfo => 'Γράψε 4 ανασκοπήσεις εβδομάδας';

  @override
  String get badgeLevelFive => 'Σε άνοδο';

  @override
  String get badgeLevelFiveInfo => 'Φτάσε στο επίπεδο 5';

  @override
  String get badgeLevelTen => 'Μεσημέρι';

  @override
  String get badgeLevelTenInfo => 'Φτάσε στο επίπεδο 10';

  @override
  String get badgeSaveTheDate => 'Σημειωμένη μέρα';

  @override
  String get badgeSaveTheDateInfo => 'Πρόσθεσε το πρώτο σου συμβάν στο ημερολόγιο';

  @override
  String get badgeWellPlanned => 'Καλός σχεδιασμός';

  @override
  String get badgeWellPlannedInfo => 'Πρόσθεσε 25 συμβάντα στο ημερολόγιο';

  @override
  String get badgeEveryCoin => 'Κάθε λεπτό μετράει';

  @override
  String get badgeEveryCoinInfo => 'Κατάγραψε το πρώτο σου έσοδο ή έξοδο';

  @override
  String get badgeClearView => 'Καθαρή εικόνα';

  @override
  String get badgeClearViewInfo => 'Κατάγραψε έσοδα ή έξοδα σε 30 διαφορετικές μέρες';

  @override
  String get badgeInThePlus => 'Στα συν';

  @override
  String get badgeInThePlusInfo => 'Κλείσε έναν μήνα με περισσότερα έσοδα από έξοδα';

  @override
  String get timelineTitle => 'Γραμμή ζωής';

  @override
  String get timelineTasks => 'Εργασίες';

  @override
  String get timelineHabits => 'Συνήθειες';

  @override
  String get timelineGoals => 'Στόχοι';

  @override
  String get timelineFocus => 'Εστίαση';

  @override
  String get timelineJournal => 'Σελίδες';

  @override
  String get timelineNotes => 'Σημειώσεις';

  @override
  String get timelineMoney => 'Χρήματα';

  @override
  String get timelineBadges => 'Διακριτικά';

  @override
  String get timelineTaskDone => 'Εργασία έτοιμη';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: 'Σερί $days ημερών');
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Ορόσημο επιτεύχθηκε';

  @override
  String get timelineGoal => 'Στόχος επιτεύχθηκε';

  @override
  String timelineFocused(String time) {
    return 'Εστίαση για $time';
  }

  @override
  String get timelineJournalWritten => 'Γράφτηκε σελίδα';

  @override
  String get timelineNoteWritten => 'Γράφτηκε σημείωση';

  @override
  String get timelineEvent => 'Εκδήλωση';

  @override
  String get timelineReview => 'Ματιά πίσω σε μια εβδομάδα';

  @override
  String timelineMoneyIn(String amount) {
    return 'Έσοδο $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Έξοδο $amount';
  }

  @override
  String get timelineBadge => 'Κερδήθηκε διακριτικό';

  @override
  String get timelineEmptyTitle => 'Η γραμμή σου ξεκινά σήμερα';

  @override
  String get timelineEmptyMessage =>
      'Έτοιμες εργασίες, σερί, σημειώσεις και ορόσημα μαζεύονται εδώ.';

  @override
  String get timelineAllTime => 'Όλος ο χρόνος';

  @override
  String get statsTitle => 'Στατιστικά';

  @override
  String get statsDay => 'Μέρα';

  @override
  String get statsWeek => 'Εβδομάδα';

  @override
  String get statsMonth => 'Μήνας';

  @override
  String get statsYear => 'Έτος';

  @override
  String statsYearTitle(String year) {
    return 'Το δικό σου $year';
  }

  @override
  String get statsYearBest => 'Πιο δυνατός μήνας';

  @override
  String get statsYearHabit => 'Πιο σταθερή συνήθεια';

  @override
  String get statsScore => 'Παραγωγικότητα';

  @override
  String get statsScoreInfo => 'Πώς βγαίνει η βαθμολογία';

  @override
  String get statsScoreExplain =>
      'Η βαθμολογία ζυγίζει έτοιμες εργασίες (40), συνήθειες που τήρησες (30), εστίαση σε σχέση με τον στόχο σου (20) και μέρες με σελίδα (10). Ό,τι δεν χρησιμοποιείς μένει απέξω, οπότε δεν τη χαμηλώνει ποτέ.';

  @override
  String get statsNoData => 'Τίποτα καταγεγραμμένο σε αυτή την περίοδο';

  @override
  String get statsNoDataMessage =>
      'Σχεδίασε μια εργασία, σημείωσε μια συνήθεια ή εστίασε για λίγο.';

  @override
  String get statsGrowth => 'Εξέλιξη στον χρόνο';

  @override
  String get statsTasks => 'Εργασίες';

  @override
  String get statsTaskRate => 'Ποσοστό ολοκλήρωσης';

  @override
  String get statsTasksDone => 'Έτοιμες ανά μέρα';

  @override
  String get statsTasksDoneMonth => 'Έτοιμες ανά μήνα';

  @override
  String statsDoneOf(String done, String total) {
    return '$done από $total έτοιμες';
  }

  @override
  String get statsHabits => 'Συνήθειες';

  @override
  String get statsHabitRate => 'Ποσοστό επιτυχίας';

  @override
  String statsHabitDone(String done, String expected) {
    return '$done από $expected έγιναν';
  }

  @override
  String get statsFocus => 'Εστίαση';

  @override
  String get statsFocusPerDay => 'Εστίαση ανά μέρα';

  @override
  String get statsFocusPerMonth => 'Εστίαση ανά μήνα';

  @override
  String get statsGoals => 'Πρόοδος στόχων';

  @override
  String get statsMoney => 'Χρήματα';

  @override
  String get statsMoneyPerDay => 'Έξοδα ανά μέρα';

  @override
  String get statsMood => 'Διάθεση';

  @override
  String get statsPrevious => 'Προηγούμενη περίοδος';

  @override
  String get statsNext => 'Επόμενη περίοδος';

  @override
  String statsPoints(String points) {
    return '$points β.';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points σε σχέση με την προηγούμενη περίοδο';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points σε σχέση με την προηγούμενη περίοδο';
  }

  @override
  String get statsVersusSame => 'Καμία αλλαγή σε σχέση με την προηγούμενη περίοδο';

  @override
  String get dashMorning => 'Καλημέρα';

  @override
  String get dashAfternoon => 'Καλό απόγευμα';

  @override
  String get dashEvening => 'Καλησπέρα';

  @override
  String get dashNight => 'Καληνύχτα';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'της μέρας έτοιμο';

  @override
  String get dashNothingPlanned => 'Τίποτα στο πρόγραμμα ακόμα';

  @override
  String get dashClear => 'Όλα έτοιμα για σήμερα';

  @override
  String get dashArcLabel => 'Η πρόοδος της μέρας';

  @override
  String get dashAgenda => 'Ακολουθεί';

  @override
  String get dashAgendaEmpty => 'Η μέρα σου είναι ανοιχτή. Πρόσθεσε αυτό που μετράει πιο πολύ.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count προτεραιότητες',
      one: '$count προτεραιότητα',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Σε λίγο';

  @override
  String get dashOverdue => 'Εκπρόθεσμες';

  @override
  String get dashOverdueMove => 'Μεταφορά όλων στο σήμερα';

  @override
  String get dashOverdueMoved => 'Μεταφέρθηκαν στο σήμερα';

  @override
  String get dashHabits => 'Συνήθειες';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done από $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Χθες έμειναν πίσω $count συνήθειες',
      one: 'Χθες έμεινε πίσω $count συνήθεια',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Ξεκίνα με μία μικρή συνήθεια.';

  @override
  String get dashGoals => 'Στόχοι';

  @override
  String get dashGoalsEmpty => 'Τι θα ήθελες να πετύχεις;';

  @override
  String get dashFocus => 'Εστίαση σήμερα';

  @override
  String get dashFocusStart => 'Έναρξη';

  @override
  String get dashMoney => 'Χρήματα αυτόν τον μήνα';

  @override
  String dashMoneySpent(String month) {
    return 'έξοδα $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Κατέγραψε το πρώτο έξοδο $month.';
  }

  @override
  String get dashMood => 'Πώς είσαι;';

  @override
  String get dashReviewReady => 'Η ανασκόπησή σου είναι έτοιμη';

  @override
  String get dashReviewReadyMessage => 'Δες πώς πήγε η εβδομάδα και ετοίμασε την επόμενη.';

  @override
  String get dashIntentions => 'Προθέσεις για αυτή την εβδομάδα';

  @override
  String get dashIntentionsEmpty => 'Διάλεξε τι μετράει αυτή την εβδομάδα.';

  @override
  String get dashSpark => 'Μια σκέψη για σήμερα';

  @override
  String get dashMemories => 'Σαν σήμερα';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Πριν από $count μήνες',
      one: 'Πριν από 1 μήνα',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Πριν από $count χρόνια',
      one: 'Πριν από 1 χρόνο',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Προσαρμογή του Σήμερα';

  @override
  String get dashCustomizeMessage => 'Σύρε για αλλαγή σειράς. Κλείσε ό,τι δεν χρειάζεσαι.';

  @override
  String get dashQuickTask => 'Εργασία';

  @override
  String get dashQuickHabit => 'Συνήθεια';

  @override
  String get dashQuickGoal => 'Στόχος';

  @override
  String get dashQuickNote => 'Σημείωση';

  @override
  String get dashQuickExpense => 'Έξοδο';

  @override
  String get dashQuickIncome => 'Έσοδο';

  @override
  String get dashQuickEvent => 'Συμβάν';

  @override
  String get dashQuickFocus => 'Εστίαση';

  @override
  String get dashQuickJournal => 'Σελίδα';

  @override
  String get dashCreateTitle => 'Τι έχεις στο μυαλό σου;';

  @override
  String get shareTitle => 'Τι να γίνει αυτό;';

  @override
  String get shareUnknown => 'Το Vaelo δεν μπορεί να ανοίξει αυτό το αρχείο.';

  @override
  String get spark1 => 'Ένα τελειωμένο πράγμα αξίζει όσο πέντε αρχινισμένα.';

  @override
  String get spark2 => 'Τα μικρά καθημερινά βήματα γίνονται απόσταση.';

  @override
  String get spark3 => 'Ξεκίνα πριν νιώσεις ότι ήρθε η ώρα.';

  @override
  String get spark4 => 'Η ξεκούραση είναι μέρος της δουλειάς, όχι διάλειμμα από αυτήν.';

  @override
  String get spark5 => 'Κάνε το δύσκολο όσο η μέρα είναι νέα.';

  @override
  String get spark6 => 'Ό,τι επαναλαμβάνεις, αυτό γίνεσαι.';

  @override
  String get spark7 => 'Άφησε λίγο χώρο στη μέρα για την τύχη.';

  @override
  String get spark8 => 'Η πρόοδος αγαπά την παρέα. Δέσε μια συνήθεια με κάτι που ήδη κάνεις.';

  @override
  String get spark9 => 'Ένα καθαρό σχέδιο είναι ένα είδος ηρεμίας.';

  @override
  String get spark10 => 'Δεν χρειάζεται να τα κάνεις όλα. Μόνο το επόμενο.';

  @override
  String get spark11 => 'Η προσοχή είναι το πιο σπάνιο δώρο. Δώσ\' την σε ένα πράγμα.';

  @override
  String get spark12 => 'Το χθες είναι μάθημα, όχι ετυμηγορία.';

  @override
  String get spark13 => 'Κάν\' το εύκολο να ξεκινήσει και δύσκολο να παραλειφθεί.';

  @override
  String get spark14 => 'Πες ένα όχι και θα πεις ναι σε κάτι καλύτερο.';

  @override
  String get spark15 => 'Το αργό είναι ομαλό, και το ομαλό φτάνει στο τέλος.';

  @override
  String get spark16 => 'Γιόρτασε τις συνηθισμένες μέρες. Αυτές κρατούν τις υπόλοιπες.';

  @override
  String get spark17 => 'Αν θέλει δύο λεπτά, ας είναι δύο λεπτά τώρα.';

  @override
  String get spark18 => 'Ο ήλιος ανατέλλει ήσυχα. Το ίδιο και η καλή δουλειά.';

  @override
  String get spark19 => 'Κλείσε τη μέρα και άφησέ την να φύγει.';

  @override
  String get spark20 => 'Η περιέργεια θα σε πάει πιο μακριά από την πίεση.';

  @override
  String get spark21 => 'Γράψε το, και το μυαλό σου μπορεί να το αφήσει.';

  @override
  String get hubTitle => 'Χώροι';

  @override
  String get hubPlan => 'Σχεδίασε';

  @override
  String get hubReflect => 'Στοχάσου';

  @override
  String get hubGrow => 'Εξελίξου';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count συμβάντα σήμερα',
      one: '$count συμβάν σήμερα',
      zero: 'Κανένα συμβάν σήμερα',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ενεργοί στόχοι',
      one: '$count ενεργός στόχος',
      zero: 'Κανένας ενεργός στόχος',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σημειώσεις',
      one: '$count σημείωση',
      zero: 'Καμία σημείωση ακόμα',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '$amount έξοδα αυτόν τον μήνα';
  }

  @override
  String hubFocus(String time) {
    return '$time σήμερα';
  }

  @override
  String get hubFocusRunning => 'Εστίαση σε εξέλιξη';

  @override
  String get hubJournalToday => 'Γράφτηκε σήμερα';

  @override
  String get hubJournalOpen => 'Τίποτα σήμερα ακόμα';

  @override
  String hubReview(String day) {
    return 'Εβδομάδα από $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Επίπεδο $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Από $date';
  }

  @override
  String get hubStatistics => 'Αναφορές και εξέλιξη';

  @override
  String get hubSettings => 'Εμφάνιση, υπενθυμίσεις, αντίγραφο';

  @override
  String get settingsTitle => 'Ρυθμίσεις';

  @override
  String get settingsName => 'Το όνομά σου';

  @override
  String get settingsNameHint => 'Πώς σε χαιρετά το Vaelo';

  @override
  String get settingsNameNone => 'Δεν ορίστηκε';

  @override
  String get settingsAppearance => 'Εμφάνιση';

  @override
  String get settingsThemeSystem => 'Σύστημα';

  @override
  String get settingsThemeLight => 'Φωτεινό';

  @override
  String get settingsThemeDark => 'Σκούρο';

  @override
  String get settingsPureBlack => 'Απόλυτο μαύρο';

  @override
  String get settingsPureBlackDetail => 'Εξοικονομεί μπαταρία σε οθόνες OLED';

  @override
  String get settingsReducedEffects => 'Λιγότερα εφέ';

  @override
  String get settingsReducedEffectsDetail =>
      'Λιγότερο θόλωμα και κίνηση, πιο ομαλά σε παλιότερα τηλέφωνα';

  @override
  String get settingsCelebrations => 'Γιορτασμοί';

  @override
  String get settingsCelebrationsDetail =>
      'Εμφανίζει μήνυμα για κάθε νέο επίπεδο και διακριτικό';

  @override
  String get settingsRegion => 'Γλώσσα και περιοχή';

  @override
  String get settingsLanguage => 'Γλώσσα';

  @override
  String get settingsLanguageName => 'Ελληνικά';

  @override
  String get settingsLanguageSystem => 'Όπως στη συσκευή';

  @override
  String get settingsCurrency => 'Νόμισμα';

  @override
  String get settingsCurrencyDetail => 'Αλλάζει το σύμβολο, τα ποσά μένουν ίδια';

  @override
  String get settingsOrganize => 'Οργάνωση';

  @override
  String get settingsNotifications => 'Ειδοποιήσεις';

  @override
  String get settingsNotificationsOn => 'Ενεργές';

  @override
  String get settingsNotificationsOff => 'Ανενεργές';

  @override
  String get settingsData => 'Δεδομένα και αντίγραφο';

  @override
  String get settingsAbout => 'Σχετικά με το Vaelo';

  @override
  String get settingsMore => 'Περισσότερα';

  @override
  String get settingsFirstWeekday => 'Η εβδομάδα αρχίζει';

  @override
  String get settingsDayHours => 'Η μέρα μου';

  @override
  String get settingsDayHoursDetail =>
      'Το τόξο στο Σήμερα πηγαίνει από την πρώτη στη δεύτερη ώρα.';

  @override
  String get settingsSwipeRight => 'Σάρωση εργασίας δεξιά';

  @override
  String get settingsSwipeLeft => 'Σάρωση εργασίας αριστερά';

  @override
  String get settingsDayStart => 'Η μέρα μου αρχίζει στις';

  @override
  String get settingsDayEnd => 'Η μέρα μου τελειώνει στις';

  @override
  String get settingsLock => 'Κλείδωμα εφαρμογής';

  @override
  String get settingsLockDetail =>
      'Ανοίγει με το δακτυλικό σου αποτύπωμα, το πρόσωπό σου ή το PIN του κινητού';

  @override
  String get settingsLockMissing => 'Όρισε πρώτα κλείδωμα οθόνης στο κινητό σου.';

  @override
  String get settingsLockAfter => 'Κλείδωμα μετά από';

  @override
  String get settingsHideButtons => 'Υπενθυμίσεις χωρίς κουμπιά';

  @override
  String get settingsHideButtonsDetail =>
      'Χωρίς να ανοίξει την εφαρμογή, κανείς δεν μπορεί να σημειώσει ή να αναβάλει κάτι.';

  @override
  String get settingsLockAtOnce => 'Αμέσως';

  @override
  String get settingsHide => 'Απόκρυψη στις πρόσφατες';

  @override
  String get settingsHideDetail =>
      'Εκεί εμφανίζεται μια κενή κάρτα. Σε Android 12 και παλαιότερα εμποδίζει και τα στιγμιότυπα οθόνης.';

  @override
  String get settingsHideTitles => 'Απόκρυψη τίτλων σε υπενθυμίσεις και widget';

  @override
  String get settingsHideTitlesDetail => 'Λένε μόνο ότι κάτι περιμένει, όχι τι.';

  @override
  String get settingsPromise => 'Πώς προστατεύονται τα δεδομένα σου';

  @override
  String get notifTitle => 'Ειδοποιήσεις';

  @override
  String get notifBlockedTitle => 'Οι ειδοποιήσεις είναι ανενεργές';

  @override
  String get notifBlockedMessage => 'Το Android δεν αφήνει τώρα το Vaelo να σε ειδοποιεί.';

  @override
  String get notifAllow => 'Να επιτρέπεται';

  @override
  String get notifTopics => 'Θύμισέ μου για';

  @override
  String get notifTopicTasks => 'Εργασίες';

  @override
  String get notifTopicHabits => 'Συνήθειες';

  @override
  String get notifTopicEvents => 'Συμβάντα';

  @override
  String get notifTopicSubscriptions => 'Ανανεώσεις συνδρομών';

  @override
  String get notifTopicFocus => 'Εστίαση και διαλείμματα';

  @override
  String get notifTopicBudgets => 'Προϋπολογισμοί που τελειώνουν';

  @override
  String get notifTopicGoals => 'Στόχοι και ορόσημα';

  @override
  String get notifSummary => 'Σύνοψη της μέρας';

  @override
  String get notifSummaryDetail => 'Τι είναι προγραμματισμένο, κάθε μέρα αυτή την ώρα';

  @override
  String get notifSnooze => 'Διάρκεια αναβολής';

  @override
  String get notifSnoozeDetail => 'Όταν αναβάλλεις μια υπενθύμιση';

  @override
  String get notifAllDay => 'Ώρα για τα ολοήμερα';

  @override
  String get notifAllDayDetail => 'Εργασίες και συμβάντα χωρίς ώρα, και ανανεώσεις';

  @override
  String get notifExact => 'Ακριβής ώρα';

  @override
  String get notifExactOn => 'Οι υπενθυμίσεις χτυπούν στο λεπτό';

  @override
  String get notifExactOff => 'Το Android μπορεί να καθυστερήσει τις υπενθυμίσεις λίγα λεπτά';

  @override
  String get notifLocal =>
      'Κάθε υπενθύμιση δημιουργείται σε αυτή τη συσκευή. Τίποτα δεν στέλνεται στο διαδίκτυο.';

  @override
  String get notifJournalDetail => 'Κάθε μέρα, εκτός αν έχεις ήδη γράψει';

  @override
  String get notifReviewDetail => 'Την τελευταία μέρα της εβδομάδας';

  @override
  String get notifBackupDetail => '30 μέρες μετά το τελευταίο';

  @override
  String get dataTitle => 'Δεδομένα και αντίγραφο';

  @override
  String get dataBackup => 'Αντίγραφο ασφαλείας';

  @override
  String get dataBackupCreate => 'Δημιουργία αντιγράφου';

  @override
  String get dataBackupPlain => 'Χωρίς κωδικό, όποιος έχει το αρχείο μπορεί να το διαβάσει.';

  @override
  String get dataBackupSaved => 'Το αντίγραφο αποθηκεύτηκε';

  @override
  String get dataRestore => 'Επαναφορά αντιγράφου';

  @override
  String get dataRestoreDetail => 'Αντικαθιστά όσα υπάρχουν σε αυτή τη συσκευή';

  @override
  String get dataRestoreParts => 'Τι να επιστρέψει;';

  @override
  String get dataRestoreTitle => 'Επαναφορά αυτού του αντιγράφου;';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Αντίγραφο από $date ($rows). Όλα όσα υπάρχουν τώρα στο Vaelo αντικαθίστανται.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Ό,τι έχει το αντίγραφο της $date για αυτά τα μέρη αντικαθιστά ό,τι υπάρχει τώρα: $parts. Όλα τα άλλα μένουν όπως είναι.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εγγραφές',
      one: '$count εγγραφή',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Επαναφορά';

  @override
  String get dataRestored => 'Το αντίγραφο επανήλθε';

  @override
  String get dataExport => 'Εξαγωγή';

  @override
  String get dataExportDetail => 'Αρχεία CSV για υπολογιστικά φύλλα';

  @override
  String get dataExportTasks => 'Εργασίες';

  @override
  String get dataExportHabits => 'Αρχείο συνηθειών';

  @override
  String get dataExportMoney => 'Εγγραφές χρημάτων';

  @override
  String get dataExportFocus => 'Χρόνοι εστίασης';

  @override
  String get dataExportSaved => 'Το αρχείο αποθηκεύτηκε';

  @override
  String get dataExportPages => 'Αρχεία PDF ή κειμένου';

  @override
  String get dataExportNotesPhotos =>
      'Χωρίς φωτογραφίες. Μία σημείωση μπορεί να αποθηκευτεί μαζί με τις φωτογραφίες της.';

  @override
  String get exportFormat => 'Αποθήκευση ως';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Δείχνει ωραίο στο χαρτί και σε κάθε οθόνη';

  @override
  String get exportText => 'Αρχείο κειμένου';

  @override
  String get exportTextDetail => 'Μόνο οι λέξεις, ανοίγει παντού';

  @override
  String get exportNothing => 'Δεν υπάρχει ακόμα κάτι για αποθήκευση.';

  @override
  String get calendarFileExport => 'Εξαγωγή ημερολογίου';

  @override
  String get calendarFileExportDetail =>
      'Εκδηλώσεις και ανοιχτές εργασίες για άλλες εφαρμογές ημερολογίου (.ics)';

  @override
  String get calendarFileImport => 'Εισαγωγή ημερολογίου';

  @override
  String get calendarFileImportDetail =>
      'Προσθέτει τις εκδηλώσεις και τις εργασίες ενός αρχείου .ics';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Προσθήκη $count καταχωρίσεων;',
      one: 'Προσθήκη $count καταχώρισης;',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Ό,τι υπάρχει ήδη στο Vaelo μένει όπως είναι.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count καταχωρίσεις υπάρχουν ήδη και παραλείπονται.',
      one: '$count καταχώριση υπάρχει ήδη και παραλείπεται.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count καταχωρίσεις επαναλαμβάνονται με τρόπο που το Vaelo δεν γνωρίζει. Προστίθενται μόνο οι πρώτες τους ημερομηνίες.',
      one:
          '$count καταχώριση επαναλαμβάνεται με τρόπο που το Vaelo δεν γνωρίζει. Προστίθεται μόνο η πρώτη της ημερομηνία.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Προστέθηκαν $count καταχωρίσεις',
      one: 'Προστέθηκε $count καταχώριση',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'Δεν υπάρχει τίποτα νέο σε αυτό το αρχείο.';

  @override
  String get calendarFileError => 'Αυτό το αρχείο δεν είναι ημερολόγιο.';

  @override
  String get dataReset => 'Από την αρχή';

  @override
  String get dataResetAction => 'Διαγραφή όλων των δεδομένων';

  @override
  String get dataResetDetail => 'Σβήνει κάθε εργασία, σημείωση, εγγραφή και ρύθμιση';

  @override
  String get dataResetTitle => 'Διαγραφή των πάντων;';

  @override
  String get dataResetMessage =>
      'Όλα τα δεδομένα του Vaelo αφαιρούνται οριστικά από αυτή τη συσκευή. Φτιάξε πρώτα ένα αντίγραφο αν ίσως τα χρειαστείς.';

  @override
  String get dataResetAgainTitle => 'Σίγουρα;';

  @override
  String get dataResetAgainMessage => 'Αυτό είναι το τελευταίο βήμα. Δεν αναιρείται.';

  @override
  String get dataResetConfirm => 'Διαγραφή όλων';

  @override
  String get dataErrorNotJson => 'Αυτό το αρχείο δεν είναι αντίγραφο του Vaelo.';

  @override
  String get dataErrorNewer =>
      'Αυτό το αντίγραφο είναι από νεότερη έκδοση του Vaelo. Ενημέρωσε πρώτα την εφαρμογή.';

  @override
  String get dataErrorCorrupted =>
      'Αυτό το αντίγραφο είναι κατεστραμμένο. Τα τωρινά σου δεδομένα δεν άλλαξαν.';

  @override
  String get dataErrorSave => 'Δεν ήταν δυνατή η αποθήκευση του αρχείου.';

  @override
  String get dataErrorRead => 'Δεν ήταν δυνατή η ανάγνωση του αρχείου.';

  @override
  String get dataErrorPassword => 'Αυτός ο κωδικός δεν ανοίγει το αντίγραφο.';

  @override
  String get dataErrorTooLarge => 'Αυτό το αρχείο είναι πολύ μεγάλο για το Vaelo.';

  @override
  String get passwordField => 'Κωδικός';

  @override
  String get passwordRepeat => 'Επανάληψη κωδικού';

  @override
  String get passwordShow => 'Εμφάνιση κωδικού';

  @override
  String get passwordHide => 'Απόκρυψη κωδικού';

  @override
  String passwordShort(int count) {
    return 'Βάλε τουλάχιστον $count χαρακτήρες';
  }

  @override
  String get passwordDiffers => 'Οι δύο κωδικοί διαφέρουν';

  @override
  String get dataBackupWithPassword => 'Αποθήκευση με κωδικό';

  @override
  String get dataBackupWithout => 'Αποθήκευση χωρίς κωδικό';

  @override
  String get dataBackupPasswordNote =>
      'Το αντίγραφο ανοίγει μόνο με αυτόν τον κωδικό. Κανείς δεν μπορεί να τον ανακτήσει, γι\' αυτό φύλαξέ τον καλά.';

  @override
  String get dataBackupNone => 'Κανένα αντίγραφο ακόμα';

  @override
  String dataBackupLast(String date) {
    return 'Τελευταίο αντίγραφο: $date';
  }

  @override
  String get autoBackup => 'Αυτόματο αντίγραφο';

  @override
  String get autoBackupOff => 'Αποθηκεύει κάθε μέρα ένα αντίγραφο σε φάκελο που επιλέγεις';

  @override
  String autoBackupOn(String folder) {
    return 'Κάθε μέρα στο «$folder». Κρατιούνται αντίγραφα των τελευταίων ημερών, εβδομάδων και μηνών.';
  }

  @override
  String get autoBackupFailed => 'Το τελευταίο αντίγραφο δεν αποθηκεύτηκε';

  @override
  String get autoBackupNow => 'Αποθήκευση αντιγράφου τώρα';

  @override
  String get autoBackupChange => 'Αλλαγή φακέλου ή κωδικού';

  @override
  String get autoBackupStop => 'Απενεργοποίηση';

  @override
  String get autoBackupStarted => 'Το αυτόματο αντίγραφο είναι ενεργό';

  @override
  String get autoBackupFolderError =>
      'Το Vaelo δεν μπορεί να αποθηκεύσει τίποτα σε αυτόν τον φάκελο. Επίλεξε άλλον.';

  @override
  String get autoBackupToast => 'Το αυτόματο αντίγραφο δεν αποθηκεύτηκε. Έλεγξε τον φάκελο.';

  @override
  String get autoBackupLost => 'Το αυτόματο αντίγραφο σταμάτησε. Ρύθμισέ το ξανά.';

  @override
  String get dataPasswordTitle => 'Αυτό το αντίγραφο έχει κωδικό';

  @override
  String get dataPasswordOpen => 'Άνοιγμα';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Μπορείς να το αναιρέσεις για $days μέρες.';
  }

  @override
  String get dataUndoRestore => 'Αναίρεση της τελευταίας επαναφοράς';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Επαναφορά: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Ό,τι υπήρχε στο Vaelo πριν από την επαναφορά επιστρέφει και αντικαθιστά ό,τι υπάρχει τώρα.';

  @override
  String get vaultAside => 'Δεδομένα που δεν άνοιξαν';

  @override
  String vaultAsideDetail(String day) {
    return 'Στην άκρη: $day. Πάτησε για να δοκιμάσεις ξανά.';
  }

  @override
  String get vaultAsideTitle => 'Να επιστρέψουν αυτά τα δεδομένα;';

  @override
  String get vaultAsideMessage => 'Αντικαθιστούν όλα όσα υπάρχουν τώρα στο Vaelo.';

  @override
  String get vaultAsideFailed => 'Αυτά τα δεδομένα ακόμα δεν ανοίγουν.';

  @override
  String get dataSamples => 'Διαγραφή δειγμάτων';

  @override
  String get dataSamplesDetail => 'Ό,τι πρόσθεσες ή άλλαξες μένει';

  @override
  String get dataSamplesTitle => 'Διαγραφή των δειγμάτων;';

  @override
  String get dataSamplesMessage =>
      'Όλα τα δείγματα που δεν άλλαξες διαγράφονται οριστικά, μαζί με τα XP και τα διακριτικά που έδωσαν. Τα δικά σου μένουν.';

  @override
  String get dataSamplesDone => 'Τα δείγματα διαγράφηκαν';

  @override
  String get searchHint => 'Αναζήτηση παντού';

  @override
  String get searchIdleTitle => 'Τι ψάχνεις;';

  @override
  String get searchIdleMessage =>
      'Εργασίες, συνήθειες, στόχοι, σημειώσεις, συμβάντα, χρήματα και σελίδες σε ένα μέρος.';

  @override
  String get searchNothingMessage => 'Δοκίμασε άλλη ή πιο σύντομη λέξη.';

  @override
  String get searchRecent => 'Πρόσφατες αναζητήσεις';

  @override
  String get searchForget => 'Εκκαθάριση';

  @override
  String get widgetAllDone => 'Όλα έτοιμα για σήμερα';

  @override
  String get widgetFree => 'Τίποτα προγραμματισμένο';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count πράγματα να γίνουν',
      one: '1 πράγμα να γίνει',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Άνοιξε το Vaelo για να δεις τη μέρα σου';

  @override
  String get lockTitle => 'Το Vaelo είναι κλειδωμένο';

  @override
  String get lockOpen => 'Ξεκλείδωμα';

  @override
  String get lockReason => 'Ξεκλείδωμα του Vaelo';

  @override
  String get lockGone =>
      'Το κλείδωμα εφαρμογής έκλεισε, επειδή αυτό το κινητό δεν έχει πια κλείδωμα οθόνης.';

  @override
  String get trashToast => 'Διαγράφηκε';

  @override
  String get trashRestored => 'Επανήλθε';

  @override
  String get trashTitle => 'Πρόσφατα διαγραμμένα';

  @override
  String trashNote(int days) {
    return 'Μπορείς να το επαναφέρεις για $days μέρες από τα Δεδομένα και αντίγραφο.';
  }

  @override
  String get trashDayTaken => 'Υπάρχει ήδη καταχώριση για αυτή τη μέρα. Διάγραψε πρώτα εκείνη.';

  @override
  String get trashEventGone =>
      'Το συμβάν στο οποίο ανήκει αυτή η ημερομηνία δεν υπάρχει πια. Φέρε πρώτα εκείνο πίσω.';

  @override
  String get trashEmptyAction => 'Άδειασμα';

  @override
  String get trashEmptyTitle => 'Δεν υπάρχει τίποτα εδώ';

  @override
  String trashEmptyMessage(int days) {
    return 'Ό,τι διαγράφεις μένει εδώ $days μέρες πριν χαθεί οριστικά.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Διαγράφηκε: $day';
  }

  @override
  String get csvDate => 'Ημερομηνία';

  @override
  String get csvTitle => 'Τίτλος';

  @override
  String get csvDone => 'Έτοιμο';

  @override
  String get csvDue => 'Προθεσμία';

  @override
  String get csvPriority => 'Προτεραιότητα';

  @override
  String get csvCategory => 'Κατηγορία';

  @override
  String get csvTags => 'Ετικέτες';

  @override
  String get csvHabit => 'Συνήθεια';

  @override
  String get csvCount => 'Πλήθος';

  @override
  String get csvTarget => 'Στόχος';

  @override
  String get csvProgress => 'Πρόοδος σε ποσοστό';

  @override
  String get csvRating => 'Αξιολόγηση';

  @override
  String get csvText => 'Κείμενο';

  @override
  String get csvType => 'Είδος';

  @override
  String get csvAmount => 'Ποσό';

  @override
  String get csvCurrency => 'Νόμισμα';

  @override
  String get csvDescription => 'Περιγραφή';

  @override
  String get csvStart => 'Έναρξη';

  @override
  String get csvEnd => 'Λήξη';

  @override
  String get csvMinutes => 'Λεπτά';

  @override
  String get csvTask => 'Εργασία';

  @override
  String get csvYes => 'ναι';

  @override
  String get csvNo => 'όχι';

  @override
  String get aboutTitle => 'Σχετικά';

  @override
  String get aboutTagline => 'Η μέρα σου, στο σωστό φως.';

  @override
  String aboutVersion(String version, String build) {
    return 'Έκδοση $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Το Vaelo μαζεύει εργασίες, συνήθειες, στόχους, σημειώσεις, χρήματα και εστίαση σε ένα ήρεμο μέρος. Λειτουργεί χωρίς λογαριασμό και χωρίς διαδίκτυο.';

  @override
  String get aboutPrivacy => 'Απόρρητο';

  @override
  String get aboutLicenses => 'Άδειες ανοιχτού κώδικα';

  @override
  String get errorsTitle => 'Λίστα σφαλμάτων';

  @override
  String get errorsNote =>
      'Αυτή η λίστα μένει στο τηλέφωνό σου. Αναφέρει μόνο το σημείο της εφαρμογής όπου κάτι πήγε στραβά και δεν περιέχει τίποτα από όσα έγραψες. Αν αναφέρεις ένα πρόβλημα, μπορείς να την αποθηκεύσεις και να τη στείλεις μαζί.';

  @override
  String get errorsEmptyTitle => 'Κανένα σφάλμα';

  @override
  String get errorsEmptyMessage => 'Αν κάτι πάει στραβά, σημειώνεται εδώ.';

  @override
  String get errorsClear => 'Εκκαθάριση λίστας';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count άδειες',
      one: '$count άδεια',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Δωρεάν και ανοιχτού κώδικα με την άδεια MIT';

  @override
  String get creditsTitle => 'Συντελεστές';

  @override
  String get creditsRole => 'Ανάπτυξη';

  @override
  String creditsText(String name) {
    return 'Σχεδιασμός και ανάπτυξη του Vaelo: $name.';
  }

  @override
  String get creditsOpen => 'Άνοιγμα προφίλ στο GitHub';

  @override
  String get creditsFailed => 'Καμία εφαρμογή δεν μπόρεσε να ανοίξει τον σύνδεσμο.';

  @override
  String get privacyTitle => 'Απόρρητο';

  @override
  String get privacyIntro => 'Το Vaelo φτιάχτηκε ώστε η ζωή σου να μένει δική σου.';

  @override
  String get privacyLocalTitle => 'Όλα μένουν εδώ';

  @override
  String get privacyLocal =>
      'Τα δεδομένα σου υπάρχουν μόνο σε αυτή τη συσκευή. Χωρίς λογαριασμό, χωρίς διακομιστή, χωρίς cloud.';

  @override
  String get privacyEncryptedTitle => 'Κρυπτογραφημένη αποθήκευση';

  @override
  String get privacyEncrypted =>
      'Η βάση δεδομένων κρυπτογραφείται με ένα τυχαίο κλειδί που προστατεύει το Android Keystore.';

  @override
  String get privacyOfflineTitle => 'Χωρίς πρόσβαση στο διαδίκτυο';

  @override
  String get privacyOffline =>
      'Το Vaelo δεν μπορεί να συνδεθεί. Χωρίς αναλύσεις, χωρίς διαφημίσεις, χωρίς παρακολούθηση.';

  @override
  String get privacyRemindersTitle => 'Τοπικές υπενθυμίσεις';

  @override
  String get privacyReminders =>
      'Οι ειδοποιήσεις δημιουργούνται στη συσκευή σου και κρύβουν το περιεχόμενό τους στην οθόνη κλειδώματος, αν έτσι έχει ρυθμιστεί το Android. Για τις υπενθυμίσεις και το widget, οι τίτλοι που εμφανίζονται φυλάσσονται και έξω από την κρυπτογραφημένη βάση, σε φάκελο που οι άλλες εφαρμογές δεν μπορούν να διαβάσουν.';

  @override
  String get privacyBackupTitle => 'Εσύ αποφασίζεις για τα αντίγραφα';

  @override
  String get privacyBackup =>
      'Τα δεδομένα φεύγουν από το Vaelo μόνο όταν φτιάχνεις αντίγραφο, επιλέγεις φάκελο για αυτόματα αντίγραφα ή αποθηκεύεις κάτι ως αρχείο. Το αυτόματο αντίγραφο του Android στο cloud είναι ανενεργό για αυτή την εφαρμογή.';

  @override
  String get welcomeTitle => 'Καλώς ήρθες στο Vaelo';

  @override
  String get welcomeMessage =>
      'Εργασίες, συνήθειες, στόχοι, σημειώσεις, χρήματα και εστίαση. Ένα ήρεμο μέρος, ολόκληρο στο τηλέφωνό σου.';

  @override
  String get welcomeStart => 'Πάμε';

  @override
  String get welcomePointOffline => 'Λειτουργεί χωρίς διαδίκτυο και χωρίς λογαριασμό';

  @override
  String get welcomePointPrivate => 'Κρυπτογραφημένο και μόνο σε αυτή τη συσκευή';

  @override
  String get welcomePointTogether => 'Όλα συνδεδεμένα σε μία εικόνα';

  @override
  String get setupTitle => 'Φέρε το στα μέτρα σου';

  @override
  String get setupName => 'Πώς να σε φωνάζει το Vaelo;';

  @override
  String get setupNameHint => 'Το όνομά σου (προαιρετικό)';

  @override
  String get setupTheme => 'Ποιο φως σου αρέσει;';

  @override
  String get setupCurrency => 'Το νόμισμά σου';

  @override
  String get setupContinue => 'Συνέχεια';

  @override
  String get readyTitle => 'Ξεκίνα όποτε θέλεις';

  @override
  String get readyMessage => 'Άρχισε με μια καθαρή σελίδα ή δες πρώτα γύρω σου με δείγματα.';

  @override
  String get readyFresh => 'Ξεκίνα από το μηδέν';

  @override
  String get readySample => 'Εξερεύνησε με δείγματα';

  @override
  String get readySampleNote =>
      'Μπορείς να διαγράψεις τα δείγματα όποτε θέλεις από τις Ρυθμίσεις, Δεδομένα και αντίγραφο.';

  @override
  String get readyRestore => 'Έχω αντίγραφο';

  @override
  String get readyLoading => 'Ετοιμάζουμε τη μέρα σου…';

  @override
  String get sampleHabitWalk => 'Πρωινός περίπατος';

  @override
  String get sampleHabitRead => 'Διάβασε 20 σελίδες';

  @override
  String get sampleHabitWater => 'Πιες νερό';

  @override
  String get sampleHabitStrength => 'Προπόνηση δύναμης';

  @override
  String get sampleHabitMeditate => 'Διαλογισμός';

  @override
  String get sampleHabitPlan => 'Σχεδίασε το αύριο';

  @override
  String get sampleGoalRun => 'Τρέξε 10 χιλιόμετρα';

  @override
  String get sampleGoalRunInfo =>
      'Χτίσε το αργά: δύο εύκολα τρεξίματα και ένα μεγάλο την εβδομάδα.';

  @override
  String get sampleGoalRunUnit => 'χλμ';

  @override
  String get sampleGoalPortfolio => 'Βγάλε στον αέρα το πορτφόλιό μου';

  @override
  String get sampleGoalPortfolioInfo => 'Μια μικρή σελίδα με πέντε έργα που με νοιάζουν.';

  @override
  String get sampleGoalPortfolioStep1 => 'Διάλεξε πέντε έργα';

  @override
  String get sampleGoalPortfolioStep2 => 'Γράψε τις παρουσιάσεις των έργων';

  @override
  String get sampleGoalPortfolioStep3 => 'Σχεδίασε την αρχική σελίδα';

  @override
  String get sampleGoalPortfolioStep4 => 'Φτιάξε και δοκίμασε σε κινητό';

  @override
  String get sampleGoalPortfolioStep5 => 'Δημοσίευσε και μοιράσου';

  @override
  String get sampleGoalTrip => 'Αποταμίευσε για την Ιαπωνία';

  @override
  String get sampleGoalTripInfo => 'Δύο εβδομάδες την άνοιξη: Τόκιο, Κιότο και η ακτή.';

  @override
  String get sampleGoalPhoto => 'Τελείωσε το μάθημα φωτογραφίας';

  @override
  String get sampleGoalPhotoStep1 => 'Φως και σύνθεση';

  @override
  String get sampleGoalPhotoStep2 => 'Φωτογραφία δρόμου';

  @override
  String get sampleGoalPhotoStep3 => 'Τελική εργασία';

  @override
  String get sampleTaskSlides => 'Τελείωσε την τριμηνιαία παρουσίαση';

  @override
  String get sampleTaskSlidesInfo =>
      'Το πολύ δέκα διαφάνειες. Ξεκίνα με την ιστορία του πελάτη.';

  @override
  String get sampleTaskSlidesStep1 => 'Ενημέρωσε τους αριθμούς';

  @override
  String get sampleTaskSlidesStep2 => 'Απλοποίησε τα γραφήματα';

  @override
  String get sampleTaskSlidesStep3 => 'Κάνε μια πρόβα δυνατά';

  @override
  String get sampleTaskInbox => 'Απάντησε σε τρία σημαντικά email';

  @override
  String get sampleTaskStandup => 'Σύντομη συνάντηση ομάδας';

  @override
  String get sampleTaskCase => 'Γράψε τη δεύτερη παρουσίαση έργου';

  @override
  String get sampleTaskGroceries => 'Ψώνια της εβδομάδας';

  @override
  String get sampleTaskPlants => 'Πότισε τα φυτά';

  @override
  String get sampleTaskCall => 'Πάρε τηλέφωνο τη γιαγιά';

  @override
  String get sampleTaskDentist => 'Κλείσε ραντεβού για το σέρβις του αυτοκινήτου';

  @override
  String get sampleTaskBill => 'Στείλε το τιμολόγιο';

  @override
  String get sampleTaskHero => 'Σκίτσαρε την αρχική σελίδα του πορτφόλιο';

  @override
  String get sampleTaskShoes => 'Αγόρασε νέα παπούτσια για τρέξιμο';

  @override
  String get sampleTaskHotel => 'Σύγκρινε ξενοδοχεία στο Κιότο';

  @override
  String get sampleTaskReport => 'Έλεγξε την αναφορά της ομάδας';

  @override
  String get sampleTaskPassport => 'Ανανέωσε το διαβατήριο';

  @override
  String get samplePast1 => 'Ετοίμασε την ατζέντα της συνάντησης';

  @override
  String get samplePast2 => 'Τακτοποίησε την επιφάνεια εργασίας';

  @override
  String get samplePast3 => 'Πλήρωσε τον λογαριασμό του ρεύματος';

  @override
  String get samplePast4 => 'Γράψε προσχέδιο για το άρθρο';

  @override
  String get samplePast5 => 'Φτιάξε τη λάμπα της κουζίνας';

  @override
  String get samplePast6 => 'Κάνε αντίγραφο των φωτογραφιών';

  @override
  String get samplePast7 => 'Στείλε σχόλια για το σχέδιο';

  @override
  String get samplePast8 => 'Παράλαβε το πακέτο';

  @override
  String get samplePast9 => 'Σχεδίασε την εκδρομή του Σαββατοκύριακου';

  @override
  String get samplePast10 => 'Ενημέρωσε το χρονοδιάγραμμα του έργου';

  @override
  String get samplePast11 => 'Συμμάζεψε το γραφείο';

  @override
  String get samplePast12 => 'Μάθε δέκα νέες λέξεις';

  @override
  String get samplePast13 => 'Ετοίμασε το αυριανό μεσημεριανό';

  @override
  String get samplePast14 => 'Γράψε τις σημειώσεις της έκδοσης';

  @override
  String get samplePast15 => 'Επίστρεψε τα βιβλία στη βιβλιοθήκη';

  @override
  String get samplePast16 => 'Κάνε διατάσεις δέκα λεπτά';

  @override
  String get sampleTagDeep => 'βαθιά δουλειά';

  @override
  String get sampleTagQuick => 'γρήγορο';

  @override
  String get sampleTagTravel => 'ταξίδι';

  @override
  String get sampleTagKitchen => 'κουζίνα';

  @override
  String get sampleNoteKyotoTitle => 'Κιότο σε τέσσερις μέρες';

  @override
  String get sampleNoteKyoto =>
      'Ξεκίνα νωρίς\n• Φουσίμι Ινάρι πριν από τις οκτώ\n• Τσάι στο Ούτζι τη δεύτερη μέρα\n• Άφησε ένα απόγευμα χωρίς σχέδιο\nΤα ήσυχα δρομάκια πίσω από τους ναούς είναι το καλύτερο.';

  @override
  String get sampleNoteIdeasTitle => 'Ιδέες για το πορτφόλιο';

  @override
  String get sampleNoteIdeas =>
      'Δείξε τη διαδικασία, όχι μόνο το αποτέλεσμα.\nΜία σελίδα ανά έργο, μία πρόταση για το γιατί μέτρησε.';

  @override
  String get sampleNoteMarketTitle => 'Αγορά του Σαββατοκύριακου';

  @override
  String get sampleNoteMarket1 => 'Ντομάτες';

  @override
  String get sampleNoteMarket2 => 'Φρέσκος βασιλικός';

  @override
  String get sampleNoteMarket3 => 'Ψωμί με προζύμι';

  @override
  String get sampleNoteMarket4 => 'Ελιές';

  @override
  String get sampleNotePastaTitle => 'Ζυμαρικά με λεμόνι';

  @override
  String get sampleNotePasta =>
      'Πρώτα το ξύσμα, στο τέλος ο χυμός. Κράτησε ένα φλιτζάνι νερό από τα ζυμαρικά και τελείωσέ τα όλα στο τηγάνι.';

  @override
  String get sampleNoteBooksTitle => 'Βιβλία για διάβασμα';

  @override
  String get sampleNoteBooks1 => 'Ένα μυθιστόρημα δίπλα στη θάλασσα';

  @override
  String get sampleNoteBooks2 => 'Κάτι για αρχιτεκτονική';

  @override
  String get sampleNoteBooks3 => 'Δοκίμια για το τρένο';

  @override
  String get sampleNoteMeetingTitle => 'Εργαστήριο ομάδας';

  @override
  String get sampleNoteMeeting =>
      'Αποφάσεις\n• Πρώτα βγαίνει η νέα οθόνη υποδοχής\n• Δοκιμή με πέντε άτομα μέχρι το τέλος του μήνα';

  @override
  String get sampleNoteQuoteTitle => 'Αξίζει να το θυμάμαι';

  @override
  String get sampleNoteQuote =>
      'Η καθαρότητα έρχεται από την πράξη, όχι από τη σκέψη για την πράξη.';

  @override
  String get sampleMoneySalary => 'Μισθός';

  @override
  String get sampleMoneyFreelance => 'Σχεδιασμός λογότυπου';

  @override
  String get sampleMoneyRent => 'Ενοίκιο';

  @override
  String get sampleMoneyMarket => 'Λαϊκή αγορά';

  @override
  String get sampleMoneySupermarket => 'Σούπερ μάρκετ';

  @override
  String get sampleMoneyTrain => 'Εισιτήριο τρένου';

  @override
  String get sampleMoneyFuel => 'Καύσιμα';

  @override
  String get sampleMoneyCoffee => 'Καφές με παρέα';

  @override
  String get sampleMoneyDinner => 'Βραδινό έξω';

  @override
  String get sampleMoneyLunch => 'Μεσημεριανό στη γωνία';

  @override
  String get sampleMoneyCinema => 'Σινεμά';

  @override
  String get sampleMoneyBooks => 'Βιβλιοπωλείο';

  @override
  String get sampleMoneyPharmacy => 'Φαρμακείο';

  @override
  String get sampleMoneyShoes => 'Χειμωνιάτικο μπουφάν';

  @override
  String get sampleSubMusic => 'Υπηρεσία μουσικής';

  @override
  String get sampleSubCloud => 'Αποθήκευση στο cloud';

  @override
  String get sampleSubGym => 'Γυμναστήριο αναρρίχησης';

  @override
  String get sampleSubMagazine => 'Περιοδικό design';

  @override
  String get sampleAccountBank => 'Τρεχούμενος';

  @override
  String get sampleAccountCash => 'Μετρητά';

  @override
  String get sampleAccountSavings => 'Αποταμιεύσεις';

  @override
  String get sampleEventDinner => 'Βραδινό με τη Μάγια';

  @override
  String get sampleEventDinnerPlace => 'Ο μικρός κήπος';

  @override
  String get sampleEventWorkshop => 'Εργαστήριο ομάδας';

  @override
  String get sampleEventWorkshopPlace => 'Αίθουσα 4';

  @override
  String get sampleEventDentist => 'Οδοντίατρος';

  @override
  String get sampleEventTrip => 'Σαββατοκύριακο στα βουνά';

  @override
  String get sampleEventConcert => 'Συναυλία στην ύπαιθρο';

  @override
  String get sampleDay1 => 'Καφές στον ήλιο πριν ξυπνήσει κανείς άλλος.';

  @override
  String get sampleDay2 => 'Η παρουσίαση πήγε καλύτερα απ\' όσο περίμενα.';

  @override
  String get sampleDay3 => 'Ένα μεγάλο τηλεφώνημα με μια παλιά φιλία.';

  @override
  String get sampleDay4 => 'Βρήκα το λάθος που μας παίδευε όλη την εβδομάδα.';

  @override
  String get sampleDay5 => 'Μαγείρεψα κάτι νέο και πέτυχε.';

  @override
  String get sampleDay6 => 'Έτρεξα πιο μακριά από ποτέ.';

  @override
  String get sampleDay7 => 'Ένα βράδυ χωρίς καμία οθόνη.';

  @override
  String get sampleDay8 => 'Κάποιος με ευχαρίστησε για κάτι μικρό που είχα ξεχάσει.';

  @override
  String get sampleDay9 => 'Η πρώτη σελίδα ενός πολύ καλού βιβλίου.';

  @override
  String get sampleDay10 => 'Βροχή στο παράθυρο και πουθενά να πάω.';

  @override
  String get sampleReflection1 =>
      'Ήσυχη μέρα. Πρόσεξα ότι δουλεύω καλύτερα όταν το τηλέφωνο είναι σε άλλο δωμάτιο.';

  @override
  String get sampleReflection2 =>
      'Πάρα πολλές συναντήσεις, αλλά ο περίπατος ως το σπίτι τα έβαλε όλα στη θέση τους.';

  @override
  String get sampleReflection3 => 'Θέλω αργά πρωινά. Αυτά αποφασίζουν πώς θα πάνε τα υπόλοιπα.';

  @override
  String get sampleAnswer1 => 'Που σήμερα υπήρχε αρκετός χρόνος.';

  @override
  String get sampleAnswer2 => 'Το να ξεκινήσεις είναι το μεγαλύτερο μέρος της δουλειάς.';

  @override
  String get sampleWin1 => 'Το σερί των περιπάτων κρατήθηκε και η παρουσίαση τελείωσε.';

  @override
  String get sampleWin2 => 'Τρία βράδια αληθινής εστίασης στο πορτφόλιο.';

  @override
  String get sampleLesson1 => 'Λιγότερα σχέδια για Δευτέρα.';

  @override
  String get sampleLesson2 => 'Εστίαση το πρωί, συναντήσεις το απόγευμα.';

  @override
  String get sampleIntention1 => 'Τελείωσε τη δεύτερη παρουσίαση έργου';

  @override
  String get sampleIntention2 => 'Δύο τρεξίματα και ένας μεγάλος περίπατος';

  @override
  String get sampleIntention3 => 'Ένα βράδυ εκτός σύνδεσης';
}

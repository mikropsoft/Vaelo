// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'बंद करें';

  @override
  String get commonBack => 'वापस';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonSave => 'सेव करें';

  @override
  String get commonDone => 'हो गया';

  @override
  String get commonDelete => 'मिटाएँ';

  @override
  String get commonEdit => 'बदलें';

  @override
  String get commonClear => 'खाली करें';

  @override
  String get commonUndo => 'पहले जैसा करें';

  @override
  String get commonRedo => 'फिर से करें';

  @override
  String get commonAdd => 'जोड़ें';

  @override
  String get tasksDuplicate => 'कॉपी बनाएँ';

  @override
  String get commonNone => 'कोई नहीं';

  @override
  String get commonAll => 'सभी';

  @override
  String get commonMore => 'और विकल्प';

  @override
  String get commonSearch => 'खोजें';

  @override
  String get commonFilter => 'फ़िल्टर';

  @override
  String get commonLoading => 'लोड हो रहा है';

  @override
  String get commonSeeAll => 'सभी देखें';

  @override
  String get commonOff => 'बंद';

  @override
  String get commonOn => 'चालू';

  @override
  String get commonDecrease => 'घटाएँ';

  @override
  String get commonIncrease => 'बढ़ाएँ';

  @override
  String get commonRequired => 'इसे भरना ज़रूरी है';

  @override
  String get commonDiscardTitle => 'बदलाव छोड़ दें?';

  @override
  String get commonDiscardMessage => 'यहाँ किए गए बदलाव सेव नहीं होंगे।';

  @override
  String get commonDiscard => 'छोड़ दें';

  @override
  String get commonNoResults => 'कुछ नहीं मिला';

  @override
  String get commonNoResultsMessage => 'कोई दूसरा शब्द या कम फ़िल्टर आज़माएँ।';

  @override
  String get errorTitle => 'यह नहीं हो पाया';

  @override
  String get errorMessage => 'आपका डेटा इस डिवाइस पर सुरक्षित है। कृपया फिर से कोशिश करें।';

  @override
  String get errorRetry => 'फिर से कोशिश करें';

  @override
  String get vaultTitle => 'Vaelo आपका डेटा नहीं खोल पा रहा';

  @override
  String get vaultMessage =>
      'आपके डेटा की सुरक्षा करने वाली कुंजी नहीं पढ़ी जा सकी। कुछ भी मिटाया नहीं गया है। फ़ोन को फिर से चालू करने से अक्सर मदद मिलती है।';

  @override
  String get vaultMessageKeyGone =>
      'आपके डेटा की सुरक्षा करने वाली कुंजी अब नहीं है, इसलिए इस डेटा को अब कोई नहीं खोल सकता। इसे केवल बैकअप वापस ला सकता है।';

  @override
  String get vaultMessageFull =>
      'इस फ़ोन में जगह नहीं बची है। कुछ भी मिटाया नहीं गया है। थोड़ी जगह खाली करें, फिर दोबारा कोशिश करें।';

  @override
  String get vaultMessageUpgrade =>
      'आपका डेटा Vaelo के इस संस्करण के लिए तैयार नहीं हो सका। वह अब भी जैसा था वैसा ही मौजूद है। फ़ोन को फिर से चालू करें, फिर दोबारा कोशिश करें।';

  @override
  String get vaultMessageOther =>
      'आपका डेटा खोलते समय कोई गड़बड़ी हुई। कुछ भी मिटाया नहीं गया है। फ़ोन को फिर से चालू करने से अक्सर मदद मिलती है।';

  @override
  String get vaultRetry => 'फिर से कोशिश करें';

  @override
  String get saveFailed => 'सेव नहीं हो पाया। कृपया फिर से कोशिश करें।';

  @override
  String get saveRetrying => 'अभी सेव नहीं हुआ। Vaelo कोशिश जारी रखे हुए है।';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count टेक्स्ट जो सहेजे नहीं गए थे, अब नोट हैं।',
      one: 'एक टेक्स्ट जो सहेजा नहीं गया था, अब नोट है।',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'जो डेटा नहीं खुल रहा, वह मिट जाएगा और उसकी जगह $date का बैकअप ($rows) आएगा।';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'जो डेटा नहीं खुल रहा, वह $days दिन तक अलग रखा जाएगा और उसकी जगह $date का बैकअप ($rows) आएगा।';
  }

  @override
  String get vaultResetMessage =>
      'जो डेटा नहीं खुल रहा, वह हमेशा के लिए मिट जाएगा और Vaelo खाली शुरू होगा।';

  @override
  String vaultResetAside(int days) {
    return 'जो डेटा नहीं खुल रहा, वह $days दिन तक अलग रखा जाएगा और Vaelo खाली शुरू होगा। सेटिंग → डेटा और बैकअप में आप उसे फिर से खोलने की कोशिश कर सकते हैं।';
  }

  @override
  String get dayToday => 'आज';

  @override
  String get dayTomorrow => 'आने वाला कल';

  @override
  String get dayYesterday => 'बीता कल';

  @override
  String get dayNextWeek => 'अगले हफ़्ते';

  @override
  String get timeAllDay => 'पूरा दिन';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes मिनट');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds से॰');
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours घंटे',
      one: '$hours घंटा',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours घं.');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes मि.');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => 'तारीख चुनें';

  @override
  String get pickerTime => 'समय चुनें';

  @override
  String get pickerHour => 'घंटा';

  @override
  String get pickerMinute => 'मिनट';

  @override
  String pickerUseTime(String time) {
    return '$time चुनें';
  }

  @override
  String get pickerPreviousMonth => 'पिछला महीना';

  @override
  String get pickerNextMonth => 'अगला महीना';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'आइकन $_temp0';
  }

  @override
  String get hueDawn => 'भोर का नारंगी';

  @override
  String get hueTide => 'समुद्री हरा';

  @override
  String get hueGold => 'सुनहरा';

  @override
  String get hueSky => 'आसमानी';

  @override
  String get hueLeaf => 'पत्ती हरा';

  @override
  String get hueRose => 'गुलाबी';

  @override
  String get hueIris => 'बैंगनी';

  @override
  String get hueClay => 'मिट्टी';

  @override
  String get navToday => 'आज';

  @override
  String get navTasks => 'काम';

  @override
  String get navHabits => 'आदतें';

  @override
  String get navSpaces => 'स्पेस';

  @override
  String get navCreate => 'कुछ नया बनाएँ';

  @override
  String get moduleCalendar => 'कैलेंडर';

  @override
  String get moduleGoals => 'लक्ष्य';

  @override
  String get moduleNotes => 'नोट्स';

  @override
  String get moduleFinance => 'पैसा';

  @override
  String get moduleFocus => 'फ़ोकस';

  @override
  String get moduleJournal => 'डायरी';

  @override
  String get moduleReview => 'हफ़्ते की समीक्षा';

  @override
  String get moduleAchievements => 'उपलब्धियाँ';

  @override
  String get moduleTimeline => 'जीवन रेखा';

  @override
  String get moduleStatistics => 'आँकड़े';

  @override
  String get moduleSettings => 'सेटिंग';

  @override
  String get categoryPersonal => 'निजी';

  @override
  String get categoryWork => 'नौकरी';

  @override
  String get categoryHome => 'घर';

  @override
  String get categoryErrands => 'बाहर के काम';

  @override
  String get categoryStudy => 'पढ़ाई';

  @override
  String get categoryHealth => 'सेहत';

  @override
  String get categoryMind => 'मन';

  @override
  String get categoryMovement => 'व्यायाम';

  @override
  String get categoryGrowth => 'विकास';

  @override
  String get categoryCareer => 'करियर';

  @override
  String get categoryWellbeing => 'सुकून';

  @override
  String get categoryLearning => 'सीखना';

  @override
  String get categoryFinances => 'वित्त';

  @override
  String get categoryRelationships => 'रिश्ते';

  @override
  String get categoryIdeas => 'विचार';

  @override
  String get categoryReference => 'संदर्भ';

  @override
  String get categoryGroceries => 'राशन';

  @override
  String get categoryHousing => 'मकान';

  @override
  String get categoryTransport => 'यात्रा खर्च';

  @override
  String get categoryDining => 'बाहर खाना';

  @override
  String get categoryLeisure => 'मनोरंजन';

  @override
  String get categoryShopping => 'खरीदारी';

  @override
  String get categorySubscriptions => 'सदस्यताएँ';

  @override
  String get categorySalary => 'वेतन';

  @override
  String get categoryFreelance => 'फ़्रीलांस';

  @override
  String get categoryGifts => 'उपहार';

  @override
  String get categoryOtherIncome => 'अन्य आय';

  @override
  String get categoryNone => 'कोई श्रेणी नहीं';

  @override
  String get categoryField => 'श्रेणी';

  @override
  String get categoryNew => 'नई श्रेणी';

  @override
  String get categoryEdit => 'श्रेणी बदलें';

  @override
  String get categoryName => 'नाम';

  @override
  String get categoryNameHint => 'जैसे बगीचा';

  @override
  String get categoryColor => 'रंग';

  @override
  String get categoryIcon => 'आइकन';

  @override
  String get categoryDeleteTitle => 'यह श्रेणी मिटाएँ?';

  @override
  String get categoryDeleteMessage =>
      'इसमें रखी चीज़ें बनी रहेंगी, बस उनकी श्रेणी हट जाएगी। इसका बजट भी हट जाएगा।';

  @override
  String get categoriesTitle => 'श्रेणियाँ';

  @override
  String get categoriesTasks => 'काम';

  @override
  String get categoriesHabits => 'आदतें';

  @override
  String get categoriesGoals => 'लक्ष्य';

  @override
  String get categoriesNotes => 'नोट्स';

  @override
  String get reminderField => 'रिमाइंडर';

  @override
  String get reminderAdd => 'समय जोड़ें';

  @override
  String get reminderNone => 'कोई रिमाइंडर नहीं';

  @override
  String get reminderAtTime => 'ठीक समय पर';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट पहले',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours घंटे पहले',
      one: '$hours घंटा पहले',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days दिन पहले');
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'सूचनाओं की अनुमति दें?';

  @override
  String get reminderPermissionMessage =>
      'याद दिलाने के लिए Vaelo को आपकी अनुमति चाहिए। रिमाइंडर सिर्फ़ इसी डिवाइस पर बनते हैं।';

  @override
  String get reminderPermissionAllow => 'अनुमति दें';

  @override
  String get reminderBlocked => 'Android सेटिंग में Vaelo की सूचनाएँ बंद हैं।';

  @override
  String get reminderOpenSettings => 'सेटिंग खोलें';

  @override
  String get tagsField => 'टैग';

  @override
  String get tagsHint => 'टैग जोड़ें';

  @override
  String tagsRemove(String name) {
    return '$name टैग हटाएँ';
  }

  @override
  String get tagsEmptyTitle => 'अभी कोई टैग नहीं';

  @override
  String get tagsEmptyMessage => 'कामों और नोट्स को दिए गए टैग यहाँ इकट्ठे होते हैं।';

  @override
  String get tagsPageDetail => 'नाम बदलें, मिलाएँ या हटाएँ';

  @override
  String get tagsEdit => 'टैग बदलें';

  @override
  String tagsMerge(String name) {
    return '#$name के साथ मिलाएँ';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return '#$tag वाली हर चीज़ को उसकी जगह #$name मिलेगा।';
  }

  @override
  String tagsRemoveTitle(String name) {
    return '#$name को हर जगह से हटाएँ?';
  }

  @override
  String get tagsRemoveMessage => 'काम और नोट्स बने रहेंगे।';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count काम',
      one: '$count काम',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'यह अब यहाँ नहीं है';

  @override
  String get commonMissingMessage =>
      'शायद इसे मिटा दिया गया है। बाकी सब देखने के लिए वापस जाएँ।';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'समय सीमा: $when';
  }

  @override
  String get notifyHabitBody => 'छोटा कदम भी मायने रखता है। जब मन हो, शुरू करें।';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'आपका $days दिनों का सिलसिला आज का इंतज़ार कर रहा है।',
      one: 'आपका $days दिन का सिलसिला आज का इंतज़ार कर रहा है।',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name जल्द रिन्यू होगा';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'बजट पूरा हुआ';

  @override
  String get notifyBudgetCloseTitle => 'बजट खत्म होने वाला है';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: इस महीने $budget में से $spent खर्च हुए।';
  }

  @override
  String get notifyFocusDoneTitle => 'फ़ोकस सत्र पूरा';

  @override
  String get notifyFocusDoneBody => 'बहुत बढ़िया। अब थोड़ा आराम करें।';

  @override
  String get notifyBreakDoneTitle => 'ब्रेक खत्म';

  @override
  String get notifyBreakDoneBody => 'अगले राउंड के लिए तैयार?';

  @override
  String get notifyFocusRunning => 'फ़ोकस जारी है';

  @override
  String get notifyBreakRunning => 'ब्रेक जारी है';

  @override
  String get notifyFocusLiveBody => 'Vaelo पर लौटने के लिए टैप करें।';

  @override
  String get channelTasks => 'काम के रिमाइंडर';

  @override
  String get channelHabits => 'आदतों के रिमाइंडर';

  @override
  String get channelEvents => 'कार्यक्रमों के रिमाइंडर';

  @override
  String get channelSubscriptions => 'सदस्यता रिन्यू';

  @override
  String get channelFocus => 'फ़ोकस और ब्रेक';

  @override
  String get channelFocusLive => 'चालू टाइमर';

  @override
  String get channelBudgets => 'बजट की चेतावनी';

  @override
  String get channelJournal => 'डायरी का रिमाइंडर';

  @override
  String get channelReview => 'हफ़्ते की समीक्षा का रिमाइंडर';

  @override
  String get channelBackup => 'बैकअप का रिमाइंडर';

  @override
  String get channelGoals => 'लक्ष्यों के रिमाइंडर';

  @override
  String get channelSummary => 'दिन की झलक';

  @override
  String get notifyActionDone => 'हो गया';

  @override
  String notifyActionSnooze(String time) {
    return '$time बाद';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name जल्द आने वाला है';
  }

  @override
  String get notifyJournalTitle => 'आज का दिन कैसा रहा?';

  @override
  String get notifyJournalBody => 'डायरी में कुछ शब्द ही काफ़ी हैं।';

  @override
  String get notifyReviewTitle => 'पीछे मुड़कर देखने का समय';

  @override
  String get notifyReviewBody => 'आपका हफ़्ता समीक्षा के लिए तैयार है।';

  @override
  String get notifyBackupTitle => 'बैकअप लेने का समय';

  @override
  String get notifyBackupNever => 'आपके पास अभी कोई बैकअप नहीं है।';

  @override
  String notifyBackupLast(String date) {
    return 'आपका पिछला बैकअप $date का है।';
  }

  @override
  String get notifySummaryTitle => 'आपका दिन';

  @override
  String get notifyHidden => 'देखने के लिए Vaelo खोलें।';

  @override
  String get tasksTitle => 'काम';

  @override
  String get tasksViewToday => 'आज';

  @override
  String get tasksViewUpcoming => 'आगामी';

  @override
  String get tasksViewOverdue => 'समय बीता';

  @override
  String get tasksViewAll => 'बाकी';

  @override
  String get tasksViewDone => 'पूरे';

  @override
  String get tasksSearchHint => 'काम, टैग और चरण खोजें';

  @override
  String get tasksQuickAdd => 'आज के लिए काम जोड़ें';

  @override
  String get tasksQuickAddAny => 'काम जोड़ें';

  @override
  String tasksQuickHelp(String time) {
    return '“कल” जैसा दिन, “हर सोमवार” जैसा दोहराव, $time जैसा समय, टैग के लिए #शब्द या प्राथमिकता के लिए !, !! और !!! लिखें';
  }

  @override
  String get tasksQuickDays =>
      'हर, प्रत्येक, पिछले, अगले, पिछला, अगला | का, की, के | आज | आने वाला कल, कल | परसों | सोमवार, सोमवार को | मंगलवार, मंगलवार को | बुधवार, बुधवार को | गुरुवार, गुरुवार को, बृहस्पतिवार | शुक्रवार, शुक्रवार को | शनिवार, शनिवार को | रविवार, रविवार को, इतवार';

  @override
  String get tasksQuickRepeats =>
      'हर दिन, रोज़, रोज, प्रतिदिन | हर हफ़्ते, हर हफ्ते, हर सप्ताह | हर महीने, हर माह | हर साल, हर वर्ष | हर कार्यदिवस, हर कामकाजी दिन | हर सोमवार | हर मंगलवार | हर बुधवार | हर गुरुवार, हर बृहस्पतिवार | हर शुक्रवार | हर शनिवार | हर रविवार, हर इतवार | हर # दिन | हर # हफ़्ते, हर # हफ्ते, हर # सप्ताह | हर # महीने, हर # माह';

  @override
  String tasksQuickAdded(String day) {
    return 'काम जोड़ा गया: $day';
  }

  @override
  String get tasksNew => 'नया काम';

  @override
  String get tasksEdit => 'काम बदलें';

  @override
  String get tasksFieldTitle => 'शीर्षक';

  @override
  String get tasksFieldTitleHint => 'क्या करना है?';

  @override
  String get tasksFieldDescription => 'विवरण';

  @override
  String get tasksFieldDescriptionHint => 'जानकारी, लिंक, संदर्भ';

  @override
  String get tasksFieldPriority => 'प्राथमिकता';

  @override
  String get tasksFieldDue => 'समय सीमा';

  @override
  String get tasksFieldTime => 'समय';

  @override
  String get tasksFieldRepeat => 'दोहराएँ';

  @override
  String get tasksFieldGoal => 'लक्ष्य';

  @override
  String get tasksFieldSteps => 'चरण';

  @override
  String get tasksNoGoal => 'किसी लक्ष्य से नहीं जुड़ा';

  @override
  String get tasksNoDate => 'कोई तारीख नहीं';

  @override
  String get tasksNoTime => 'कभी भी';

  @override
  String get tasksStepHint => 'चरण जोड़ें';

  @override
  String get tasksStepRemove => 'चरण हटाएँ';

  @override
  String get tasksPriorityNone => 'कोई नहीं';

  @override
  String get tasksPriorityLow => 'कम';

  @override
  String get tasksPriorityMedium => 'मध्यम';

  @override
  String get tasksPriorityHigh => 'ज़्यादा';

  @override
  String tasksPriorityLabel(String level) {
    return 'प्राथमिकता: $level';
  }

  @override
  String get tasksRepeatNever => 'दोहराना नहीं है';

  @override
  String get tasksRepeatDaily => 'हर दिन';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हर $count दिन में',
      one: 'हर $count दिन',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'हर हफ़्ते';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हर $count हफ़्ते में',
      one: 'हर $count हफ़्ते',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'हर महीने';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हर $count महीने में',
      one: 'हर $count महीने',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'हर साल';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हर $count साल में',
      one: 'हर $count साल',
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
      'first': 'पहला $name',
      'second': 'दूसरा $name',
      'third': 'तीसरा $name',
      'fourth': 'चौथा $name',
      'other': 'आख़िरी $name',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return '$day तारीख';
  }

  @override
  String get tasksRepeatFromDone => 'पूरा होने के बाद';

  @override
  String get tasksRepeatUnitDay => 'दिन';

  @override
  String get tasksRepeatUnitWeek => 'हफ़्ता';

  @override
  String get tasksRepeatUnitMonth => 'महीना';

  @override
  String get tasksRepeatUnitYear => 'साल';

  @override
  String get tasksRepeatEvery => 'हर';

  @override
  String get tasksRepeatWeekdays => 'इन दिनों पर';

  @override
  String get tasksRepeatWhichDay => 'कौन सा दिन';

  @override
  String get tasksRepeatAfterDone => 'पूरा होने के दिन से गिनें';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'अगली तारीख उस दिन से तय होती है जब आप पूरा करते हैं, तय दिन से नहीं।';

  @override
  String get tasksRepeatEndDate => 'किसी तारीख तक';

  @override
  String get tasksRepeatEndTimes => 'कुछ बार';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बार',
      one: 'एक बार',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'न दोहराएँ';

  @override
  String get tasksComplete => 'पूरा हुआ मानें';

  @override
  String get tasksReopen => 'फिर से खोलें';

  @override
  String get tasksCompletedToast => 'पूरा हुआ। शाबाश।';

  @override
  String tasksCompletedNext(String day) {
    return 'पूरा हुआ। अगला: $day';
  }

  @override
  String get tasksPostponedToast => 'कल पर टाला गया';

  @override
  String get tasksDeleteTitle => 'यह काम मिटाएँ?';

  @override
  String tasksSkippedToast(String day) {
    return 'छोड़ा गया। अगली बार: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'आज के लिए कुछ बाकी नहीं';

  @override
  String get tasksEmptyTodayMessage => 'खाली समय का आनंद लें, या कुछ छोटा सोचें।';

  @override
  String get tasksEmptyUpcomingTitle => 'आगे का रास्ता साफ़ है';

  @override
  String get tasksEmptyUpcomingMessage => 'आगे की तारीख वाले काम यहाँ मिलेंगे।';

  @override
  String get tasksEmptyOverdueTitle => 'सब समय पर है';

  @override
  String get tasksEmptyOverdueMessage => 'किसी काम की तारीख नहीं बीती है।';

  @override
  String get tasksEmptyUndatedTitle => 'हर काम की तारीख़ है';

  @override
  String get tasksEmptyUndatedMessage =>
      'कभी करने वाले काम और विचार यहाँ बिना तारीख़ के रहते हैं।';

  @override
  String get tasksEmptyAllTitle => 'एक काम से शुरू करें';

  @override
  String get tasksEmptyAllMessage => 'जो मन में है, लिख लें। जानकारी बाद में जोड़ सकते हैं।';

  @override
  String get tasksEmptyDoneTitle => 'अभी कुछ पूरा नहीं हुआ';

  @override
  String get tasksEmptyDoneMessage => 'पूरे हुए काम यहाँ जमा होते हैं।';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$total में से $done चरण';
  }

  @override
  String get tasksDetail => 'काम';

  @override
  String tasksCompletedOn(String day) {
    return 'पूरा हुआ: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'बनाया गया: $day';
  }

  @override
  String get tasksStartFocus => 'इस पर फ़ोकस करें';

  @override
  String get tasksFilterTitle => 'क्रम और फ़िल्टर';

  @override
  String get tasksFilterReset => 'फ़िल्टर हटाएँ';

  @override
  String filterRemove(String name) {
    return 'फ़िल्टर हटाएँ: $name';
  }

  @override
  String get tasksSavedFilters => 'सहेजे गए फ़िल्टर';

  @override
  String get tasksFilterName => 'यह फ़िल्टर इस नाम से सहेजें…';

  @override
  String get tasksChange => 'बदलें';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count काम बदले गए',
      one: '$count काम बदला गया',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'अनुमानित समय';

  @override
  String get tasksNoPlanned => 'कोई अनुमान नहीं';

  @override
  String get tasksSwipePostpone => 'टालें';

  @override
  String get tasksSwipeMove => 'दूसरा दिन चुनें';

  @override
  String get tasksSort => 'क्रम';

  @override
  String get tasksSortOwn => 'मेरा अपना क्रम';

  @override
  String get tasksSortDue => 'समय सीमा';

  @override
  String get tasksSortPriority => 'प्राथमिकता';

  @override
  String get tasksSortTitle => 'शीर्षक';

  @override
  String get tasksSortNewest => 'सबसे नए पहले';

  @override
  String get tasksSelect => 'काम चुनें';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count चुने गए');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'सभी चुनें';

  @override
  String get tasksMove => 'तारीख बदलें';

  @override
  String tasksMovedTo(String day) {
    return 'नई तारीख: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count काम पूरे हुए',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count काम मिटाएँ?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'समय बीता';

  @override
  String get habitsTitle => 'आदतें';

  @override
  String get habitsNew => 'नई आदत';

  @override
  String get habitsEdit => 'आदत बदलें';

  @override
  String get habitsDetail => 'आदत';

  @override
  String habitsProgressToday(String done, String total) {
    return '$total में से $done पूरी';
  }

  @override
  String get habitsAllDone => 'सारी आदतें पूरी। शानदार।';

  @override
  String get habitsKeepGoing => 'एक बार में एक छोटा कदम।';

  @override
  String get habitsNoneDue => 'इस दिन के लिए कुछ तय नहीं है।';

  @override
  String get habitsEmptyTitle => 'अपनी पहली आदत उगाएँ';

  @override
  String get habitsEmptyMessage => 'इतनी छोटी आदत चुनें जो सबसे मुश्किल दिन में भी हो सके।';

  @override
  String get habitsFieldName => 'नाम';

  @override
  String get habitsFieldNameHint => 'जैसे 10 पन्ने पढ़ना';

  @override
  String get habitsFieldDescription => 'यह क्यों ज़रूरी है';

  @override
  String get habitsFieldDescriptionHint => 'लौटकर आने की एक वजह';

  @override
  String get habitsFieldSchedule => 'कितनी बार';

  @override
  String get habitsFieldTarget => 'दिन में कितनी बार';

  @override
  String get habitsFieldUnit => 'इकाई';

  @override
  String get habitsFieldUnitHint => 'गिलास, मिनट, पन्ने…';

  @override
  String get habitsReachTarget => 'लक्ष्य तक पूरा करें';

  @override
  String get habitsFocusMinutes => 'फ़ोकस मिनटों में गिना जाए';

  @override
  String get habitsFocusMinutesDetail =>
      'फ़ोकस सत्र अपने मिनट जोड़ता है। नहीं तो वह एक बार गिना जाता है।';

  @override
  String get habitsFieldStart => 'शुरू होने की तारीख';

  @override
  String get habitsFieldReminder => 'रोज़ का रिमाइंडर';

  @override
  String get habitsFieldColor => 'रंग';

  @override
  String get habitsFieldIcon => 'आइकन';

  @override
  String get habitsScheduleDaily => 'रोज़';

  @override
  String get habitsScheduleWeekdays => 'दिन';

  @override
  String get habitsSchedulePerWeek => 'साप्ताहिक';

  @override
  String get habitsScheduleInterval => 'अन्य';

  @override
  String get habitsScheduleTimesPerWeek => 'हफ़्ते में कितनी बार';

  @override
  String get habitsScheduleEveryDays => 'कितने दिनों में';

  @override
  String get habitsLabelDaily => 'हर दिन';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हफ़्ते में $count बार',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हर $count दिन में',
      one: 'हर $count दिन',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'सप्ताहांत';

  @override
  String get habitsLabelWorkdays => 'कामकाजी दिन';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '$count दिन',
      zero: 'अभी सिलसिला नहीं',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count हफ़्ते',
      one: '$count हफ़्ता',
      zero: 'अभी सिलसिला नहीं',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'मौजूदा सिलसिला';

  @override
  String get habitsStatBest => 'सबसे लंबा सिलसिला';

  @override
  String get habitsStatMonth => 'पिछले 30 दिन';

  @override
  String get habitsStatWeek => 'इस हफ़्ते';

  @override
  String get habitsStatTotal => 'कुल बार';

  @override
  String get habitsHistoryHint => 'किसी बीते दिन को बदलने के लिए उस पर टैप करें।';

  @override
  String get habitsWeeklyChart => 'हफ़्ते के हिसाब से सफलता';

  @override
  String get habitsWeeklyChartLabel => 'पिछले हर हफ़्ते की सफलता दर';

  @override
  String habitsMark(String name) {
    return '$name को पूरा मानें';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: आज $total में से $done। एक जोड़ें';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: आज $total में से $done। गिनती बदलें';
  }

  @override
  String habitsUnmark(String name) {
    return 'इस दिन से $name हटाएँ';
  }

  @override
  String get habitsArchive => 'संग्रह में रखें';

  @override
  String get habitsRestore => 'वापस लाएँ';

  @override
  String get habitsArchived => 'संग्रह की आदतें';

  @override
  String get habitsArchivedToast => 'आदत संग्रह में रखी गई';

  @override
  String get habitsRestoredToast => 'आदत वापस आ गई';

  @override
  String get habitsArchivedEmpty => 'संग्रह में कोई आदत नहीं';

  @override
  String get habitsArchivedEmptyMessage =>
      'संग्रह में रखी आदतें अपने इतिहास के साथ यहाँ आराम करती हैं।';

  @override
  String get habitsDeleteTitle => 'यह आदत मिटाएँ?';

  @override
  String get habitsDeleteMessage =>
      'इसका पूरा इतिहास भी मिट जाएगा। रिकॉर्ड रखना हो तो इसे संग्रह में रखें।';

  @override
  String get habitsDone => 'पूरी हुई';

  @override
  String get habitsNotDone => 'पूरी नहीं हुई';

  @override
  String habitsWeekOf(String day) {
    return '$day का हफ़्ता';
  }

  @override
  String get habitsReorder => 'क्रम बदलें';

  @override
  String habitsPausedUntil(String day) {
    return '$day तक रुकी हुई';
  }

  @override
  String get habitsPauseTitle => 'कितने समय के लिए रोकना है?';

  @override
  String get habitsPauseOpen => 'जब तक मैं फिर शुरू न करूँ';

  @override
  String get habitsPauseDetail => 'आपका सिलसिला जैसा है वैसा रहेगा';

  @override
  String get goalsTitle => 'लक्ष्य';

  @override
  String get goalsNew => 'नया लक्ष्य';

  @override
  String get goalsEdit => 'लक्ष्य बदलें';

  @override
  String get goalsDetail => 'लक्ष्य';

  @override
  String get goalsActive => 'सक्रिय';

  @override
  String get goalsCompleted => 'पूरे हुए';

  @override
  String get goalsShortTerm => 'कम समय का';

  @override
  String get goalsLongTerm => 'लंबे समय का';

  @override
  String get goalsEmptyTitle => 'अपने अगले शिखर को नाम दें';

  @override
  String get goalsEmptyMessage =>
      'एक लक्ष्य तय करें, उसे पड़ावों में बाँटें और उसे आगे बढ़ते देखें।';

  @override
  String get goalsEmptyCompletedTitle => 'आपका संग्रह इंतज़ार में है';

  @override
  String get goalsEmptyCompletedMessage => 'पूरे हुए लक्ष्य यहाँ रखे जाते हैं।';

  @override
  String get goalsFieldTitle => 'शीर्षक';

  @override
  String get goalsFieldTitleHint => 'जैसे हाफ़ मैराथन दौड़ना';

  @override
  String get goalsFieldDescription => 'विवरण';

  @override
  String get goalsFieldDescriptionHint => 'वहाँ पहुँचने पर क्या अलग होगा?';

  @override
  String get goalsFieldHorizon => 'अवधि';

  @override
  String get goalsFieldStart => 'शुरुआत';

  @override
  String get goalsFieldEnd => 'लक्ष्य की तारीख';

  @override
  String get goalsFieldNoEnd => 'कोई समय सीमा नहीं';

  @override
  String get goalsFieldTracking => 'प्रगति कैसे मापें';

  @override
  String get goalsFieldTarget => 'लक्ष्य मान';

  @override
  String get goalsFieldUnit => 'इकाई';

  @override
  String get goalsFieldUnitHint => 'किमी, पन्ने, …';

  @override
  String get goalsFieldMilestones => 'पड़ाव';

  @override
  String get goalsTrackMilestones => 'पड़ाव';

  @override
  String get goalsTrackTasks => 'काम';

  @override
  String get goalsTrackValue => 'संख्या';

  @override
  String get goalsMilestoneHint => 'पड़ाव जोड़ें';

  @override
  String get goalsMilestoneRemove => 'पड़ाव हटाएँ';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$total में से $done पड़ाव';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$total में से $done काम';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$target में से $value';
  }

  @override
  String get goalsTargetInvalid => 'शून्य से बड़ी संख्या लिखें';

  @override
  String get goalsEndBeforeStart => 'लक्ष्य की तारीख शुरुआत से पहले है';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन बाकी',
      one: '$days दिन बाकी',
      zero: 'आज आखिरी दिन',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days दिन ज़्यादा');
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'मान अपडेट करें';

  @override
  String get goalsCurrentValue => 'मौजूदा मान';

  @override
  String get goalsComplete => 'लक्ष्य पूरा करें';

  @override
  String get goalsReopen => 'लक्ष्य फिर से खोलें';

  @override
  String goalsCompletedOn(String day) {
    return 'पूरा हुआ: $day';
  }

  @override
  String get goalsReadyTitle => 'आपने कर दिखाया';

  @override
  String get goalsReadyMessage =>
      'सब कुछ हो गया है। लक्ष्य को पूरा करें ताकि वह संग्रह में रहे।';

  @override
  String get goalsLinkedTasks => 'जुड़े हुए काम';

  @override
  String get goalsAddTask => 'काम जोड़ें';

  @override
  String get goalsNoTasks => 'अभी कोई काम नहीं। अगला कदम जोड़ें।';

  @override
  String get goalsNoMilestones => 'अभी कोई पड़ाव नहीं। जोड़ने के लिए लक्ष्य को बदलें।';

  @override
  String get goalsChart => 'समय के साथ प्रगति';

  @override
  String get goalsDeleteTitle => 'यह लक्ष्य मिटाएँ?';

  @override
  String get goalsDeleteMessage => 'इसके पड़ाव मिट जाएँगे। जुड़े हुए काम बने रहेंगे।';

  @override
  String get goalsCelebrate => 'लक्ष्य हासिल। इसके लिए हिम्मत चाहिए थी।';

  @override
  String get goalsLinkedHabits => 'जुड़ी हुई आदतें';

  @override
  String get goalsNoHabits => 'आदतें बदलते समय उन्हें जोड़ें, फिर हर पूरा दिन यहाँ गिना जाएगा।';

  @override
  String get goalsTargetSame => 'शुरुआत और लक्ष्य एक जैसे नहीं हो सकते';

  @override
  String get goalsFieldTimes => 'कितने पूरे दिन चाहिए';

  @override
  String get goalsHabitsHint => 'जिस दिन जुड़ी हुई आदत पूरी होती है, वह एक गिना जाता है।';

  @override
  String get goalsFieldStartValue => 'शुरुआती मान';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$total में से $done दिन';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, घटाकर $target तक';
  }

  @override
  String get notesTitle => 'नोट्स';

  @override
  String get notesNew => 'नया नोट';

  @override
  String get notesNewChecklist => 'नई सूची';

  @override
  String get notesActive => 'नोट्स';

  @override
  String get notesFavorites => 'पसंदीदा';

  @override
  String get notesArchived => 'संग्रह';

  @override
  String get notesSearchHint => 'नोट्स और टैग खोजें';

  @override
  String get notesPinned => 'पिन किए हुए';

  @override
  String get notesOthers => 'बाकी सब';

  @override
  String get notesSortEdited => 'हाल में बदले गए';

  @override
  String get notesEmptyTitle => 'एक शांत पन्ना';

  @override
  String get notesEmptyMessage =>
      'विचार, सूचियाँ और सहेजने लायक बातें। लिखते-लिखते ही Vaelo सेव करता है।';

  @override
  String get notesEmptyFavorites => 'अभी कुछ पसंदीदा नहीं';

  @override
  String get notesEmptyFavoritesMessage => 'नोट को पास रखने के लिए उसके सितारे पर टैप करें।';

  @override
  String get notesEmptyArchive => 'संग्रह खाली है';

  @override
  String get notesEmptyArchiveMessage => 'संग्रह में रखे नोट यहाँ खोजे जा सकते हैं।';

  @override
  String get notesTitleHint => 'शीर्षक';

  @override
  String get notesBodyHint => 'लिखना शुरू करें…';

  @override
  String get notesItemHint => 'आइटम जोड़ें';

  @override
  String get notesItemRemove => 'आइटम हटाएँ';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पूरी हुई चीज़ें हटाएँ',
      one: '$count पूरी हुई चीज़ हटाएँ',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चीज़ें हटाई गईं',
      one: '$count चीज़ हटाई गई',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'पूरी हुई चीज़ें नीचे ले जाएँ';

  @override
  String get notesToChecklist => 'चेकलिस्ट में बदलें';

  @override
  String get notesToText => 'टेक्स्ट में बदलें';

  @override
  String get notesNowChecklist => 'नोट अब चेकलिस्ट है';

  @override
  String get notesNowText => 'चेकलिस्ट अब टेक्स्ट है';

  @override
  String get notesMakeTask => 'इसे काम बनाएँ';

  @override
  String get notesMakeTasks => 'चीज़ों को काम बनाएँ';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count काम जोड़े गए',
      one: '$count काम जोड़ा गया',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'कोई बाकी चीज़ नहीं है';

  @override
  String get notesUntitled => 'बिना शीर्षक';

  @override
  String notesEditedAt(String when) {
    return 'बदला गया: $when';
  }

  @override
  String get notesSaving => 'सेव हो रहा है…';

  @override
  String get notesPin => 'पिन करें';

  @override
  String get notesUnpin => 'पिन हटाएँ';

  @override
  String get notesFavorite => 'पसंदीदा में जोड़ें';

  @override
  String get notesUnfavorite => 'पसंदीदा से हटाएँ';

  @override
  String get notesArchive => 'संग्रह में रखें';

  @override
  String get notesUnarchive => 'संग्रह से निकालें';

  @override
  String get notesArchivedToast => 'नोट संग्रह में रखा गया';

  @override
  String get notesRestoredToast => 'नोट वापस आ गया';

  @override
  String get notesDetails => 'जानकारी';

  @override
  String get notesColor => 'रंग';

  @override
  String get notesNoColor => 'कोई रंग नहीं';

  @override
  String get notesDeleteTitle => 'यह नोट मिटाएँ?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$total में से $done';
  }

  @override
  String get notesFormatBold => 'बोल्ड';

  @override
  String get notesFormatItalic => 'तिरछा';

  @override
  String get notesFormatUnderline => 'रेखांकित';

  @override
  String get notesFormatStrike => 'काटा हुआ';

  @override
  String get notesFormatHighlight => 'हाइलाइट';

  @override
  String get notesFormatHeading => 'शीर्षक';

  @override
  String get notesFormatBullets => 'बिंदु सूची';

  @override
  String get notesSaveAs => 'फ़ाइल के रूप में सहेजें';

  @override
  String get notesPhotosAdd => 'फ़ोटो जोड़ें';

  @override
  String notesPhotoOf(String number, String count) {
    return '$count में से फ़ोटो $number';
  }

  @override
  String get notesPhotoRemoved => 'फ़ोटो मिटाई गई';

  @override
  String photosFull(String count) {
    return 'यहाँ $count से ज़्यादा फ़ोटो नहीं आ सकते';
  }

  @override
  String get notesPhotosFailed => 'फ़ोटो जोड़ी नहीं जा सकीं';

  @override
  String get notesFormatQuote => 'उद्धरण';

  @override
  String get financeTitle => 'पैसा';

  @override
  String get financeAdd => 'नई एंट्री';

  @override
  String get financeEdit => 'एंट्री बदलें';

  @override
  String get financeNet => 'इस महीने बचे';

  @override
  String get financeNetPast => 'बचत';

  @override
  String get financeIncome => 'आय';

  @override
  String get financeExpense => 'खर्च';

  @override
  String get financeExpenses => 'खर्च';

  @override
  String get financeIncomes => 'आय';

  @override
  String get financeOverallBudget => 'पूरा महीना';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$budget में से $spent खर्च';
  }

  @override
  String financeBudgetLeft(String amount) {
    return '$amount बाकी';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'इसमें पिछले महीने के बचे $amount शामिल हैं';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'इसमें पिछले महीनों के बचे $amount शामिल हैं';
  }

  @override
  String financeBudgetOver(String amount) {
    return 'बजट से $amount ज़्यादा';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name का खर्च मासिक बजट से $amount ज़्यादा है।';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name का बजट लगभग खत्म है। $amount बाकी।';
  }

  @override
  String get financeBudgets => 'बजट';

  @override
  String get financeBudgetsEdit => 'बदलें';

  @override
  String get financeBudgetsEmpty => 'मासिक सीमा तय करें, सीमा पास आने पर Vaelo बताएगा।';

  @override
  String get financeBudgetsSet => 'बजट तय करें';

  @override
  String get financeBudgetsIntro =>
      'सीमाएँ हर महीने लागू होती हैं। सीमा न चाहिए तो खाली छोड़ दें।';

  @override
  String get financeMonthStart => 'महीने की शुरुआत';

  @override
  String get financeMonthStartDetail =>
      'जैसे वेतन के दिन। महीने की सारी रकम इसी से गिनी जाती है।';

  @override
  String get financeCarryOver => 'बचा हुआ आगे ले जाएँ';

  @override
  String get financeCarryOverDetail => 'पिछले महीने बजट में जो बचा, वह इस महीने में जुड़ता है।';

  @override
  String get financeCarryLast => 'सिर्फ़ पिछले महीने से';

  @override
  String get financeCarryAll => 'हर महीने जुड़ता जाता है';

  @override
  String financeBudgetField(String name) {
    return '$name की मासिक सीमा';
  }

  @override
  String get financeBudgetRemove => 'सीमा हटाएँ';

  @override
  String get financeNoLimit => 'कोई सीमा नहीं';

  @override
  String get financeCategories => 'कहाँ खर्च हुआ';

  @override
  String get financeOther => 'अन्य';

  @override
  String get financeTrend => 'हर महीने का खर्च';

  @override
  String get financeRecent => 'हाल की एंट्री';

  @override
  String get financeHistory => 'इतिहास';

  @override
  String get financeHistorySearch => 'विवरण में खोजें';

  @override
  String get financeEmptyTitle => 'एक साफ़ शुरुआत';

  @override
  String get financeEmptyMessage =>
      'जो आता है और जो जाता है, जोड़ते रहें। महीने का जोड़ खुद हो जाता है।';

  @override
  String get financeFieldAmount => 'रकम';

  @override
  String get financeAmountInvalid => 'शून्य से बड़ी रकम लिखें';

  @override
  String get financeFieldDescription => 'विवरण';

  @override
  String get financeFieldDescriptionHint => 'यह किस लिए था?';

  @override
  String get financeFieldDay => 'तारीख';

  @override
  String get financeFieldStarred => 'महत्वपूर्ण';

  @override
  String get financeFieldStarredDetail => 'आपकी जीवन रेखा पर भी दिखेगा';

  @override
  String get financeFromSubscription => 'सदस्यता से अपने आप दर्ज';

  @override
  String get financeDeleteTitle => 'यह एंट्री मिटाएँ?';

  @override
  String get financeDeleteMessage => 'यह हर जोड़ से हट जाएगी।';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'इस महीने आने वाले रिन्यू: $amount';
  }

  @override
  String get entryPartAdd => 'एक हिस्सा अलग करें';

  @override
  String get entryPartAddDetail => 'जैसे किराने के सामान में साबुन';

  @override
  String get entryPartsTooMuch => 'हिस्से कुल रकम से ज़्यादा हैं';

  @override
  String get entryReceipt => 'रसीद';

  @override
  String get rulesTitle => 'श्रेणी के नियम';

  @override
  String get rulesIntro =>
      'आपके बैंक के जिन भुगतानों में ये शब्द हों, उन्हें अपनी श्रेणी अपने आप मिलती है।';

  @override
  String get rulesNew => 'नया नियम';

  @override
  String get rulesWords => 'भुगतान के शब्द';

  @override
  String get rulesWordsHint => 'जैसे किसी दुकान का नाम';

  @override
  String get rangeAny => 'कभी भी';

  @override
  String get rangeOwn => 'दिन चुनें';

  @override
  String get rangeFirst => 'पहला दिन';

  @override
  String get rangeLast => 'आख़िरी दिन';

  @override
  String get accountsTitle => 'खाते';

  @override
  String get accountsField => 'खाता';

  @override
  String get accountsNone => 'कोई खाता नहीं';

  @override
  String get accountsNew => 'नया खाता';

  @override
  String get accountsEdit => 'खाता बदलें';

  @override
  String get accountsTotal => 'सभी खाते मिलाकर';

  @override
  String get accountsBalance => 'बैलेंस';

  @override
  String get accountsEmptyTitle => 'आपका पैसा कहाँ है';

  @override
  String get accountsEmptyMessage =>
      'अपने बैंक खाते, कार्ड और नकद जोड़ें और देखें कि उनमें कितना है।';

  @override
  String get accountsNameHint => 'जैसे चालू खाता';

  @override
  String get accountsOpening => 'शुरुआत में कितना था';

  @override
  String get accountsOpeningDetail => 'Vaelo में आपकी पहली एंट्री से पहले।';

  @override
  String get accountsHas => 'पैसा';

  @override
  String get accountsOwes => 'क़र्ज़';

  @override
  String get accountsGone => 'मिटाया गया खाता';

  @override
  String get accountsNoMoves => 'इस खाते से जो जाता है या इसमें जो आता है, यहाँ दिखता है।';

  @override
  String get accountsDeleteTitle => 'यह खाता मिटाएँ?';

  @override
  String get accountsDeleteMessage =>
      'इसकी एंट्रियाँ रहेंगी, पर किसी खाते से जुड़ी नहीं होंगी।';

  @override
  String get transfersTitle => 'ट्रांसफ़र';

  @override
  String get transferNew => 'पैसा ट्रांसफ़र करें';

  @override
  String get transferEdit => 'ट्रांसफ़र बदलें';

  @override
  String get transferFrom => 'कहाँ से';

  @override
  String get transferTo => 'कहाँ';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return '$name से';
  }

  @override
  String transferToName(String name) {
    return '$name में';
  }

  @override
  String get transferSame => 'दो अलग खाते चुनें';

  @override
  String get transferNote => 'ट्रांसफ़र न आय में गिना जाता है, न खर्च में।';

  @override
  String get transferDeleteTitle => 'यह ट्रांसफ़र मिटाएँ?';

  @override
  String get statementTitle => 'बैंक स्टेटमेंट';

  @override
  String get statementImport => 'बैंक स्टेटमेंट इंपोर्ट करें';

  @override
  String get statementImportDetail =>
      'आपके बैंक की फ़ाइल से भुगतान जोड़ता है: CSV, OFX, QIF, CAMT या MT940';

  @override
  String get statementEmpty =>
      'कोई भुगतान नहीं मिला। अपने बैंक की CSV, OFX, QIF, CAMT या MT940 फ़ाइल चुनें।';

  @override
  String get statementNothing => 'इन कॉलम से कोई भुगतान नहीं मिला';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नए भुगतान',
      zero: 'कोई नया भुगतान नहीं',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भुगतान Vaelo में पहले से हैं और छोड़ दिए जाएँगे।',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भुगतान जोड़े गए',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'फ़ाइल के कॉलम';

  @override
  String statementColumn(String number) {
    return 'कॉलम $number';
  }

  @override
  String get statementOrder => 'तारीख का क्रम';

  @override
  String get statementDayFirst => 'पहले दिन, फिर महीना';

  @override
  String get statementMonthFirst => 'पहले महीना, फिर दिन';

  @override
  String get statementIncome => 'आय के लिए अलग कॉलम';

  @override
  String get statementPlus => 'बिना माइनस वाली रकमें';

  @override
  String get subsTitle => 'सदस्यताएँ';

  @override
  String get subsNew => 'नई सदस्यता';

  @override
  String get subsEdit => 'सदस्यता बदलें';

  @override
  String get subsPerMonth => 'हर महीने';

  @override
  String get subsPerYear => 'हर साल';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सक्रिय सदस्यताएँ',
      one: '$count सक्रिय सदस्यता',
      zero: 'कोई सक्रिय सदस्यता नहीं',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'अगला: $name, $day';
  }

  @override
  String get subsUpcoming => 'जल्द आने वाले';

  @override
  String get subsPaused => 'रुकी हुई';

  @override
  String get subsOver => 'समाप्त';

  @override
  String subsInstalment(String number, String total) {
    return '$total में से $number';
  }

  @override
  String get subsEmptyTitle => 'अभी कुछ रिन्यू नहीं होता';

  @override
  String get subsEmptyMessage =>
      'जो नियमित रूप से भरते हैं, उसे जोड़ें। हर रिन्यू अपने दिन पर एक खर्च के रूप में दर्ज होता है।';

  @override
  String get subsFieldName => 'नाम';

  @override
  String get subsFieldNameHint => 'जैसे म्यूज़िक स्ट्रीमिंग';

  @override
  String get subsFieldCycle => 'भुगतान का अंतराल';

  @override
  String get subsWeekly => 'साप्ताहिक';

  @override
  String get subsMonthly => 'मासिक';

  @override
  String get subsQuarterly => 'तिमाही';

  @override
  String get subsYearly => 'सालाना';

  @override
  String get subsPerWeekShort => '/ हफ़्ता';

  @override
  String get subsPerMonthShort => '/ महीना';

  @override
  String get subsPerQuarterShort => '/ तिमाही';

  @override
  String get subsPerYearShort => '/ साल';

  @override
  String get subsFieldStart => 'पहला भुगतान';

  @override
  String get subsFieldStartDetail => 'आज से पहले के रिन्यू दर्ज नहीं होते';

  @override
  String get subsFieldNote => 'नोट';

  @override
  String get subsFieldNoteHint => 'प्लान, खाता या रद्द करने का तरीका';

  @override
  String get subsReminderDay => 'उसी दिन';

  @override
  String get subsPause => 'रोकें';

  @override
  String get subsResume => 'फिर शुरू करें';

  @override
  String get subsPausedToast => 'रोक दी गई। फिर शुरू करने तक कोई रिन्यू नहीं होगा।';

  @override
  String get subsResumedToast => 'फिर शुरू हुई';

  @override
  String get subsDeleteTitle => 'यह सदस्यता मिटाएँ?';

  @override
  String get subsDeleteMessage => 'पहले से दर्ज भुगतान इतिहास में बने रहेंगे।';

  @override
  String subsRenews(String day) {
    return 'रिन्यू: $day';
  }

  @override
  String get subsBookedOnce => 'रिन्यू अपने आप खर्च में जुड़ते हैं, ठीक एक बार।';

  @override
  String get subsIncome => 'नियमित आय';

  @override
  String get subsIncomeNew => 'नई नियमित आय';

  @override
  String get subsIncomeEdit => 'नियमित आय बदलें';

  @override
  String subsIncomeNext(String day) {
    return 'अगला भुगतान: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'यह नियमित आय मिटाएँ?';

  @override
  String get calendarTitle => 'कैलेंडर';

  @override
  String get calendarMonth => 'महीना';

  @override
  String get calendarWeek => 'हफ़्ता';

  @override
  String get calendarDay => 'दिन';

  @override
  String get calendarPreviousDay => 'पिछला दिन';

  @override
  String get calendarNextDay => 'अगला दिन';

  @override
  String get calendarNewEvent => 'नया कार्यक्रम';

  @override
  String get calendarEditEvent => 'कार्यक्रम बदलें';

  @override
  String get calendarToday => 'आज पर जाएँ';

  @override
  String get calendarEvents => 'कार्यक्रम';

  @override
  String get calendarFilterTasks => 'काम';

  @override
  String get calendarFilterHabits => 'आदतें';

  @override
  String get calendarFilterGoals => 'लक्ष्य';

  @override
  String get calendarFilterMoney => 'रिन्यू';

  @override
  String get calendarNothing => 'कुछ तय नहीं';

  @override
  String get calendarNothingMessage => 'एक खाली दिन। इसका आनंद लें या इसे भर दें।';

  @override
  String get calendarUpcoming => 'आगामी कार्यक्रम';

  @override
  String get calendarNoUpcoming => 'अगले 60 दिनों में कोई कार्यक्रम नहीं।';

  @override
  String get calendarFieldTitle => 'शीर्षक';

  @override
  String get calendarFieldTitleHint => 'क्या हो रहा है?';

  @override
  String get calendarFieldAllDay => 'पूरा दिन';

  @override
  String get calendarFieldStarts => 'शुरू';

  @override
  String get calendarFieldEnds => 'खत्म';

  @override
  String get calendarFieldLocation => 'जगह';

  @override
  String get calendarFieldLocationHint => 'कहाँ?';

  @override
  String get calendarFieldNotes => 'नोट्स';

  @override
  String get calendarFieldNotesHint => 'याद रखने लायक बात';

  @override
  String get calendarEndInvalid => 'खत्म होने का समय शुरू से पहले है';

  @override
  String get calendarDeleteTitle => 'यह कार्यक्रम मिटाएँ?';

  @override
  String get calendarDeleteMessage => 'कार्यक्रम और उसका रिमाइंडर हट जाएगा।';

  @override
  String get calendarGoalDue => 'लक्ष्य की तारीख';

  @override
  String calendarMilestoneDue(String goal) {
    return '$goal का पड़ाव';
  }

  @override
  String get calendarHabitDone => 'पूरी हुई';

  @override
  String get calendarRenewal => 'सदस्यता रिन्यू';

  @override
  String get calendarPreviousWeek => 'पिछला हफ़्ता';

  @override
  String get calendarNextWeek => 'अगला हफ़्ता';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '$count आइटम',
      zero: 'कुछ तय नहीं',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return '$day तक';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'केवल $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day और उसके बाद';
  }

  @override
  String get calendarDeleteAll => 'सभी तारीखें';

  @override
  String get calendarFieldUntil => 'कब तक दोहराएँ';

  @override
  String get calendarSaveTitle => 'क्या बदलना है?';

  @override
  String get focusTitle => 'फ़ोकस';

  @override
  String get focusToday => 'आज का फ़ोकस';

  @override
  String focusGoalOf(String goal) {
    return 'लक्ष्य $goal';
  }

  @override
  String get focusStart => 'फ़ोकस शुरू करें';

  @override
  String get focusPhaseFocus => 'फ़ोकस';

  @override
  String get focusPhaseShortBreak => 'छोटा ब्रेक';

  @override
  String get focusPhaseLongBreak => 'लंबा ब्रेक';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'राउंड $round / $rounds';
  }

  @override
  String get focusPause => 'रोकें';

  @override
  String get focusResume => 'जारी रखें';

  @override
  String get focusFinish => 'अभी खत्म करें';

  @override
  String get focusSkipBreak => 'ब्रेक छोड़ें';

  @override
  String get focusFinishTitle => 'यह सत्र खत्म करें?';

  @override
  String focusFinishMessage(String minutes) {
    return 'अब तक का फ़ोकस समय, $minutes, सेव रहेगा।';
  }

  @override
  String get focusFinishShortMessage => 'एक मिनट भी नहीं हुआ, इसलिए कुछ दर्ज नहीं होगा।';

  @override
  String get focusPausedState => 'रुका हुआ';

  @override
  String get focusReturn => 'सत्र खोलें';

  @override
  String focusEndsAt(String time) {
    return '$time पर खत्म';
  }

  @override
  String focusSince(String time) {
    return '$time से';
  }

  @override
  String get focusPlanTitle => 'लय';

  @override
  String get focusPlanEdit => 'लय बदलें';

  @override
  String get focusFieldLength => 'फ़ोकस';

  @override
  String get focusFieldShortBreak => 'छोटा ब्रेक';

  @override
  String get focusFieldLongBreak => 'लंबा ब्रेक';

  @override
  String get focusFieldRounds => 'लंबे ब्रेक से पहले के राउंड';

  @override
  String get focusFieldGoal => 'रोज़ का लक्ष्य';

  @override
  String get focusOpenEnded => 'स्टॉपवॉच';

  @override
  String get focusOpenEndedDetail => 'आपके पूरा करने तक गिनती है';

  @override
  String get focusPresets => 'आपकी लय';

  @override
  String get focusPresetName => 'यह लय इस नाम से सहेजें…';

  @override
  String get focusAutoStart => 'अपने आप आगे बढ़ें';

  @override
  String get focusAutoStartDetail =>
      'Vaelo खुला रहने पर ब्रेक और राउंड बिना छुए एक के बाद एक चलते हैं';

  @override
  String get focusKeepAwake => 'स्क्रीन चालू रखें';

  @override
  String get focusKeepAwakeDetail => 'जब तक टाइमर स्क्रीन पर चल रहा हो';

  @override
  String get focusTask => 'इस पर काम';

  @override
  String get focusTaskNone => 'कुछ खास नहीं';

  @override
  String get focusTaskPick => 'किस पर काम करना है?';

  @override
  String get focusDoneTitle => 'बहुत बढ़िया';

  @override
  String focusDoneMessage(String time) {
    return '$time का पूरा ध्यान।';
  }

  @override
  String get focusBreakDoneTitle => 'ताज़गी मिली?';

  @override
  String get focusBreakDoneMessage => 'ब्रेक खत्म हुआ। जब मन हो, शुरू करें।';

  @override
  String get focusStartShortBreak => 'छोटा ब्रेक शुरू करें';

  @override
  String get focusStartLongBreak => 'लंबा ब्रेक शुरू करें';

  @override
  String get focusStartNext => 'अगला राउंड शुरू करें';

  @override
  String get focusLeave => 'अभी के लिए बस';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'इस हफ़्ते';

  @override
  String get focusGoalLine => 'लक्ष्य';

  @override
  String get focusHistory => 'सत्रों का इतिहास';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सत्र',
      one: '$count सत्र',
      zero: 'कोई सत्र नहीं',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'सत्र जोड़ें';

  @override
  String get focusSessionEdit => 'सत्र बदलें';

  @override
  String get focusSessionLength => 'फ़ोकस का समय';

  @override
  String get focusSessionAhead => 'यह सत्र भविष्य में ख़त्म होगा';

  @override
  String get focusAverage => 'हर सक्रिय दिन का औसत';

  @override
  String get focusBestDay => 'सबसे अच्छा दिन';

  @override
  String get focusSessionFull => 'पूरा हुआ';

  @override
  String get focusSessionPart => 'पहले खत्म हुआ';

  @override
  String get focusDeleteTitle => 'यह सत्र मिटाएँ?';

  @override
  String get focusDeleteMessage => 'इसका समय और XP हट जाएगा।';

  @override
  String get focusEmptyTitle => 'सोचने की जगह';

  @override
  String get focusEmptyMessage => 'एक चीज़ चुनें, टाइमर चलाएँ और बाकी को रुकने दें।';

  @override
  String get focusExactTitle => 'टाइमर को समय पर बजने दें';

  @override
  String get focusExactMessage =>
      'सटीक अलार्म की अनुमति न हो तो Android खत्म होने का संकेत देर से दे सकता है।';

  @override
  String get focusExactAllow => 'अनुमति दें';

  @override
  String get focusMinimize => 'छोटा करें';

  @override
  String get journalTitle => 'डायरी';

  @override
  String get journalToday => 'आज का दिन कैसा रहा?';

  @override
  String get journalWrite => 'आज की डायरी लिखें';

  @override
  String get journalContinue => 'आज की डायरी जारी रखें';

  @override
  String get journalSearch => 'अपनी डायरी में खोजें';

  @override
  String get journalMoodQuestion => 'कैसा महसूस हो रहा है?';

  @override
  String get journalMoodRough => 'मुश्किल';

  @override
  String get journalMoodLow => 'उदास';

  @override
  String get journalMoodSteady => 'ठीक';

  @override
  String get journalMoodGood => 'अच्छा';

  @override
  String get journalMoodRadiant => 'शानदार';

  @override
  String get journalHighlight => 'दिन का सबसे अच्छा पल';

  @override
  String get journalHighlightHint => 'छोटी बात भी गिनी जाती है';

  @override
  String get journalRating => 'कुल मिलाकर दिन कैसा रहा?';

  @override
  String journalRatingValue(String rating) {
    return '10 में से $rating';
  }

  @override
  String get journalQuestions => 'तीन सवाल';

  @override
  String get journalOwnQuestions => 'आपके अपने सवाल';

  @override
  String get journalOwnIntro => 'डायरी इन्हें हर दिन पूछती है।';

  @override
  String get journalQuestionNew => 'नया सवाल';

  @override
  String get journalQuestionEdit => 'सवाल बदलें';

  @override
  String get journalQuestionHint => 'जैसे: मुझे किस बात पर हँसी आई?';

  @override
  String get journalQuestionDrop => 'पूछना बंद करें';

  @override
  String get journalQuestionsAside => 'अब नहीं पूछे जाते';

  @override
  String get journalQuestionAgain => 'फिर से पूछें';

  @override
  String get journalVaeloQuestions => 'Vaelo के सवाल';

  @override
  String get journalVaeloQuestionsDetail => 'हर दिन तीन, हमेशा अलग';

  @override
  String get journalAnswerHint => 'आपका जवाब';

  @override
  String get journalReflection => 'मन में और कुछ है?';

  @override
  String get journalReflectionHint => 'खुलकर लिखें। यह आपके डिवाइस पर ही रहता है।';

  @override
  String get journalPromptGrateful => 'आज आप किस बात के लिए आभारी हैं?';

  @override
  String get journalPromptLearned => 'आज क्या सीखा?';

  @override
  String get journalPromptProud => 'आज किस बात पर गर्व है?';

  @override
  String get journalPromptChallenge => 'क्या मुश्किल था, और उसे कैसे सँभाला?';

  @override
  String get journalPromptEnergy => 'किससे ऊर्जा मिली, और किसने ले ली?';

  @override
  String get journalPromptKindness => 'किसने आपका भला किया, या आपने किसकी मदद की?';

  @override
  String get journalPromptDifferently => 'अगली बार क्या अलग करना है?';

  @override
  String get journalPromptLookingForward => 'किस बात का इंतज़ार है?';

  @override
  String get journalPromptLetGo => 'आज रात क्या छोड़ा जा सकता है?';

  @override
  String get journalEmptyTitle => 'आपकी कहानी यहाँ से शुरू होती है';

  @override
  String get journalEmptyMessage =>
      'रोज़ कुछ सच्ची पंक्तियाँ। एन्क्रिप्टेड, और सिर्फ़ इसी डिवाइस पर।';

  @override
  String get journalEntries => 'पन्ने';

  @override
  String get journalMonthEmpty => 'इस महीने कोई पन्ना नहीं।';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: 'लगातार $days दिन');
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'यह पन्ना मिटाएँ?';

  @override
  String get journalNoWords => 'सिर्फ़ मूड';

  @override
  String get journalPrivate => 'निजी। इस डिवाइस से कभी बाहर नहीं जाता।';

  @override
  String get journalFuture => 'यह दिन अभी नहीं आया है।';

  @override
  String get reviewTitle => 'हफ़्ते की समीक्षा';

  @override
  String get reviewScore => 'हफ़्ते का स्कोर';

  @override
  String reviewScoreUp(String points) {
    return 'पिछले हफ़्ते से $points अंक ज़्यादा';
  }

  @override
  String reviewScoreDown(String points) {
    return 'पिछले हफ़्ते से $points अंक कम';
  }

  @override
  String get reviewScoreSame => 'पिछले हफ़्ते जितना ही';

  @override
  String get reviewScoreNone =>
      'अभी डेटा कम है। योजना बनाने, दर्ज करने या फ़ोकस करने पर स्कोर दिखेगा।';

  @override
  String get reviewCompleted => 'पूरे हुए';

  @override
  String get reviewPostponed => 'टाले गए';

  @override
  String get reviewHabitRate => 'निभाई आदतें';

  @override
  String get reviewFocusTime => 'फ़ोकस समय';

  @override
  String get reviewCompletedTasks => 'जो पूरा हुआ';

  @override
  String get reviewPostponedTasks => 'जो आगे बढ़ाया गया';

  @override
  String get reviewNoCompleted => 'इस हफ़्ते कोई काम पूरा नहीं हुआ।';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'और $count बाकी');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'आदतें';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$expected में से $done';
  }

  @override
  String get reviewGoals => 'आगे बढ़ते लक्ष्य';

  @override
  String reviewGoalChange(String before, String after) {
    return '$before से $after';
  }

  @override
  String get reviewNoGoals => 'इस हफ़्ते कोई लक्ष्य आगे नहीं बढ़ा।';

  @override
  String get reviewMoney => 'पैसा';

  @override
  String get reviewMoneyNet => 'बचत';

  @override
  String get reviewMood => 'औसत मूड';

  @override
  String get reviewNotes => 'आपके नोट्स';

  @override
  String get reviewWins => 'क्या अच्छा रहा?';

  @override
  String get reviewWinsHint => 'छोटी-बड़ी जीत';

  @override
  String get reviewLessons => 'आप साथ क्या ले जाएँगे?';

  @override
  String get reviewLessonsHint => 'कुछ जो रखना, बदलना या छोड़ना है';

  @override
  String get reviewIntentions => 'इस हफ़्ते के इरादे';

  @override
  String get reviewNextIntentions => 'अगले हफ़्ते के लिए तय करें';

  @override
  String get reviewIntentionHint => 'एक बात जो मायने रखती है';

  @override
  String get reviewIntentionRemove => 'इरादा हटाएँ';

  @override
  String get reviewIntention => 'इरादा';

  @override
  String get reviewNoIntentions => 'इस हफ़्ते के लिए कुछ तय नहीं है।';

  @override
  String get achTitle => 'उपलब्धियाँ';

  @override
  String achLevel(String level) {
    return 'स्तर $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return 'स्तर $level तक $xp XP';
  }

  @override
  String get achBadges => 'बैज';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$total में से $unlocked';
  }

  @override
  String get achGroupTasks => 'काम पूरे करना';

  @override
  String get achGroupHabits => 'आदतें';

  @override
  String get achGroupFocus => 'फ़ोकस';

  @override
  String get achGroupGoals => 'लक्ष्य';

  @override
  String get achGroupReflection => 'आत्मचिंतन';

  @override
  String get achGroupConsistency => 'निरंतरता';

  @override
  String achProgress(String value, String target) {
    return '$target में से $value';
  }

  @override
  String achUnlockedOn(String day) {
    return 'मिला: $day';
  }

  @override
  String get achLocked => 'अभी नहीं मिला';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'रंगों की दुनिया';

  @override
  String get achRewardsMessage => 'नए स्तर पूरे ऐप के लिए नए रंग खोलते हैं।';

  @override
  String achRewardLocked(String level) {
    return 'स्तर $level पर खुलेगा';
  }

  @override
  String get achRewardApplied => 'चालू है';

  @override
  String get achHistory => 'XP का इतिहास';

  @override
  String get achHistoryEmpty => 'कुछ भी पूरा करते ही XP यहाँ दिखेगा।';

  @override
  String get achXpWeek => 'पिछले 7 दिनों का XP';

  @override
  String get achSourceTask => 'काम पूरा हुआ';

  @override
  String get achSourceHabit => 'आदत निभाई';

  @override
  String get achSourceFocus => 'फ़ोकस सत्र';

  @override
  String get achSourceGoal => 'लक्ष्य हासिल';

  @override
  String get achSourceMilestone => 'पड़ाव हासिल';

  @override
  String get achSourceJournal => 'डायरी का पन्ना';

  @override
  String get achSourceReview => 'हफ़्ते की समीक्षा';

  @override
  String get achSourceAchievement => 'बैज मिला';

  @override
  String get achUnlockedTitle => 'बैज मिला';

  @override
  String achLevelUpTitle(String level) {
    return 'स्तर $level';
  }

  @override
  String get achLevelUpMessage => 'आपकी लगातार मेहनत दिख रही है।';

  @override
  String achLevelUpReward(String name) {
    return '$name अब रंगों की दुनिया में उपलब्ध है।';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बैज मिले',
      one: '$count बैज मिला',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'आपने खूब मेहनत की है। सभी बैज उपलब्धियों में देखें।';

  @override
  String get achContinue => 'जारी रखें';

  @override
  String get achView => 'सभी देखें';

  @override
  String get auraDawn => 'भोर';

  @override
  String get auraTide => 'ज्वार';

  @override
  String get auraPolar => 'ध्रुवीय';

  @override
  String get auraRosewood => 'शीशम';

  @override
  String get auraMeadow => 'घास का मैदान';

  @override
  String get auraTwilight => 'साँझ';

  @override
  String get auraSolar => 'सूर्य';

  @override
  String get badgeFirstStep => 'पहला कदम';

  @override
  String get badgeFirstStepInfo => 'अपना पहला काम पूरा करें';

  @override
  String get badgeSteadyHands => 'सधे हाथ';

  @override
  String get badgeSteadyHandsInfo => '25 काम पूरे करें';

  @override
  String get badgeCentury => 'शतक';

  @override
  String get badgeCenturyInfo => '100 काम पूरे करें';

  @override
  String get badgeUnstoppable => 'अजेय';

  @override
  String get badgeUnstoppableInfo => '500 काम पूरे करें';

  @override
  String get badgeEyeOnTheBall => 'लक्ष्य पर नज़र';

  @override
  String get badgeEyeOnTheBallInfo => 'ज़्यादा प्राथमिकता वाले 20 काम पूरे करें';

  @override
  String get badgeThreeInARow => 'लगातार तीन';

  @override
  String get badgeThreeInARowInfo => 'लगातार 3 दिन कोई काम पूरा करें';

  @override
  String get badgeWeekOfWins => 'जीत का हफ़्ता';

  @override
  String get badgeWeekOfWinsInfo => 'लगातार 7 दिन कोई काम पूरा करें';

  @override
  String get badgeMonthOfWins => 'जीत का महीना';

  @override
  String get badgeMonthOfWinsInfo => 'लगातार 30 दिन कोई काम पूरा करें';

  @override
  String get badgeSeedPlanted => 'बीज बोया';

  @override
  String get badgeSeedPlantedInfo => 'पहली बार किसी आदत को पूरा करें';

  @override
  String get badgeWeekStreak => 'लय';

  @override
  String get badgeWeekStreakInfo => 'किसी आदत का सिलसिला 7 तक पहुँचाएँ';

  @override
  String get badgeTakingRoot => 'जड़ पकड़ना';

  @override
  String get badgeTakingRootInfo => 'किसी आदत का सिलसिला 21 तक पहुँचाएँ';

  @override
  String get badgeSecondNature => 'दूसरा स्वभाव';

  @override
  String get badgeSecondNatureInfo => 'किसी आदत का सिलसिला 66 तक पहुँचाएँ';

  @override
  String get badgeHundredCheckIns => 'सौ बार';

  @override
  String get badgeHundredCheckInsInfo => 'आदतें 100 बार पूरी करें';

  @override
  String get badgeDeepBreath => 'गहरी साँस';

  @override
  String get badgeDeepBreathInfo => 'अपना पहला फ़ोकस सत्र पूरा करें';

  @override
  String get badgeInTheZone => 'पूरी तरह मग्न';

  @override
  String get badgeInTheZoneInfo => 'एक दिन में 2 घंटे फ़ोकस करें';

  @override
  String get badgeTenHours => 'दस घंटे की गहराई';

  @override
  String get badgeTenHoursInfo => 'कुल 10 घंटे फ़ोकस करें';

  @override
  String get badgeFiftyHours => 'शांति में माहिर';

  @override
  String get badgeFiftyHoursInfo => 'कुल 50 घंटे फ़ोकस करें';

  @override
  String get badgeFirstMilestone => 'नक्शे पर';

  @override
  String get badgeFirstMilestoneInfo => 'अपने पहले पड़ाव तक पहुँचें';

  @override
  String get badgeSummit => 'शिखर';

  @override
  String get badgeSummitInfo => 'एक लक्ष्य पूरा करें';

  @override
  String get badgeMountainRange => 'पर्वतमाला';

  @override
  String get badgeMountainRangeInfo => '5 लक्ष्य पूरे करें';

  @override
  String get badgeDearDiary => 'प्यारी डायरी';

  @override
  String get badgeDearDiaryInfo => 'डायरी का पहला पन्ना लिखें';

  @override
  String get badgeHonestWeek => 'सच्चा हफ़्ता';

  @override
  String get badgeHonestWeekInfo => 'लगातार 7 दिन डायरी लिखें';

  @override
  String get badgePenInHand => 'कलम हाथ में';

  @override
  String get badgePenInHandInfo => '25 नोट लिखें';

  @override
  String get badgeLookingBack => 'पीछे मुड़कर देखना';

  @override
  String get badgeLookingBackInfo => 'हफ़्ते की पहली समीक्षा लिखें';

  @override
  String get badgeFourSundays => 'चार रविवार';

  @override
  String get badgeFourSundaysInfo => 'हफ़्ते की 4 समीक्षाएँ लिखें';

  @override
  String get badgeLevelFive => 'उभरता सूरज';

  @override
  String get badgeLevelFiveInfo => 'स्तर 5 तक पहुँचें';

  @override
  String get badgeLevelTen => 'भरी दोपहर';

  @override
  String get badgeLevelTenInfo => 'स्तर 10 तक पहुँचें';

  @override
  String get badgeSaveTheDate => 'तारीख पक्की';

  @override
  String get badgeSaveTheDateInfo => 'कैलेंडर में अपना पहला कार्यक्रम जोड़ें';

  @override
  String get badgeWellPlanned => 'बढ़िया योजना';

  @override
  String get badgeWellPlannedInfo => 'कैलेंडर में 25 कार्यक्रम जोड़ें';

  @override
  String get badgeEveryCoin => 'हर पैसा मायने रखता है';

  @override
  String get badgeEveryCoinInfo => 'अपनी पहली आय या खर्च लिखें';

  @override
  String get badgeClearView => 'साफ़ तस्वीर';

  @override
  String get badgeClearViewInfo => '30 अलग-अलग दिन आय या खर्च लिखें';

  @override
  String get badgeInThePlus => 'बचत में';

  @override
  String get badgeInThePlusInfo => 'ऐसा महीना पूरा करें जिसमें आय खर्च से ज़्यादा हो';

  @override
  String get timelineTitle => 'जीवन रेखा';

  @override
  String get timelineTasks => 'काम';

  @override
  String get timelineHabits => 'आदतें';

  @override
  String get timelineGoals => 'लक्ष्य';

  @override
  String get timelineFocus => 'फ़ोकस';

  @override
  String get timelineJournal => 'डायरी';

  @override
  String get timelineNotes => 'नोट्स';

  @override
  String get timelineMoney => 'पैसा';

  @override
  String get timelineBadges => 'बैज';

  @override
  String get timelineTaskDone => 'एक काम पूरा हुआ';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'सिलसिला $days तक पहुँचा',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'एक पड़ाव हासिल हुआ';

  @override
  String get timelineGoal => 'एक लक्ष्य पूरा हुआ';

  @override
  String timelineFocused(String time) {
    return '$time का फ़ोकस';
  }

  @override
  String get timelineJournalWritten => 'डायरी लिखी';

  @override
  String get timelineNoteWritten => 'एक नोट लिखा';

  @override
  String get timelineEvent => 'कार्यक्रम';

  @override
  String get timelineReview => 'एक हफ़्ते पर नज़र डाली';

  @override
  String timelineMoneyIn(String amount) {
    return '$amount मिले';
  }

  @override
  String timelineMoneyOut(String amount) {
    return '$amount खर्च हुए';
  }

  @override
  String get timelineBadge => 'एक बैज मिला';

  @override
  String get timelineEmptyTitle => 'आपकी रेखा आज से शुरू होती है';

  @override
  String get timelineEmptyMessage => 'पूरे हुए काम, सिलसिले, नोट्स और पड़ाव यहाँ जमा होते हैं।';

  @override
  String get timelineAllTime => 'पूरा समय';

  @override
  String get statsTitle => 'आँकड़े';

  @override
  String get statsDay => 'दिन';

  @override
  String get statsWeek => 'हफ़्ता';

  @override
  String get statsMonth => 'महीना';

  @override
  String get statsYear => 'साल';

  @override
  String statsYearTitle(String year) {
    return 'आपका $year';
  }

  @override
  String get statsYearBest => 'सबसे अच्छा महीना';

  @override
  String get statsYearHabit => 'सबसे ज़्यादा निभाई आदत';

  @override
  String get statsScore => 'उत्पादकता स्कोर';

  @override
  String get statsScoreInfo => 'स्कोर कैसे बनता है';

  @override
  String get statsScoreExplain =>
      'स्कोर में पूरे हुए काम (40), निभाई आदतें (30), लक्ष्य के मुकाबले फ़ोकस (20) और डायरी वाले दिन (10) गिने जाते हैं। जो इस्तेमाल नहीं होता, वह गिना नहीं जाता, इसलिए वह स्कोर कभी नहीं घटाता।';

  @override
  String get statsNoData => 'इस अवधि में कुछ दर्ज नहीं है';

  @override
  String get statsNoDataMessage => 'कोई काम तय करें, कोई आदत निभाएँ या थोड़ी देर फ़ोकस करें।';

  @override
  String get statsGrowth => 'समय के साथ विकास';

  @override
  String get statsTasks => 'काम';

  @override
  String get statsTaskRate => 'पूरा होने की दर';

  @override
  String get statsTasksDone => 'हर दिन पूरे हुए';

  @override
  String get statsTasksDoneMonth => 'हर महीने पूरे हुए';

  @override
  String statsDoneOf(String done, String total) {
    return '$total में से $done पूरे';
  }

  @override
  String get statsHabits => 'आदतें';

  @override
  String get statsHabitRate => 'सफलता दर';

  @override
  String statsHabitDone(String done, String expected) {
    return '$expected में से $done निभाईं';
  }

  @override
  String get statsFocus => 'फ़ोकस';

  @override
  String get statsFocusPerDay => 'हर दिन का फ़ोकस';

  @override
  String get statsFocusPerMonth => 'हर महीने का फ़ोकस';

  @override
  String get statsGoals => 'लक्ष्यों की प्रगति';

  @override
  String get statsMoney => 'पैसा';

  @override
  String get statsMoneyPerDay => 'हर दिन का खर्च';

  @override
  String get statsMood => 'मूड';

  @override
  String get statsPrevious => 'पिछली अवधि';

  @override
  String get statsNext => 'अगली अवधि';

  @override
  String statsPoints(String points) {
    return '$points अंक';
  }

  @override
  String statsVersusUp(String points) {
    return 'पिछली अवधि से +$points';
  }

  @override
  String statsVersusDown(String points) {
    return 'पिछली अवधि से −$points';
  }

  @override
  String get statsVersusSame => 'पिछली अवधि जितना ही';

  @override
  String get dashMorning => 'सुप्रभात';

  @override
  String get dashAfternoon => 'नमस्ते';

  @override
  String get dashEvening => 'शुभ संध्या';

  @override
  String get dashNight => 'शुभ रात्रि';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'आज का काम पूरा';

  @override
  String get dashNothingPlanned => 'अभी कुछ तय नहीं';

  @override
  String get dashClear => 'आज का सब पूरा';

  @override
  String get dashArcLabel => 'आज की प्रगति';

  @override
  String get dashAgenda => 'आगे क्या है';

  @override
  String get dashAgendaEmpty => 'आपका दिन खाली है। जो सबसे ज़रूरी है, उसे जोड़ें।';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ज़रूरी काम',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'जल्द आने वाले';

  @override
  String get dashOverdue => 'समय बीता';

  @override
  String get dashOverdueMove => 'सब आज पर लाएँ';

  @override
  String get dashOverdueMoved => 'आज पर लाया गया';

  @override
  String get dashHabits => 'आदतें';

  @override
  String dashHabitsCount(String done, String total) {
    return '$total में से $done';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'कल $count आदतें छूट गईं',
      one: 'कल $count आदत छूट गई',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'एक छोटी आदत से शुरू करें।';

  @override
  String get dashGoals => 'लक्ष्य';

  @override
  String get dashGoalsEmpty => 'आप क्या हासिल करना चाहेंगे?';

  @override
  String get dashFocus => 'आज का फ़ोकस';

  @override
  String get dashFocusStart => 'शुरू करें';

  @override
  String get dashMoney => 'इस महीने का पैसा';

  @override
  String dashMoneySpent(String month) {
    return '$month का खर्च';
  }

  @override
  String dashMoneyEmpty(String month) {
    return '$month का पहला खर्च दर्ज करें।';
  }

  @override
  String get dashMood => 'आप कैसे हैं?';

  @override
  String get dashReviewReady => 'हफ़्ते की समीक्षा तैयार है';

  @override
  String get dashReviewReadyMessage => 'देखें हफ़्ता कैसा रहा और अगले की तैयारी करें।';

  @override
  String get dashIntentions => 'इस हफ़्ते के इरादे';

  @override
  String get dashIntentionsEmpty => 'चुनें कि इस हफ़्ते क्या मायने रखता है।';

  @override
  String get dashSpark => 'आज का विचार';

  @override
  String get dashMemories => 'आज के दिन';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count महीने पहले',
      one: '1 महीना पहले',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count साल पहले',
      one: '1 साल पहले',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'आज का पेज बदलें';

  @override
  String get dashCustomizeMessage => 'क्रम बदलने के लिए खींचें। जो नहीं चाहिए, उसे बंद करें।';

  @override
  String get dashQuickTask => 'काम';

  @override
  String get dashQuickHabit => 'आदत';

  @override
  String get dashQuickGoal => 'लक्ष्य';

  @override
  String get dashQuickNote => 'नोट';

  @override
  String get dashQuickExpense => 'खर्च';

  @override
  String get dashQuickIncome => 'आय';

  @override
  String get dashQuickEvent => 'कार्यक्रम';

  @override
  String get dashQuickFocus => 'फ़ोकस';

  @override
  String get dashQuickJournal => 'डायरी';

  @override
  String get dashCreateTitle => 'आपके मन में क्या है?';

  @override
  String get shareTitle => 'इसे क्या बनाना है?';

  @override
  String get shareUnknown => 'Vaelo यह फ़ाइल नहीं खोल सकता।';

  @override
  String get spark1 => 'पूरा किया एक काम, शुरू किए पाँच कामों से बेहतर है।';

  @override
  String get spark2 => 'रोज़ के छोटे कदम ही लंबी दूरी बनते हैं।';

  @override
  String get spark3 => 'तैयार महसूस होने से पहले ही शुरू करें।';

  @override
  String get spark4 => 'आराम काम का हिस्सा है, उससे छुट्टी नहीं।';

  @override
  String get spark5 => 'मुश्किल काम तब करें जब दिन अभी नया हो।';

  @override
  String get spark6 => 'जो बार-बार किया जाता है, वही पहचान बनता है।';

  @override
  String get spark7 => 'दिन में किस्मत के लिए थोड़ी जगह छोड़ें।';

  @override
  String get spark8 => 'प्रगति को साथ पसंद है। नई आदत को किसी पुरानी आदत से जोड़ें।';

  @override
  String get spark9 => 'साफ़ योजना भी एक तरह का सुकून है।';

  @override
  String get spark10 => 'सब कुछ नहीं करना है। बस अगला काम करना है।';

  @override
  String get spark11 => 'ध्यान सबसे दुर्लभ उपहार है। इसे एक ही चीज़ को दें।';

  @override
  String get spark12 => 'बीता कल एक सबक है, सज़ा नहीं।';

  @override
  String get spark13 => 'इसे शुरू करना आसान और छोड़ना मुश्किल बनाएँ।';

  @override
  String get spark14 => 'एक बार ना कहें, और किसी बेहतर चीज़ को हाँ कहें।';

  @override
  String get spark15 => 'धीमा सहज होता है, और सहज मंज़िल तक पहुँचता है।';

  @override
  String get spark16 => 'आम दिनों का जश्न मनाएँ। बाकी दिन उन्हीं पर टिके हैं।';

  @override
  String get spark17 => 'अगर दो मिनट लगते हैं, तो वे दो मिनट अभी दें।';

  @override
  String get spark18 => 'सूरज चुपचाप उगता है। अच्छा काम भी।';

  @override
  String get spark19 => 'दिन पूरा करें और उसे जाने दें।';

  @override
  String get spark20 => 'जिज्ञासा आपको दबाव से आगे ले जाएगी।';

  @override
  String get spark21 => 'लिख लें, और मन उसे छोड़ सकेगा।';

  @override
  String get hubTitle => 'स्पेस';

  @override
  String get hubPlan => 'योजना';

  @override
  String get hubReflect => 'चिंतन';

  @override
  String get hubGrow => 'विकास';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आज $count कार्यक्रम',
      one: 'आज $count कार्यक्रम',
      zero: 'आज कोई कार्यक्रम नहीं',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सक्रिय लक्ष्य',
      one: '$count सक्रिय लक्ष्य',
      zero: 'कोई सक्रिय लक्ष्य नहीं',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नोट',
      one: '$count नोट',
      zero: 'अभी कोई नोट नहीं',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return 'इस महीने $amount खर्च';
  }

  @override
  String hubFocus(String time) {
    return 'आज $time';
  }

  @override
  String get hubFocusRunning => 'सत्र चालू है';

  @override
  String get hubJournalToday => 'आज लिखा गया';

  @override
  String get hubJournalOpen => 'आज कुछ नहीं लिखा';

  @override
  String hubReview(String day) {
    return '$day का हफ़्ता';
  }

  @override
  String hubAchievements(String level) {
    return 'स्तर $level';
  }

  @override
  String hubTimelineSince(String date) {
    return '$date से';
  }

  @override
  String get hubStatistics => 'रिपोर्ट और विकास';

  @override
  String get hubSettings => 'रूप, रिमाइंडर, बैकअप';

  @override
  String get settingsTitle => 'सेटिंग';

  @override
  String get settingsName => 'आपका नाम';

  @override
  String get settingsNameHint => 'Vaelo आपको इसी नाम से बुलाएगा';

  @override
  String get settingsNameNone => 'तय नहीं';

  @override
  String get settingsAppearance => 'रूप';

  @override
  String get settingsThemeSystem => 'सिस्टम';

  @override
  String get settingsThemeLight => 'लाइट';

  @override
  String get settingsThemeDark => 'डार्क';

  @override
  String get settingsPureBlack => 'पूरा काला';

  @override
  String get settingsPureBlackDetail => 'OLED स्क्रीन पर बैटरी बचाता है';

  @override
  String get settingsReducedEffects => 'इफ़ेक्ट घटाएँ';

  @override
  String get settingsReducedEffectsDetail => 'कम धुंधलापन और हलचल, पुराने फ़ोन पर ज़्यादा सहज';

  @override
  String get settingsCelebrations => 'बधाई संदेश';

  @override
  String get settingsCelebrationsDetail => 'हर नए स्तर और बैज पर संदेश दिखाता है';

  @override
  String get settingsRegion => 'भाषा और क्षेत्र';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get settingsLanguageName => 'हिन्दी';

  @override
  String get settingsLanguageSystem => 'डिवाइस जैसी';

  @override
  String get settingsCurrency => 'मुद्रा';

  @override
  String get settingsCurrencyDetail => 'सिर्फ़ चिह्न बदलता है, रकम वही रहती है';

  @override
  String get settingsOrganize => 'व्यवस्थित करें';

  @override
  String get settingsNotifications => 'सूचनाएँ';

  @override
  String get settingsNotificationsOn => 'चालू';

  @override
  String get settingsNotificationsOff => 'बंद';

  @override
  String get settingsData => 'डेटा और बैकअप';

  @override
  String get settingsAbout => 'Vaelo के बारे में';

  @override
  String get settingsMore => 'और';

  @override
  String get settingsFirstWeekday => 'हफ़्ते का पहला दिन';

  @override
  String get settingsDayHours => 'मेरा दिन';

  @override
  String get settingsDayHoursDetail => 'आज के पेज का चाप पहले समय से दूसरे समय तक चलता है।';

  @override
  String get settingsSwipeRight => 'काम को दाएँ स्वाइप करना';

  @override
  String get settingsSwipeLeft => 'काम को बाएँ स्वाइप करना';

  @override
  String get settingsDayStart => 'मेरा दिन शुरू होता है';

  @override
  String get settingsDayEnd => 'मेरा दिन ख़त्म होता है';

  @override
  String get settingsLock => 'ऐप लॉक';

  @override
  String get settingsLockDetail => 'आपकी उंगली के निशान, चेहरे या फ़ोन के PIN से खुलता है';

  @override
  String get settingsLockMissing => 'पहले अपने फ़ोन में स्क्रीन लॉक लगाएँ।';

  @override
  String get settingsLockAfter => 'इतनी देर बाद लॉक करें';

  @override
  String get settingsHideButtons => 'बिना बटन के रिमाइंडर';

  @override
  String get settingsHideButtonsDetail => 'ऐप खोले बिना कोई कुछ पूरा या टाल नहीं सकता।';

  @override
  String get settingsLockAtOnce => 'तुरंत';

  @override
  String get settingsHide => 'हाल के ऐप्स में छिपाएँ';

  @override
  String get settingsHideDetail =>
      'वहाँ खाली कार्ड दिखता है। Android 12 और उससे पुराने में स्क्रीनशॉट भी नहीं लिए जा सकते।';

  @override
  String get settingsHideTitles => 'रिमाइंडर और विजेट में शीर्षक छिपाएँ';

  @override
  String get settingsHideTitlesDetail => 'वे सिर्फ़ बताते हैं कि कुछ करना है, यह नहीं कि क्या।';

  @override
  String get settingsPromise => 'आपका डेटा कैसे सुरक्षित है';

  @override
  String get notifTitle => 'सूचनाएँ';

  @override
  String get notifBlockedTitle => 'सूचनाएँ बंद हैं';

  @override
  String get notifBlockedMessage => 'अभी Android, Vaelo को सूचनाएँ भेजने नहीं दे रहा है।';

  @override
  String get notifAllow => 'अनुमति दें';

  @override
  String get notifTopics => 'मुझे याद दिलाएँ';

  @override
  String get notifTopicTasks => 'काम';

  @override
  String get notifTopicHabits => 'आदतें';

  @override
  String get notifTopicEvents => 'कार्यक्रम';

  @override
  String get notifTopicSubscriptions => 'सदस्यता रिन्यू';

  @override
  String get notifTopicFocus => 'फ़ोकस सत्र और ब्रेक';

  @override
  String get notifTopicBudgets => 'खत्म होने वाले बजट';

  @override
  String get notifTopicGoals => 'लक्ष्य और पड़ाव';

  @override
  String get notifSummary => 'दिन की झलक';

  @override
  String get notifSummaryDetail => 'क्या तय है, हर दिन इसी समय';

  @override
  String get notifSnooze => 'टालने की अवधि';

  @override
  String get notifSnoozeDetail => 'जब आप कोई रिमाइंडर टालते हैं';

  @override
  String get notifAllDay => 'पूरे दिन वाली चीज़ों का समय';

  @override
  String get notifAllDayDetail => 'बिना समय वाले काम और कार्यक्रम, और रिन्यू';

  @override
  String get notifExact => 'सटीक समय';

  @override
  String get notifExactOn => 'रिमाइंडर ठीक मिनट पर बजते हैं';

  @override
  String get notifExactOff => 'Android रिमाइंडर में कुछ मिनट की देरी कर सकता है';

  @override
  String get notifLocal => 'हर रिमाइंडर इसी डिवाइस पर बनता है। इंटरनेट पर कुछ नहीं भेजा जाता।';

  @override
  String get notifJournalDetail => 'हर दिन, अगर आपने पहले से न लिखा हो';

  @override
  String get notifReviewDetail => 'हफ़्ते के आखिरी दिन';

  @override
  String get notifBackupDetail => 'पिछले बैकअप के 30 दिन बाद';

  @override
  String get dataTitle => 'डेटा और बैकअप';

  @override
  String get dataBackup => 'बैकअप';

  @override
  String get dataBackupCreate => 'बैकअप बनाएँ';

  @override
  String get dataBackupPlain => 'पासवर्ड के बिना, जिसके पास फ़ाइल है वह उसे पढ़ सकता है।';

  @override
  String get dataBackupSaved => 'बैकअप सेव हुआ';

  @override
  String get dataRestore => 'बैकअप वापस लाएँ';

  @override
  String get dataRestoreDetail => 'इस डिवाइस का मौजूदा डेटा बदल जाएगा';

  @override
  String get dataRestoreParts => 'क्या वापस लाना है?';

  @override
  String get dataRestoreTitle => 'यह बैकअप वापस लाएँ?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return '$date का बैकअप, $rows। Vaelo में अभी जो कुछ है, वह सब बदल जाएगा।';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return '$date के बैकअप में इन हिस्सों का जो कुछ है, वह अभी मौजूद चीज़ों की जगह लेगा: $parts। बाकी सब वैसा ही रहेगा।';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count रिकॉर्ड');
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'वापस लाएँ';

  @override
  String get dataRestored => 'बैकअप वापस आ गया';

  @override
  String get dataExport => 'एक्सपोर्ट';

  @override
  String get dataExportDetail => 'स्प्रेडशीट के लिए CSV फ़ाइलें';

  @override
  String get dataExportTasks => 'काम';

  @override
  String get dataExportHabits => 'आदतों का रिकॉर्ड';

  @override
  String get dataExportMoney => 'पैसे की एंट्री';

  @override
  String get dataExportFocus => 'फ़ोकस सत्र';

  @override
  String get dataExportSaved => 'फ़ाइल सेव हुई';

  @override
  String get dataExportPages => 'PDF या टेक्स्ट फ़ाइलें';

  @override
  String get dataExportNotesPhotos =>
      'फ़ोटो के बिना। एक अकेला नोट अपनी फ़ोटो के साथ सेव हो सकता है।';

  @override
  String get exportFormat => 'इस रूप में सहेजें';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'कागज़ पर और हर स्क्रीन पर अच्छा दिखता है';

  @override
  String get exportText => 'टेक्स्ट फ़ाइल';

  @override
  String get exportTextDetail => 'सिर्फ़ शब्द, हर जगह खुलती है';

  @override
  String get exportNothing => 'सहेजने के लिए अभी कुछ नहीं है।';

  @override
  String get calendarFileExport => 'कैलेंडर एक्सपोर्ट करें';

  @override
  String get calendarFileExportDetail => 'दूसरे कैलेंडर ऐप के लिए कार्यक्रम और बाकी काम (.ics)';

  @override
  String get calendarFileImport => 'कैलेंडर इंपोर्ट करें';

  @override
  String get calendarFileImportDetail => '.ics फ़ाइल से कार्यक्रम और काम जोड़ता है';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रविष्टियाँ जोड़ें?',
      one: '$count प्रविष्टि जोड़ें?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Vaelo में जो पहले से है, वह वैसा ही रहेगा।';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रविष्टियाँ पहले से हैं और छोड़ दी जाएँगी।',
      one: '$count प्रविष्टि पहले से है और छोड़ दी जाएगी।',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count प्रविष्टियाँ ऐसे दोहराती हैं जिसे Vaelo नहीं जानता। सिर्फ़ उनकी पहली तारीख़ें जोड़ी जाएँगी।',
      one:
          '$count प्रविष्टि ऐसे दोहराती है जिसे Vaelo नहीं जानता। सिर्फ़ उसकी पहली तारीख़ जोड़ी जाएगी।',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रविष्टियाँ जोड़ी गईं',
      one: '$count प्रविष्टि जोड़ी गई',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'इस फ़ाइल में कुछ नया नहीं है।';

  @override
  String get calendarFileError => 'यह फ़ाइल कैलेंडर नहीं है।';

  @override
  String get dataReset => 'नई शुरुआत';

  @override
  String get dataResetAction => 'सारा डेटा मिटाएँ';

  @override
  String get dataResetDetail => 'हर काम, नोट, एंट्री और सेटिंग हटाता है';

  @override
  String get dataResetTitle => 'सब कुछ मिटाएँ?';

  @override
  String get dataResetMessage =>
      'Vaelo का सारा डेटा इस डिवाइस से हमेशा के लिए हट जाएगा। ज़रूरत पड़ सकती हो तो पहले बैकअप बना लें।';

  @override
  String get dataResetAgainTitle => 'क्या आप पक्का चाहते हैं?';

  @override
  String get dataResetAgainMessage => 'यह आखिरी कदम है। इसे वापस नहीं लिया जा सकता।';

  @override
  String get dataResetConfirm => 'सब मिटाएँ';

  @override
  String get dataErrorNotJson => 'यह फ़ाइल Vaelo का बैकअप नहीं है।';

  @override
  String get dataErrorNewer => 'यह बैकअप Vaelo के नए वर्शन का है। कृपया पहले ऐप अपडेट करें।';

  @override
  String get dataErrorCorrupted => 'यह बैकअप खराब है। आपका मौजूदा डेटा नहीं बदला गया।';

  @override
  String get dataErrorSave => 'फ़ाइल सेव नहीं हो सकी।';

  @override
  String get dataErrorRead => 'फ़ाइल पढ़ी नहीं जा सकी।';

  @override
  String get dataErrorPassword => 'इस पासवर्ड से यह बैकअप नहीं खुलता।';

  @override
  String get dataErrorTooLarge => 'यह फ़ाइल Vaelo के लिए बहुत बड़ी है।';

  @override
  String get passwordField => 'पासवर्ड';

  @override
  String get passwordRepeat => 'पासवर्ड दोहराएँ';

  @override
  String get passwordShow => 'पासवर्ड दिखाएँ';

  @override
  String get passwordHide => 'पासवर्ड छिपाएँ';

  @override
  String passwordShort(int count) {
    return 'कम से कम $count अक्षर डालें';
  }

  @override
  String get passwordDiffers => 'दोनों पासवर्ड अलग हैं';

  @override
  String get dataBackupWithPassword => 'पासवर्ड के साथ सेव करें';

  @override
  String get dataBackupWithout => 'पासवर्ड के बिना सेव करें';

  @override
  String get dataBackupPasswordNote =>
      'बैकअप केवल इसी पासवर्ड से खुलेगा। इसे कोई वापस नहीं ला सकता, इसलिए इसे सुरक्षित जगह रखें।';

  @override
  String get dataBackupNone => 'अभी कोई बैकअप नहीं';

  @override
  String dataBackupLast(String date) {
    return 'पिछला बैकअप: $date';
  }

  @override
  String get autoBackup => 'अपने आप बैकअप';

  @override
  String get autoBackupOff => 'आपके चुने फ़ोल्डर में हर दिन एक कॉपी सहेजता है';

  @override
  String autoBackupOn(String folder) {
    return 'हर दिन “$folder” में। पिछले दिनों, हफ़्तों और महीनों की कॉपी रखी जाती हैं।';
  }

  @override
  String get autoBackupFailed => 'पिछली कॉपी सहेजी नहीं जा सकी';

  @override
  String get autoBackupNow => 'अभी एक कॉपी सहेजें';

  @override
  String get autoBackupChange => 'फ़ोल्डर या पासवर्ड बदलें';

  @override
  String get autoBackupStop => 'बंद करें';

  @override
  String get autoBackupStarted => 'अपने आप बैकअप चालू है';

  @override
  String get autoBackupFolderError =>
      'Vaelo इस फ़ोल्डर में कुछ सहेज नहीं सकता। कृपया दूसरा चुनें।';

  @override
  String get autoBackupToast => 'अपने आप बैकअप सहेजा नहीं जा सका। कृपया फ़ोल्डर देखें।';

  @override
  String get autoBackupLost => 'अपने आप बैकअप रुक गया है। कृपया इसे फिर से सेट करें।';

  @override
  String get dataPasswordTitle => 'इस बैकअप में पासवर्ड है';

  @override
  String get dataPasswordOpen => 'खोलें';

  @override
  String dataRestoreUndoNote(int days) {
    return 'आप इसे $days दिन तक पहले जैसा कर सकते हैं।';
  }

  @override
  String get dataUndoRestore => 'पिछली वापसी को पहले जैसा करें';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'वापस लाया गया: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'बैकअप वापस लाने से पहले Vaelo में जो था, वह लौट आएगा और अभी की चीज़ों की जगह लेगा।';

  @override
  String get vaultAside => 'डेटा जो नहीं खुल सका';

  @override
  String vaultAsideDetail(String day) {
    return 'अलग रखा गया: $day। फिर से कोशिश करने के लिए छुएँ।';
  }

  @override
  String get vaultAsideTitle => 'यह डेटा वापस लाएँ?';

  @override
  String get vaultAsideMessage => 'यह Vaelo में अभी मौजूद सब कुछ बदल देगा।';

  @override
  String get vaultAsideFailed => 'यह डेटा अब भी नहीं खुल रहा।';

  @override
  String get dataSamples => 'नमूना डेटा मिटाएँ';

  @override
  String get dataSamplesDetail => 'जो आपने खुद जोड़ा या बदला है, वह रहेगा';

  @override
  String get dataSamplesTitle => 'नमूना डेटा मिटाएँ?';

  @override
  String get dataSamplesMessage =>
      'जो नमूने आपने नहीं बदले, वे अपने XP और बैज के साथ हमेशा के लिए मिट जाएँगे। आपकी अपनी चीज़ें रहेंगी।';

  @override
  String get dataSamplesDone => 'नमूना डेटा मिट गया';

  @override
  String get searchHint => 'सब कुछ खोजें';

  @override
  String get searchIdleTitle => 'आप क्या खोज रहे हैं?';

  @override
  String get searchIdleMessage =>
      'काम, आदतें, लक्ष्य, नोट्स, कार्यक्रम, पैसा और डायरी, सब एक जगह।';

  @override
  String get searchNothingMessage => 'कोई दूसरा या छोटा शब्द आज़माएँ।';

  @override
  String get searchRecent => 'हाल की खोजें';

  @override
  String get searchForget => 'साफ़ करें';

  @override
  String get widgetAllDone => 'आज का सब कुछ हो गया';

  @override
  String get widgetFree => 'कुछ तय नहीं';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count काम बाकी');
    return '$_temp0';
  }

  @override
  String get widgetStale => 'अपना दिन देखने के लिए Vaelo खोलें';

  @override
  String get lockTitle => 'Vaelo लॉक है';

  @override
  String get lockOpen => 'लॉक खोलें';

  @override
  String get lockReason => 'Vaelo का लॉक खोलें';

  @override
  String get lockGone => 'ऐप लॉक बंद हो गया, क्योंकि इस फ़ोन में अब स्क्रीन लॉक नहीं है।';

  @override
  String get trashToast => 'मिटाया गया';

  @override
  String get trashRestored => 'वापस आ गया';

  @override
  String get trashTitle => 'हाल में मिटाए गए';

  @override
  String trashNote(int days) {
    return 'आप इसे $days दिन तक डेटा और बैकअप से वापस ला सकते हैं।';
  }

  @override
  String get trashDayTaken => 'इस दिन की एंट्री पहले से है। पहले उसे मिटाएँ।';

  @override
  String get trashEventGone =>
      'जिस कार्यक्रम की यह तारीख है, वह अब नहीं है। पहले उसे वापस लाएँ।';

  @override
  String get trashEmptyAction => 'खाली करें';

  @override
  String get trashEmptyTitle => 'यहाँ कुछ नहीं है';

  @override
  String trashEmptyMessage(int days) {
    return 'जो आप मिटाते हैं, वह हमेशा के लिए जाने से पहले $days दिन यहाँ रहता है।';
  }

  @override
  String trashDeletedOn(String day) {
    return 'मिटाया गया: $day';
  }

  @override
  String get csvDate => 'तारीख';

  @override
  String get csvTitle => 'शीर्षक';

  @override
  String get csvDone => 'पूरा';

  @override
  String get csvDue => 'समय सीमा';

  @override
  String get csvPriority => 'प्राथमिकता';

  @override
  String get csvCategory => 'श्रेणी';

  @override
  String get csvTags => 'टैग';

  @override
  String get csvHabit => 'आदत';

  @override
  String get csvCount => 'गिनती';

  @override
  String get csvTarget => 'लक्ष्य';

  @override
  String get csvProgress => 'प्रतिशत में प्रगति';

  @override
  String get csvRating => 'रेटिंग';

  @override
  String get csvText => 'टेक्स्ट';

  @override
  String get csvType => 'प्रकार';

  @override
  String get csvAmount => 'रकम';

  @override
  String get csvCurrency => 'मुद्रा';

  @override
  String get csvDescription => 'विवरण';

  @override
  String get csvStart => 'शुरू';

  @override
  String get csvEnd => 'खत्म';

  @override
  String get csvMinutes => 'मिनट';

  @override
  String get csvTask => 'काम';

  @override
  String get csvYes => 'हाँ';

  @override
  String get csvNo => 'नहीं';

  @override
  String get aboutTitle => 'परिचय';

  @override
  String get aboutTagline => 'आपका दिन, सही रोशनी में।';

  @override
  String aboutVersion(String version, String build) {
    return 'वर्शन $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo काम, आदतें, लक्ष्य, नोट्स, पैसा और फ़ोकस को एक शांत जगह पर लाता है। यह बिना खाते और बिना इंटरनेट के चलता है।';

  @override
  String get aboutPrivacy => 'निजता';

  @override
  String get aboutLicenses => 'ओपन सोर्स लाइसेंस';

  @override
  String get errorsTitle => 'गड़बड़ियों की सूची';

  @override
  String get errorsNote =>
      'यह सूची आपके फ़ोन पर ही रहती है। इसमें सिर्फ़ ऐप की वह जगह लिखी होती है जहाँ कुछ गड़बड़ हुई, आपका लिखा कुछ भी नहीं। समस्या बताते समय आप इसे सहेजकर साथ भेज सकते हैं।';

  @override
  String get errorsEmptyTitle => 'कोई गड़बड़ी नहीं';

  @override
  String get errorsEmptyMessage => 'कुछ गड़बड़ होने पर वह यहाँ लिखी जाएगी।';

  @override
  String get errorsClear => 'सूची साफ़ करें';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count लाइसेंस');
    return '$_temp0';
  }

  @override
  String get aboutSource => 'MIT लाइसेंस के तहत मुफ़्त और ओपन सोर्स';

  @override
  String get creditsTitle => 'श्रेय';

  @override
  String get creditsRole => 'डेवलपर';

  @override
  String creditsText(String name) {
    return 'Vaelo का डिज़ाइन और विकास: $name।';
  }

  @override
  String get creditsOpen => 'GitHub प्रोफ़ाइल खोलें';

  @override
  String get creditsFailed => 'कोई भी ऐप यह लिंक नहीं खोल सका।';

  @override
  String get privacyTitle => 'निजता';

  @override
  String get privacyIntro => 'Vaelo इस तरह बना है कि आपका जीवन आपका ही रहे।';

  @override
  String get privacyLocalTitle => 'सब कुछ यहीं रहता है';

  @override
  String get privacyLocal =>
      'आपका डेटा सिर्फ़ इसी डिवाइस पर रहता है। न खाता, न सर्वर, न क्लाउड।';

  @override
  String get privacyEncryptedTitle => 'एन्क्रिप्टेड स्टोरेज';

  @override
  String get privacyEncrypted =>
      'डेटाबेस एक रैंडम कुंजी से एन्क्रिप्ट होता है, जिसकी सुरक्षा Android Keystore करता है।';

  @override
  String get privacyOfflineTitle => 'इंटरनेट की अनुमति नहीं';

  @override
  String get privacyOffline =>
      'Vaelo ऑनलाइन नहीं जा सकता। न एनालिटिक्स, न विज्ञापन, न ट्रैकिंग।';

  @override
  String get privacyRemindersTitle => 'डिवाइस पर बने रिमाइंडर';

  @override
  String get privacyReminders =>
      'सूचनाएँ आपके डिवाइस पर बनती हैं। Android में ऐसा सेट करने पर लॉक स्क्रीन पर उनकी सामग्री छिपी रहती है। रिमाइंडर और विजेट के लिए दिखने वाले शीर्षक एन्क्रिप्टेड डेटाबेस के बाहर भी रखे जाते हैं, ऐसे फ़ोल्डर में जिसे दूसरे ऐप नहीं पढ़ सकते।';

  @override
  String get privacyBackupTitle => 'कॉपी का फ़ैसला आपका';

  @override
  String get privacyBackup =>
      'डेटा Vaelo से तभी बाहर जाता है जब आप बैकअप बनाएँ, अपने आप बैकअप के लिए फ़ोल्डर चुनें या कुछ फ़ाइल के रूप में सहेजें। इस ऐप के लिए Android का अपने आप होने वाला क्लाउड बैकअप बंद है।';

  @override
  String get welcomeTitle => 'Vaelo में आपका स्वागत है';

  @override
  String get welcomeMessage =>
      'काम, आदतें, लक्ष्य, नोट्स, पैसा और फ़ोकस। एक शांत जगह, पूरी तरह आपके फ़ोन पर।';

  @override
  String get welcomeStart => 'शुरू करें';

  @override
  String get welcomePointOffline => 'बिना इंटरनेट और बिना खाते के चलता है';

  @override
  String get welcomePointPrivate => 'एन्क्रिप्टेड और सिर्फ़ इसी डिवाइस पर';

  @override
  String get welcomePointTogether => 'सब कुछ एक ही नज़र में जुड़ा हुआ';

  @override
  String get setupTitle => 'इसे अपना बनाएँ';

  @override
  String get setupName => 'Vaelo आपको क्या कहकर बुलाए?';

  @override
  String get setupNameHint => 'आपका नाम (वैकल्पिक)';

  @override
  String get setupTheme => 'आपको कौन सी रोशनी पसंद है?';

  @override
  String get setupCurrency => 'आपकी मुद्रा';

  @override
  String get setupContinue => 'जारी रखें';

  @override
  String get readyTitle => 'जब मन हो, शुरू करें';

  @override
  String get readyMessage => 'खाली पन्ने से शुरू करें, या पहले नमूना डेटा के साथ देख लें।';

  @override
  String get readyFresh => 'नए सिरे से शुरू करें';

  @override
  String get readySample => 'नमूना डेटा के साथ देखें';

  @override
  String get readySampleNote =>
      'नमूना डेटा कभी भी सेटिंग के डेटा और बैकअप में जाकर मिटाया जा सकता है।';

  @override
  String get readyRestore => 'मेरे पास बैकअप है';

  @override
  String get readyLoading => 'आपका दिन तैयार हो रहा है…';

  @override
  String get sampleHabitWalk => 'सुबह की सैर';

  @override
  String get sampleHabitRead => '20 पन्ने पढ़ना';

  @override
  String get sampleHabitWater => 'पानी पीना';

  @override
  String get sampleHabitStrength => 'स्ट्रेंथ ट्रेनिंग';

  @override
  String get sampleHabitMeditate => 'ध्यान';

  @override
  String get sampleHabitPlan => 'कल की योजना';

  @override
  String get sampleGoalRun => '10 किलोमीटर दौड़ना';

  @override
  String get sampleGoalRunInfo => 'धीरे-धीरे बढ़ाएँ: हफ़्ते में दो आसान दौड़ और एक लंबी दौड़।';

  @override
  String get sampleGoalRunUnit => 'किमी';

  @override
  String get sampleGoalPortfolio => 'अपना पोर्टफ़ोलियो लॉन्च करना';

  @override
  String get sampleGoalPortfolioInfo =>
      'पाँच प्रोजेक्ट वाली एक छोटी साइट, जिन पर मुझे गर्व है।';

  @override
  String get sampleGoalPortfolioStep1 => 'पाँच प्रोजेक्ट चुनना';

  @override
  String get sampleGoalPortfolioStep2 => 'केस स्टडी लिखना';

  @override
  String get sampleGoalPortfolioStep3 => 'होम पेज डिज़ाइन करना';

  @override
  String get sampleGoalPortfolioStep4 => 'बनाना और मोबाइल पर जाँचना';

  @override
  String get sampleGoalPortfolioStep5 => 'प्रकाशित करना और साझा करना';

  @override
  String get sampleGoalTrip => 'जापान के लिए बचत';

  @override
  String get sampleGoalTripInfo => 'वसंत में दो हफ़्ते: टोक्यो, क्योटो और समुद्र तट।';

  @override
  String get sampleGoalPhoto => 'फ़ोटोग्राफ़ी कोर्स पूरा करना';

  @override
  String get sampleGoalPhotoStep1 => 'रोशनी और संयोजन';

  @override
  String get sampleGoalPhotoStep2 => 'स्ट्रीट फ़ोटोग्राफ़ी';

  @override
  String get sampleGoalPhotoStep3 => 'आखिरी प्रोजेक्ट';

  @override
  String get sampleTaskSlides => 'तिमाही प्रेज़ेंटेशन पूरा करना';

  @override
  String get sampleTaskSlidesInfo => 'दस स्लाइड से ज़्यादा नहीं। ग्राहक की कहानी से शुरू करें।';

  @override
  String get sampleTaskSlidesStep1 => 'आँकड़े अपडेट करना';

  @override
  String get sampleTaskSlidesStep2 => 'चार्ट आसान बनाना';

  @override
  String get sampleTaskSlidesStep3 => 'एक बार बोलकर अभ्यास करना';

  @override
  String get sampleTaskInbox => 'तीन ज़रूरी ईमेल का जवाब देना';

  @override
  String get sampleTaskStandup => 'टीम के साथ छोटी बातचीत';

  @override
  String get sampleTaskCase => 'दूसरी केस स्टडी लिखना';

  @override
  String get sampleTaskGroceries => 'हफ़्ते का राशन खरीदना';

  @override
  String get sampleTaskPlants => 'पौधों को पानी देना';

  @override
  String get sampleTaskCall => 'दादी को फ़ोन करना';

  @override
  String get sampleTaskDentist => 'गाड़ी की जाँच बुक करना';

  @override
  String get sampleTaskBill => 'इनवॉइस भेजना';

  @override
  String get sampleTaskHero => 'पोर्टफ़ोलियो के होम पेज का स्केच बनाना';

  @override
  String get sampleTaskShoes => 'नए रनिंग शूज़ लेना';

  @override
  String get sampleTaskHotel => 'क्योटो के होटलों की तुलना करना';

  @override
  String get sampleTaskReport => 'टीम की रिपोर्ट देखना';

  @override
  String get sampleTaskPassport => 'पासपोर्ट रिन्यू कराना';

  @override
  String get samplePast1 => 'मीटिंग का एजेंडा तैयार करना';

  @override
  String get samplePast2 => 'डेस्कटॉप साफ़ करना';

  @override
  String get samplePast3 => 'बिजली का बिल भरना';

  @override
  String get samplePast4 => 'ब्लॉग पोस्ट की रूपरेखा बनाना';

  @override
  String get samplePast5 => 'रसोई की बत्ती ठीक करना';

  @override
  String get samplePast6 => 'तस्वीरों का बैकअप लेना';

  @override
  String get samplePast7 => 'डिज़ाइन टीम को राय भेजना';

  @override
  String get samplePast8 => 'पार्सल लेना';

  @override
  String get samplePast9 => 'सप्ताहांत की यात्रा की योजना बनाना';

  @override
  String get samplePast10 => 'प्रोजेक्ट की समयरेखा अपडेट करना';

  @override
  String get samplePast11 => 'काम की जगह समेटना';

  @override
  String get samplePast12 => 'दस नए शब्द सीखना';

  @override
  String get samplePast13 => 'कल का लंच तैयार करना';

  @override
  String get samplePast14 => 'रिलीज़ नोट्स लिखना';

  @override
  String get samplePast15 => 'पुस्तकालय की किताबें लौटाना';

  @override
  String get samplePast16 => 'दस मिनट स्ट्रेचिंग करना';

  @override
  String get sampleTagDeep => 'गहरा काम';

  @override
  String get sampleTagQuick => 'झटपट';

  @override
  String get sampleTagTravel => 'यात्रा';

  @override
  String get sampleTagKitchen => 'रसोई';

  @override
  String get sampleNoteKyotoTitle => 'चार दिन में क्योटो';

  @override
  String get sampleNoteKyoto =>
      'जल्दी निकलें\n• आठ बजे से पहले फ़ुशिमी इनारी\n• दूसरे दिन उजी में चाय\n• एक दोपहर बिना योजना के छोड़ें\nमंदिरों के पीछे की शांत गलियाँ सबसे अच्छा हिस्सा हैं।';

  @override
  String get sampleNoteIdeasTitle => 'पोर्टफ़ोलियो के विचार';

  @override
  String get sampleNoteIdeas =>
      'सिर्फ़ नतीजा नहीं, प्रक्रिया भी दिखाएँ।\nहर प्रोजेक्ट का एक पन्ना, और एक वाक्य कि वह क्यों ज़रूरी था।';

  @override
  String get sampleNoteMarketTitle => 'सप्ताहांत का बाज़ार';

  @override
  String get sampleNoteMarket1 => 'टमाटर';

  @override
  String get sampleNoteMarket2 => 'ताज़ा बेज़िल';

  @override
  String get sampleNoteMarket3 => 'खमीरी रोटी';

  @override
  String get sampleNoteMarket4 => 'जैतून';

  @override
  String get sampleNotePastaTitle => 'नींबू पास्ता';

  @override
  String get sampleNotePasta =>
      'पहले छिलका, आखिर में रस। एक कप पास्ता का पानी बचाएँ और सब कुछ कड़ाही में पूरा करें।';

  @override
  String get sampleNoteBooksTitle => 'पढ़ने लायक किताबें';

  @override
  String get sampleNoteBooks1 => 'समुद्र किनारे का एक उपन्यास';

  @override
  String get sampleNoteBooks2 => 'वास्तुकला के बारे में कुछ';

  @override
  String get sampleNoteBooks3 => 'ट्रेन के लिए निबंध';

  @override
  String get sampleNoteMeetingTitle => 'टीम वर्कशॉप';

  @override
  String get sampleNoteMeeting =>
      'फ़ैसले\n• पहले नया स्वागत पेज जारी करना\n• महीने के अंत से पहले पाँच लोगों के साथ जाँचना';

  @override
  String get sampleNoteQuoteTitle => 'याद रखने लायक';

  @override
  String get sampleNoteQuote => 'स्पष्टता करने से आती है, करने के बारे में सोचने से नहीं।';

  @override
  String get sampleMoneySalary => 'वेतन';

  @override
  String get sampleMoneyFreelance => 'लोगो डिज़ाइन';

  @override
  String get sampleMoneyRent => 'किराया';

  @override
  String get sampleMoneyMarket => 'किसान बाज़ार';

  @override
  String get sampleMoneySupermarket => 'सुपरमार्केट';

  @override
  String get sampleMoneyTrain => 'ट्रेन का टिकट';

  @override
  String get sampleMoneyFuel => 'पेट्रोल';

  @override
  String get sampleMoneyCoffee => 'दोस्त के साथ कॉफ़ी';

  @override
  String get sampleMoneyDinner => 'बाहर रात का खाना';

  @override
  String get sampleMoneyLunch => 'नुक्कड़ पर लंच';

  @override
  String get sampleMoneyCinema => 'सिनेमा';

  @override
  String get sampleMoneyBooks => 'किताबों की दुकान';

  @override
  String get sampleMoneyPharmacy => 'दवा की दुकान';

  @override
  String get sampleMoneyShoes => 'सर्दियों की जैकेट';

  @override
  String get sampleSubMusic => 'म्यूज़िक स्ट्रीमिंग';

  @override
  String get sampleSubCloud => 'क्लाउड स्टोरेज';

  @override
  String get sampleSubGym => 'क्लाइंबिंग जिम';

  @override
  String get sampleSubMagazine => 'डिज़ाइन पत्रिका';

  @override
  String get sampleAccountBank => 'चालू खाता';

  @override
  String get sampleAccountCash => 'नकद';

  @override
  String get sampleAccountSavings => 'बचत';

  @override
  String get sampleEventDinner => 'माया के साथ डिनर';

  @override
  String get sampleEventDinnerPlace => 'छोटा बगीचा';

  @override
  String get sampleEventWorkshop => 'टीम वर्कशॉप';

  @override
  String get sampleEventWorkshopPlace => 'कमरा 4';

  @override
  String get sampleEventDentist => 'दाँतों के डॉक्टर';

  @override
  String get sampleEventTrip => 'पहाड़ों में सप्ताहांत';

  @override
  String get sampleEventConcert => 'खुले आसमान में कॉन्सर्ट';

  @override
  String get sampleDay1 => 'सबके जागने से पहले धूप में कॉफ़ी।';

  @override
  String get sampleDay2 => 'प्रेज़ेंटेशन उम्मीद से बेहतर रहा।';

  @override
  String get sampleDay3 => 'एक पुराने दोस्त से लंबी बात।';

  @override
  String get sampleDay4 => 'वह गलती मिल गई जो हफ़्ते भर से परेशान कर रही थी।';

  @override
  String get sampleDay5 => 'कुछ नया पकाया, और अच्छा बना।';

  @override
  String get sampleDay6 => 'अब तक की सबसे लंबी दौड़।';

  @override
  String get sampleDay7 => 'बिना किसी स्क्रीन के एक शाम।';

  @override
  String get sampleDay8 =>
      'किसी ने एक छोटी सी बात के लिए धन्यवाद दिया, जो मुझे याद भी नहीं थी।';

  @override
  String get sampleDay9 => 'एक बहुत अच्छी किताब का पहला पन्ना।';

  @override
  String get sampleDay10 => 'खिड़की पर बारिश और कहीं जाना नहीं।';

  @override
  String get sampleReflection1 =>
      'शांत दिन। देखा कि फ़ोन दूसरे कमरे में हो तो काम बेहतर होता है।';

  @override
  String get sampleReflection2 => 'बहुत सारी मीटिंग, पर घर तक की पैदल सैर ने सब ठीक कर दिया।';

  @override
  String get sampleReflection3 =>
      'मुझे सुबह को धीमा रखना है। वही तय करती है कि बाकी दिन कैसा जाएगा।';

  @override
  String get sampleAnswer1 => 'कि आज काफ़ी समय था।';

  @override
  String get sampleAnswer2 => 'शुरुआत करना ही आधा काम है।';

  @override
  String get sampleWin1 => 'सैर का सिलसिला बना रहा और प्रेज़ेंटेशन पूरा हुआ।';

  @override
  String get sampleWin2 => 'पोर्टफ़ोलियो पर सच्चे फ़ोकस की तीन शामें।';

  @override
  String get sampleLesson1 => 'सोमवार को कम चीज़ें तय करना।';

  @override
  String get sampleLesson2 => 'सुबह फ़ोकस, दोपहर में मीटिंग।';

  @override
  String get sampleIntention1 => 'दूसरी केस स्टडी पूरी करना';

  @override
  String get sampleIntention2 => 'दो दौड़ और एक लंबी सैर';

  @override
  String get sampleIntention3 => 'एक शाम ऑफ़लाइन';
}

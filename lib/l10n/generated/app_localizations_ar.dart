// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'إغلاق';

  @override
  String get commonBack => 'رجوع';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonSave => 'حفظ';

  @override
  String get commonDone => 'تم';

  @override
  String get commonDelete => 'حذف';

  @override
  String get commonEdit => 'تعديل';

  @override
  String get commonClear => 'مسح';

  @override
  String get commonUndo => 'تراجع';

  @override
  String get commonRedo => 'إعادة';

  @override
  String get commonAdd => 'إضافة';

  @override
  String get tasksDuplicate => 'تكرار';

  @override
  String get commonNone => 'لا شيء';

  @override
  String get commonAll => 'الكل';

  @override
  String get commonMore => 'خيارات أخرى';

  @override
  String get commonSearch => 'بحث';

  @override
  String get commonFilter => 'تصفية';

  @override
  String get commonLoading => 'جارٍ التحميل';

  @override
  String get commonSeeAll => 'عرض الكل';

  @override
  String get commonOff => 'إيقاف';

  @override
  String get commonOn => 'مُفعّل';

  @override
  String get commonDecrease => 'تقليل';

  @override
  String get commonIncrease => 'زيادة';

  @override
  String get commonRequired => 'هذا الحقل مطلوب';

  @override
  String get commonDiscardTitle => 'تجاهل التغييرات؟';

  @override
  String get commonDiscardMessage => 'ما غيّرته هنا لن يُحفظ.';

  @override
  String get commonDiscard => 'تجاهل';

  @override
  String get commonNoResults => 'لا توجد نتائج';

  @override
  String get commonNoResultsMessage => 'جرّب كلمة أخرى أو قلّل عوامل التصفية.';

  @override
  String get errorTitle => 'لم ينجح ذلك';

  @override
  String get errorMessage => 'بياناتك آمنة على هذا الجهاز. حاول مرة أخرى.';

  @override
  String get errorRetry => 'حاول مجددًا';

  @override
  String get vaultTitle => 'لا يستطيع Vaelo فتح بياناتك';

  @override
  String get vaultMessage =>
      'تعذّرت قراءة المفتاح الذي يحمي بياناتك. لم يُحذف أي شيء. غالبًا ما يفيد إعادة تشغيل الهاتف.';

  @override
  String get vaultMessageKeyGone =>
      'المفتاح الذي يحمي بياناتك لم يعد موجودًا، لذلك لا يمكن لأحد فتح هذه البيانات. لا تعيدها إلا نسخة احتياطية.';

  @override
  String get vaultMessageFull =>
      'لم تبقَ مساحة على هذا الهاتف. لم يُحذف أي شيء. أفرغ بعض المساحة ثم حاول مجددًا.';

  @override
  String get vaultMessageUpgrade =>
      'تعذّر تجهيز بياناتك لهذا الإصدار من Vaelo. ما زالت موجودة كما كانت تمامًا. أعد تشغيل الهاتف ثم حاول مجددًا.';

  @override
  String get vaultMessageOther =>
      'حدث خطأ أثناء فتح بياناتك. لم يُحذف أي شيء. غالبًا ما يفيد إعادة تشغيل الهاتف.';

  @override
  String get vaultRetry => 'حاول مجددًا';

  @override
  String get saveFailed => 'تعذّر الحفظ. حاول مرة أخرى.';

  @override
  String get saveRetrying => 'لم يُحفظ بعد. يواصل Vaelo المحاولة.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نص لم تُحفظ أصبحت الآن ملاحظات.',
      many: '$count نصًا لم تُحفظ أصبحت الآن ملاحظات.',
      few: '$count نصوص لم تُحفظ أصبحت الآن ملاحظات.',
      two: 'نصّان لم يُحفظا أصبحا الآن ملاحظتين.',
      one: 'نص لم يُحفظ أصبح الآن ملاحظة.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'تُحذف البيانات التي لا يمكن فتحها وتحل محلها نسخة بتاريخ $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'تُحفظ البيانات التي لا يمكن فتحها جانبًا لمدة $days يومًا وتحل محلها نسخة بتاريخ $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'تُحذف البيانات التي لا يمكن فتحها نهائيًا، ويبدأ Vaelo فارغًا.';

  @override
  String vaultResetAside(int days) {
    return 'تُحفظ البيانات التي لا يمكن فتحها جانبًا لمدة $days يومًا، ويبدأ Vaelo فارغًا. يمكنك محاولة فتحها مجددًا من الإعدادات ← البيانات والنسخ الاحتياطي.';
  }

  @override
  String get dayToday => 'اليوم';

  @override
  String get dayTomorrow => 'غدًا';

  @override
  String get dayYesterday => 'أمس';

  @override
  String get dayNextWeek => 'الأسبوع القادم';

  @override
  String get timeAllDay => 'طوال اليوم';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes د');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds ث');
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours س');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours س');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes د');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => 'اختر تاريخًا';

  @override
  String get pickerTime => 'اختر وقتًا';

  @override
  String get pickerHour => 'الساعة';

  @override
  String get pickerMinute => 'الدقيقة';

  @override
  String pickerUseTime(String time) {
    return 'اختيار $time';
  }

  @override
  String get pickerPreviousMonth => 'الشهر السابق';

  @override
  String get pickerNextMonth => 'الشهر التالي';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'أيقونة $_temp0';
  }

  @override
  String get hueDawn => 'برتقالي الفجر';

  @override
  String get hueTide => 'أخضر البحر';

  @override
  String get hueGold => 'ذهبي';

  @override
  String get hueSky => 'أزرق السماء';

  @override
  String get hueLeaf => 'أخضر الورق';

  @override
  String get hueRose => 'وردي';

  @override
  String get hueIris => 'بنفسجي السوسن';

  @override
  String get hueClay => 'طيني';

  @override
  String get navToday => 'اليوم';

  @override
  String get navTasks => 'المهام';

  @override
  String get navHabits => 'العادات';

  @override
  String get navSpaces => 'المساحات';

  @override
  String get navCreate => 'إنشاء جديد';

  @override
  String get moduleCalendar => 'التقويم';

  @override
  String get moduleGoals => 'الأهداف';

  @override
  String get moduleNotes => 'الملاحظات';

  @override
  String get moduleFinance => 'المال';

  @override
  String get moduleFocus => 'التركيز';

  @override
  String get moduleJournal => 'اليوميات';

  @override
  String get moduleReview => 'مراجعة الأسبوع';

  @override
  String get moduleAchievements => 'الإنجازات';

  @override
  String get moduleTimeline => 'خط الحياة';

  @override
  String get moduleStatistics => 'الإحصاءات';

  @override
  String get moduleSettings => 'الإعدادات';

  @override
  String get categoryPersonal => 'شخصي';

  @override
  String get categoryWork => 'العمل';

  @override
  String get categoryHome => 'المنزل';

  @override
  String get categoryErrands => 'مشاوير';

  @override
  String get categoryStudy => 'الدراسة';

  @override
  String get categoryHealth => 'الصحة';

  @override
  String get categoryMind => 'العقل';

  @override
  String get categoryMovement => 'الحركة';

  @override
  String get categoryGrowth => 'التطور';

  @override
  String get categoryCareer => 'المسيرة المهنية';

  @override
  String get categoryWellbeing => 'العافية';

  @override
  String get categoryLearning => 'التعلّم';

  @override
  String get categoryFinances => 'الشؤون المالية';

  @override
  String get categoryRelationships => 'العلاقات';

  @override
  String get categoryIdeas => 'أفكار';

  @override
  String get categoryReference => 'مراجع';

  @override
  String get categoryGroceries => 'البقالة';

  @override
  String get categoryHousing => 'السكن';

  @override
  String get categoryTransport => 'المواصلات';

  @override
  String get categoryDining => 'الأكل خارج المنزل';

  @override
  String get categoryLeisure => 'الترفيه';

  @override
  String get categoryShopping => 'التسوق';

  @override
  String get categorySubscriptions => 'الاشتراكات';

  @override
  String get categorySalary => 'الراتب';

  @override
  String get categoryFreelance => 'العمل الحر';

  @override
  String get categoryGifts => 'الهدايا';

  @override
  String get categoryOtherIncome => 'دخل آخر';

  @override
  String get categoryNone => 'بلا فئة';

  @override
  String get categoryField => 'الفئة';

  @override
  String get categoryNew => 'فئة جديدة';

  @override
  String get categoryEdit => 'تعديل الفئة';

  @override
  String get categoryName => 'الاسم';

  @override
  String get categoryNameHint => 'مثلًا: الحديقة';

  @override
  String get categoryColor => 'اللون';

  @override
  String get categoryIcon => 'الأيقونة';

  @override
  String get categoryDeleteTitle => 'حذف هذه الفئة؟';

  @override
  String get categoryDeleteMessage => 'ما بداخلها يبقى ويفقد فئته فقط. وتُزال ميزانيتها.';

  @override
  String get categoriesTitle => 'الفئات';

  @override
  String get categoriesTasks => 'المهام';

  @override
  String get categoriesHabits => 'العادات';

  @override
  String get categoriesGoals => 'الأهداف';

  @override
  String get categoriesNotes => 'الملاحظات';

  @override
  String get reminderField => 'تذكير';

  @override
  String get reminderAdd => 'إضافة وقت';

  @override
  String get reminderNone => 'بلا تذكير';

  @override
  String get reminderAtTime => 'في الموعد';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'قبل $minutes دقيقة',
      many: 'قبل $minutes دقيقة',
      few: 'قبل $minutes دقائق',
      two: 'قبل دقيقتين',
      one: 'قبل دقيقة',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'قبل $hours ساعة',
      many: 'قبل $hours ساعة',
      few: 'قبل $hours ساعات',
      two: 'قبل ساعتين',
      one: 'قبل ساعة',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'قبل $days يوم',
      many: 'قبل $days يومًا',
      few: 'قبل $days أيام',
      two: 'قبل يومين',
      one: 'قبل يوم',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'السماح بالإشعارات؟';

  @override
  String get reminderPermissionMessage =>
      'يحتاج Vaelo إلى إذنك ليذكّرك. تُنشأ التذكيرات على هذا الجهاز فقط.';

  @override
  String get reminderPermissionAllow => 'سماح';

  @override
  String get reminderBlocked => 'إشعارات Vaelo محظورة في إعدادات Android.';

  @override
  String get reminderOpenSettings => 'فتح الإعدادات';

  @override
  String get tagsField => 'الوسوم';

  @override
  String get tagsHint => 'أضف وسمًا';

  @override
  String tagsRemove(String name) {
    return 'إزالة الوسم $name';
  }

  @override
  String get tagsEmptyTitle => 'لا وسوم بعد';

  @override
  String get tagsEmptyMessage => 'الوسوم التي تعطيها للمهام والملاحظات تجتمع هنا.';

  @override
  String get tagsPageDetail => 'إعادة تسميتها أو دمجها أو إزالتها';

  @override
  String get tagsEdit => 'تعديل الوسم';

  @override
  String tagsMerge(String name) {
    return 'الدمج مع #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'كل ما يحمل #$tag يحصل على #$name بدلًا منه.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'إزالة #$name من كل مكان؟';
  }

  @override
  String get tagsRemoveMessage => 'تبقى المهام والملاحظات نفسها.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة',
      many: '$count مهمة',
      few: '$count مهام',
      two: 'مهمتان',
      one: 'مهمة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'لم يعد هذا موجودًا هنا';

  @override
  String get commonMissingMessage => 'ربما تم حذفه. ارجع لترى كل ما تبقّى.';

  @override
  String dayAtTime(String day, String time) {
    return '$day، $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'الموعد: $when';
  }

  @override
  String get notifyHabitBody => 'الخطوة الصغيرة لها قيمتها. ابدأ متى شئت.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'سلسلتك من $days يوم تنتظر اليوم.',
      many: 'سلسلتك من $days يومًا تنتظر اليوم.',
      few: 'سلسلتك من $days أيام تنتظر اليوم.',
      two: 'سلسلتك من يومين تنتظر اليوم.',
      one: 'سلسلتك من يوم واحد تنتظر اليوم.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return 'يتجدد $name قريبًا';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount، $day';
  }

  @override
  String get notifyBudgetTitle => 'نفدت الميزانية';

  @override
  String get notifyBudgetCloseTitle => 'أوشكت الميزانية على النفاد';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: أُنفق $spent من $budget هذا الشهر.';
  }

  @override
  String get notifyFocusDoneTitle => 'اكتملت جلسة التركيز';

  @override
  String get notifyFocusDoneBody => 'أحسنت. حان وقت الراحة.';

  @override
  String get notifyBreakDoneTitle => 'انتهت الراحة';

  @override
  String get notifyBreakDoneBody => 'هل نبدأ الجولة التالية؟';

  @override
  String get notifyFocusRunning => 'تركيز جارٍ';

  @override
  String get notifyBreakRunning => 'استراحة جارية';

  @override
  String get notifyFocusLiveBody => 'اضغط للعودة إلى Vaelo.';

  @override
  String get channelTasks => 'تذكيرات المهام';

  @override
  String get channelHabits => 'تذكيرات العادات';

  @override
  String get channelEvents => 'تذكيرات الأحداث';

  @override
  String get channelSubscriptions => 'تجديد الاشتراكات';

  @override
  String get channelFocus => 'التركيز والاستراحات';

  @override
  String get channelFocusLive => 'مؤقت قيد التشغيل';

  @override
  String get channelBudgets => 'تنبيهات الميزانية';

  @override
  String get channelJournal => 'تذكير اليوميات';

  @override
  String get channelReview => 'تذكير مراجعة الأسبوع';

  @override
  String get channelBackup => 'تذكير النسخ الاحتياطي';

  @override
  String get channelGoals => 'تذكيرات الأهداف';

  @override
  String get channelSummary => 'نظرة على اليوم';

  @override
  String get notifyActionDone => 'تم';

  @override
  String notifyActionSnooze(String time) {
    return 'بعد $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return 'يصل $name قريبًا';
  }

  @override
  String get notifyJournalTitle => 'كيف كان يومك؟';

  @override
  String get notifyJournalBody => 'بضع كلمات في يومياتك تكفي.';

  @override
  String get notifyReviewTitle => 'حان وقت النظر إلى الوراء';

  @override
  String get notifyReviewBody => 'أسبوعك جاهز للمراجعة.';

  @override
  String get notifyBackupTitle => 'حان وقت النسخ الاحتياطي';

  @override
  String get notifyBackupNever => 'ليس لديك نسخة احتياطية بعد.';

  @override
  String notifyBackupLast(String date) {
    return 'آخر نسخة احتياطية لديك بتاريخ $date.';
  }

  @override
  String get notifySummaryTitle => 'يومك';

  @override
  String get notifyHidden => 'افتح Vaelo لتراه.';

  @override
  String get tasksTitle => 'المهام';

  @override
  String get tasksViewToday => 'اليوم';

  @override
  String get tasksViewUpcoming => 'القادمة';

  @override
  String get tasksViewOverdue => 'المتأخرة';

  @override
  String get tasksViewAll => 'المفتوحة';

  @override
  String get tasksViewDone => 'المنجزة';

  @override
  String get tasksSearchHint => 'ابحث في المهام والوسوم والخطوات';

  @override
  String get tasksQuickAdd => 'أضف مهمة لليوم';

  @override
  String get tasksQuickAddAny => 'أضف مهمة';

  @override
  String tasksQuickHelp(String time) {
    return 'اكتب يومًا مثل «غدًا»، أو تكرارًا مثل «كل اثنين»، أو وقتًا مثل $time، أو #كلمة كوسم، أو ! و!! و!!! للأولوية';
  }

  @override
  String get tasksQuickDays =>
      'كل, هذا, طوال, صلاة, خطبة, مسجد, آخر, أيام, نفس | الماضي, الماضية, القادم, القادمة, المقبل, المقبلة | اليوم | غدا | بعد غد, بعد الغد | الاثنين, يوم الاثنين | الثلاثاء, يوم الثلاثاء | الأربعاء, يوم الأربعاء | الخميس, يوم الخميس | الجمعة, يوم الجمعة | السبت, يوم السبت | الأحد, يوم الأحد';

  @override
  String get tasksQuickRepeats =>
      'كل يوم, يوميًا, يوميا | كل أسبوع, أسبوعيًا, أسبوعيا | كل شهر, شهريًا, شهريا | كل سنة, كل عام, سنويًا, سنويا | كل يوم عمل, أيام العمل | كل اثنين, كل إثنين, كل يوم اثنين, كل يوم إثنين | كل ثلاثاء, كل يوم ثلاثاء | كل أربعاء, كل يوم أربعاء | كل خميس, كل يوم خميس | كل جمعة, كل يوم جمعة | كل سبت, كل يوم سبت | كل أحد, كل يوم أحد | كل # أيام, كل # يومًا, كل # يوما | كل # أسابيع, كل # أسبوعًا, كل # أسبوعا | كل # أشهر, كل # شهرًا, كل # شهرا';

  @override
  String tasksQuickAdded(String day) {
    return 'أُضيفت المهمة: $day';
  }

  @override
  String get tasksNew => 'مهمة جديدة';

  @override
  String get tasksEdit => 'تعديل المهمة';

  @override
  String get tasksFieldTitle => 'العنوان';

  @override
  String get tasksFieldTitleHint => 'ما الذي يجب إنجازه؟';

  @override
  String get tasksFieldDescription => 'الوصف';

  @override
  String get tasksFieldDescriptionHint => 'تفاصيل، روابط، سياق';

  @override
  String get tasksFieldPriority => 'الأولوية';

  @override
  String get tasksFieldDue => 'الموعد';

  @override
  String get tasksFieldTime => 'الوقت';

  @override
  String get tasksFieldRepeat => 'التكرار';

  @override
  String get tasksFieldGoal => 'الهدف';

  @override
  String get tasksFieldSteps => 'الخطوات';

  @override
  String get tasksNoGoal => 'غير مرتبطة بهدف';

  @override
  String get tasksNoDate => 'بلا تاريخ';

  @override
  String get tasksNoTime => 'في أي وقت';

  @override
  String get tasksStepHint => 'أضف خطوة';

  @override
  String get tasksStepRemove => 'إزالة الخطوة';

  @override
  String get tasksPriorityNone => 'بلا';

  @override
  String get tasksPriorityLow => 'منخفضة';

  @override
  String get tasksPriorityMedium => 'متوسطة';

  @override
  String get tasksPriorityHigh => 'عالية';

  @override
  String tasksPriorityLabel(String level) {
    return 'الأولوية: $level';
  }

  @override
  String get tasksRepeatNever => 'لا تتكرر';

  @override
  String get tasksRepeatDaily => 'كل يوم';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count يوم',
      many: 'كل $count يومًا',
      few: 'كل $count أيام',
      two: 'كل يومين',
      one: 'كل يوم',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'كل أسبوع';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count أسبوع',
      many: 'كل $count أسبوعًا',
      few: 'كل $count أسابيع',
      two: 'كل أسبوعين',
      one: 'كل أسبوع',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'كل شهر';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count شهر',
      many: 'كل $count شهرًا',
      few: 'كل $count أشهر',
      two: 'كل شهرين',
      one: 'كل شهر',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'كل سنة';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count سنة',
      many: 'كل $count سنة',
      few: 'كل $count سنوات',
      two: 'كل سنتين',
      one: 'كل سنة',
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
      'first': 'يوم $name الأول',
      'second': 'يوم $name الثاني',
      'third': 'يوم $name الثالث',
      'fourth': 'يوم $name الرابع',
      'other': 'يوم $name الأخير',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return 'اليوم $day';
  }

  @override
  String get tasksRepeatFromDone => 'بعد الإنجاز';

  @override
  String get tasksRepeatUnitDay => 'يوم';

  @override
  String get tasksRepeatUnitWeek => 'أسبوع';

  @override
  String get tasksRepeatUnitMonth => 'شهر';

  @override
  String get tasksRepeatUnitYear => 'سنة';

  @override
  String get tasksRepeatEvery => 'كل';

  @override
  String get tasksRepeatWeekdays => 'في هذه الأيام';

  @override
  String get tasksRepeatWhichDay => 'أي يوم';

  @override
  String get tasksRepeatAfterDone => 'الحساب من يوم الإنجاز';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'يعتمد الموعد التالي على اليوم الذي تنتهي فيه، لا على اليوم المخطط.';

  @override
  String get tasksRepeatEndDate => 'حتى تاريخ معين';

  @override
  String get tasksRepeatEndTimes => 'عدد من المرات';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مرة',
      many: '$count مرة',
      few: '$count مرات',
      two: 'مرتان',
      one: 'مرة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'عدم التكرار';

  @override
  String get tasksComplete => 'وضع علامة كمنجزة';

  @override
  String get tasksReopen => 'إعادة الفتح';

  @override
  String get tasksCompletedToast => 'تم الإنجاز. عمل رائع.';

  @override
  String tasksCompletedNext(String day) {
    return 'تم الإنجاز. التالية: $day';
  }

  @override
  String get tasksPostponedToast => 'نُقلت إلى الغد';

  @override
  String get tasksDeleteTitle => 'حذف هذه المهمة؟';

  @override
  String tasksSkippedToast(String day) {
    return 'تم التخطي. المرة التالية: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'لم يبقَ شيء لليوم';

  @override
  String get tasksEmptyTodayMessage => 'استمتع بوقتك، أو خطط لشيء صغير.';

  @override
  String get tasksEmptyUpcomingTitle => 'الطريق أمامك خالٍ';

  @override
  String get tasksEmptyUpcomingMessage => 'المهام ذات التاريخ اللاحق ستنتظر هنا.';

  @override
  String get tasksEmptyOverdueTitle => 'كل شيء في موعده';

  @override
  String get tasksEmptyOverdueMessage => 'لا توجد مهمة تجاوزت موعدها.';

  @override
  String get tasksEmptyUndatedTitle => 'لكل مهمة تاريخ';

  @override
  String get tasksEmptyUndatedMessage =>
      'الأفكار والمهام المؤجلة إلى يومٍ ما تنتظر هنا بلا تاريخ.';

  @override
  String get tasksEmptyAllTitle => 'ابدأ بمهمة واحدة';

  @override
  String get tasksEmptyAllMessage => 'اكتب ما يشغل بالك. يمكنك إضافة التفاصيل لاحقًا.';

  @override
  String get tasksEmptyDoneTitle => 'لم يُنجز شيء بعد';

  @override
  String get tasksEmptyDoneMessage => 'المهام المنجزة تتجمع هنا.';

  @override
  String tasksStepsProgress(String done, String total) {
    return 'الخطوات: $done من $total';
  }

  @override
  String get tasksDetail => 'مهمة';

  @override
  String tasksCompletedOn(String day) {
    return 'أُنجزت: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'أُنشئت: $day';
  }

  @override
  String get tasksStartFocus => 'ركّز على هذه';

  @override
  String get tasksFilterTitle => 'الترتيب والتصفية';

  @override
  String get tasksFilterReset => 'إعادة ضبط التصفية';

  @override
  String filterRemove(String name) {
    return 'إزالة عامل التصفية: $name';
  }

  @override
  String get tasksSavedFilters => 'عوامل التصفية المحفوظة';

  @override
  String get tasksFilterName => 'حفظ عامل التصفية باسم…';

  @override
  String get tasksChange => 'تغيير';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تغيير $count مهمة',
      many: 'تم تغيير $count مهمة',
      few: 'تم تغيير $count مهام',
      two: 'تم تغيير مهمتين',
      one: 'تم تغيير مهمة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'الوقت المقدّر';

  @override
  String get tasksNoPlanned => 'بلا تقدير';

  @override
  String get tasksSwipePostpone => 'تأجيل';

  @override
  String get tasksSwipeMove => 'اختيار يوم آخر';

  @override
  String get tasksSort => 'الترتيب حسب';

  @override
  String get tasksSortOwn => 'ترتيبي الخاص';

  @override
  String get tasksSortDue => 'الموعد';

  @override
  String get tasksSortPriority => 'الأولوية';

  @override
  String get tasksSortTitle => 'العنوان';

  @override
  String get tasksSortNewest => 'الأحدث أولًا';

  @override
  String get tasksSelect => 'تحديد مهام';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حُددت $count مهمة',
      many: 'حُددت $count مهمة',
      few: 'حُددت $count مهام',
      two: 'حُددت مهمتان',
      one: 'حُددت مهمة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'تحديد الكل';

  @override
  String get tasksMove => 'نقل';

  @override
  String tasksMovedTo(String day) {
    return 'التاريخ الجديد: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُنجزت $count مهمة',
      many: 'أُنجزت $count مهمة',
      few: 'أُنجزت $count مهام',
      two: 'أُنجزت مهمتان',
      one: 'أُنجزت مهمة واحدة',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حذف $count مهمة؟',
      many: 'حذف $count مهمة؟',
      few: 'حذف $count مهام؟',
      two: 'حذف مهمتين؟',
      one: 'حذف مهمة واحدة؟',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'متأخرة';

  @override
  String get habitsTitle => 'العادات';

  @override
  String get habitsNew => 'عادة جديدة';

  @override
  String get habitsEdit => 'تعديل العادة';

  @override
  String get habitsDetail => 'عادة';

  @override
  String habitsProgressToday(String done, String total) {
    return 'أُنجز $done من $total';
  }

  @override
  String get habitsAllDone => 'أُنجزت كل العادات. جميل.';

  @override
  String get habitsKeepGoing => 'خطوة صغيرة في كل مرة.';

  @override
  String get habitsNoneDue => 'لا شيء مقرر لهذا اليوم.';

  @override
  String get habitsEmptyTitle => 'ازرع عادتك الأولى';

  @override
  String get habitsEmptyMessage => 'اختر شيئًا صغيرًا يمكنك فعله حتى في أسوأ أيامك.';

  @override
  String get habitsFieldName => 'الاسم';

  @override
  String get habitsFieldNameHint => 'مثلًا: قراءة 10 صفحات';

  @override
  String get habitsFieldDescription => 'لماذا هي مهمة';

  @override
  String get habitsFieldDescriptionHint => 'سبب تعود إليه';

  @override
  String get habitsFieldSchedule => 'كم مرة';

  @override
  String get habitsFieldTarget => 'مرات في اليوم';

  @override
  String get habitsFieldUnit => 'الوحدة';

  @override
  String get habitsFieldUnitHint => 'أكواب، دقائق، صفحات…';

  @override
  String get habitsReachTarget => 'إكمال حتى الهدف';

  @override
  String get habitsFocusMinutes => 'يُحسب التركيز بالدقائق';

  @override
  String get habitsFocusMinutesDetail => 'تُضيف جلسة التركيز دقائقها، وإلا فتُحسب مرة واحدة.';

  @override
  String get habitsFieldStart => 'تاريخ البدء';

  @override
  String get habitsFieldReminder => 'تذكير يومي';

  @override
  String get habitsFieldColor => 'اللون';

  @override
  String get habitsFieldIcon => 'الأيقونة';

  @override
  String get habitsScheduleDaily => 'يوميًا';

  @override
  String get habitsScheduleWeekdays => 'أيام';

  @override
  String get habitsSchedulePerWeek => 'أسبوعيًا';

  @override
  String get habitsScheduleInterval => 'مخصص';

  @override
  String get habitsScheduleTimesPerWeek => 'مرات في الأسبوع';

  @override
  String get habitsScheduleEveryDays => 'كل كم يوم';

  @override
  String get habitsLabelDaily => 'كل يوم';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مرة في الأسبوع',
      many: '$count مرة في الأسبوع',
      few: '$count مرات في الأسبوع',
      two: 'مرتان في الأسبوع',
      one: 'مرة في الأسبوع',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل $count يوم',
      many: 'كل $count يومًا',
      few: 'كل $count أيام',
      two: 'كل يومين',
      one: 'كل يوم',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'عطلة نهاية الأسبوع';

  @override
  String get habitsLabelWorkdays => 'أيام العمل';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: 'لا سلسلة بعد',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أسبوع',
      many: '$count أسبوعًا',
      few: '$count أسابيع',
      two: 'أسبوعان',
      one: 'أسبوع واحد',
      zero: 'لا سلسلة بعد',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'السلسلة الحالية';

  @override
  String get habitsStatBest => 'أفضل سلسلة';

  @override
  String get habitsStatMonth => 'آخر 30 يومًا';

  @override
  String get habitsStatWeek => 'هذا الأسبوع';

  @override
  String get habitsStatTotal => 'المجموع';

  @override
  String get habitsHistoryHint => 'اضغط على يوم سابق لتغييره.';

  @override
  String get habitsWeeklyChart => 'النجاح حسب الأسبوع';

  @override
  String get habitsWeeklyChartLabel => 'نسبة النجاح لكل أسبوع من الأسابيع الأخيرة';

  @override
  String habitsMark(String name) {
    return 'وضع علامة إنجاز على $name';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: $done من $total اليوم. أضف واحدة';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: $done من $total اليوم. تغيير العدد';
  }

  @override
  String habitsUnmark(String name) {
    return 'مسح $name لهذا اليوم';
  }

  @override
  String get habitsArchive => 'أرشفة';

  @override
  String get habitsRestore => 'استعادة';

  @override
  String get habitsArchived => 'العادات المؤرشفة';

  @override
  String get habitsArchivedToast => 'أُرشفت العادة';

  @override
  String get habitsRestoredToast => 'استُعيدت العادة';

  @override
  String get habitsArchivedEmpty => 'لا توجد عادات مؤرشفة';

  @override
  String get habitsArchivedEmptyMessage => 'العادات التي تؤرشفها تستريح هنا مع سجلها.';

  @override
  String get habitsDeleteTitle => 'حذف هذه العادة؟';

  @override
  String get habitsDeleteMessage =>
      'يُحذف سجلها كاملًا أيضًا. أرشفها بدلًا من ذلك إن أردت الاحتفاظ به.';

  @override
  String get habitsDone => 'أُنجزت';

  @override
  String get habitsNotDone => 'لم تُنجز';

  @override
  String habitsWeekOf(String day) {
    return 'أسبوع $day';
  }

  @override
  String get habitsReorder => 'تغيير الترتيب';

  @override
  String habitsPausedUntil(String day) {
    return 'متوقفة حتى $day';
  }

  @override
  String get habitsPauseTitle => 'كم من الوقت تريد التوقف؟';

  @override
  String get habitsPauseOpen => 'حتى أستأنفها';

  @override
  String get habitsPauseDetail => 'تبقى سلسلتك كما هي';

  @override
  String get goalsTitle => 'الأهداف';

  @override
  String get goalsNew => 'هدف جديد';

  @override
  String get goalsEdit => 'تعديل الهدف';

  @override
  String get goalsDetail => 'هدف';

  @override
  String get goalsActive => 'النشطة';

  @override
  String get goalsCompleted => 'المحققة';

  @override
  String get goalsShortTerm => 'قصير المدى';

  @override
  String get goalsLongTerm => 'طويل المدى';

  @override
  String get goalsEmptyTitle => 'سمِّ قمتك القادمة';

  @override
  String get goalsEmptyMessage => 'ضع هدفًا، وقسّمه إلى محطات، وشاهده يتقدم.';

  @override
  String get goalsEmptyCompletedTitle => 'أرشيفك في انتظارك';

  @override
  String get goalsEmptyCompletedMessage => 'الأهداف التي تحققها تُحفظ هنا.';

  @override
  String get goalsFieldTitle => 'العنوان';

  @override
  String get goalsFieldTitleHint => 'مثلًا: الجري نصف ماراثون';

  @override
  String get goalsFieldDescription => 'الوصف';

  @override
  String get goalsFieldDescriptionHint => 'ما الذي سيتغير حين تصل؟';

  @override
  String get goalsFieldHorizon => 'المدى';

  @override
  String get goalsFieldStart => 'البداية';

  @override
  String get goalsFieldEnd => 'التاريخ المستهدف';

  @override
  String get goalsFieldNoEnd => 'بلا نهاية';

  @override
  String get goalsFieldTracking => 'قياس التقدم عبر';

  @override
  String get goalsFieldTarget => 'القيمة المستهدفة';

  @override
  String get goalsFieldUnit => 'الوحدة';

  @override
  String get goalsFieldUnitHint => 'كم، صفحات، …';

  @override
  String get goalsFieldMilestones => 'المحطات';

  @override
  String get goalsTrackMilestones => 'المحطات';

  @override
  String get goalsTrackTasks => 'المهام';

  @override
  String get goalsTrackValue => 'رقم';

  @override
  String get goalsMilestoneHint => 'أضف محطة';

  @override
  String get goalsMilestoneRemove => 'إزالة المحطة';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return 'المحطات: $done من $total';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return 'المهام: $done من $total';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value من $target';
  }

  @override
  String get goalsTargetInvalid => 'أدخل رقمًا أكبر من صفر';

  @override
  String get goalsEndBeforeStart => 'التاريخ المستهدف يسبق البداية';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'بقي $days يوم',
      many: 'بقي $days يومًا',
      few: 'بقيت $days أيام',
      two: 'بقي يومان',
      one: 'بقي يوم واحد',
      zero: 'الموعد اليوم',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'متأخر $days يوم',
      many: 'متأخر $days يومًا',
      few: 'متأخر $days أيام',
      two: 'متأخر يومين',
      one: 'متأخر يومًا',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'تحديث القيمة';

  @override
  String get goalsCurrentValue => 'القيمة الحالية';

  @override
  String get goalsComplete => 'إتمام الهدف';

  @override
  String get goalsReopen => 'إعادة فتح الهدف';

  @override
  String goalsCompletedOn(String day) {
    return 'تحقق: $day';
  }

  @override
  String get goalsReadyTitle => 'لقد نجحت';

  @override
  String get goalsReadyMessage => 'كل شيء مكتمل. أتمّ الهدف ليبقى في أرشيفك.';

  @override
  String get goalsLinkedTasks => 'المهام المرتبطة';

  @override
  String get goalsAddTask => 'إضافة مهمة';

  @override
  String get goalsNoTasks => 'لا مهام بعد. أضف الخطوة التالية.';

  @override
  String get goalsNoMilestones => 'لا محطات بعد. عدّل الهدف لإضافتها.';

  @override
  String get goalsChart => 'التقدم عبر الوقت';

  @override
  String get goalsDeleteTitle => 'حذف هذا الهدف؟';

  @override
  String get goalsDeleteMessage => 'تُحذف محطاته. وتبقى المهام المرتبطة.';

  @override
  String get goalsCelebrate => 'تحقق الهدف. هذا يحتاج إلى عزيمة.';

  @override
  String get goalsLinkedHabits => 'العادات المرتبطة';

  @override
  String get goalsNoHabits => 'اربط العادات من شاشة تعديلها، وسيُحسب هنا كل يوم مكتمل.';

  @override
  String get goalsTargetSame => 'لا يمكن أن تتساوى البداية والهدف';

  @override
  String get goalsFieldTimes => 'الأيام المكتملة المطلوبة';

  @override
  String get goalsHabitsHint => 'كل يوم تكمل فيه عادة مرتبطة يُحسب يومًا واحدًا.';

  @override
  String get goalsFieldStartValue => 'قيمة البداية';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done من $total يومًا';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value، نزولًا إلى $target';
  }

  @override
  String get notesTitle => 'الملاحظات';

  @override
  String get notesNew => 'ملاحظة جديدة';

  @override
  String get notesNewChecklist => 'قائمة جديدة';

  @override
  String get notesActive => 'الملاحظات';

  @override
  String get notesFavorites => 'المفضلة';

  @override
  String get notesArchived => 'الأرشيف';

  @override
  String get notesSearchHint => 'ابحث في الملاحظات والوسوم';

  @override
  String get notesPinned => 'المثبتة';

  @override
  String get notesOthers => 'كل ما عداها';

  @override
  String get notesSortEdited => 'آخر تعديل';

  @override
  String get notesEmptyTitle => 'صفحة هادئة';

  @override
  String get notesEmptyMessage => 'أفكار وقوائم وأشياء تستحق البقاء. يحفظ Vaelo أثناء الكتابة.';

  @override
  String get notesEmptyFavorites => 'لا مفضلات بعد';

  @override
  String get notesEmptyFavoritesMessage => 'اضغط على النجمة في أي ملاحظة لتبقى قريبة منك.';

  @override
  String get notesEmptyArchive => 'الأرشيف فارغ';

  @override
  String get notesEmptyArchiveMessage => 'الملاحظات التي تضعها جانبًا يمكن البحث عنها هنا.';

  @override
  String get notesTitleHint => 'العنوان';

  @override
  String get notesBodyHint => 'ابدأ الكتابة…';

  @override
  String get notesItemHint => 'أضف عنصرًا';

  @override
  String get notesItemRemove => 'إزالة العنصر';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'إزالة $count عنصر منجز',
      many: 'إزالة $count عنصرًا منجزًا',
      few: 'إزالة $count عناصر منجزة',
      two: 'إزالة عنصرين منجزين',
      one: 'إزالة عنصر منجز واحد',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت إزالة $count عنصر',
      many: 'تمت إزالة $count عنصرًا',
      few: 'تمت إزالة $count عناصر',
      two: 'تمت إزالة عنصرين',
      one: 'تمت إزالة عنصر واحد',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'نقل العناصر المنجزة إلى الأسفل';

  @override
  String get notesToChecklist => 'تحويل إلى قائمة';

  @override
  String get notesToText => 'تحويل إلى نص';

  @override
  String get notesNowChecklist => 'أصبحت الملاحظة قائمة';

  @override
  String get notesNowText => 'أصبحت القائمة نصًا';

  @override
  String get notesMakeTask => 'تحويلها إلى مهمة';

  @override
  String get notesMakeTasks => 'تحويل العناصر إلى مهام';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت إضافة $count مهمة',
      many: 'تمت إضافة $count مهمة',
      few: 'تمت إضافة $count مهام',
      two: 'تمت إضافة مهمتين',
      one: 'تمت إضافة مهمة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'لا يوجد عنصر مفتوح';

  @override
  String get notesUntitled => 'بلا عنوان';

  @override
  String notesEditedAt(String when) {
    return 'عُدّلت: $when';
  }

  @override
  String get notesSaving => 'جارٍ الحفظ…';

  @override
  String get notesPin => 'تثبيت';

  @override
  String get notesUnpin => 'إلغاء التثبيت';

  @override
  String get notesFavorite => 'إضافة إلى المفضلة';

  @override
  String get notesUnfavorite => 'إزالة من المفضلة';

  @override
  String get notesArchive => 'أرشفة';

  @override
  String get notesUnarchive => 'إخراج من الأرشيف';

  @override
  String get notesArchivedToast => 'أُرشفت الملاحظة';

  @override
  String get notesRestoredToast => 'استُعيدت الملاحظة';

  @override
  String get notesDetails => 'التفاصيل';

  @override
  String get notesColor => 'اللون';

  @override
  String get notesNoColor => 'بلا لون';

  @override
  String get notesDeleteTitle => 'حذف هذه الملاحظة؟';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done من $total';
  }

  @override
  String get notesFormatBold => 'عريض';

  @override
  String get notesFormatItalic => 'مائل';

  @override
  String get notesFormatUnderline => 'تحته خط';

  @override
  String get notesFormatStrike => 'يتوسطه خط';

  @override
  String get notesFormatHighlight => 'تمييز';

  @override
  String get notesFormatHeading => 'عنوان';

  @override
  String get notesFormatBullets => 'قائمة نقطية';

  @override
  String get notesSaveAs => 'حفظ كملف';

  @override
  String get notesPhotosAdd => 'إضافة صور';

  @override
  String notesPhotoOf(String number, String count) {
    return 'الصورة $number من $count';
  }

  @override
  String get notesPhotoRemoved => 'حُذفت الصورة';

  @override
  String photosFull(String count) {
    return 'لا يتسع المكان لأكثر من $count من الصور';
  }

  @override
  String get notesPhotosFailed => 'تعذرت إضافة الصور';

  @override
  String get notesFormatQuote => 'اقتباس';

  @override
  String get financeTitle => 'المال';

  @override
  String get financeAdd => 'قيد جديد';

  @override
  String get financeEdit => 'تعديل القيد';

  @override
  String get financeNet => 'المتبقي هذا الشهر';

  @override
  String get financeNetPast => 'المتبقي';

  @override
  String get financeIncome => 'دخل';

  @override
  String get financeExpense => 'مصروف';

  @override
  String get financeExpenses => 'المصروفات';

  @override
  String get financeIncomes => 'الدخل';

  @override
  String get financeOverallBudget => 'الشهر كاملًا';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return 'أُنفق $spent من $budget';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'بقي $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'يشمل $amount بقيت من الشهر الماضي';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'يشمل $amount بقيت من الأشهر السابقة';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount فوق الميزانية';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return 'تجاوز $name ميزانيته الشهرية بمقدار $amount.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return 'ميزانية $name توشك على النفاد. بقي $amount.';
  }

  @override
  String get financeBudgets => 'الميزانيات';

  @override
  String get financeBudgetsEdit => 'تعديل';

  @override
  String get financeBudgetsEmpty => 'ضع حدًا شهريًا وسيخبرك Vaelo عندما تقترب منه.';

  @override
  String get financeBudgetsSet => 'تحديد الميزانيات';

  @override
  String get financeBudgetsIntro => 'تسري الحدود على كل شهر. اترك الحقل فارغًا إن لم ترد حدًا.';

  @override
  String get financeMonthStart => 'يبدأ الشهر في';

  @override
  String get financeMonthStartDetail => 'في يوم الراتب مثلًا. كل مبالغ الشهر تُحسب منه.';

  @override
  String get financeCarryOver => 'ترحيل المتبقي';

  @override
  String get financeCarryOverDetail =>
      'ما بقي من الميزانية في الشهر الماضي يُضاف إلى هذا الشهر.';

  @override
  String get financeCarryLast => 'من الشهر الماضي فقط';

  @override
  String get financeCarryAll => 'يتراكم كل شهر';

  @override
  String financeBudgetField(String name) {
    return 'الحد الشهري لفئة $name';
  }

  @override
  String get financeBudgetRemove => 'إزالة الحد';

  @override
  String get financeNoLimit => 'بلا حد';

  @override
  String get financeCategories => 'أين ذهب المال';

  @override
  String get financeOther => 'أخرى';

  @override
  String get financeTrend => 'الإنفاق حسب الشهر';

  @override
  String get financeRecent => 'أحدث القيود';

  @override
  String get financeHistory => 'السجل';

  @override
  String get financeHistorySearch => 'ابحث في الأوصاف';

  @override
  String get financeEmptyTitle => 'بداية واضحة';

  @override
  String get financeEmptyMessage => 'أضف ما يدخل وما يخرج. ويُجمع الشهر تلقائيًا.';

  @override
  String get financeFieldAmount => 'المبلغ';

  @override
  String get financeAmountInvalid => 'أدخل مبلغًا أكبر من صفر';

  @override
  String get financeFieldDescription => 'الوصف';

  @override
  String get financeFieldDescriptionHint => 'فيمَ أُنفق؟';

  @override
  String get financeFieldDay => 'التاريخ';

  @override
  String get financeFieldStarred => 'مهم';

  @override
  String get financeFieldStarredDetail => 'يظهر أيضًا على خط حياتك';

  @override
  String get financeFromSubscription => 'سُجّل من اشتراك';

  @override
  String get financeDeleteTitle => 'حذف هذا القيد؟';

  @override
  String get financeDeleteMessage => 'يختفي من كل المجاميع.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'تجديدات متبقية هذا الشهر: $amount';
  }

  @override
  String get entryPartAdd => 'فصل جزء';

  @override
  String get entryPartAddDetail => 'مثل الصابون بين مشتريات الطعام';

  @override
  String get entryPartsTooMuch => 'مجموع الأجزاء أكبر من المبلغ';

  @override
  String get entryReceipt => 'إيصال';

  @override
  String get rulesTitle => 'قواعد الفئات';

  @override
  String get rulesIntro => 'مدفوعات بنكك التي تحوي هذه الكلمات تحصل على فئتها تلقائيًا.';

  @override
  String get rulesNew => 'قاعدة جديدة';

  @override
  String get rulesWords => 'كلمات في الدفعة';

  @override
  String get rulesWordsHint => 'مثل اسم متجر';

  @override
  String get rangeAny => 'أي وقت';

  @override
  String get rangeOwn => 'اختيار الأيام';

  @override
  String get rangeFirst => 'اليوم الأول';

  @override
  String get rangeLast => 'اليوم الأخير';

  @override
  String get accountsTitle => 'الحسابات';

  @override
  String get accountsField => 'الحساب';

  @override
  String get accountsNone => 'بلا حساب';

  @override
  String get accountsNew => 'حساب جديد';

  @override
  String get accountsEdit => 'تعديل الحساب';

  @override
  String get accountsTotal => 'كل الحسابات معًا';

  @override
  String get accountsBalance => 'الرصيد';

  @override
  String get accountsEmptyTitle => 'أين توجد أموالك';

  @override
  String get accountsEmptyMessage => 'أضف حساباتك المصرفية وبطاقاتك ونقودك لترى كم فيها.';

  @override
  String get accountsNameHint => 'مثلًا: الحساب الجاري';

  @override
  String get accountsOpening => 'ما كان فيه في البداية';

  @override
  String get accountsOpeningDetail => 'قبل أول قيد تضيفه في Vaelo.';

  @override
  String get accountsHas => 'مال';

  @override
  String get accountsOwes => 'دين';

  @override
  String get accountsGone => 'حساب محذوف';

  @override
  String get accountsNoMoves => 'يظهر هنا ما يخرج من هذا الحساب وما يدخل إليه.';

  @override
  String get accountsDeleteTitle => 'حذف هذا الحساب؟';

  @override
  String get accountsDeleteMessage => 'تبقى قيوده، لكنها لا تعود تابعة لأي حساب.';

  @override
  String get transfersTitle => 'التحويلات';

  @override
  String get transferNew => 'تحويل المال';

  @override
  String get transferEdit => 'تعديل التحويل';

  @override
  String get transferFrom => 'من';

  @override
  String get transferTo => 'إلى';

  @override
  String transferWay(String from, String to) {
    return 'من $from إلى $to';
  }

  @override
  String transferFromName(String name) {
    return 'من $name';
  }

  @override
  String transferToName(String name) {
    return 'إلى $name';
  }

  @override
  String get transferSame => 'اختر حسابين مختلفين';

  @override
  String get transferNote => 'لا يُحسب التحويل دخلًا ولا مصروفًا.';

  @override
  String get transferDeleteTitle => 'حذف هذا التحويل؟';

  @override
  String get statementTitle => 'كشف حساب';

  @override
  String get statementImport => 'استيراد كشف حساب';

  @override
  String get statementImportDetail =>
      'يضيف المدفوعات من ملف من بنكك: CSV أو OFX أو QIF أو CAMT أو MT940';

  @override
  String get statementEmpty =>
      'لم يُعثر على مدفوعات. اختر ملف CSV أو OFX أو QIF أو CAMT أو MT940 من بنكك.';

  @override
  String get statementNothing => 'لا دفعات بهذه الأعمدة';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دفعة جديدة',
      many: '$count دفعة جديدة',
      few: '$count دفعات جديدة',
      two: 'دفعتان جديدتان',
      one: 'دفعة جديدة واحدة',
      zero: 'لا دفعات جديدة',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دفعة موجودة في Vaelo وستُتخطى.',
      many: '$count دفعة موجودة في Vaelo وستُتخطى.',
      few: '$count دفعات موجودة في Vaelo وستُتخطى.',
      two: 'دفعتان موجودتان في Vaelo وستُتخطيان.',
      one: 'دفعة واحدة موجودة في Vaelo وستُتخطى.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُضيفت $count دفعة',
      many: 'أُضيفت $count دفعة',
      few: 'أُضيفت $count دفعات',
      two: 'أُضيفت دفعتان',
      one: 'أُضيفت دفعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'أعمدة الملف';

  @override
  String statementColumn(String number) {
    return 'العمود $number';
  }

  @override
  String get statementOrder => 'الترتيب في التاريخ';

  @override
  String get statementDayFirst => 'اليوم ثم الشهر';

  @override
  String get statementMonthFirst => 'الشهر ثم اليوم';

  @override
  String get statementIncome => 'عمود منفصل للدخل';

  @override
  String get statementPlus => 'المبالغ بلا علامة ناقص';

  @override
  String get subsTitle => 'الاشتراكات';

  @override
  String get subsNew => 'اشتراك جديد';

  @override
  String get subsEdit => 'تعديل الاشتراك';

  @override
  String get subsPerMonth => 'شهريًا';

  @override
  String get subsPerYear => 'سنويًا';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اشتراك نشط',
      many: '$count اشتراكًا نشطًا',
      few: '$count اشتراكات نشطة',
      two: 'اشتراكان نشطان',
      one: 'اشتراك نشط واحد',
      zero: 'لا اشتراكات نشطة',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'التالي: $name، $day';
  }

  @override
  String get subsUpcoming => 'قريبًا';

  @override
  String get subsPaused => 'متوقفة مؤقتًا';

  @override
  String get subsOver => 'انتهى';

  @override
  String subsInstalment(String number, String total) {
    return '$number من $total';
  }

  @override
  String get subsEmptyTitle => 'لا شيء يتجدد بعد';

  @override
  String get subsEmptyMessage => 'أضف ما تدفعه بانتظام. يُسجَّل كل تجديد كمصروف واحد في يومه.';

  @override
  String get subsFieldName => 'الاسم';

  @override
  String get subsFieldNameHint => 'مثلًا: بث الموسيقى';

  @override
  String get subsFieldCycle => 'دورة الدفع';

  @override
  String get subsWeekly => 'أسبوعيًا';

  @override
  String get subsMonthly => 'شهريًا';

  @override
  String get subsQuarterly => 'كل ثلاثة أشهر';

  @override
  String get subsYearly => 'سنويًا';

  @override
  String get subsPerWeekShort => '/ أسبوع';

  @override
  String get subsPerMonthShort => '/ شهر';

  @override
  String get subsPerQuarterShort => '/ ربع سنة';

  @override
  String get subsPerYearShort => '/ سنة';

  @override
  String get subsFieldStart => 'أول دفعة';

  @override
  String get subsFieldStartDetail => 'التجديدات قبل اليوم لا تُسجَّل';

  @override
  String get subsFieldNote => 'ملاحظة';

  @override
  String get subsFieldNoteHint => 'الباقة أو الحساب أو طريقة الإلغاء';

  @override
  String get subsReminderDay => 'في اليوم نفسه';

  @override
  String get subsPause => 'إيقاف مؤقت';

  @override
  String get subsResume => 'استئناف';

  @override
  String get subsPausedToast => 'متوقف مؤقتًا. لا تجديد حتى تستأنفه.';

  @override
  String get subsResumedToast => 'تم الاستئناف';

  @override
  String get subsDeleteTitle => 'حذف هذا الاشتراك؟';

  @override
  String get subsDeleteMessage => 'الدفعات المسجلة تبقى في سجلك.';

  @override
  String subsRenews(String day) {
    return 'يتجدد: $day';
  }

  @override
  String get subsBookedOnce => 'تُضاف التجديدات إلى مصروفاتك تلقائيًا، مرة واحدة فقط.';

  @override
  String get subsIncome => 'دخل منتظم';

  @override
  String get subsIncomeNew => 'دخل منتظم جديد';

  @override
  String get subsIncomeEdit => 'تعديل الدخل المنتظم';

  @override
  String subsIncomeNext(String day) {
    return 'الدفعة التالية: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'حذف هذا الدخل المنتظم؟';

  @override
  String get calendarTitle => 'التقويم';

  @override
  String get calendarMonth => 'شهر';

  @override
  String get calendarWeek => 'أسبوع';

  @override
  String get calendarDay => 'يوم';

  @override
  String get calendarPreviousDay => 'اليوم السابق';

  @override
  String get calendarNextDay => 'اليوم التالي';

  @override
  String get calendarNewEvent => 'حدث جديد';

  @override
  String get calendarEditEvent => 'تعديل الحدث';

  @override
  String get calendarToday => 'الانتقال إلى اليوم';

  @override
  String get calendarEvents => 'الأحداث';

  @override
  String get calendarFilterTasks => 'المهام';

  @override
  String get calendarFilterHabits => 'العادات';

  @override
  String get calendarFilterGoals => 'الأهداف';

  @override
  String get calendarFilterMoney => 'التجديدات';

  @override
  String get calendarNothing => 'لا شيء مخطط';

  @override
  String get calendarNothingMessage => 'يوم خالٍ. استمتع به أو املأه.';

  @override
  String get calendarUpcoming => 'الأحداث القادمة';

  @override
  String get calendarNoUpcoming => 'لا أحداث في الأيام الستين القادمة.';

  @override
  String get calendarFieldTitle => 'العنوان';

  @override
  String get calendarFieldTitleHint => 'ماذا سيحدث؟';

  @override
  String get calendarFieldAllDay => 'طوال اليوم';

  @override
  String get calendarFieldStarts => 'يبدأ';

  @override
  String get calendarFieldEnds => 'ينتهي';

  @override
  String get calendarFieldLocation => 'المكان';

  @override
  String get calendarFieldLocationHint => 'أين؟';

  @override
  String get calendarFieldNotes => 'ملاحظات';

  @override
  String get calendarFieldNotesHint => 'شيء تريد تذكّره';

  @override
  String get calendarEndInvalid => 'النهاية تسبق البداية';

  @override
  String get calendarDeleteTitle => 'حذف هذا الحدث؟';

  @override
  String get calendarDeleteMessage => 'يُزال الحدث وتذكيره.';

  @override
  String get calendarGoalDue => 'موعد الهدف';

  @override
  String calendarMilestoneDue(String goal) {
    return 'محطة من $goal';
  }

  @override
  String get calendarHabitDone => 'أُنجزت';

  @override
  String get calendarRenewal => 'تجديد اشتراك';

  @override
  String get calendarPreviousWeek => 'الأسبوع السابق';

  @override
  String get calendarNextWeek => 'الأسبوع التالي';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا شيء مخطط',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'حتى $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return '$day فقط';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day وما بعده';
  }

  @override
  String get calendarDeleteAll => 'كل المواعيد';

  @override
  String get calendarFieldUntil => 'التكرار حتى';

  @override
  String get calendarSaveTitle => 'ما الذي تريد تغييره؟';

  @override
  String get focusTitle => 'التركيز';

  @override
  String get focusToday => 'تركيز اليوم';

  @override
  String focusGoalOf(String goal) {
    return 'من هدف $goal';
  }

  @override
  String get focusStart => 'ابدأ التركيز';

  @override
  String get focusPhaseFocus => 'تركيز';

  @override
  String get focusPhaseShortBreak => 'استراحة قصيرة';

  @override
  String get focusPhaseLongBreak => 'استراحة طويلة';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'الجولة $round من $rounds';
  }

  @override
  String get focusPause => 'إيقاف مؤقت';

  @override
  String get focusResume => 'متابعة';

  @override
  String get focusFinish => 'إنهاء الآن';

  @override
  String get focusSkipBreak => 'تخطي الاستراحة';

  @override
  String get focusFinishTitle => 'إنهاء هذه الجلسة؟';

  @override
  String focusFinishMessage(String minutes) {
    return 'يبقى ما ركّزته حتى الآن محفوظًا: $minutes.';
  }

  @override
  String get focusFinishShortMessage => 'مرّ أقل من دقيقة، لذلك لن يُسجَّل شيء.';

  @override
  String get focusPausedState => 'متوقف مؤقتًا';

  @override
  String get focusReturn => 'فتح الجلسة';

  @override
  String focusEndsAt(String time) {
    return 'ينتهي في $time';
  }

  @override
  String focusSince(String time) {
    return 'منذ $time';
  }

  @override
  String get focusPlanTitle => 'الإيقاع';

  @override
  String get focusPlanEdit => 'ضبط الإيقاع';

  @override
  String get focusFieldLength => 'التركيز';

  @override
  String get focusFieldShortBreak => 'استراحة قصيرة';

  @override
  String get focusFieldLongBreak => 'استراحة طويلة';

  @override
  String get focusFieldRounds => 'جولات قبل الاستراحة الطويلة';

  @override
  String get focusFieldGoal => 'الهدف اليومي';

  @override
  String get focusOpenEnded => 'ساعة إيقاف';

  @override
  String get focusOpenEndedDetail => 'تعدّ تصاعديًا حتى تنتهي';

  @override
  String get focusPresets => 'إيقاعاتك';

  @override
  String get focusPresetName => 'حفظ هذا الإيقاع باسم…';

  @override
  String get focusAutoStart => 'المتابعة تلقائيًا';

  @override
  String get focusAutoStartDetail => 'تتوالى الاستراحات والجولات دون لمس ما دام Vaelo مفتوحًا';

  @override
  String get focusKeepAwake => 'إبقاء الشاشة مضاءة';

  @override
  String get focusKeepAwakeDetail => 'أثناء ظهور المؤقت على الشاشة';

  @override
  String get focusTask => 'العمل على';

  @override
  String get focusTaskNone => 'لا شيء محدد';

  @override
  String get focusTaskPick => 'على ماذا ستعمل؟';

  @override
  String get focusDoneTitle => 'أحسنت';

  @override
  String focusDoneMessage(String time) {
    return '$time من الانتباه الكامل.';
  }

  @override
  String get focusBreakDoneTitle => 'هل استرحت؟';

  @override
  String get focusBreakDoneMessage => 'انتهت استراحتك. ابدأ متى شئت.';

  @override
  String get focusStartShortBreak => 'بدء استراحة قصيرة';

  @override
  String get focusStartLongBreak => 'بدء استراحة طويلة';

  @override
  String get focusStartNext => 'بدء الجولة التالية';

  @override
  String get focusLeave => 'يكفي الآن';

  @override
  String focusXp(String xp) {
    return '‎+$xp XP';
  }

  @override
  String get focusWeek => 'هذا الأسبوع';

  @override
  String get focusGoalLine => 'الهدف';

  @override
  String get focusHistory => 'سجل الجلسات';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جلسة',
      many: '$count جلسة',
      few: '$count جلسات',
      two: 'جلستان',
      one: 'جلسة واحدة',
      zero: 'لا جلسات',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'إضافة جلسة';

  @override
  String get focusSessionEdit => 'تعديل الجلسة';

  @override
  String get focusSessionLength => 'وقت التركيز';

  @override
  String get focusSessionAhead => 'ستنتهي هذه الجلسة في المستقبل';

  @override
  String get focusAverage => 'المتوسط لكل يوم نشط';

  @override
  String get focusBestDay => 'أفضل يوم';

  @override
  String get focusSessionFull => 'مكتملة';

  @override
  String get focusSessionPart => 'انتهت مبكرًا';

  @override
  String get focusDeleteTitle => 'حذف هذه الجلسة؟';

  @override
  String get focusDeleteMessage => 'يُزال وقتها ونقاط XP الخاصة بها.';

  @override
  String get focusEmptyTitle => 'مساحة للتفكير';

  @override
  String get focusEmptyMessage => 'اختر شيئًا واحدًا، وشغّل المؤقت، ودع الباقي ينتظر.';

  @override
  String get focusExactTitle => 'دع المؤقت يرن في وقته';

  @override
  String get focusExactMessage =>
      'قد يؤخر Android إشارة النهاية ما لم يُسمح لتطبيق Vaelo بضبط منبهات دقيقة.';

  @override
  String get focusExactAllow => 'سماح';

  @override
  String get focusMinimize => 'تصغير';

  @override
  String get journalTitle => 'اليوميات';

  @override
  String get journalToday => 'كيف كان يومك؟';

  @override
  String get journalWrite => 'اكتب يومية اليوم';

  @override
  String get journalContinue => 'تابع يومية اليوم';

  @override
  String get journalSearch => 'ابحث في يومياتك';

  @override
  String get journalMoodQuestion => 'كيف تشعر؟';

  @override
  String get journalMoodRough => 'صعب';

  @override
  String get journalMoodLow => 'حزين';

  @override
  String get journalMoodSteady => 'هادئ';

  @override
  String get journalMoodGood => 'جيد';

  @override
  String get journalMoodRadiant => 'رائع';

  @override
  String get journalHighlight => 'أجمل لحظة في اليوم';

  @override
  String get journalHighlightHint => 'الأشياء الصغيرة لها قيمتها';

  @override
  String get journalRating => 'كيف سار اليوم إجمالًا؟';

  @override
  String journalRatingValue(String rating) {
    return '$rating من 10';
  }

  @override
  String get journalQuestions => 'ثلاثة أسئلة';

  @override
  String get journalOwnQuestions => 'أسئلتك الخاصة';

  @override
  String get journalOwnIntro => 'تطرحها اليوميات كل يوم.';

  @override
  String get journalQuestionNew => 'سؤال جديد';

  @override
  String get journalQuestionEdit => 'تعديل السؤال';

  @override
  String get journalQuestionHint => 'مثال: ما الذي أضحكني؟';

  @override
  String get journalQuestionDrop => 'التوقف عن السؤال';

  @override
  String get journalQuestionsAside => 'لم تعد تُطرح';

  @override
  String get journalQuestionAgain => 'السؤال مجددًا';

  @override
  String get journalVaeloQuestions => 'أسئلة من Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'ثلاثة كل يوم، ومختلفة دائمًا';

  @override
  String get journalAnswerHint => 'إجابتك';

  @override
  String get journalReflection => 'هل في بالك شيء آخر؟';

  @override
  String get journalReflectionHint => 'اكتب بحرية. يبقى هذا على جهازك.';

  @override
  String get journalPromptGrateful => 'ما الذي تشعر بالامتنان له اليوم؟';

  @override
  String get journalPromptLearned => 'ماذا تعلمت اليوم؟';

  @override
  String get journalPromptProud => 'ما الذي تفخر به اليوم؟';

  @override
  String get journalPromptChallenge => 'ما الذي كان صعبًا، وكيف تعاملت معه؟';

  @override
  String get journalPromptEnergy => 'ما الذي منحك الطاقة، وما الذي أخذها؟';

  @override
  String get journalPromptKindness => 'من كان لطيفًا معك، أو من ساعدت؟';

  @override
  String get journalPromptDifferently => 'ما الذي ستفعله بشكل مختلف؟';

  @override
  String get journalPromptLookingForward => 'ما الذي تتطلع إليه؟';

  @override
  String get journalPromptLetGo => 'ما الذي يمكنك أن تتركه الليلة؟';

  @override
  String get journalEmptyTitle => 'قصتك تبدأ هنا';

  @override
  String get journalEmptyMessage => 'بضعة أسطر صادقة كل يوم. مشفّرة، وعلى هذا الجهاز فقط.';

  @override
  String get journalEntries => 'اليوميات';

  @override
  String get journalMonthEmpty => 'لا يوميات في هذا الشهر.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم متتالٍ',
      many: '$days يومًا متتاليًا',
      few: '$days أيام متتالية',
      two: 'يومان متتاليان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'حذف هذه اليومية؟';

  @override
  String get journalNoWords => 'المزاج فقط';

  @override
  String get journalPrivate => 'خاص. لا يغادر هذا الجهاز أبدًا.';

  @override
  String get journalFuture => 'هذا اليوم لم يأتِ بعد.';

  @override
  String get reviewTitle => 'مراجعة الأسبوع';

  @override
  String get reviewScore => 'نتيجة الأسبوع';

  @override
  String reviewScoreUp(String points) {
    return 'أعلى من الأسبوع السابق بمقدار $points نقطة';
  }

  @override
  String reviewScoreDown(String points) {
    return 'أقل من الأسبوع السابق بمقدار $points نقطة';
  }

  @override
  String get reviewScoreSame => 'مثل الأسبوع السابق';

  @override
  String get reviewScoreNone =>
      'لا بيانات كافية بعد. تظهر النتيجة عندما تخطط أو تسجّل أو تركّز.';

  @override
  String get reviewCompleted => 'المنجزة';

  @override
  String get reviewPostponed => 'المؤجلة';

  @override
  String get reviewHabitRate => 'عادات محفوظة';

  @override
  String get reviewFocusTime => 'وقت التركيز';

  @override
  String get reviewCompletedTasks => 'ما أنجزته';

  @override
  String get reviewPostponedTasks => 'ما انتقل إلى وقت لاحق';

  @override
  String get reviewNoCompleted => 'لم تُنجز أي مهمة هذا الأسبوع.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'و$count أخرى',
      many: 'و$count أخرى',
      few: 'و$count أخرى',
      two: 'واثنان آخران',
      one: 'وواحد آخر',
    );
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'العادات';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done من $expected';
  }

  @override
  String get reviewGoals => 'أهداف تتحرك';

  @override
  String reviewGoalChange(String before, String after) {
    return 'من $before إلى $after';
  }

  @override
  String get reviewNoGoals => 'لم يتحرك أي هدف هذا الأسبوع.';

  @override
  String get reviewMoney => 'المال';

  @override
  String get reviewMoneyNet => 'المتبقي';

  @override
  String get reviewMood => 'متوسط المزاج';

  @override
  String get reviewNotes => 'ملاحظاتك';

  @override
  String get reviewWins => 'ما الذي سار على ما يرام؟';

  @override
  String get reviewWinsHint => 'نجاحات كبيرة وصغيرة';

  @override
  String get reviewLessons => 'ما الذي تأخذه معك؟';

  @override
  String get reviewLessonsHint => 'شيء تحتفظ به أو تغيّره أو توقفه';

  @override
  String get reviewIntentions => 'نوايا هذا الأسبوع';

  @override
  String get reviewNextIntentions => 'ضعها للأسبوع القادم';

  @override
  String get reviewIntentionHint => 'شيء واحد مهم';

  @override
  String get reviewIntentionRemove => 'إزالة النية';

  @override
  String get reviewIntention => 'نية';

  @override
  String get reviewNoIntentions => 'لم يُحدد شيء لهذا الأسبوع.';

  @override
  String get achTitle => 'الإنجازات';

  @override
  String achLevel(String level) {
    return 'المستوى $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP حتى المستوى $level';
  }

  @override
  String get achBadges => 'الشارات';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked من $total';
  }

  @override
  String get achGroupTasks => 'إنجاز المهام';

  @override
  String get achGroupHabits => 'العادات';

  @override
  String get achGroupFocus => 'التركيز';

  @override
  String get achGroupGoals => 'الأهداف';

  @override
  String get achGroupReflection => 'التأمل';

  @override
  String get achGroupConsistency => 'المواظبة';

  @override
  String achProgress(String value, String target) {
    return '$value من $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'نيلت: $day';
  }

  @override
  String get achLocked => 'لم تُنل بعد';

  @override
  String achReward(String xp) {
    return '‎+$xp XP';
  }

  @override
  String get achRewards => 'عوالم الألوان';

  @override
  String get achRewardsMessage => 'المستويات الجديدة تفتح ألوانًا جديدة للتطبيق كله.';

  @override
  String achRewardLocked(String level) {
    return 'يُفتح عند المستوى $level';
  }

  @override
  String get achRewardApplied => 'قيد الاستخدام';

  @override
  String get achHistory => 'سجل XP';

  @override
  String get achHistoryEmpty => 'تظهر نقاط XP هنا بمجرد أن تنجز شيئًا.';

  @override
  String get achXpWeek => 'نقاط XP في آخر 7 أيام';

  @override
  String get achSourceTask => 'أُنجزت مهمة';

  @override
  String get achSourceHabit => 'حُفظت عادة';

  @override
  String get achSourceFocus => 'جلسة تركيز';

  @override
  String get achSourceGoal => 'تحقق هدف';

  @override
  String get achSourceMilestone => 'بلوغ محطة';

  @override
  String get achSourceJournal => 'يومية';

  @override
  String get achSourceReview => 'مراجعة الأسبوع';

  @override
  String get achSourceAchievement => 'شارة جديدة';

  @override
  String get achUnlockedTitle => 'شارة جديدة';

  @override
  String achLevelUpTitle(String level) {
    return 'المستوى $level';
  }

  @override
  String get achLevelUpMessage => 'عملك المثابر بدأ يظهر.';

  @override
  String achLevelUpReward(String name) {
    return 'أصبح $name متاحًا الآن في عوالم الألوان.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'نلت $count شارة',
      many: 'نلت $count شارة',
      few: 'نلت $count شارات',
      two: 'نلت شارتين',
      one: 'نلت شارة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'كنت مشغولًا حقًا. ستجدها كلها في الإنجازات.';

  @override
  String get achContinue => 'متابعة';

  @override
  String get achView => 'عرض الكل';

  @override
  String get auraDawn => 'الفجر';

  @override
  String get auraTide => 'المد';

  @override
  String get auraPolar => 'القطب';

  @override
  String get auraRosewood => 'خشب الورد';

  @override
  String get auraMeadow => 'المرج';

  @override
  String get auraTwilight => 'الشفق';

  @override
  String get auraSolar => 'الشمس';

  @override
  String get badgeFirstStep => 'الخطوة الأولى';

  @override
  String get badgeFirstStepInfo => 'أنجز مهمتك الأولى';

  @override
  String get badgeSteadyHands => 'يد ثابتة';

  @override
  String get badgeSteadyHandsInfo => 'أنجز 25 مهمة';

  @override
  String get badgeCentury => 'المئة';

  @override
  String get badgeCenturyInfo => 'أنجز 100 مهمة';

  @override
  String get badgeUnstoppable => 'لا شيء يوقفك';

  @override
  String get badgeUnstoppableInfo => 'أنجز 500 مهمة';

  @override
  String get badgeEyeOnTheBall => 'العين على الهدف';

  @override
  String get badgeEyeOnTheBallInfo => 'أنجز 20 مهمة ذات أولوية عالية';

  @override
  String get badgeThreeInARow => 'ثلاثة متتالية';

  @override
  String get badgeThreeInARowInfo => 'أنجز مهمة في 3 أيام متتالية';

  @override
  String get badgeWeekOfWins => 'أسبوع الانتصارات';

  @override
  String get badgeWeekOfWinsInfo => 'أنجز مهمة في 7 أيام متتالية';

  @override
  String get badgeMonthOfWins => 'شهر الانتصارات';

  @override
  String get badgeMonthOfWinsInfo => 'أنجز مهمة في 30 يومًا متتاليًا';

  @override
  String get badgeSeedPlanted => 'بذرة مزروعة';

  @override
  String get badgeSeedPlantedInfo => 'سجّل عادة لأول مرة';

  @override
  String get badgeWeekStreak => 'إيقاع';

  @override
  String get badgeWeekStreakInfo => 'حقق سلسلة عادة طولها 7';

  @override
  String get badgeTakingRoot => 'تمدّ جذورها';

  @override
  String get badgeTakingRootInfo => 'حقق سلسلة عادة طولها 21';

  @override
  String get badgeSecondNature => 'طبيعة ثانية';

  @override
  String get badgeSecondNatureInfo => 'حقق سلسلة عادة طولها 66';

  @override
  String get badgeHundredCheckIns => 'مئة مرة';

  @override
  String get badgeHundredCheckInsInfo => 'سجّل العادات 100 مرة';

  @override
  String get badgeDeepBreath => 'نفس عميق';

  @override
  String get badgeDeepBreathInfo => 'أنهِ جلسة تركيزك الأولى';

  @override
  String get badgeInTheZone => 'في قمة التركيز';

  @override
  String get badgeInTheZoneInfo => 'ركّز ساعتين في يوم واحد';

  @override
  String get badgeTenHours => 'عشر ساعات من العمق';

  @override
  String get badgeTenHoursInfo => 'ركّز 10 ساعات إجمالًا';

  @override
  String get badgeFiftyHours => 'سيد الهدوء';

  @override
  String get badgeFiftyHoursInfo => 'ركّز 50 ساعة إجمالًا';

  @override
  String get badgeFirstMilestone => 'على الخريطة';

  @override
  String get badgeFirstMilestoneInfo => 'ابلغ محطتك الأولى';

  @override
  String get badgeSummit => 'القمة';

  @override
  String get badgeSummitInfo => 'حقق هدفًا';

  @override
  String get badgeMountainRange => 'سلسلة جبال';

  @override
  String get badgeMountainRangeInfo => 'حقق 5 أهداف';

  @override
  String get badgeDearDiary => 'مذكراتي العزيزة';

  @override
  String get badgeDearDiaryInfo => 'اكتب يوميتك الأولى';

  @override
  String get badgeHonestWeek => 'أسبوع صادق';

  @override
  String get badgeHonestWeekInfo => 'اكتب في يومياتك 7 أيام متتالية';

  @override
  String get badgePenInHand => 'القلم في اليد';

  @override
  String get badgePenInHandInfo => 'اكتب 25 ملاحظة';

  @override
  String get badgeLookingBack => 'نظرة إلى الوراء';

  @override
  String get badgeLookingBackInfo => 'اكتب أول مراجعة أسبوعية';

  @override
  String get badgeFourSundays => 'أربعة أسابيع';

  @override
  String get badgeFourSundaysInfo => 'اكتب 4 مراجعات أسبوعية';

  @override
  String get badgeLevelFive => 'في صعود';

  @override
  String get badgeLevelFiveInfo => 'ابلغ المستوى 5';

  @override
  String get badgeLevelTen => 'عز الظهيرة';

  @override
  String get badgeLevelTenInfo => 'ابلغ المستوى 10';

  @override
  String get badgeSaveTheDate => 'موعد محفوظ';

  @override
  String get badgeSaveTheDateInfo => 'أضف أول حدث إلى التقويم';

  @override
  String get badgeWellPlanned => 'تخطيط جيد';

  @override
  String get badgeWellPlannedInfo => 'أضف 25 حدثًا إلى التقويم';

  @override
  String get badgeEveryCoin => 'كل قرش مهم';

  @override
  String get badgeEveryCoinInfo => 'سجّل أول دخل أو مصروف';

  @override
  String get badgeClearView => 'صورة واضحة';

  @override
  String get badgeClearViewInfo => 'سجّل الدخل أو المصروفات في 30 يومًا مختلفًا';

  @override
  String get badgeInThePlus => 'فائض';

  @override
  String get badgeInThePlusInfo => 'أنهِ شهرًا دخله أكبر من مصروفاته';

  @override
  String get timelineTitle => 'خط الحياة';

  @override
  String get timelineTasks => 'المهام';

  @override
  String get timelineHabits => 'العادات';

  @override
  String get timelineGoals => 'الأهداف';

  @override
  String get timelineFocus => 'التركيز';

  @override
  String get timelineJournal => 'اليوميات';

  @override
  String get timelineNotes => 'الملاحظات';

  @override
  String get timelineMoney => 'المال';

  @override
  String get timelineBadges => 'الشارات';

  @override
  String get timelineTaskDone => 'أُنجزت مهمة';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'بلغت السلسلة $days',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'بلوغ محطة';

  @override
  String get timelineGoal => 'تحقق هدف';

  @override
  String timelineFocused(String time) {
    return 'تركيز لمدة $time';
  }

  @override
  String get timelineJournalWritten => 'كُتبت يومية';

  @override
  String get timelineNoteWritten => 'كُتبت ملاحظة';

  @override
  String get timelineEvent => 'حدث';

  @override
  String get timelineReview => 'نظرة على أسبوع مضى';

  @override
  String timelineMoneyIn(String amount) {
    return 'دخل $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'إنفاق $amount';
  }

  @override
  String get timelineBadge => 'شارة جديدة';

  @override
  String get timelineEmptyTitle => 'خطك يبدأ اليوم';

  @override
  String get timelineEmptyMessage => 'المهام المنجزة والسلاسل والملاحظات والمحطات تتجمع هنا.';

  @override
  String get timelineAllTime => 'كل الأوقات';

  @override
  String get statsTitle => 'الإحصاءات';

  @override
  String get statsDay => 'يوم';

  @override
  String get statsWeek => 'أسبوع';

  @override
  String get statsMonth => 'شهر';

  @override
  String get statsYear => 'سنة';

  @override
  String statsYearTitle(String year) {
    return 'سنتك $year';
  }

  @override
  String get statsYearBest => 'أقوى شهر';

  @override
  String get statsYearHabit => 'أكثر عادة حافظت عليها';

  @override
  String get statsScore => 'نتيجة الإنتاجية';

  @override
  String get statsScoreInfo => 'كيف تُحسب النتيجة';

  @override
  String get statsScoreExplain =>
      'تزن النتيجة المهام المنجزة (40) والعادات المحفوظة (30) والتركيز مقارنة بهدفك (20) وأيام اليوميات (10). ما لا تستخدمه لا يُحتسب، فلا يخفض النتيجة أبدًا.';

  @override
  String get statsNoData => 'لا شيء مسجل في هذه الفترة';

  @override
  String get statsNoDataMessage => 'خطط لمهمة، أو سجّل عادة، أو ركّز قليلًا.';

  @override
  String get statsGrowth => 'التطور عبر الوقت';

  @override
  String get statsTasks => 'المهام';

  @override
  String get statsTaskRate => 'نسبة الإنجاز';

  @override
  String get statsTasksDone => 'المنجز كل يوم';

  @override
  String get statsTasksDoneMonth => 'المنجز كل شهر';

  @override
  String statsDoneOf(String done, String total) {
    return 'أُنجز $done من $total';
  }

  @override
  String get statsHabits => 'العادات';

  @override
  String get statsHabitRate => 'نسبة النجاح';

  @override
  String statsHabitDone(String done, String expected) {
    return 'حُفظ $done من $expected';
  }

  @override
  String get statsFocus => 'التركيز';

  @override
  String get statsFocusPerDay => 'التركيز كل يوم';

  @override
  String get statsFocusPerMonth => 'التركيز كل شهر';

  @override
  String get statsGoals => 'تقدم الأهداف';

  @override
  String get statsMoney => 'المال';

  @override
  String get statsMoneyPerDay => 'الإنفاق كل يوم';

  @override
  String get statsMood => 'المزاج';

  @override
  String get statsPrevious => 'الفترة السابقة';

  @override
  String get statsNext => 'الفترة التالية';

  @override
  String statsPoints(String points) {
    return '$points نقطة';
  }

  @override
  String statsVersusUp(String points) {
    return '‎+$points مقارنة بالفترة السابقة';
  }

  @override
  String statsVersusDown(String points) {
    return '‎−$points مقارنة بالفترة السابقة';
  }

  @override
  String get statsVersusSame => 'لا تغيير عن الفترة السابقة';

  @override
  String get dashMorning => 'صباح الخير';

  @override
  String get dashAfternoon => 'طاب يومك';

  @override
  String get dashEvening => 'مساء الخير';

  @override
  String get dashNight => 'ليلة هادئة';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting، $name';
  }

  @override
  String get dashDone => 'أُنجز من اليوم';

  @override
  String get dashNothingPlanned => 'لا شيء مخطط بعد';

  @override
  String get dashClear => 'اكتمل كل شيء لليوم';

  @override
  String get dashArcLabel => 'تقدم اليوم';

  @override
  String get dashAgenda => 'التالي';

  @override
  String get dashAgendaEmpty => 'يومك مفتوح. أضف أهم ما لديك.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أولوية',
      many: '$count أولوية',
      few: '$count أولويات',
      two: 'أولويتان',
      one: 'أولوية واحدة',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'قريبًا';

  @override
  String get dashOverdue => 'المتأخرة';

  @override
  String get dashOverdueMove => 'نقل الكل إلى اليوم';

  @override
  String get dashOverdueMoved => 'نُقلت إلى اليوم';

  @override
  String get dashHabits => 'العادات';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done من $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فاتتك $count عادة أمس',
      many: 'فاتتك $count عادة أمس',
      few: 'فاتتك $count عادات أمس',
      two: 'فاتتك عادتان أمس',
      one: 'فاتتك عادة واحدة أمس',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'ابدأ بعادة صغيرة واحدة.';

  @override
  String get dashGoals => 'الأهداف';

  @override
  String get dashGoalsEmpty => 'ما الذي تود الوصول إليه؟';

  @override
  String get dashFocus => 'تركيز اليوم';

  @override
  String get dashFocusStart => 'ابدأ';

  @override
  String get dashMoney => 'المال هذا الشهر';

  @override
  String dashMoneySpent(String month) {
    return 'أُنفق في $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'سجّل أول مصروف في $month.';
  }

  @override
  String get dashMood => 'كيف حالك؟';

  @override
  String get dashReviewReady => 'مراجعتك الأسبوعية جاهزة';

  @override
  String get dashReviewReadyMessage => 'انظر كيف سار الأسبوع وحضّر للأسبوع القادم.';

  @override
  String get dashIntentions => 'نوايا هذا الأسبوع';

  @override
  String get dashIntentionsEmpty => 'اختر ما يهم هذا الأسبوع.';

  @override
  String get dashSpark => 'فكرة لليوم';

  @override
  String get dashMemories => 'في مثل هذا اليوم';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count شهر',
      many: 'قبل $count شهرًا',
      few: 'قبل $count أشهر',
      two: 'قبل شهرين',
      one: 'قبل شهر',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count سنة',
      many: 'قبل $count سنة',
      few: 'قبل $count سنوات',
      two: 'قبل سنتين',
      one: 'قبل سنة',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'تخصيص صفحة اليوم';

  @override
  String get dashCustomizeMessage => 'اسحب لإعادة الترتيب. وأوقف ما لا تحتاجه.';

  @override
  String get dashQuickTask => 'مهمة';

  @override
  String get dashQuickHabit => 'عادة';

  @override
  String get dashQuickGoal => 'هدف';

  @override
  String get dashQuickNote => 'ملاحظة';

  @override
  String get dashQuickExpense => 'مصروف';

  @override
  String get dashQuickIncome => 'دخل';

  @override
  String get dashQuickEvent => 'حدث';

  @override
  String get dashQuickFocus => 'تركيز';

  @override
  String get dashQuickJournal => 'يومية';

  @override
  String get dashCreateTitle => 'ما الذي في بالك؟';

  @override
  String get shareTitle => 'إلى ماذا تريد تحويله؟';

  @override
  String get shareUnknown => 'لا يستطيع Vaelo فتح هذا الملف.';

  @override
  String get spark1 => 'شيء واحد مكتمل خير من خمسة بدأت للتو.';

  @override
  String get spark2 => 'الخطوات الصغيرة كل يوم تصبح مسافة.';

  @override
  String get spark3 => 'ابدأ قبل أن تشعر بالاستعداد.';

  @override
  String get spark4 => 'الراحة جزء من العمل، وليست هروبًا منه.';

  @override
  String get spark5 => 'افعل الصعب واليوم ما زال في أوله.';

  @override
  String get spark6 => 'ما تكرره هو ما ستصبح عليه.';

  @override
  String get spark7 => 'اترك في يومك متسعًا للحظ.';

  @override
  String get spark8 => 'التقدم يحب الرفقة. اربط العادة بشيء تفعله أصلًا.';

  @override
  String get spark9 => 'الخطة الواضحة نوع من الهدوء.';

  @override
  String get spark10 => 'ليس عليك أن تفعل كل شيء. افعل الشيء التالي فقط.';

  @override
  String get spark11 => 'الانتباه أندر الهدايا. امنحه لشيء واحد.';

  @override
  String get spark12 => 'الأمس درس، وليس حكمًا.';

  @override
  String get spark13 => 'اجعل البدء سهلًا والتخطي صعبًا.';

  @override
  String get spark14 => 'قل لا مرة، فتقول نعم لما هو أفضل.';

  @override
  String get spark15 => 'البطيء سلس، والسلس يصل.';

  @override
  String get spark16 => 'احتفِ بالأيام العادية. فهي تحمل الباقي.';

  @override
  String get spark17 => 'إن كان يحتاج إلى دقيقتين، فلتكونا الآن.';

  @override
  String get spark18 => 'تشرق الشمس بهدوء. وكذلك العمل الجيد.';

  @override
  String get spark19 => 'أنهِ اليوم ودعه يمضي.';

  @override
  String get spark20 => 'الفضول يأخذك أبعد مما يفعل الضغط.';

  @override
  String get spark21 => 'اكتبه، فيستطيع عقلك أن يتركه.';

  @override
  String get hubTitle => 'المساحات';

  @override
  String get hubPlan => 'خطّط';

  @override
  String get hubReflect => 'تأمّل';

  @override
  String get hubGrow => 'تطوّر';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حدث اليوم',
      many: '$count حدثًا اليوم',
      few: '$count أحداث اليوم',
      two: 'حدثان اليوم',
      one: 'حدث واحد اليوم',
      zero: 'لا أحداث اليوم',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count هدف نشط',
      many: '$count هدفًا نشطًا',
      few: '$count أهداف نشطة',
      two: 'هدفان نشطان',
      one: 'هدف نشط واحد',
      zero: 'لا أهداف نشطة',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملاحظة',
      many: '$count ملاحظة',
      few: '$count ملاحظات',
      two: 'ملاحظتان',
      one: 'ملاحظة واحدة',
      zero: 'لا ملاحظات بعد',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return 'أُنفق $amount هذا الشهر';
  }

  @override
  String hubFocus(String time) {
    return '$time اليوم';
  }

  @override
  String get hubFocusRunning => 'جلسة جارية';

  @override
  String get hubJournalToday => 'كُتبت اليوم';

  @override
  String get hubJournalOpen => 'لم يُكتب شيء اليوم';

  @override
  String hubReview(String day) {
    return 'أسبوع $day';
  }

  @override
  String hubAchievements(String level) {
    return 'المستوى $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'منذ $date';
  }

  @override
  String get hubStatistics => 'تقارير وتطور';

  @override
  String get hubSettings => 'المظهر والتذكيرات والنسخ';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsName => 'اسمك';

  @override
  String get settingsNameHint => 'هكذا يحييك Vaelo';

  @override
  String get settingsNameNone => 'غير محدد';

  @override
  String get settingsAppearance => 'المظهر';

  @override
  String get settingsThemeSystem => 'النظام';

  @override
  String get settingsThemeLight => 'فاتح';

  @override
  String get settingsThemeDark => 'داكن';

  @override
  String get settingsPureBlack => 'أسود خالص';

  @override
  String get settingsPureBlackDetail => 'يوفر الطاقة على شاشات OLED';

  @override
  String get settingsReducedEffects => 'تقليل المؤثرات';

  @override
  String get settingsReducedEffectsDetail => 'ضبابية وحركة أقل، وأداء أسلس على الهواتف القديمة';

  @override
  String get settingsCelebrations => 'الاحتفالات';

  @override
  String get settingsCelebrationsDetail => 'تعرض رسالة عند كل مستوى جديد وكل شارة';

  @override
  String get settingsRegion => 'اللغة والمنطقة';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsLanguageName => 'العربية';

  @override
  String get settingsLanguageSystem => 'مثل الجهاز';

  @override
  String get settingsCurrency => 'العملة';

  @override
  String get settingsCurrencyDetail => 'يتغير الرمز فقط وتبقى المبالغ كما هي';

  @override
  String get settingsOrganize => 'التنظيم';

  @override
  String get settingsNotifications => 'الإشعارات';

  @override
  String get settingsNotificationsOn => 'مفعّلة';

  @override
  String get settingsNotificationsOff => 'متوقفة';

  @override
  String get settingsData => 'البيانات والنسخ الاحتياطي';

  @override
  String get settingsAbout => 'حول Vaelo';

  @override
  String get settingsMore => 'المزيد';

  @override
  String get settingsFirstWeekday => 'يبدأ الأسبوع يوم';

  @override
  String get settingsDayHours => 'يومي';

  @override
  String get settingsDayHoursDetail => 'يمتد القوس في صفحة اليوم من الوقت الأول إلى الثاني.';

  @override
  String get settingsSwipeRight => 'سحب المهام إلى اليمين';

  @override
  String get settingsSwipeLeft => 'سحب المهام إلى اليسار';

  @override
  String get settingsDayStart => 'يبدأ يومي في';

  @override
  String get settingsDayEnd => 'ينتهي يومي في';

  @override
  String get settingsLock => 'قفل التطبيق';

  @override
  String get settingsLockDetail => 'يُفتح ببصمتك أو وجهك أو رمز PIN للهاتف';

  @override
  String get settingsLockMissing => 'اضبط قفل الشاشة في هاتفك أولًا.';

  @override
  String get settingsLockAfter => 'القفل بعد';

  @override
  String get settingsHideButtons => 'تذكيرات بلا أزرار';

  @override
  String get settingsHideButtonsDetail => 'لا يمكن لأحد إنجاز شيء أو تأجيله دون فتح التطبيق.';

  @override
  String get settingsLockAtOnce => 'فورًا';

  @override
  String get settingsHide => 'الإخفاء في التطبيقات الأخيرة';

  @override
  String get settingsHideDetail =>
      'تظهر هناك بطاقة فارغة. في Android 12 والأقدم يمنع ذلك لقطات الشاشة أيضًا.';

  @override
  String get settingsHideTitles => 'إخفاء العناوين في التذكيرات والأدوات';

  @override
  String get settingsHideTitlesDetail => 'تقول فقط إن هناك شيئًا ينتظر، لا ما هو.';

  @override
  String get settingsPromise => 'كيف تُحمى بياناتك';

  @override
  String get notifTitle => 'الإشعارات';

  @override
  String get notifBlockedTitle => 'الإشعارات متوقفة';

  @override
  String get notifBlockedMessage => 'لا يسمح Android حاليًا لتطبيق Vaelo بإرسال إشعارات إليك.';

  @override
  String get notifAllow => 'سماح';

  @override
  String get notifTopics => 'ذكّرني بـ';

  @override
  String get notifTopicTasks => 'المهام';

  @override
  String get notifTopicHabits => 'العادات';

  @override
  String get notifTopicEvents => 'الأحداث';

  @override
  String get notifTopicSubscriptions => 'تجديد الاشتراكات';

  @override
  String get notifTopicFocus => 'جلسات التركيز والاستراحات';

  @override
  String get notifTopicBudgets => 'الميزانيات التي أوشكت على النفاد';

  @override
  String get notifTopicGoals => 'الأهداف والمحطات';

  @override
  String get notifSummary => 'نظرة على اليوم';

  @override
  String get notifSummaryDetail => 'ما هو مخطط، كل يوم في هذا الوقت';

  @override
  String get notifSnooze => 'مدة التأجيل';

  @override
  String get notifSnoozeDetail => 'عندما تؤجل تذكيرًا';

  @override
  String get notifAllDay => 'وقت تذكير عناصر اليوم الكامل';

  @override
  String get notifAllDayDetail => 'المهام والأحداث بلا وقت، والتجديدات';

  @override
  String get notifExact => 'توقيت دقيق';

  @override
  String get notifExactOn => 'ترن التذكيرات في دقيقتها';

  @override
  String get notifExactOff => 'قد يؤخر Android التذكيرات بضع دقائق';

  @override
  String get notifLocal => 'كل تذكير يُنشأ على هذا الجهاز. لا يُرسل شيء عبر الإنترنت.';

  @override
  String get notifJournalDetail => 'كل يوم، ما لم تكن قد كتبت';

  @override
  String get notifReviewDetail => 'في آخر يوم من الأسبوع';

  @override
  String get notifBackupDetail => 'بعد 30 يومًا من آخر نسخة';

  @override
  String get dataTitle => 'البيانات والنسخ الاحتياطي';

  @override
  String get dataBackup => 'النسخ الاحتياطي';

  @override
  String get dataBackupCreate => 'إنشاء نسخة احتياطية';

  @override
  String get dataBackupPlain => 'من دون كلمة مرور، يمكن لأي شخص لديه الملف أن يقرأه.';

  @override
  String get dataBackupSaved => 'حُفظت النسخة الاحتياطية';

  @override
  String get dataRestore => 'استعادة نسخة احتياطية';

  @override
  String get dataRestoreDetail => 'تحل محل الموجود على هذا الجهاز';

  @override
  String get dataRestoreParts => 'ما الذي تريد استعادته؟';

  @override
  String get dataRestoreTitle => 'استعادة هذه النسخة؟';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'نسخة بتاريخ $date ($rows). يُستبدل كل ما هو موجود الآن في Vaelo.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'ما تحويه نسخة $date لهذه الأجزاء يحل محل الموجود الآن: $parts. ويبقى كل ما عداها كما هو.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سجل',
      many: '$count سجلًا',
      few: '$count سجلات',
      two: 'سجلان',
      one: 'سجل واحد',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'استعادة';

  @override
  String get dataRestored => 'استُعيدت النسخة الاحتياطية';

  @override
  String get dataExport => 'تصدير';

  @override
  String get dataExportDetail => 'ملفات CSV لجداول البيانات';

  @override
  String get dataExportTasks => 'المهام';

  @override
  String get dataExportHabits => 'سجلات العادات';

  @override
  String get dataExportMoney => 'قيود المال';

  @override
  String get dataExportFocus => 'جلسات التركيز';

  @override
  String get dataExportSaved => 'حُفظ الملف';

  @override
  String get dataExportPages => 'ملفات PDF أو ملفات نصية';

  @override
  String get dataExportNotesPhotos => 'بلا صور. يمكن حفظ ملاحظة واحدة مع صورها.';

  @override
  String get exportFormat => 'الحفظ بصيغة';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'يبدو جيدًا على الورق وعلى كل شاشة';

  @override
  String get exportText => 'ملف نصي';

  @override
  String get exportTextDetail => 'الكلمات فقط، يُفتح في كل مكان';

  @override
  String get exportNothing => 'لا يوجد شيء لحفظه بعد.';

  @override
  String get calendarFileExport => 'تصدير التقويم';

  @override
  String get calendarFileExportDetail =>
      'الأحداث والمهام المفتوحة لتطبيقات التقويم الأخرى (.ics)';

  @override
  String get calendarFileImport => 'استيراد تقويم';

  @override
  String get calendarFileImportDetail => 'يضيف الأحداث والمهام من ملف .ics';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'إضافة $count عنصر؟',
      many: 'إضافة $count عنصرًا؟',
      few: 'إضافة $count عناصر؟',
      two: 'إضافة عنصرين؟',
      one: 'إضافة عنصر واحد؟',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'ما هو موجود في Vaelo يبقى كما هو.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر موجودة بالفعل وسيتم تخطيها.',
      many: '$count عنصرًا موجودة بالفعل وسيتم تخطيها.',
      few: '$count عناصر موجودة بالفعل وسيتم تخطيها.',
      two: 'عنصران موجودان بالفعل وسيتم تخطيهما.',
      one: 'عنصر واحد موجود بالفعل وسيتم تخطيه.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يتكرر $count عنصر بطريقة لا يعرفها Vaelo. ستُضاف تواريخها الأولى فقط.',
      many: 'يتكرر $count عنصرًا بطريقة لا يعرفها Vaelo. ستُضاف تواريخها الأولى فقط.',
      few: 'تتكرر $count عناصر بطريقة لا يعرفها Vaelo. ستُضاف تواريخها الأولى فقط.',
      two: 'يتكرر عنصران بطريقة لا يعرفها Vaelo. سيُضاف تاريخهما الأول فقط.',
      one: 'يتكرر عنصر واحد بطريقة لا يعرفها Vaelo. سيُضاف تاريخه الأول فقط.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت إضافة $count عنصر',
      many: 'تمت إضافة $count عنصرًا',
      few: 'تمت إضافة $count عناصر',
      two: 'تمت إضافة عنصرين',
      one: 'تمت إضافة عنصر واحد',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'لا جديد في هذا الملف.';

  @override
  String get calendarFileError => 'هذا الملف ليس تقويمًا.';

  @override
  String get dataReset => 'البدء من جديد';

  @override
  String get dataResetAction => 'حذف كل البيانات';

  @override
  String get dataResetDetail => 'يمسح كل مهمة وملاحظة وقيد وإعداد';

  @override
  String get dataResetTitle => 'حذف كل شيء؟';

  @override
  String get dataResetMessage =>
      'تُزال كل بيانات Vaelo من هذا الجهاز نهائيًا. أنشئ نسخة احتياطية أولًا إن كنت قد تحتاج إليها.';

  @override
  String get dataResetAgainTitle => 'هل أنت متأكد؟';

  @override
  String get dataResetAgainMessage => 'هذه هي الخطوة الأخيرة. لا يمكن التراجع عنها.';

  @override
  String get dataResetConfirm => 'حذف الكل';

  @override
  String get dataErrorNotJson => 'هذا الملف ليس نسخة احتياطية من Vaelo.';

  @override
  String get dataErrorNewer => 'هذه النسخة من إصدار أحدث من Vaelo. حدّث التطبيق أولًا.';

  @override
  String get dataErrorCorrupted => 'هذه النسخة تالفة. لم تتغير بياناتك الحالية.';

  @override
  String get dataErrorSave => 'تعذّر حفظ الملف.';

  @override
  String get dataErrorRead => 'تعذّرت قراءة الملف.';

  @override
  String get dataErrorPassword => 'كلمة المرور هذه لا تفتح النسخة.';

  @override
  String get dataErrorTooLarge => 'هذا الملف كبير جدًا على Vaelo.';

  @override
  String get passwordField => 'كلمة المرور';

  @override
  String get passwordRepeat => 'تكرار كلمة المرور';

  @override
  String get passwordShow => 'إظهار كلمة المرور';

  @override
  String get passwordHide => 'إخفاء كلمة المرور';

  @override
  String passwordShort(int count) {
    return 'استخدم $count أحرف على الأقل';
  }

  @override
  String get passwordDiffers => 'كلمتا المرور مختلفتان';

  @override
  String get dataBackupWithPassword => 'حفظ بكلمة مرور';

  @override
  String get dataBackupWithout => 'حفظ من دون كلمة مرور';

  @override
  String get dataBackupPasswordNote =>
      'لا تُفتح النسخة إلا بكلمة المرور هذه. لا يمكن لأحد استعادتها، فاحتفظ بها في مكان آمن.';

  @override
  String get dataBackupNone => 'لا توجد نسخة احتياطية بعد';

  @override
  String dataBackupLast(String date) {
    return 'آخر نسخة: $date';
  }

  @override
  String get autoBackup => 'نسخ احتياطي تلقائي';

  @override
  String get autoBackupOff => 'يحفظ نسخة كل يوم في مجلد تختاره';

  @override
  String autoBackupOn(String folder) {
    return 'كل يوم في «$folder». يُحتفظ بنسخ من آخر الأيام والأسابيع والأشهر.';
  }

  @override
  String get autoBackupFailed => 'تعذّر حفظ النسخة الأخيرة';

  @override
  String get autoBackupNow => 'حفظ نسخة الآن';

  @override
  String get autoBackupChange => 'تغيير المجلد أو كلمة المرور';

  @override
  String get autoBackupStop => 'إيقاف';

  @override
  String get autoBackupStarted => 'النسخ الاحتياطي التلقائي مفعّل';

  @override
  String get autoBackupFolderError =>
      'لا يستطيع Vaelo حفظ أي شيء في هذا المجلد. اختر مجلدًا آخر.';

  @override
  String get autoBackupToast => 'تعذّر حفظ النسخة الاحتياطية التلقائية. تحقق من المجلد.';

  @override
  String get autoBackupLost => 'توقف النسخ الاحتياطي التلقائي. أعد إعداده من فضلك.';

  @override
  String get dataPasswordTitle => 'لهذه النسخة كلمة مرور';

  @override
  String get dataPasswordOpen => 'فتح';

  @override
  String dataRestoreUndoNote(int days) {
    return 'يمكنك التراجع عن ذلك خلال $days يومًا.';
  }

  @override
  String get dataUndoRestore => 'التراجع عن آخر استعادة';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'تاريخ الاستعادة: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'يعود ما كان في Vaelo قبل الاستعادة ويحل محل الموجود الآن.';

  @override
  String get vaultAside => 'بيانات تعذّر فتحها';

  @override
  String vaultAsideDetail(String day) {
    return 'حُفظت جانبًا: $day. المس للمحاولة مجددًا.';
  }

  @override
  String get vaultAsideTitle => 'هل تريد استعادة هذه البيانات؟';

  @override
  String get vaultAsideMessage => 'ستحل محل كل ما في Vaelo الآن.';

  @override
  String get vaultAsideFailed => 'ما زال فتح هذه البيانات متعذرًا.';

  @override
  String get dataSamples => 'حذف البيانات التجريبية';

  @override
  String get dataSamplesDetail => 'يبقى ما أضفته أو عدّلته بنفسك';

  @override
  String get dataSamplesTitle => 'حذف البيانات التجريبية؟';

  @override
  String get dataSamplesMessage =>
      'تُحذف نهائيًا كل البيانات التجريبية التي لم تعدّلها، مع ما جلبته من XP وشارات. وتبقى أشياؤك أنت.';

  @override
  String get dataSamplesDone => 'حُذفت البيانات التجريبية';

  @override
  String get searchHint => 'البحث في كل شيء';

  @override
  String get searchIdleTitle => 'عمّ تبحث؟';

  @override
  String get searchIdleMessage =>
      'المهام والعادات والأهداف والملاحظات والأحداث والمال واليوميات في مكان واحد.';

  @override
  String get searchNothingMessage => 'جرّب كلمة أخرى أو أقصر.';

  @override
  String get searchRecent => 'عمليات البحث الأخيرة';

  @override
  String get searchForget => 'مسح';

  @override
  String get widgetAllDone => 'أنجزت كل شيء لليوم';

  @override
  String get widgetFree => 'لا شيء مخطط';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شيء للقيام به',
      many: '$count شيئًا للقيام به',
      few: '$count أشياء للقيام بها',
      two: 'شيئان للقيام بهما',
      one: 'شيء واحد للقيام به',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'افتح Vaelo لرؤية يومك';

  @override
  String get lockTitle => 'Vaelo مقفل';

  @override
  String get lockOpen => 'فتح القفل';

  @override
  String get lockReason => 'فتح قفل Vaelo';

  @override
  String get lockGone => 'أُوقف قفل التطبيق لأن هذا الهاتف لم يعد فيه قفل شاشة.';

  @override
  String get trashToast => 'تم الحذف';

  @override
  String get trashRestored => 'تمت الإعادة';

  @override
  String get trashTitle => 'المحذوفة مؤخرًا';

  @override
  String trashNote(int days) {
    return 'يمكنك إعادته خلال $days يومًا من البيانات والنسخ الاحتياطي.';
  }

  @override
  String get trashDayTaken => 'يوجد إدخال لهذا اليوم بالفعل. احذفه أولًا.';

  @override
  String get trashEventGone => 'الحدث الذي ينتمي إليه هذا الموعد لم يعد موجودًا. استعده أولًا.';

  @override
  String get trashEmptyAction => 'إفراغ';

  @override
  String get trashEmptyTitle => 'لا شيء هنا';

  @override
  String trashEmptyMessage(int days) {
    return 'يبقى ما تحذفه هنا $days يومًا قبل أن يختفي نهائيًا.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'تاريخ الحذف: $day';
  }

  @override
  String get csvDate => 'التاريخ';

  @override
  String get csvTitle => 'العنوان';

  @override
  String get csvDone => 'منجز';

  @override
  String get csvDue => 'الموعد';

  @override
  String get csvPriority => 'الأولوية';

  @override
  String get csvCategory => 'الفئة';

  @override
  String get csvTags => 'الوسوم';

  @override
  String get csvHabit => 'العادة';

  @override
  String get csvCount => 'العدد';

  @override
  String get csvTarget => 'الهدف';

  @override
  String get csvProgress => 'التقدم بالنسبة المئوية';

  @override
  String get csvRating => 'التقييم';

  @override
  String get csvText => 'النص';

  @override
  String get csvType => 'النوع';

  @override
  String get csvAmount => 'المبلغ';

  @override
  String get csvCurrency => 'العملة';

  @override
  String get csvDescription => 'الوصف';

  @override
  String get csvStart => 'البداية';

  @override
  String get csvEnd => 'النهاية';

  @override
  String get csvMinutes => 'الدقائق';

  @override
  String get csvTask => 'المهمة';

  @override
  String get csvYes => 'نعم';

  @override
  String get csvNo => 'لا';

  @override
  String get aboutTitle => 'حول التطبيق';

  @override
  String get aboutTagline => 'يومك، في الضوء المناسب.';

  @override
  String aboutVersion(String version, String build) {
    return 'الإصدار $version ($build)';
  }

  @override
  String get aboutDescription =>
      'يجمع Vaelo المهام والعادات والأهداف والملاحظات والمال والتركيز في مكان هادئ واحد. يعمل بلا حساب وبلا إنترنت.';

  @override
  String get aboutPrivacy => 'الخصوصية';

  @override
  String get aboutLicenses => 'تراخيص المصادر المفتوحة';

  @override
  String get errorsTitle => 'قائمة الأخطاء';

  @override
  String get errorsNote =>
      'تبقى هذه القائمة على هاتفك. لا تذكر سوى الموضع الذي حدث فيه خلل في التطبيق، ولا تحوي شيئًا مما كتبته. إذا أبلغت عن مشكلة يمكنك حفظها وإرسالها مع البلاغ.';

  @override
  String get errorsEmptyTitle => 'لا أخطاء';

  @override
  String get errorsEmptyMessage => 'إذا حدث خلل ما، يُسجَّل هنا.';

  @override
  String get errorsClear => 'مسح القائمة';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ترخيص',
      many: '$count ترخيصًا',
      few: '$count تراخيص',
      two: 'ترخيصان',
      one: 'ترخيص واحد',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'مجاني ومفتوح المصدر بموجب ترخيص MIT';

  @override
  String get creditsTitle => 'شكر وتقدير';

  @override
  String get creditsRole => 'التطوير';

  @override
  String creditsText(String name) {
    return 'تصميم Vaelo وتطويره: $name.';
  }

  @override
  String get creditsOpen => 'فتح الملف الشخصي على GitHub';

  @override
  String get creditsFailed => 'لم يتمكن أي تطبيق من فتح الرابط.';

  @override
  String get privacyTitle => 'الخصوصية';

  @override
  String get privacyIntro => 'صُمم Vaelo لتبقى حياتك ملكًا لك.';

  @override
  String get privacyLocalTitle => 'كل شيء يبقى هنا';

  @override
  String get privacyLocal => 'تُحفظ بياناتك على هذا الجهاز فقط. لا حساب ولا خادم ولا سحابة.';

  @override
  String get privacyEncryptedTitle => 'تخزين مشفّر';

  @override
  String get privacyEncrypted => 'قاعدة البيانات مشفّرة بمفتاح عشوائي يحميه Android Keystore.';

  @override
  String get privacyOfflineTitle => 'بلا إذن للإنترنت';

  @override
  String get privacyOffline =>
      'لا يستطيع Vaelo الاتصال بالإنترنت. لا تحليلات ولا إعلانات ولا تتبع.';

  @override
  String get privacyRemindersTitle => 'تذكيرات محلية';

  @override
  String get privacyReminders =>
      'تُنشأ الإشعارات على جهازك وتُخفي محتواها على شاشة القفل إذا ضبطت Android على ذلك. من أجل التذكيرات والأداة، تُحفظ العناوين المعروضة أيضًا خارج قاعدة البيانات المشفرة، في مجلد لا تستطيع التطبيقات الأخرى قراءته.';

  @override
  String get privacyBackupTitle => 'قرار النسخ لك';

  @override
  String get privacyBackup =>
      'لا تغادر البيانات Vaelo إلا عندما تنشئ نسخة احتياطية، أو تختار مجلدًا للنسخ التلقائي، أو تحفظ شيئًا كملف. النسخ السحابي التلقائي في Android متوقف لهذا التطبيق.';

  @override
  String get welcomeTitle => 'مرحبًا بك في Vaelo';

  @override
  String get welcomeMessage =>
      'المهام والعادات والأهداف والملاحظات والمال والتركيز. مكان هادئ واحد، كله على هاتفك.';

  @override
  String get welcomeStart => 'لنبدأ';

  @override
  String get welcomePointOffline => 'يعمل بلا إنترنت وبلا حساب';

  @override
  String get welcomePointPrivate => 'مشفّر وعلى هذا الجهاز فقط';

  @override
  String get welcomePointTogether => 'كل شيء مترابط في عرض واحد';

  @override
  String get setupTitle => 'اجعله لك';

  @override
  String get setupName => 'بماذا يناديك Vaelo؟';

  @override
  String get setupNameHint => 'اسمك (اختياري)';

  @override
  String get setupTheme => 'أي ضوء تفضّل؟';

  @override
  String get setupCurrency => 'عملتك';

  @override
  String get setupContinue => 'متابعة';

  @override
  String get readyTitle => 'ابدأ متى شئت';

  @override
  String get readyMessage => 'ابدأ بصفحة نظيفة، أو تجوّل أولًا مع بيانات تجريبية.';

  @override
  String get readyFresh => 'البدء من الصفر';

  @override
  String get readySample => 'الاستكشاف ببيانات تجريبية';

  @override
  String get readySampleNote =>
      'يمكنك حذف البيانات التجريبية في أي وقت من الإعدادات، البيانات والنسخ الاحتياطي.';

  @override
  String get readyRestore => 'لدي نسخة احتياطية';

  @override
  String get readyLoading => 'جارٍ تجهيز يومك…';

  @override
  String get sampleHabitWalk => 'مشي الصباح';

  @override
  String get sampleHabitRead => 'قراءة 20 صفحة';

  @override
  String get sampleHabitWater => 'شرب الماء';

  @override
  String get sampleHabitStrength => 'تمارين القوة';

  @override
  String get sampleHabitMeditate => 'تأمل';

  @override
  String get sampleHabitPlan => 'التخطيط للغد';

  @override
  String get sampleGoalRun => 'الجري 10 كيلومترات';

  @override
  String get sampleGoalRunInfo => 'زيادة تدريجية: جريتان خفيفتان وجرية طويلة كل أسبوع.';

  @override
  String get sampleGoalRunUnit => 'كم';

  @override
  String get sampleGoalPortfolio => 'إطلاق معرض أعمالي';

  @override
  String get sampleGoalPortfolioInfo => 'موقع صغير فيه خمسة مشاريع أفخر بها.';

  @override
  String get sampleGoalPortfolioStep1 => 'اختيار خمسة مشاريع';

  @override
  String get sampleGoalPortfolioStep2 => 'كتابة دراسات الحالة';

  @override
  String get sampleGoalPortfolioStep3 => 'تصميم الصفحة الرئيسية';

  @override
  String get sampleGoalPortfolioStep4 => 'البناء والتجربة على الهاتف';

  @override
  String get sampleGoalPortfolioStep5 => 'النشر والمشاركة';

  @override
  String get sampleGoalTrip => 'الادخار لرحلة اليابان';

  @override
  String get sampleGoalTripInfo => 'أسبوعان في الربيع: طوكيو وكيوتو والساحل.';

  @override
  String get sampleGoalPhoto => 'إنهاء دورة التصوير';

  @override
  String get sampleGoalPhotoStep1 => 'الضوء والتكوين';

  @override
  String get sampleGoalPhotoStep2 => 'تصوير الشارع';

  @override
  String get sampleGoalPhotoStep3 => 'المشروع النهائي';

  @override
  String get sampleTaskSlides => 'إنهاء العرض الفصلي';

  @override
  String get sampleTaskSlidesInfo => 'عشر شرائح كحد أقصى. البداية بقصة العميل.';

  @override
  String get sampleTaskSlidesStep1 => 'تحديث الأرقام';

  @override
  String get sampleTaskSlidesStep2 => 'تبسيط الرسوم البيانية';

  @override
  String get sampleTaskSlidesStep3 => 'التدرب مرة بصوت عالٍ';

  @override
  String get sampleTaskInbox => 'الرد على ثلاث رسائل مهمة';

  @override
  String get sampleTaskStandup => 'لقاء قصير مع الفريق';

  @override
  String get sampleTaskCase => 'كتابة دراسة الحالة الثانية';

  @override
  String get sampleTaskGroceries => 'شراء بقالة الأسبوع';

  @override
  String get sampleTaskPlants => 'سقي النباتات';

  @override
  String get sampleTaskCall => 'الاتصال بالجدة';

  @override
  String get sampleTaskDentist => 'حجز فحص السيارة';

  @override
  String get sampleTaskBill => 'إرسال الفاتورة';

  @override
  String get sampleTaskHero => 'رسم مسودة الصفحة الرئيسية';

  @override
  String get sampleTaskShoes => 'شراء حذاء جري جديد';

  @override
  String get sampleTaskHotel => 'مقارنة الفنادق في كيوتو';

  @override
  String get sampleTaskReport => 'مراجعة تقرير الفريق';

  @override
  String get sampleTaskPassport => 'تجديد جواز السفر';

  @override
  String get samplePast1 => 'تحضير جدول أعمال الاجتماع';

  @override
  String get samplePast2 => 'ترتيب سطح المكتب';

  @override
  String get samplePast3 => 'دفع فاتورة الكهرباء';

  @override
  String get samplePast4 => 'وضع مخطط للمقال';

  @override
  String get samplePast5 => 'إصلاح مصباح المطبخ';

  @override
  String get samplePast6 => 'نسخ الصور احتياطيًا';

  @override
  String get samplePast7 => 'إرسال الملاحظات لفريق التصميم';

  @override
  String get samplePast8 => 'استلام الطرد';

  @override
  String get samplePast9 => 'التخطيط لرحلة نهاية الأسبوع';

  @override
  String get samplePast10 => 'تحديث جدول المشروع';

  @override
  String get samplePast11 => 'ترتيب مكان العمل';

  @override
  String get samplePast12 => 'تعلّم عشر كلمات جديدة';

  @override
  String get samplePast13 => 'تحضير غداء الغد';

  @override
  String get samplePast14 => 'كتابة ملاحظات الإصدار';

  @override
  String get samplePast15 => 'إعادة كتب المكتبة';

  @override
  String get samplePast16 => 'تمدد لعشر دقائق';

  @override
  String get sampleTagDeep => 'عمل عميق';

  @override
  String get sampleTagQuick => 'سريع';

  @override
  String get sampleTagTravel => 'سفر';

  @override
  String get sampleTagKitchen => 'مطبخ';

  @override
  String get sampleNoteKyotoTitle => 'كيوتو في أربعة أيام';

  @override
  String get sampleNoteKyoto =>
      'الانطلاق مبكرًا\n• فوشيمي إيناري قبل الثامنة\n• الشاي في أوجي في اليوم الثاني\n• ترك عصر يوم بلا خطة\nالشوارع الهادئة خلف المعابد هي الأجمل.';

  @override
  String get sampleNoteIdeasTitle => 'أفكار لمعرض الأعمال';

  @override
  String get sampleNoteIdeas =>
      'إظهار العملية، لا النتيجة فقط.\nصفحة لكل مشروع، وجملة تشرح لماذا كان مهمًا.';

  @override
  String get sampleNoteMarketTitle => 'سوق نهاية الأسبوع';

  @override
  String get sampleNoteMarket1 => 'طماطم';

  @override
  String get sampleNoteMarket2 => 'ريحان طازج';

  @override
  String get sampleNoteMarket3 => 'خبز العجين المخمر';

  @override
  String get sampleNoteMarket4 => 'زيتون';

  @override
  String get sampleNotePastaTitle => 'معكرونة بالليمون';

  @override
  String get sampleNotePasta =>
      'القشر أولًا والعصير أخيرًا. يُحفظ كوب من ماء السلق ويُكمل كل شيء في المقلاة.';

  @override
  String get sampleNoteBooksTitle => 'كتب للقراءة';

  @override
  String get sampleNoteBooks1 => 'رواية على شاطئ البحر';

  @override
  String get sampleNoteBooks2 => 'شيء عن العمارة';

  @override
  String get sampleNoteBooks3 => 'مقالات للقطار';

  @override
  String get sampleNoteMeetingTitle => 'ورشة عمل الفريق';

  @override
  String get sampleNoteMeeting =>
      'القرارات\n• إطلاق شاشة الترحيب الجديدة أولًا\n• التجربة مع خمسة أشخاص قبل نهاية الشهر';

  @override
  String get sampleNoteQuoteTitle => 'يستحق التذكر';

  @override
  String get sampleNoteQuote => 'الوضوح يأتي من الفعل، لا من التفكير في الفعل.';

  @override
  String get sampleMoneySalary => 'الراتب';

  @override
  String get sampleMoneyFreelance => 'تصميم شعار';

  @override
  String get sampleMoneyRent => 'الإيجار';

  @override
  String get sampleMoneyMarket => 'سوق المزارعين';

  @override
  String get sampleMoneySupermarket => 'السوبرماركت';

  @override
  String get sampleMoneyTrain => 'تذكرة القطار';

  @override
  String get sampleMoneyFuel => 'الوقود';

  @override
  String get sampleMoneyCoffee => 'قهوة مع صديق';

  @override
  String get sampleMoneyDinner => 'عشاء في الخارج';

  @override
  String get sampleMoneyLunch => 'غداء في مطعم الزاوية';

  @override
  String get sampleMoneyCinema => 'السينما';

  @override
  String get sampleMoneyBooks => 'المكتبة';

  @override
  String get sampleMoneyPharmacy => 'الصيدلية';

  @override
  String get sampleMoneyShoes => 'سترة شتوية';

  @override
  String get sampleSubMusic => 'بث الموسيقى';

  @override
  String get sampleSubCloud => 'التخزين السحابي';

  @override
  String get sampleSubGym => 'صالة التسلق';

  @override
  String get sampleSubMagazine => 'مجلة تصميم';

  @override
  String get sampleAccountBank => 'الحساب الجاري';

  @override
  String get sampleAccountCash => 'نقد';

  @override
  String get sampleAccountSavings => 'المدخرات';

  @override
  String get sampleEventDinner => 'عشاء مع مايا';

  @override
  String get sampleEventDinnerPlace => 'الحديقة الصغيرة';

  @override
  String get sampleEventWorkshop => 'ورشة عمل الفريق';

  @override
  String get sampleEventWorkshopPlace => 'الغرفة 4';

  @override
  String get sampleEventDentist => 'طبيب الأسنان';

  @override
  String get sampleEventTrip => 'نهاية أسبوع في الجبال';

  @override
  String get sampleEventConcert => 'حفل في الهواء الطلق';

  @override
  String get sampleDay1 => 'قهوة تحت الشمس قبل أن يستيقظ أحد.';

  @override
  String get sampleDay2 => 'سار العرض أفضل من المتوقع.';

  @override
  String get sampleDay3 => 'مكالمة طويلة مع صديق قديم.';

  @override
  String get sampleDay4 => 'وجدت الخطأ الذي أزعجنا طوال أسبوع.';

  @override
  String get sampleDay5 => 'طبخت شيئًا جديدًا، ونجح.';

  @override
  String get sampleDay6 => 'ركضت أبعد من أي وقت مضى.';

  @override
  String get sampleDay7 => 'مساء بلا أي شاشات.';

  @override
  String get sampleDay8 => 'شكرني أحدهم على شيء صغير كنت قد نسيته.';

  @override
  String get sampleDay9 => 'الصفحة الأولى من كتاب رائع جدًا.';

  @override
  String get sampleDay10 => 'مطر على النافذة ولا مكان عليّ الذهاب إليه.';

  @override
  String get sampleReflection1 =>
      'يوم هادئ. لاحظت أنني أعمل أفضل عندما يكون الهاتف في غرفة أخرى.';

  @override
  String get sampleReflection2 => 'اجتماعات كثيرة، لكن المشي إلى البيت أعاد كل شيء إلى مكانه.';

  @override
  String get sampleReflection3 => 'أريد أن تبقى الصباحات بطيئة. فهي تقرر كيف يسير الباقي.';

  @override
  String get sampleAnswer1 => 'أن الوقت كان كافيًا اليوم.';

  @override
  String get sampleAnswer2 => 'البدء هو معظم العمل.';

  @override
  String get sampleWin1 => 'حافظت على سلسلة المشي وأنهيت العرض.';

  @override
  String get sampleWin2 => 'ثلاث أمسيات من التركيز الحقيقي على معرض الأعمال.';

  @override
  String get sampleLesson1 => 'خطط أقل ليوم الاثنين.';

  @override
  String get sampleLesson2 => 'التركيز صباحًا والاجتماعات بعد الظهر.';

  @override
  String get sampleIntention1 => 'إنهاء دراسة الحالة الثانية';

  @override
  String get sampleIntention2 => 'جريتان ومشي طويل';

  @override
  String get sampleIntention3 => 'مساء واحد بلا إنترنت';
}

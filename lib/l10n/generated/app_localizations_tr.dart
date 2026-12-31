// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Kapat';

  @override
  String get commonBack => 'Geri';

  @override
  String get commonCancel => 'Vazgeç';

  @override
  String get commonSave => 'Kaydet';

  @override
  String get commonDone => 'Tamam';

  @override
  String get commonDelete => 'Sil';

  @override
  String get commonEdit => 'Düzenle';

  @override
  String get commonClear => 'Temizle';

  @override
  String get commonUndo => 'Geri al';

  @override
  String get commonRedo => 'Yinele';

  @override
  String get commonAdd => 'Ekle';

  @override
  String get tasksDuplicate => 'Kopyasını oluştur';

  @override
  String get commonNone => 'Yok';

  @override
  String get commonAll => 'Tümü';

  @override
  String get commonMore => 'Diğer seçenekler';

  @override
  String get commonSearch => 'Ara';

  @override
  String get commonFilter => 'Filtrele';

  @override
  String get commonLoading => 'Yükleniyor';

  @override
  String get commonSeeAll => 'Tümünü gör';

  @override
  String get commonOff => 'Kapalı';

  @override
  String get commonOn => 'Açık';

  @override
  String get commonDecrease => 'Azalt';

  @override
  String get commonIncrease => 'Artır';

  @override
  String get commonRequired => 'Bu alan gerekli';

  @override
  String get commonDiscardTitle => 'Kaydetmeden çıkılsın mı?';

  @override
  String get commonDiscardMessage => 'Burada yaptığın değişiklikler kaybolur.';

  @override
  String get commonDiscard => 'Kaydetmeden çık';

  @override
  String get commonNoResults => 'Sonuç bulunamadı';

  @override
  String get commonNoResultsMessage => 'Başka bir kelime ya da daha az filtre dene.';

  @override
  String get errorTitle => 'Bu işlem olmadı';

  @override
  String get errorMessage => 'Verilerin bu cihazda güvende. Lütfen yeniden dene.';

  @override
  String get errorRetry => 'Yeniden dene';

  @override
  String get vaultTitle => 'Vaelo verilerini açamıyor';

  @override
  String get vaultMessage =>
      'Verilerini koruyan anahtar okunamadı. Hiçbir şey silinmedi. Telefonu yeniden başlatmak çoğu zaman işe yarar.';

  @override
  String get vaultMessageKeyGone =>
      'Verilerini koruyan anahtar artık yok, bu yüzden bu verileri kimse açamaz. Onları yalnızca bir yedek geri getirebilir.';

  @override
  String get vaultMessageFull =>
      'Telefonda yer kalmadı. Hiçbir şey silinmedi. Biraz yer aç, sonra yeniden dene.';

  @override
  String get vaultMessageUpgrade =>
      'Verilerin Vaelo\'nun bu sürümüne hazırlanamadı. Hâlâ yerinde ve olduğu gibi duruyor. Telefonu yeniden başlatıp tekrar dene.';

  @override
  String get vaultMessageOther =>
      'Verilerin açılırken bir sorun oluştu. Hiçbir şey silinmedi. Telefonu yeniden başlatmak çoğu zaman işe yarar.';

  @override
  String get vaultRetry => 'Yeniden dene';

  @override
  String get saveFailed => 'Kaydedilemedi. Lütfen tekrar dene.';

  @override
  String get saveRetrying => 'Henüz kaydedilmedi. Vaelo denemeye devam ediyor.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kaydedilmemiş $count metin artık bir not.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Açılamayan veriler silinir, yerine $date tarihli yedek ($rows) gelir.';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Açılamayan veriler $days gün boyunca bir kenarda saklanır, yerine $date tarihli yedek ($rows) gelir.';
  }

  @override
  String get vaultResetMessage =>
      'Açılamayan veriler kalıcı olarak silinir ve Vaelo boş olarak başlar.';

  @override
  String vaultResetAside(int days) {
    return 'Açılamayan veriler $days gün boyunca bir kenarda saklanır ve Vaelo boş olarak başlar. Ayarlar → Veri ve yedek bölümünden onları yeniden açmayı deneyebilirsin.';
  }

  @override
  String get dayToday => 'Bugün';

  @override
  String get dayTomorrow => 'Yarın';

  @override
  String get dayYesterday => 'Dün';

  @override
  String get dayNextWeek => 'Gelecek hafta';

  @override
  String get timeAllDay => 'Tüm gün';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes dk');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds sn');
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours sa');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours sa');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes dk');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => 'Tarih seç';

  @override
  String get pickerTime => 'Saat seç';

  @override
  String get pickerHour => 'Saat';

  @override
  String get pickerMinute => 'Dakika';

  @override
  String pickerUseTime(String time) {
    return '$time olarak ayarla';
  }

  @override
  String get pickerPreviousMonth => 'Önceki ay';

  @override
  String get pickerNextMonth => 'Sonraki ay';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Simge $_temp0';
  }

  @override
  String get hueDawn => 'Şafak turuncusu';

  @override
  String get hueTide => 'Deniz yeşili';

  @override
  String get hueGold => 'Altın';

  @override
  String get hueSky => 'Gök mavisi';

  @override
  String get hueLeaf => 'Yaprak yeşili';

  @override
  String get hueRose => 'Gül';

  @override
  String get hueIris => 'Süsen moru';

  @override
  String get hueClay => 'Kil';

  @override
  String get navToday => 'Bugün';

  @override
  String get navTasks => 'Görevler';

  @override
  String get navHabits => 'Alışkanlıklar';

  @override
  String get navSpaces => 'Alanlar';

  @override
  String get navCreate => 'Yeni bir şey oluştur';

  @override
  String get moduleCalendar => 'Takvim';

  @override
  String get moduleGoals => 'Hedefler';

  @override
  String get moduleNotes => 'Notlar';

  @override
  String get moduleFinance => 'Finans';

  @override
  String get moduleFocus => 'Odak';

  @override
  String get moduleJournal => 'Günlük';

  @override
  String get moduleReview => 'Haftalık değerlendirme';

  @override
  String get moduleAchievements => 'Başarılar';

  @override
  String get moduleTimeline => 'Yaşam çizgisi';

  @override
  String get moduleStatistics => 'İstatistikler';

  @override
  String get moduleSettings => 'Ayarlar';

  @override
  String get categoryPersonal => 'Kişisel';

  @override
  String get categoryWork => 'İş';

  @override
  String get categoryHome => 'Ev';

  @override
  String get categoryErrands => 'Ayak işleri';

  @override
  String get categoryStudy => 'Ders';

  @override
  String get categoryHealth => 'Sağlık';

  @override
  String get categoryMind => 'Zihin';

  @override
  String get categoryMovement => 'Hareket';

  @override
  String get categoryGrowth => 'Gelişim';

  @override
  String get categoryCareer => 'Kariyer';

  @override
  String get categoryWellbeing => 'İyi yaşam';

  @override
  String get categoryLearning => 'Öğrenme';

  @override
  String get categoryFinances => 'Finans';

  @override
  String get categoryRelationships => 'İlişkiler';

  @override
  String get categoryIdeas => 'Fikirler';

  @override
  String get categoryReference => 'Başvuru';

  @override
  String get categoryGroceries => 'Market';

  @override
  String get categoryHousing => 'Konut';

  @override
  String get categoryTransport => 'Ulaşım';

  @override
  String get categoryDining => 'Dışarıda yemek';

  @override
  String get categoryLeisure => 'Eğlence';

  @override
  String get categoryShopping => 'Alışveriş';

  @override
  String get categorySubscriptions => 'Abonelikler';

  @override
  String get categorySalary => 'Maaş';

  @override
  String get categoryFreelance => 'Serbest iş';

  @override
  String get categoryGifts => 'Hediyeler';

  @override
  String get categoryOtherIncome => 'Diğer gelir';

  @override
  String get categoryNone => 'Kategorisiz';

  @override
  String get categoryField => 'Kategori';

  @override
  String get categoryNew => 'Yeni kategori';

  @override
  String get categoryEdit => 'Kategoriyi düzenle';

  @override
  String get categoryName => 'Ad';

  @override
  String get categoryNameHint => 'Örneğin Bahçe';

  @override
  String get categoryColor => 'Renk';

  @override
  String get categoryIcon => 'Simge';

  @override
  String get categoryDeleteTitle => 'Bu kategori silinsin mi?';

  @override
  String get categoryDeleteMessage =>
      'İçindekiler kalır, yalnızca kategorileri kalkar. Varsa bütçesi de silinir.';

  @override
  String get categoriesTitle => 'Kategoriler';

  @override
  String get categoriesTasks => 'Görevler';

  @override
  String get categoriesHabits => 'Alışkanlıklar';

  @override
  String get categoriesGoals => 'Hedefler';

  @override
  String get categoriesNotes => 'Notlar';

  @override
  String get reminderField => 'Hatırlatıcı';

  @override
  String get reminderAdd => 'Saat ekle';

  @override
  String get reminderNone => 'Hatırlatma yok';

  @override
  String get reminderAtTime => 'Tam zamanında';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika önce',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours saat önce');
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days gün önce');
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Bildirimlere izin verilsin mi?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo\'nun sana hatırlatabilmesi için iznin gerekiyor. Hatırlatıcılar yalnızca bu cihazda oluşturulur.';

  @override
  String get reminderPermissionAllow => 'İzin ver';

  @override
  String get reminderBlocked => 'Vaelo bildirimleri Android ayarlarında engellenmiş.';

  @override
  String get reminderOpenSettings => 'Ayarları aç';

  @override
  String get tagsField => 'Etiketler';

  @override
  String get tagsHint => 'Etiket ekle';

  @override
  String tagsRemove(String name) {
    return '$name etiketini kaldır';
  }

  @override
  String get tagsEmptyTitle => 'Henüz etiket yok';

  @override
  String get tagsEmptyMessage => 'Görevlere ve notlara verdiğin etiketler burada toplanır.';

  @override
  String get tagsPageDetail => 'Yeniden adlandır, birleştir veya kaldır';

  @override
  String get tagsEdit => 'Etiketi düzenle';

  @override
  String tagsMerge(String name) {
    return '#$name ile birleştir';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return '#$tag etiketi olan her şey onun yerine #$name alır.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return '#$name her yerden kaldırılsın mı?';
  }

  @override
  String get tagsRemoveMessage => 'Görevler ve notlar yerinde kalır.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count görev');
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Bu artık burada değil';

  @override
  String get commonMissingMessage => 'Silinmiş olabilir. Diğer her şeyi görmek için geri dön.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Zamanı: $when';
  }

  @override
  String get notifyHabitBody => 'Küçük bir adım da sayılır. Hazır olduğunda başla.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days günlük serin bugünü bekliyor.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name yakında yenileniyor';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Bütçe doldu';

  @override
  String get notifyBudgetCloseTitle => 'Bütçe dolmak üzere';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: Bu ay $spent / $budget harcandı.';
  }

  @override
  String get notifyFocusDoneTitle => 'Odak seansı tamamlandı';

  @override
  String get notifyFocusDoneBody => 'Eline sağlık. Mola zamanı.';

  @override
  String get notifyBreakDoneTitle => 'Mola bitti';

  @override
  String get notifyBreakDoneBody => 'Sonraki tura hazır mısın?';

  @override
  String get notifyFocusRunning => 'Odaklanıyorsun';

  @override
  String get notifyBreakRunning => 'Moladasın';

  @override
  String get notifyFocusLiveBody => 'Vaelo\'ya dönmek için dokun.';

  @override
  String get channelTasks => 'Görev hatırlatıcıları';

  @override
  String get channelHabits => 'Alışkanlık hatırlatıcıları';

  @override
  String get channelEvents => 'Etkinlik hatırlatıcıları';

  @override
  String get channelSubscriptions => 'Abonelik yenilemeleri';

  @override
  String get channelFocus => 'Odak ve molalar';

  @override
  String get channelFocusLive => 'Çalışan sayaç';

  @override
  String get channelBudgets => 'Bütçe uyarıları';

  @override
  String get channelJournal => 'Günlük hatırlatıcısı';

  @override
  String get channelReview => 'Haftalık değerlendirme hatırlatıcısı';

  @override
  String get channelBackup => 'Yedek hatırlatıcısı';

  @override
  String get channelGoals => 'Hedef hatırlatıcıları';

  @override
  String get channelSummary => 'Günün özeti';

  @override
  String get notifyActionDone => 'Tamamlandı';

  @override
  String notifyActionSnooze(String time) {
    return '$time sonra';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name yakında geliyor';
  }

  @override
  String get notifyJournalTitle => 'Günün nasıl geçti?';

  @override
  String get notifyJournalBody => 'Günlüğüne birkaç kelime yazman yeter.';

  @override
  String get notifyReviewTitle => 'Geriye bakma zamanı';

  @override
  String get notifyReviewBody => 'Haftan değerlendirilmeye hazır.';

  @override
  String get notifyBackupTitle => 'Yedek alma zamanı';

  @override
  String get notifyBackupNever => 'Henüz bir yedeğin yok.';

  @override
  String notifyBackupLast(String date) {
    return 'Son yedeğin: $date.';
  }

  @override
  String get notifySummaryTitle => 'Bugün seni bekleyenler';

  @override
  String get notifyHidden => 'Görmek için Vaelo\'yu aç.';

  @override
  String get tasksTitle => 'Görevler';

  @override
  String get tasksViewToday => 'Bugün';

  @override
  String get tasksViewUpcoming => 'Yaklaşan';

  @override
  String get tasksViewOverdue => 'Geciken';

  @override
  String get tasksViewAll => 'Açık';

  @override
  String get tasksViewDone => 'Biten';

  @override
  String get tasksSearchHint => 'Görev, etiket ve adım ara';

  @override
  String get tasksQuickAdd => 'Bugün için görev ekle';

  @override
  String get tasksQuickAddAny => 'Görev ekle';

  @override
  String tasksQuickHelp(String time) {
    return '“yarın” gibi bir gün, “her pazartesi” gibi bir düzen, $time gibi bir saat, etiket için #kelime, öncelik için !, !! veya !!! yaz';
  }

  @override
  String get tasksQuickDays =>
      'her, geçen, önceki, sonraki, kara, efsane | namazı, namazına, namazından, pazarı, pazarına | bugün | yarın | öbür gün, yarından sonra | pazartesi, pazartesi günü, bu pazartesi | salı, salı günü, bu salı | çarşamba, çarşamba günü, bu çarşamba | perşembe, perşembe günü, bu perşembe | cuma, cuma günü, bu cuma | cumartesi, cumartesi günü, bu cumartesi | pazar günü, bu pazar';

  @override
  String get tasksQuickRepeats =>
      'her gün, günlük olarak | her hafta, haftalık olarak | her ay, aylık olarak | her yıl, her sene | hafta içi her gün, her iş günü | her pazartesi, pazartesileri | her salı, salıları | her çarşamba, çarşambaları | her perşembe, perşembeleri | her cuma, cumaları | her cumartesi, cumartesileri | her pazar, pazarları | her # günde bir, # günde bir | her # haftada bir, # haftada bir | her # ayda bir, # ayda bir';

  @override
  String tasksQuickAdded(String day) {
    return 'Görev eklendi: $day';
  }

  @override
  String get tasksNew => 'Yeni görev';

  @override
  String get tasksEdit => 'Görevi düzenle';

  @override
  String get tasksFieldTitle => 'Başlık';

  @override
  String get tasksFieldTitleHint => 'Ne yapılması gerekiyor?';

  @override
  String get tasksFieldDescription => 'Açıklama';

  @override
  String get tasksFieldDescriptionHint => 'Ayrıntılar, bağlantılar, notlar';

  @override
  String get tasksFieldPriority => 'Öncelik';

  @override
  String get tasksFieldDue => 'Bitiş tarihi';

  @override
  String get tasksFieldTime => 'Saat';

  @override
  String get tasksFieldRepeat => 'Tekrar';

  @override
  String get tasksFieldGoal => 'Hedef';

  @override
  String get tasksFieldSteps => 'Adımlar';

  @override
  String get tasksNoGoal => 'Bir hedefe bağlı değil';

  @override
  String get tasksNoDate => 'Tarih yok';

  @override
  String get tasksNoTime => 'Herhangi bir saat';

  @override
  String get tasksStepHint => 'Adım ekle';

  @override
  String get tasksStepRemove => 'Adımı kaldır';

  @override
  String get tasksPriorityNone => 'Yok';

  @override
  String get tasksPriorityLow => 'Düşük';

  @override
  String get tasksPriorityMedium => 'Orta';

  @override
  String get tasksPriorityHigh => 'Yüksek';

  @override
  String tasksPriorityLabel(String level) {
    return 'Öncelik: $level';
  }

  @override
  String get tasksRepeatNever => 'Tekrarlanmaz';

  @override
  String get tasksRepeatDaily => 'Her gün';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count günde bir');
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Her hafta';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count haftada bir',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Her ay';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ayda bir');
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Her yıl';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count yılda bir');
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule: $days';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(nth, {
      'first': 'ilk $name',
      'second': 'ikinci $name',
      'third': 'üçüncü $name',
      'fourth': 'dördüncü $name',
      'other': 'son $name',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return 'Ayın $day. günü';
  }

  @override
  String get tasksRepeatFromDone => 'tamamlandıktan sonra';

  @override
  String get tasksRepeatUnitDay => 'Gün';

  @override
  String get tasksRepeatUnitWeek => 'Hafta';

  @override
  String get tasksRepeatUnitMonth => 'Ay';

  @override
  String get tasksRepeatUnitYear => 'Yıl';

  @override
  String get tasksRepeatEvery => 'Sıklık';

  @override
  String get tasksRepeatWeekdays => 'Şu günlerde';

  @override
  String get tasksRepeatWhichDay => 'Hangi gün';

  @override
  String get tasksRepeatAfterDone => 'Tamamlandığı günden say';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'Sonraki tarih, planlanan güne göre değil, bitirdiğin güne göre belirlenir.';

  @override
  String get tasksRepeatEndDate => 'Bir tarihe kadar';

  @override
  String get tasksRepeatEndTimes => 'Belirli sayıda';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kez',
      one: 'Bir kez',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Tekrarlama';

  @override
  String get tasksComplete => 'Bitti olarak işaretle';

  @override
  String get tasksReopen => 'Yeniden aç';

  @override
  String get tasksCompletedToast => 'Bitti. Eline sağlık.';

  @override
  String tasksCompletedNext(String day) {
    return 'Bitti. Sıradaki: $day';
  }

  @override
  String get tasksPostponedToast => 'Yarına taşındı';

  @override
  String get tasksDeleteTitle => 'Bu görev silinsin mi?';

  @override
  String tasksSkippedToast(String day) {
    return 'Atlandı. Sıradaki: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Bugün için bir şey kalmadı';

  @override
  String get tasksEmptyTodayMessage => 'Boşluğun tadını çıkar ya da küçük bir şey planla.';

  @override
  String get tasksEmptyUpcomingTitle => 'Önün açık';

  @override
  String get tasksEmptyUpcomingMessage => 'İleri tarihli görevler burada bekler.';

  @override
  String get tasksEmptyOverdueTitle => 'Her şey yolunda';

  @override
  String get tasksEmptyOverdueMessage => 'Tarihi geçmiş görev yok.';

  @override
  String get tasksEmptyUndatedTitle => 'Her görevin bir tarihi var';

  @override
  String get tasksEmptyUndatedMessage =>
      'Fikirler ve bir gün yapılacak tarihsiz görevler burada bekler.';

  @override
  String get tasksEmptyAllTitle => 'Tek bir görevle başla';

  @override
  String get tasksEmptyAllMessage => 'Aklındakini yaz. Ayrıntıları sonra ekleyebilirsin.';

  @override
  String get tasksEmptyDoneTitle => 'Henüz biten bir şey yok';

  @override
  String get tasksEmptyDoneMessage => 'Tamamlanan görevler burada toplanır.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done/$total adım';
  }

  @override
  String get tasksDetail => 'Görev';

  @override
  String tasksCompletedOn(String day) {
    return 'Tamamlandı: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Oluşturuldu: $day';
  }

  @override
  String get tasksStartFocus => 'Buna odaklan';

  @override
  String get tasksFilterTitle => 'Sırala ve filtrele';

  @override
  String get tasksFilterReset => 'Filtreleri sıfırla';

  @override
  String filterRemove(String name) {
    return 'Filtreyi kaldır: $name';
  }

  @override
  String get tasksSavedFilters => 'Kayıtlı filtreler';

  @override
  String get tasksFilterName => 'Bu filtreyi şu adla kaydet…';

  @override
  String get tasksChange => 'Değiştir';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count görev değiştirildi',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Tahmini süre';

  @override
  String get tasksNoPlanned => 'Tahmin yok';

  @override
  String get tasksSwipePostpone => 'Ertele';

  @override
  String get tasksSwipeMove => 'Başka bir gün seç';

  @override
  String get tasksSort => 'Sıralama';

  @override
  String get tasksSortOwn => 'Kendi sıram';

  @override
  String get tasksSortDue => 'Bitiş tarihi';

  @override
  String get tasksSortPriority => 'Öncelik';

  @override
  String get tasksSortTitle => 'Başlık';

  @override
  String get tasksSortNewest => 'Önce en yeni';

  @override
  String get tasksSelect => 'Görev seç';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count görev seçildi',
    );
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Tümünü seç';

  @override
  String get tasksMove => 'Taşı';

  @override
  String tasksMovedTo(String day) {
    return 'Taşındı: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count görev tamamlandı',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count görev silinsin mi?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Gecikti';

  @override
  String get habitsTitle => 'Alışkanlıklar';

  @override
  String get habitsNew => 'Yeni alışkanlık';

  @override
  String get habitsEdit => 'Alışkanlığı düzenle';

  @override
  String get habitsDetail => 'Alışkanlık';

  @override
  String habitsProgressToday(String done, String total) {
    return '$done/$total tamamlandı';
  }

  @override
  String get habitsAllDone => 'Hepsi tamam. Harika.';

  @override
  String get habitsKeepGoing => 'Her seferinde küçük bir adım.';

  @override
  String get habitsNoneDue => 'Bu gün için planlanan bir şey yok.';

  @override
  String get habitsEmptyTitle => 'İlk alışkanlığını büyüt';

  @override
  String get habitsEmptyMessage =>
      'En kötü gününde bile yapabileceğin kadar küçük bir şey seç.';

  @override
  String get habitsFieldName => 'Ad';

  @override
  String get habitsFieldNameHint => 'Örneğin 10 sayfa oku';

  @override
  String get habitsFieldDescription => 'Neden önemli';

  @override
  String get habitsFieldDescriptionHint => 'Geri dönmen için bir sebep';

  @override
  String get habitsFieldSchedule => 'Ne sıklıkla';

  @override
  String get habitsFieldTarget => 'Günde kaç kez';

  @override
  String get habitsFieldUnit => 'Birim';

  @override
  String get habitsFieldUnitHint => 'bardak, dakika, sayfa…';

  @override
  String get habitsReachTarget => 'Hedefe tamamla';

  @override
  String get habitsFocusMinutes => 'Odak dakika olarak sayılsın';

  @override
  String get habitsFocusMinutesDetail =>
      'Odak seansı, süresini dakika olarak ekler. Kapalıyken bir kez sayılır.';

  @override
  String get habitsFieldStart => 'Başlangıç tarihi';

  @override
  String get habitsFieldReminder => 'Günlük hatırlatıcı';

  @override
  String get habitsFieldColor => 'Renk';

  @override
  String get habitsFieldIcon => 'Simge';

  @override
  String get habitsScheduleDaily => 'Her gün';

  @override
  String get habitsScheduleWeekdays => 'Günler';

  @override
  String get habitsSchedulePerWeek => 'Haftalık';

  @override
  String get habitsScheduleInterval => 'Özel';

  @override
  String get habitsScheduleTimesPerWeek => 'Haftada kaç kez';

  @override
  String get habitsScheduleEveryDays => 'Kaç günde bir';

  @override
  String get habitsLabelDaily => 'Her gün';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Haftada $count kez',
      one: 'Haftada bir',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count günde bir');
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'Hafta sonları';

  @override
  String get habitsLabelWorkdays => 'Hafta içi';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
      one: '$count gün',
      zero: 'Henüz seri yok',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hafta',
      one: '$count hafta',
      zero: 'Henüz seri yok',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Güncel seri';

  @override
  String get habitsStatBest => 'En iyi seri';

  @override
  String get habitsStatMonth => 'Son 30 gün';

  @override
  String get habitsStatWeek => 'Bu hafta';

  @override
  String get habitsStatTotal => 'Toplam';

  @override
  String get habitsHistoryHint => 'Değiştirmek için geçmiş bir güne dokun.';

  @override
  String get habitsWeeklyChart => 'Haftalara göre başarı';

  @override
  String get habitsWeeklyChartLabel => 'Son haftaların her biri için başarı oranı';

  @override
  String habitsMark(String name) {
    return '$name alışkanlığını tamamlandı olarak işaretle';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: Bugün $done/$total. Bir ekle';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: bugün $done / $total. Sayıyı değiştir';
  }

  @override
  String habitsUnmark(String name) {
    return '$name için bu günü temizle';
  }

  @override
  String get habitsArchive => 'Arşivle';

  @override
  String get habitsRestore => 'Geri getir';

  @override
  String get habitsArchived => 'Arşivlenen alışkanlıklar';

  @override
  String get habitsArchivedToast => 'Alışkanlık arşivlendi';

  @override
  String get habitsRestoredToast => 'Alışkanlık geri getirildi';

  @override
  String get habitsArchivedEmpty => 'Arşivde alışkanlık yok';

  @override
  String get habitsArchivedEmptyMessage =>
      'Arşivlediğin alışkanlıklar geçmişleriyle burada dinlenir.';

  @override
  String get habitsDeleteTitle => 'Bu alışkanlık silinsin mi?';

  @override
  String get habitsDeleteMessage =>
      'Bütün geçmişi de silinir. Kaydı saklamak istersen arşivle.';

  @override
  String get habitsDone => 'Yapıldı';

  @override
  String get habitsNotDone => 'Yapılmadı';

  @override
  String habitsWeekOf(String day) {
    return '$day haftası';
  }

  @override
  String get habitsReorder => 'Sırayı değiştir';

  @override
  String habitsPausedUntil(String day) {
    return '$day gününe kadar duraklatıldı';
  }

  @override
  String get habitsPauseTitle => 'Ne kadar ara vermek istiyorsun?';

  @override
  String get habitsPauseOpen => 'Ben devam ettirene kadar';

  @override
  String get habitsPauseDetail => 'Serin olduğu gibi kalır';

  @override
  String get goalsTitle => 'Hedefler';

  @override
  String get goalsNew => 'Yeni hedef';

  @override
  String get goalsEdit => 'Hedefi düzenle';

  @override
  String get goalsDetail => 'Hedef';

  @override
  String get goalsActive => 'Etkin';

  @override
  String get goalsCompleted => 'Tamamlanan';

  @override
  String get goalsShortTerm => 'Kısa vadeli';

  @override
  String get goalsLongTerm => 'Uzun vadeli';

  @override
  String get goalsEmptyTitle => 'Sıradaki zirveni belirle';

  @override
  String get goalsEmptyMessage => 'Bir hedef koy, aşamalara böl ve ilerleyişini izle.';

  @override
  String get goalsEmptyCompletedTitle => 'Arşivin seni bekliyor';

  @override
  String get goalsEmptyCompletedMessage => 'Tamamladığın hedefler burada saklanır.';

  @override
  String get goalsFieldTitle => 'Başlık';

  @override
  String get goalsFieldTitleHint => 'Örneğin Yarı maraton koş';

  @override
  String get goalsFieldDescription => 'Açıklama';

  @override
  String get goalsFieldDescriptionHint => 'Oraya vardığında ne farklı olacak?';

  @override
  String get goalsFieldHorizon => 'Vade';

  @override
  String get goalsFieldStart => 'Başlangıç';

  @override
  String get goalsFieldEnd => 'Hedef tarih';

  @override
  String get goalsFieldNoEnd => 'Ucu açık';

  @override
  String get goalsFieldTracking => 'İlerleme ölçüsü';

  @override
  String get goalsFieldTarget => 'Hedef değer';

  @override
  String get goalsFieldUnit => 'Birim';

  @override
  String get goalsFieldUnitHint => 'km, sayfa, …';

  @override
  String get goalsFieldMilestones => 'Aşamalar';

  @override
  String get goalsTrackMilestones => 'Aşamalar';

  @override
  String get goalsTrackTasks => 'Görevler';

  @override
  String get goalsTrackValue => 'Bir sayı';

  @override
  String get goalsMilestoneHint => 'Aşama ekle';

  @override
  String get goalsMilestoneRemove => 'Aşamayı kaldır';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done/$total aşama';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done/$total görev';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value / $target';
  }

  @override
  String get goalsTargetInvalid => 'Sıfırdan büyük bir sayı gir';

  @override
  String get goalsEndBeforeStart => 'Hedef tarih başlangıçtan önce';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days gün kaldı',
      one: '$days gün kaldı',
      zero: 'Son gün bugün',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days gün geçti');
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Değeri güncelle';

  @override
  String get goalsCurrentValue => 'Güncel değer';

  @override
  String get goalsComplete => 'Hedefi tamamla';

  @override
  String get goalsReopen => 'Hedefi yeniden aç';

  @override
  String goalsCompletedOn(String day) {
    return 'Tamamlandı: $day';
  }

  @override
  String get goalsReadyTitle => 'Başardın';

  @override
  String get goalsReadyMessage => 'Her şey tamam. Arşivinde saklamak için hedefi tamamla.';

  @override
  String get goalsLinkedTasks => 'Bağlı görevler';

  @override
  String get goalsAddTask => 'Görev ekle';

  @override
  String get goalsNoTasks => 'Henüz görev yok. Sıradaki adımı ekle.';

  @override
  String get goalsNoMilestones => 'Henüz aşama yok. Eklemek için hedefi düzenle.';

  @override
  String get goalsChart => 'Zaman içinde ilerleme';

  @override
  String get goalsDeleteTitle => 'Bu hedef silinsin mi?';

  @override
  String get goalsDeleteMessage => 'Aşamaları silinir. Bağlı görevler kalır.';

  @override
  String get goalsCelebrate => 'Hedefe ulaştın. Bu azim isterdi.';

  @override
  String get goalsLinkedHabits => 'Bağlı alışkanlıklar';

  @override
  String get goalsNoHabits =>
      'Alışkanlıkları düzenleme ekranından bağla; tamamladığın her gün burada sayılır.';

  @override
  String get goalsTargetSame => 'Başlangıç ve hedef aynı olamaz';

  @override
  String get goalsFieldTimes => 'Tamamlanacak gün sayısı';

  @override
  String get goalsHabitsHint => 'Bağlı bir alışkanlığı tamamladığın her gün bir sayılır.';

  @override
  String get goalsFieldStartValue => 'Başlangıç değeri';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done / $total gün';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, hedef en az $target';
  }

  @override
  String get notesTitle => 'Notlar';

  @override
  String get notesNew => 'Yeni not';

  @override
  String get notesNewChecklist => 'Yeni liste';

  @override
  String get notesActive => 'Notlar';

  @override
  String get notesFavorites => 'Favoriler';

  @override
  String get notesArchived => 'Arşiv';

  @override
  String get notesSearchHint => 'Not ve etiket ara';

  @override
  String get notesPinned => 'Sabitlenen';

  @override
  String get notesOthers => 'Diğerleri';

  @override
  String get notesSortEdited => 'Son düzenlenen';

  @override
  String get notesEmptyTitle => 'Sessiz bir sayfa';

  @override
  String get notesEmptyMessage =>
      'Fikirler, listeler, saklamaya değer şeyler. Vaelo sen yazarken kaydeder.';

  @override
  String get notesEmptyFavorites => 'Henüz favori yok';

  @override
  String get notesEmptyFavoritesMessage =>
      'El altında tutmak için notun içindeki yıldıza dokun.';

  @override
  String get notesEmptyArchive => 'Arşiv boş';

  @override
  String get notesEmptyArchiveMessage => 'Kaldırdığın notlar burada aranabilir kalır.';

  @override
  String get notesTitleHint => 'Başlık';

  @override
  String get notesBodyHint => 'Yazmaya başla…';

  @override
  String get notesItemHint => 'Madde ekle';

  @override
  String get notesItemRemove => 'Maddeyi kaldır';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Biten $count maddeyi kaldır',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count madde kaldırıldı',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Biten maddeleri alta taşı';

  @override
  String get notesToChecklist => 'Kontrol listesine çevir';

  @override
  String get notesToText => 'Metne çevir';

  @override
  String get notesNowChecklist => 'Not artık bir kontrol listesi';

  @override
  String get notesNowText => 'Kontrol listesi artık bir metin';

  @override
  String get notesMakeTask => 'Göreve dönüştür';

  @override
  String get notesMakeTasks => 'Maddeleri göreve dönüştür';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count görev eklendi',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Açık madde yok';

  @override
  String get notesUntitled => 'Adsız';

  @override
  String notesEditedAt(String when) {
    return 'Düzenlendi: $when';
  }

  @override
  String get notesSaving => 'Kaydediliyor…';

  @override
  String get notesPin => 'Sabitle';

  @override
  String get notesUnpin => 'Sabitlemeyi kaldır';

  @override
  String get notesFavorite => 'Favorilere ekle';

  @override
  String get notesUnfavorite => 'Favorilerden çıkar';

  @override
  String get notesArchive => 'Arşivle';

  @override
  String get notesUnarchive => 'Arşivden çıkar';

  @override
  String get notesArchivedToast => 'Not arşivlendi';

  @override
  String get notesRestoredToast => 'Not geri getirildi';

  @override
  String get notesDetails => 'Ayrıntılar';

  @override
  String get notesColor => 'Renk';

  @override
  String get notesNoColor => 'Renksiz';

  @override
  String get notesDeleteTitle => 'Bu not silinsin mi?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done/$total';
  }

  @override
  String get notesFormatBold => 'Kalın';

  @override
  String get notesFormatItalic => 'İtalik';

  @override
  String get notesFormatUnderline => 'Altı çizili';

  @override
  String get notesFormatStrike => 'Üstü çizili';

  @override
  String get notesFormatHighlight => 'Vurgula';

  @override
  String get notesFormatHeading => 'Başlık';

  @override
  String get notesFormatBullets => 'Madde listesi';

  @override
  String get notesSaveAs => 'Dosya olarak kaydet';

  @override
  String get notesPhotosAdd => 'Fotoğraf ekle';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Fotoğraf $number/$count';
  }

  @override
  String get notesPhotoRemoved => 'Fotoğraf silindi';

  @override
  String photosFull(String count) {
    return 'Buraya en fazla $count fotoğraf sığar';
  }

  @override
  String get notesPhotosFailed => 'Fotoğraflar eklenemedi';

  @override
  String get notesFormatQuote => 'Alıntı';

  @override
  String get financeTitle => 'Finans';

  @override
  String get financeAdd => 'Yeni kayıt';

  @override
  String get financeEdit => 'Kaydı düzenle';

  @override
  String get financeNet => 'Bu ay kalan';

  @override
  String get financeNetPast => 'Kalan';

  @override
  String get financeIncome => 'Gelir';

  @override
  String get financeExpense => 'Gider';

  @override
  String get financeExpenses => 'Giderler';

  @override
  String get financeIncomes => 'Gelirler';

  @override
  String get financeOverallBudget => 'Tüm ay';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$spent / $budget harcandı';
  }

  @override
  String financeBudgetLeft(String amount) {
    return '$amount kaldı';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Geçen aydan kalan $amount dahil';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Önceki aylardan kalan $amount dahil';
  }

  @override
  String financeBudgetOver(String amount) {
    return 'Bütçe $amount aşıldı';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name aylık bütçesini $amount aştı.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name bütçesi bitmek üzere. Kalan: $amount.';
  }

  @override
  String get financeBudgets => 'Bütçeler';

  @override
  String get financeBudgetsEdit => 'Düzenle';

  @override
  String get financeBudgetsEmpty => 'Aylık bir sınır koy, azaldığında Vaelo haber versin.';

  @override
  String get financeBudgetsSet => 'Bütçe belirle';

  @override
  String get financeBudgetsIntro =>
      'Sınırlar her ay için geçerlidir. Sınır istemiyorsan alanı boş bırak.';

  @override
  String get financeMonthStart => 'Ayın başladığı gün';

  @override
  String get financeMonthStartDetail =>
      'Örneğin maaş günü. Bir aya ait bütün para rakamları buna uyar.';

  @override
  String get financeCarryOver => 'Kalanı devret';

  @override
  String get financeCarryOverDetail => 'Bir bütçeden geçen ay ne kaldıysa bu aya eklenir.';

  @override
  String get financeCarryLast => 'Sadece geçen aydan';

  @override
  String get financeCarryAll => 'Her ay birikerek artar';

  @override
  String financeBudgetField(String name) {
    return '$name için aylık sınır';
  }

  @override
  String get financeBudgetRemove => 'Sınırı kaldır';

  @override
  String get financeNoLimit => 'Sınır yok';

  @override
  String get financeCategories => 'Nereye gitti';

  @override
  String get financeOther => 'Diğer';

  @override
  String get financeTrend => 'Aylara göre harcama';

  @override
  String get financeRecent => 'Son kayıtlar';

  @override
  String get financeHistory => 'Geçmiş';

  @override
  String get financeHistorySearch => 'Açıklamalarda ara';

  @override
  String get financeEmptyTitle => 'Temiz bir başlangıç';

  @override
  String get financeEmptyMessage => 'Gireni ve çıkanı ekle. Ay kendini toplar.';

  @override
  String get financeFieldAmount => 'Tutar';

  @override
  String get financeAmountInvalid => 'Sıfırdan büyük bir tutar gir';

  @override
  String get financeFieldDescription => 'Açıklama';

  @override
  String get financeFieldDescriptionHint => 'Ne içindi?';

  @override
  String get financeFieldDay => 'Tarih';

  @override
  String get financeFieldStarred => 'Önemli';

  @override
  String get financeFieldStarredDetail => 'Yaşam çizginde de görünür';

  @override
  String get financeFromSubscription => 'Bir abonelikten eklendi';

  @override
  String get financeDeleteTitle => 'Bu kayıt silinsin mi?';

  @override
  String get financeDeleteMessage => 'Bütün toplamlardan çıkarılır.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Bu ay beklenen yenilemeler: $amount';
  }

  @override
  String get entryPartAdd => 'Bir kısmını ayır';

  @override
  String get entryPartAddDetail => 'Örneğin market alışverişindeki sabun';

  @override
  String get entryPartsTooMuch => 'Kısımların toplamı tutardan fazla';

  @override
  String get entryReceipt => 'Fiş';

  @override
  String get rulesTitle => 'Kategori kuralları';

  @override
  String get rulesIntro =>
      'Bankandan gelen ve bu kelimeleri içeren ödemeler kategorisini kendiliğinden alır.';

  @override
  String get rulesNew => 'Yeni kural';

  @override
  String get rulesWords => 'Ödemedeki kelimeler';

  @override
  String get rulesWordsHint => 'Örneğin bir mağazanın adı';

  @override
  String get rangeAny => 'Tüm zamanlar';

  @override
  String get rangeOwn => 'Günleri seç';

  @override
  String get rangeFirst => 'İlk gün';

  @override
  String get rangeLast => 'Son gün';

  @override
  String get accountsTitle => 'Hesaplar';

  @override
  String get accountsField => 'Hesap';

  @override
  String get accountsNone => 'Hesap yok';

  @override
  String get accountsNew => 'Yeni hesap';

  @override
  String get accountsEdit => 'Hesabı düzenle';

  @override
  String get accountsTotal => 'Tüm hesapların toplamı';

  @override
  String get accountsBalance => 'Bakiye';

  @override
  String get accountsEmptyTitle => 'Paran nerede duruyor';

  @override
  String get accountsEmptyMessage =>
      'Üzerlerinde ne kadar olduğunu görmek için banka hesaplarını, kartlarını ve nakdini ekle.';

  @override
  String get accountsNameHint => 'Örneğin Vadesiz hesap';

  @override
  String get accountsOpening => 'Başlangıçtaki tutar';

  @override
  String get accountsOpeningDetail => 'Vaelo\'ya eklediğin ilk kayıttan önceki tutar.';

  @override
  String get accountsHas => 'Para';

  @override
  String get accountsOwes => 'Borç';

  @override
  String get accountsGone => 'Silinmiş hesap';

  @override
  String get accountsNoMoves => 'Bu hesaptan ödenen veya hesaba gelen her şey burada görünür.';

  @override
  String get accountsDeleteTitle => 'Bu hesap silinsin mi?';

  @override
  String get accountsDeleteMessage => 'Kayıtları kalır ama artık hiçbir hesaba ait olmaz.';

  @override
  String get transfersTitle => 'Transferler';

  @override
  String get transferNew => 'Para aktar';

  @override
  String get transferEdit => 'Transferi düzenle';

  @override
  String get transferFrom => 'Nereden';

  @override
  String get transferTo => 'Nereye';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return 'Çıkan hesap: $name';
  }

  @override
  String transferToName(String name) {
    return 'Giren hesap: $name';
  }

  @override
  String get transferSame => 'İki farklı hesap seç';

  @override
  String get transferNote => 'Transferler gelir veya gider sayılmaz.';

  @override
  String get transferDeleteTitle => 'Bu transfer silinsin mi?';

  @override
  String get statementTitle => 'Banka ekstresi';

  @override
  String get statementImport => 'Banka ekstresi içe aktar';

  @override
  String get statementImportDetail =>
      'Bankandan aldığın dosyadaki ödemeleri ekler: CSV, OFX, QIF, CAMT veya MT940';

  @override
  String get statementEmpty =>
      'Ödeme bulunamadı. Bankandan aldığın bir CSV, OFX, QIF, CAMT veya MT940 dosyası seç.';

  @override
  String get statementNothing => 'Bu sütunlarla ödeme bulunamadı';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yeni ödeme',
      zero: 'Yeni ödeme yok',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ödeme zaten Vaelo\'da var ve atlanacak.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ödeme eklendi',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Dosyadaki sütunlar';

  @override
  String statementColumn(String number) {
    return '$number. sütun';
  }

  @override
  String get statementOrder => 'Tarihteki sıra';

  @override
  String get statementDayFirst => 'Önce gün, sonra ay';

  @override
  String get statementMonthFirst => 'Önce ay, sonra gün';

  @override
  String get statementIncome => 'Gelir için ayrı sütun';

  @override
  String get statementPlus => 'Eksi işareti olmayan tutarlar';

  @override
  String get subsTitle => 'Abonelikler';

  @override
  String get subsNew => 'Yeni abonelik';

  @override
  String get subsEdit => 'Aboneliği düzenle';

  @override
  String get subsPerMonth => 'Ayda';

  @override
  String get subsPerYear => 'Yılda';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count etkin abonelik',
      one: '$count etkin abonelik',
      zero: 'Etkin abonelik yok',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Sıradaki: $name, $day';
  }

  @override
  String get subsUpcoming => 'Yaklaşan';

  @override
  String get subsPaused => 'Duraklatılan';

  @override
  String get subsOver => 'Bitti';

  @override
  String subsInstalment(String number, String total) {
    return '$number/$total';
  }

  @override
  String get subsEmptyTitle => 'Henüz yenilenen bir şey yok';

  @override
  String get subsEmptyMessage =>
      'Düzenli ödediklerini ekle. Her yenileme, günü gelince tek bir gider olarak kaydedilir.';

  @override
  String get subsFieldName => 'Ad';

  @override
  String get subsFieldNameHint => 'Örneğin Müzik servisi';

  @override
  String get subsFieldCycle => 'Ödeme dönemi';

  @override
  String get subsWeekly => 'Haftalık';

  @override
  String get subsMonthly => 'Aylık';

  @override
  String get subsQuarterly => '3 aylık';

  @override
  String get subsYearly => 'Yıllık';

  @override
  String get subsPerWeekShort => '/ hafta';

  @override
  String get subsPerMonthShort => '/ ay';

  @override
  String get subsPerQuarterShort => '/ 3 ay';

  @override
  String get subsPerYearShort => '/ yıl';

  @override
  String get subsFieldStart => 'İlk ödeme';

  @override
  String get subsFieldStartDetail => 'Bugünden önceki yenilemeler kaydedilmez';

  @override
  String get subsFieldNote => 'Not';

  @override
  String get subsFieldNoteHint => 'Paket, hesap ya da iptal yolu';

  @override
  String get subsReminderDay => 'Aynı gün';

  @override
  String get subsPause => 'Duraklat';

  @override
  String get subsResume => 'Sürdür';

  @override
  String get subsPausedToast => 'Duraklatıldı. Sürdürene kadar yenileme olmaz.';

  @override
  String get subsResumedToast => 'Sürdürülüyor';

  @override
  String get subsDeleteTitle => 'Bu abonelik silinsin mi?';

  @override
  String get subsDeleteMessage => 'Kaydedilmiş ödemeler geçmişinde kalır.';

  @override
  String subsRenews(String day) {
    return 'Yenilenme: $day';
  }

  @override
  String get subsBookedOnce =>
      'Yenilemeler giderlerine kendiliğinden ve yalnızca bir kez eklenir.';

  @override
  String get subsIncome => 'Düzenli gelir';

  @override
  String get subsIncomeNew => 'Yeni düzenli gelir';

  @override
  String get subsIncomeEdit => 'Düzenli geliri düzenle';

  @override
  String subsIncomeNext(String day) {
    return 'Sonraki ödeme: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Bu düzenli gelir silinsin mi?';

  @override
  String get calendarTitle => 'Takvim';

  @override
  String get calendarMonth => 'Ay';

  @override
  String get calendarWeek => 'Hafta';

  @override
  String get calendarDay => 'Gün';

  @override
  String get calendarPreviousDay => 'Önceki gün';

  @override
  String get calendarNextDay => 'Sonraki gün';

  @override
  String get calendarNewEvent => 'Yeni etkinlik';

  @override
  String get calendarEditEvent => 'Etkinliği düzenle';

  @override
  String get calendarToday => 'Bugüne git';

  @override
  String get calendarEvents => 'Etkinlikler';

  @override
  String get calendarFilterTasks => 'Görevler';

  @override
  String get calendarFilterHabits => 'Alışkanlıklar';

  @override
  String get calendarFilterGoals => 'Hedefler';

  @override
  String get calendarFilterMoney => 'Yenilemeler';

  @override
  String get calendarNothing => 'Plan yok';

  @override
  String get calendarNothingMessage => 'Boş bir gün. Tadını çıkar ya da doldur.';

  @override
  String get calendarUpcoming => 'Yaklaşan etkinlikler';

  @override
  String get calendarNoUpcoming => 'Önümüzdeki 60 günde etkinlik yok.';

  @override
  String get calendarFieldTitle => 'Başlık';

  @override
  String get calendarFieldTitleHint => 'Ne oluyor?';

  @override
  String get calendarFieldAllDay => 'Tüm gün';

  @override
  String get calendarFieldStarts => 'Başlangıç';

  @override
  String get calendarFieldEnds => 'Bitiş';

  @override
  String get calendarFieldLocation => 'Yer';

  @override
  String get calendarFieldLocationHint => 'Nerede?';

  @override
  String get calendarFieldNotes => 'Notlar';

  @override
  String get calendarFieldNotesHint => 'Unutulmaması gerekenler';

  @override
  String get calendarEndInvalid => 'Bitiş, başlangıçtan önce';

  @override
  String get calendarDeleteTitle => 'Bu etkinlik silinsin mi?';

  @override
  String get calendarDeleteMessage => 'Etkinlik ve hatırlatıcısı silinir.';

  @override
  String get calendarGoalDue => 'Hedefin son günü';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Şu hedefin aşaması: $goal';
  }

  @override
  String get calendarHabitDone => 'Yapıldı';

  @override
  String get calendarRenewal => 'Abonelik yenilemesi';

  @override
  String get calendarPreviousWeek => 'Önceki hafta';

  @override
  String get calendarNextWeek => 'Sonraki hafta';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kayıt',
      one: '$count kayıt',
      zero: 'plan yok',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'bitiş: $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Yalnızca $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day ve sonrası';
  }

  @override
  String get calendarDeleteAll => 'Bütün günler';

  @override
  String get calendarFieldUntil => 'Son tekrar günü';

  @override
  String get calendarSaveTitle => 'Ne değişsin?';

  @override
  String get focusTitle => 'Odak';

  @override
  String get focusToday => 'Bugün odaklanılan';

  @override
  String focusGoalOf(String goal) {
    return 'hedef: $goal';
  }

  @override
  String get focusStart => 'Odaklanmaya başla';

  @override
  String get focusPhaseFocus => 'Odak';

  @override
  String get focusPhaseShortBreak => 'Kısa mola';

  @override
  String get focusPhaseLongBreak => 'Uzun mola';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Tur $round/$rounds';
  }

  @override
  String get focusPause => 'Duraklat';

  @override
  String get focusResume => 'Sürdür';

  @override
  String get focusFinish => 'Şimdi bitir';

  @override
  String get focusSkipBreak => 'Molayı atla';

  @override
  String get focusFinishTitle => 'Bu seans bitirilsin mi?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Şu ana kadar odaklandığın $minutes saklanır.';
  }

  @override
  String get focusFinishShortMessage => 'Bir dakika bile geçmedi, bu yüzden kayıt tutulmaz.';

  @override
  String get focusPausedState => 'Duraklatıldı';

  @override
  String get focusReturn => 'Seansı aç';

  @override
  String focusEndsAt(String time) {
    return 'Bitiş: $time';
  }

  @override
  String focusSince(String time) {
    return 'Başlangıç: $time';
  }

  @override
  String get focusPlanTitle => 'Ritim';

  @override
  String get focusPlanEdit => 'Ritmi ayarla';

  @override
  String get focusFieldLength => 'Odak';

  @override
  String get focusFieldShortBreak => 'Kısa mola';

  @override
  String get focusFieldLongBreak => 'Uzun mola';

  @override
  String get focusFieldRounds => 'Uzun moladan önceki tur';

  @override
  String get focusFieldGoal => 'Günlük hedef';

  @override
  String get focusOpenEnded => 'Kronometre';

  @override
  String get focusOpenEndedDetail => 'Sen bitirene kadar sayar';

  @override
  String get focusPresets => 'Ritimlerin';

  @override
  String get focusPresetName => 'Bu ritmi şu adla kaydet…';

  @override
  String get focusAutoStart => 'Kendiliğinden devam et';

  @override
  String get focusAutoStartDetail =>
      'Vaelo açıkken molalar ve turlar dokunmadan birbirini izler';

  @override
  String get focusKeepAwake => 'Ekranı açık tut';

  @override
  String get focusKeepAwakeDetail => 'Sayaç önde çalışırken';

  @override
  String get focusTask => 'Üzerinde çalıştığın';

  @override
  String get focusTaskNone => 'Belirli bir şey yok';

  @override
  String get focusTaskPick => 'Ne üzerinde çalışacaksın?';

  @override
  String get focusDoneTitle => 'Eline sağlık';

  @override
  String focusDoneMessage(String time) {
    return '$time boyunca bölünmeden odaklandın.';
  }

  @override
  String get focusBreakDoneTitle => 'Dinlendin mi?';

  @override
  String get focusBreakDoneMessage => 'Molan bitti. Hazır olduğunda başla.';

  @override
  String get focusStartShortBreak => 'Kısa molayı başlat';

  @override
  String get focusStartLongBreak => 'Uzun molayı başlat';

  @override
  String get focusStartNext => 'Sonraki turu başlat';

  @override
  String get focusLeave => 'Şimdilik bu kadar';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Bu hafta';

  @override
  String get focusGoalLine => 'Hedef';

  @override
  String get focusHistory => 'Seans geçmişi';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seans',
      one: '$count seans',
      zero: 'Seans yok',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Seans ekle';

  @override
  String get focusSessionEdit => 'Seansı düzenle';

  @override
  String get focusSessionLength => 'Odaklanma süresi';

  @override
  String get focusSessionAhead => 'Bu seans gelecekte bitmiş olurdu';

  @override
  String get focusAverage => 'Etkin gün ortalaması';

  @override
  String get focusBestDay => 'En iyi gün';

  @override
  String get focusSessionFull => 'Tamamlandı';

  @override
  String get focusSessionPart => 'Erken bitirildi';

  @override
  String get focusDeleteTitle => 'Bu seans silinsin mi?';

  @override
  String get focusDeleteMessage => 'Süresi ve XP\'si silinir.';

  @override
  String get focusEmptyTitle => 'Düşünmeye yer aç';

  @override
  String get focusEmptyMessage => 'Bir şey seç, sayacı başlat, gerisi beklesin.';

  @override
  String get focusExactTitle => 'Sayaç tam zamanında çalsın';

  @override
  String get focusExactMessage =>
      'Vaelo\'nun tam zamanlı alarm kurmasına izin verilmezse Android bitiş sesini geciktirebilir.';

  @override
  String get focusExactAllow => 'İzin ver';

  @override
  String get focusMinimize => 'Küçült';

  @override
  String get journalTitle => 'Günlük';

  @override
  String get journalToday => 'Bugün nasıldı?';

  @override
  String get journalWrite => 'Bugünü yaz';

  @override
  String get journalContinue => 'Bugünün yazısına devam et';

  @override
  String get journalSearch => 'Yazılarında ara';

  @override
  String get journalMoodQuestion => 'Nasıl hissediyorsun?';

  @override
  String get journalMoodRough => 'Kötü';

  @override
  String get journalMoodLow => 'Keyifsiz';

  @override
  String get journalMoodSteady => 'Sakin';

  @override
  String get journalMoodGood => 'İyi';

  @override
  String get journalMoodRadiant => 'Harika';

  @override
  String get journalHighlight => 'Günün en güzel anı';

  @override
  String get journalHighlightHint => 'Küçük bir şey de sayılır';

  @override
  String get journalRating => 'Gün genel olarak nasıl geçti?';

  @override
  String journalRatingValue(String rating) {
    return '10 üzerinden $rating';
  }

  @override
  String get journalQuestions => 'Üç soru';

  @override
  String get journalOwnQuestions => 'Kendi soruların';

  @override
  String get journalOwnIntro => 'Günlük bunları her gün sorar.';

  @override
  String get journalQuestionNew => 'Yeni soru';

  @override
  String get journalQuestionEdit => 'Soruyu düzenle';

  @override
  String get journalQuestionHint => 'Örneğin: Beni ne güldürdü?';

  @override
  String get journalQuestionDrop => 'Artık sorma';

  @override
  String get journalQuestionsAside => 'Artık sorulmayanlar';

  @override
  String get journalQuestionAgain => 'Yeniden sor';

  @override
  String get journalVaeloQuestions => 'Vaelo\'nun soruları';

  @override
  String get journalVaeloQuestionsDetail => 'Her gün üç tane, hep farklı';

  @override
  String get journalAnswerHint => 'Yanıtın';

  @override
  String get journalReflection => 'Aklında başka bir şey var mı?';

  @override
  String get journalReflectionHint => 'Özgürce yaz. Burada yazdıkların cihazında kalır.';

  @override
  String get journalPromptGrateful => 'Bugün neye minnettarsın?';

  @override
  String get journalPromptLearned => 'Bugün ne öğrendin?';

  @override
  String get journalPromptProud => 'Bugün neyle gurur duyuyorsun?';

  @override
  String get journalPromptChallenge => 'Ne zordu ve bununla nasıl başa çıktın?';

  @override
  String get journalPromptEnergy => 'Sana ne enerji verdi, ne enerjini aldı?';

  @override
  String get journalPromptKindness => 'Kim sana iyi davrandı ya da sen kime yardım ettin?';

  @override
  String get journalPromptDifferently => 'Neyi farklı yapardın?';

  @override
  String get journalPromptLookingForward => 'Neyi dört gözle bekliyorsun?';

  @override
  String get journalPromptLetGo => 'Bu gece neyi geride bırakabilirsin?';

  @override
  String get journalEmptyTitle => 'Hikâyen burada başlıyor';

  @override
  String get journalEmptyMessage =>
      'Günde birkaç dürüst satır. Şifreli ve yalnızca bu cihazda.';

  @override
  String get journalEntries => 'Yazılar';

  @override
  String get journalMonthEmpty => 'Bu ay yazı yok.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days gün üst üste',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Bu yazı silinsin mi?';

  @override
  String get journalNoWords => 'Yalnızca ruh hâli';

  @override
  String get journalPrivate => 'Gizli. Bu cihazdan hiç çıkmaz.';

  @override
  String get journalFuture => 'Bu gün henüz gelmedi.';

  @override
  String get reviewTitle => 'Haftalık değerlendirme';

  @override
  String get reviewScore => 'Hafta puanı';

  @override
  String reviewScoreUp(String points) {
    return 'Önceki haftadan $points puan yüksek';
  }

  @override
  String reviewScoreDown(String points) {
    return 'Önceki haftadan $points puan düşük';
  }

  @override
  String get reviewScoreSame => 'Önceki haftayla aynı';

  @override
  String get reviewScoreNone =>
      'Henüz yeterli veri yok. Plan yaptıkça, takip ettikçe ya da odaklandıkça puan görünür.';

  @override
  String get reviewCompleted => 'Tamamlanan';

  @override
  String get reviewPostponed => 'Ertelenen';

  @override
  String get reviewHabitRate => 'Tutulan alışkanlık';

  @override
  String get reviewFocusTime => 'Odak süresi';

  @override
  String get reviewCompletedTasks => 'Neleri bitirdin';

  @override
  String get reviewPostponedTasks => 'Neler ertelendi';

  @override
  String get reviewNoCompleted => 'Bu hafta biten görev yok.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 've $count tane daha',
    );
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Alışkanlıklar';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done/$expected';
  }

  @override
  String get reviewGoals => 'İlerleyen hedefler';

  @override
  String reviewGoalChange(String before, String after) {
    return '$before → $after';
  }

  @override
  String get reviewNoGoals => 'Bu hafta ilerleyen hedef yok.';

  @override
  String get reviewMoney => 'Finans';

  @override
  String get reviewMoneyNet => 'Kalan';

  @override
  String get reviewMood => 'Ortalama ruh hâli';

  @override
  String get reviewNotes => 'Notların';

  @override
  String get reviewWins => 'Neler iyi gitti?';

  @override
  String get reviewWinsHint => 'Büyük küçük başarılar';

  @override
  String get reviewLessons => 'Yanında ne götürüyorsun?';

  @override
  String get reviewLessonsHint => 'Sürdürülecek, değişecek ya da bırakılacak bir şey';

  @override
  String get reviewIntentions => 'Bu haftanın niyetleri';

  @override
  String get reviewNextIntentions => 'Gelecek hafta için belirle';

  @override
  String get reviewIntentionHint => 'Önemli olan tek bir şey';

  @override
  String get reviewIntentionRemove => 'Niyeti kaldır';

  @override
  String get reviewIntention => 'Niyet';

  @override
  String get reviewNoIntentions => 'Bu hafta için bir şey belirlenmedi.';

  @override
  String get achTitle => 'Başarılar';

  @override
  String achLevel(String level) {
    return 'Seviye $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$level. seviyeye $xp XP';
  }

  @override
  String get achBadges => 'Rozetler';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked/$total';
  }

  @override
  String get achGroupTasks => 'İş bitirme';

  @override
  String get achGroupHabits => 'Alışkanlıklar';

  @override
  String get achGroupFocus => 'Odak';

  @override
  String get achGroupGoals => 'Hedefler';

  @override
  String get achGroupReflection => 'Düşünme';

  @override
  String get achGroupConsistency => 'İstikrar';

  @override
  String achProgress(String value, String target) {
    return '$value / $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Kazanıldı: $day';
  }

  @override
  String get achLocked => 'Henüz kazanılmadı';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Renk dünyaları';

  @override
  String get achRewardsMessage => 'Yeni seviyeler bütün uygulama için yeni renkler açar.';

  @override
  String achRewardLocked(String level) {
    return '$level. seviyede açılır';
  }

  @override
  String get achRewardApplied => 'Kullanılıyor';

  @override
  String get achHistory => 'XP geçmişi';

  @override
  String get achHistoryEmpty => 'Bir şey bitirdiğin anda XP burada görünür.';

  @override
  String get achXpWeek => 'Son 7 günde XP';

  @override
  String get achSourceTask => 'Görev tamamlandı';

  @override
  String get achSourceHabit => 'Alışkanlık yapıldı';

  @override
  String get achSourceFocus => 'Odak seansı';

  @override
  String get achSourceGoal => 'Hedefe ulaşıldı';

  @override
  String get achSourceMilestone => 'Aşamaya ulaşıldı';

  @override
  String get achSourceJournal => 'Günlük yazısı';

  @override
  String get achSourceReview => 'Haftalık değerlendirme';

  @override
  String get achSourceAchievement => 'Rozet kazanıldı';

  @override
  String get achUnlockedTitle => 'Rozet kazanıldı';

  @override
  String achLevelUpTitle(String level) {
    return 'Seviye $level';
  }

  @override
  String get achLevelUpMessage => 'Düzenli çalışman meyvesini veriyor.';

  @override
  String achLevelUpReward(String name) {
    return '$name artık Renk dünyalarında.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rozet kazanıldı',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Epey çalışmışsın. Hepsini Başarılar bölümünde bulabilirsin.';

  @override
  String get achContinue => 'Devam et';

  @override
  String get achView => 'Tümünü gör';

  @override
  String get auraDawn => 'Şafak';

  @override
  String get auraTide => 'Gelgit';

  @override
  String get auraPolar => 'Kutup';

  @override
  String get auraRosewood => 'Gül ağacı';

  @override
  String get auraMeadow => 'Çayır';

  @override
  String get auraTwilight => 'Alacakaranlık';

  @override
  String get auraSolar => 'Güneş';

  @override
  String get badgeFirstStep => 'İlk adım';

  @override
  String get badgeFirstStepInfo => 'İlk görevini tamamla';

  @override
  String get badgeSteadyHands => 'Emin eller';

  @override
  String get badgeSteadyHandsInfo => '25 görev tamamla';

  @override
  String get badgeCentury => 'Yüzlük';

  @override
  String get badgeCenturyInfo => '100 görev tamamla';

  @override
  String get badgeUnstoppable => 'Durdurulamaz';

  @override
  String get badgeUnstoppableInfo => '500 görev tamamla';

  @override
  String get badgeEyeOnTheBall => 'Gözün hedefte';

  @override
  String get badgeEyeOnTheBallInfo => '20 yüksek öncelikli görev tamamla';

  @override
  String get badgeThreeInARow => 'Üçte üç';

  @override
  String get badgeThreeInARowInfo => '3 gün üst üste görev tamamla';

  @override
  String get badgeWeekOfWins => 'Başarı haftası';

  @override
  String get badgeWeekOfWinsInfo => '7 gün üst üste görev tamamla';

  @override
  String get badgeMonthOfWins => 'Başarı ayı';

  @override
  String get badgeMonthOfWinsInfo => '30 gün üst üste görev tamamla';

  @override
  String get badgeSeedPlanted => 'Tohum ekildi';

  @override
  String get badgeSeedPlantedInfo => 'Bir alışkanlığı ilk kez işaretle';

  @override
  String get badgeWeekStreak => 'Ritim';

  @override
  String get badgeWeekStreakInfo => '7\'lik alışkanlık serisine ulaş';

  @override
  String get badgeTakingRoot => 'Kök salıyor';

  @override
  String get badgeTakingRootInfo => '21\'lik alışkanlık serisine ulaş';

  @override
  String get badgeSecondNature => 'İkinci doğa';

  @override
  String get badgeSecondNatureInfo => '66\'lık alışkanlık serisine ulaş';

  @override
  String get badgeHundredCheckIns => 'Yüz kez';

  @override
  String get badgeHundredCheckInsInfo => 'Alışkanlıkları 100 kez işaretle';

  @override
  String get badgeDeepBreath => 'Derin nefes';

  @override
  String get badgeDeepBreathInfo => 'İlk odak seansını bitir';

  @override
  String get badgeInTheZone => 'Tam kıvamında';

  @override
  String get badgeInTheZoneInfo => 'Bir günde 2 saat odaklan';

  @override
  String get badgeTenHours => 'On saat derinlik';

  @override
  String get badgeTenHoursInfo => 'Toplam 10 saat odaklan';

  @override
  String get badgeFiftyHours => 'Sessizliğin ustası';

  @override
  String get badgeFiftyHoursInfo => 'Toplam 50 saat odaklan';

  @override
  String get badgeFirstMilestone => 'Haritada';

  @override
  String get badgeFirstMilestoneInfo => 'İlk aşamana ulaş';

  @override
  String get badgeSummit => 'Zirve';

  @override
  String get badgeSummitInfo => 'Bir hedef tamamla';

  @override
  String get badgeMountainRange => 'Sıradağlar';

  @override
  String get badgeMountainRangeInfo => '5 hedef tamamla';

  @override
  String get badgeDearDiary => 'Sevgili günlük';

  @override
  String get badgeDearDiaryInfo => 'İlk günlük yazını yaz';

  @override
  String get badgeHonestWeek => 'Dürüst hafta';

  @override
  String get badgeHonestWeekInfo => '7 gün üst üste günlük yaz';

  @override
  String get badgePenInHand => 'Kalem elde';

  @override
  String get badgePenInHandInfo => '25 not yaz';

  @override
  String get badgeLookingBack => 'Geriye bakış';

  @override
  String get badgeLookingBackInfo => 'İlk haftalık değerlendirmeni yaz';

  @override
  String get badgeFourSundays => 'Dört pazar';

  @override
  String get badgeFourSundaysInfo => '4 haftalık değerlendirme yaz';

  @override
  String get badgeLevelFive => 'Yükseliş';

  @override
  String get badgeLevelFiveInfo => '5. seviyeye ulaş';

  @override
  String get badgeLevelTen => 'Öğle güneşi';

  @override
  String get badgeLevelTenInfo => '10. seviyeye ulaş';

  @override
  String get badgeSaveTheDate => 'Günü not et';

  @override
  String get badgeSaveTheDateInfo => 'Takvime ilk etkinliğini ekle';

  @override
  String get badgeWellPlanned => 'İyi planlanmış';

  @override
  String get badgeWellPlannedInfo => 'Takvime 25 etkinlik ekle';

  @override
  String get badgeEveryCoin => 'Her kuruş önemli';

  @override
  String get badgeEveryCoinInfo => 'İlk gelirini ya da giderini kaydet';

  @override
  String get badgeClearView => 'Net tablo';

  @override
  String get badgeClearViewInfo => '30 farklı günde gelir ya da gider kaydet';

  @override
  String get badgeInThePlus => 'Artıda';

  @override
  String get badgeInThePlusInfo => 'Bir ayı giderden çok gelirle bitir';

  @override
  String get timelineTitle => 'Yaşam çizgisi';

  @override
  String get timelineTasks => 'Görevler';

  @override
  String get timelineHabits => 'Alışkanlıklar';

  @override
  String get timelineGoals => 'Hedefler';

  @override
  String get timelineFocus => 'Odak';

  @override
  String get timelineJournal => 'Günlük';

  @override
  String get timelineNotes => 'Notlar';

  @override
  String get timelineMoney => 'Finans';

  @override
  String get timelineBadges => 'Rozetler';

  @override
  String get timelineTaskDone => 'Görev tamamlandı';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days günlük seriye ulaşıldı',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Aşamaya ulaşıldı';

  @override
  String get timelineGoal => 'Hedef tamamlandı';

  @override
  String timelineFocused(String time) {
    return 'Odaklanma süresi: $time';
  }

  @override
  String get timelineJournalWritten => 'Günlük yazıldı';

  @override
  String get timelineNoteWritten => 'Not yazıldı';

  @override
  String get timelineEvent => 'Etkinlik';

  @override
  String get timelineReview => 'Bir haftaya dönüp bakıldı';

  @override
  String timelineMoneyIn(String amount) {
    return 'Gelen: $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Harcanan: $amount';
  }

  @override
  String get timelineBadge => 'Rozet kazanıldı';

  @override
  String get timelineEmptyTitle => 'Çizgin bugün başlıyor';

  @override
  String get timelineEmptyMessage =>
      'Biten görevler, seriler, notlar ve aşamalar burada toplanır.';

  @override
  String get timelineAllTime => 'Tüm zamanlar';

  @override
  String get statsTitle => 'İstatistikler';

  @override
  String get statsDay => 'Gün';

  @override
  String get statsWeek => 'Hafta';

  @override
  String get statsMonth => 'Ay';

  @override
  String get statsYear => 'Yıl';

  @override
  String statsYearTitle(String year) {
    return '$year yılın';
  }

  @override
  String get statsYearBest => 'En güçlü ay';

  @override
  String get statsYearHabit => 'En çok sürdürülen alışkanlık';

  @override
  String get statsScore => 'Verimlilik puanı';

  @override
  String get statsScoreInfo => 'Puan nasıl hesaplanır';

  @override
  String get statsScoreExplain =>
      'Puan; tamamlanan görevleri (40), tutulan alışkanlıkları (30), hedefine göre odağı (20) ve günlük yazdığın günleri (10) tartar. Kullanmadığın alanlar hesaba katılmaz, bu yüzden puanı düşürmez.';

  @override
  String get statsNoData => 'Bu dönemde kayıt yok';

  @override
  String get statsNoDataMessage =>
      'Bir görev planla, bir alışkanlığı işaretle ya da biraz odaklan.';

  @override
  String get statsGrowth => 'Zaman içinde gelişim';

  @override
  String get statsTasks => 'Görevler';

  @override
  String get statsTaskRate => 'Tamamlama oranı';

  @override
  String get statsTasksDone => 'Günlük tamamlanan';

  @override
  String get statsTasksDoneMonth => 'Aylık tamamlanan';

  @override
  String statsDoneOf(String done, String total) {
    return '$done/$total tamamlandı';
  }

  @override
  String get statsHabits => 'Alışkanlıklar';

  @override
  String get statsHabitRate => 'Başarı oranı';

  @override
  String statsHabitDone(String done, String expected) {
    return '$done/$expected yapıldı';
  }

  @override
  String get statsFocus => 'Odak';

  @override
  String get statsFocusPerDay => 'Günlük odak';

  @override
  String get statsFocusPerMonth => 'Aylık odak';

  @override
  String get statsGoals => 'Hedeflerde ilerleme';

  @override
  String get statsMoney => 'Finans';

  @override
  String get statsMoneyPerDay => 'Günlük harcama';

  @override
  String get statsMood => 'Ruh hâli';

  @override
  String get statsPrevious => 'Önceki dönem';

  @override
  String get statsNext => 'Sonraki dönem';

  @override
  String statsPoints(String points) {
    return '$points puan';
  }

  @override
  String statsVersusUp(String points) {
    return 'Önceki döneme göre +$points';
  }

  @override
  String statsVersusDown(String points) {
    return 'Önceki döneme göre −$points';
  }

  @override
  String get statsVersusSame => 'Önceki döneme göre değişim yok';

  @override
  String get dashMorning => 'Günaydın';

  @override
  String get dashAfternoon => 'İyi günler';

  @override
  String get dashEvening => 'İyi akşamlar';

  @override
  String get dashNight => 'İyi geceler';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'bugünün tamamlanan kısmı';

  @override
  String get dashNothingPlanned => 'Henüz plan yok';

  @override
  String get dashClear => 'Bugünlük hepsi tamam';

  @override
  String get dashArcLabel => 'Bugünün ilerleyişi';

  @override
  String get dashAgenda => 'Sırada';

  @override
  String get dashAgendaEmpty => 'Günün açık. En önemlisini ekle.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count öncelik');
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Yaklaşan';

  @override
  String get dashOverdue => 'Geciken';

  @override
  String get dashOverdueMove => 'Hepsini bugüne taşı';

  @override
  String get dashOverdueMoved => 'Bugüne taşındı';

  @override
  String get dashHabits => 'Alışkanlıklar';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done/$total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dün $count alışkanlık kaçırıldı',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Küçük bir alışkanlıkla başla.';

  @override
  String get dashGoals => 'Hedefler';

  @override
  String get dashGoalsEmpty => 'Neye ulaşmak istersin?';

  @override
  String get dashFocus => 'Bugünkü odak';

  @override
  String get dashFocusStart => 'Başlat';

  @override
  String get dashMoney => 'Bu ayki harcamalar';

  @override
  String dashMoneySpent(String month) {
    return '$month harcaması';
  }

  @override
  String dashMoneyEmpty(String month) {
    return '$month ayının ilk giderini ekle.';
  }

  @override
  String get dashMood => 'Nasılsın?';

  @override
  String get dashReviewReady => 'Haftalık değerlendirmen hazır';

  @override
  String get dashReviewReadyMessage => 'Haftanın nasıl geçtiğine bak ve yenisini planla.';

  @override
  String get dashIntentions => 'Bu haftanın niyetleri';

  @override
  String get dashIntentionsEmpty => 'Bu hafta neyin önemli olduğunu seç.';

  @override
  String get dashSpark => 'Bugün için bir düşünce';

  @override
  String get dashMemories => 'Bugün geçmişte';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ay önce',
      one: '1 ay önce',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıl önce',
      one: '1 yıl önce',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Bugün sayfasını düzenle';

  @override
  String get dashCustomizeMessage => 'Sıralamak için sürükle. İstemediğini kapat.';

  @override
  String get dashQuickTask => 'Görev';

  @override
  String get dashQuickHabit => 'Alışkanlık';

  @override
  String get dashQuickGoal => 'Hedef';

  @override
  String get dashQuickNote => 'Not';

  @override
  String get dashQuickExpense => 'Gider';

  @override
  String get dashQuickIncome => 'Gelir';

  @override
  String get dashQuickEvent => 'Etkinlik';

  @override
  String get dashQuickFocus => 'Odak';

  @override
  String get dashQuickJournal => 'Günlük';

  @override
  String get dashCreateTitle => 'Aklında ne var?';

  @override
  String get shareTitle => 'Bu ne olsun?';

  @override
  String get shareUnknown => 'Vaelo bu dosyayı açamıyor.';

  @override
  String get spark1 => 'Biten tek bir iş, başlanmış beş işten iyidir.';

  @override
  String get spark2 => 'Her gün atılan küçük adımlar uzun yola dönüşür.';

  @override
  String get spark3 => 'Hazır hissetmeden başla.';

  @override
  String get spark4 => 'Dinlenmek işe ara vermek değil, işin bir parçasıdır.';

  @override
  String get spark5 => 'Zor olanı gün gençken yap.';

  @override
  String get spark6 => 'Neyi tekrarlarsan ona dönüşürsün.';

  @override
  String get spark7 => 'Günde şansa da biraz yer bırak.';

  @override
  String get spark8 => 'İlerleme yoldaş sever. Yeni alışkanlığı zaten yaptığın bir şeye ekle.';

  @override
  String get spark9 => 'Net bir plan da bir tür huzurdur.';

  @override
  String get spark10 => 'Her şeyi yapmak zorunda değilsin. Sıradakini yapman yeter.';

  @override
  String get spark11 => 'Dikkat en nadir armağandır. Onu tek bir şeye ver.';

  @override
  String get spark12 => 'Dün bir derstir, hüküm değil.';

  @override
  String get spark13 => 'Başlaması kolay, atlaması zor olsun.';

  @override
  String get spark14 => 'Bir kez hayır de, daha iyisine evet demiş olursun.';

  @override
  String get spark15 => 'Yavaş olan akıcıdır, akıcı olan da varır.';

  @override
  String get spark16 => 'Sıradan günleri kutla. Gerisini onlar taşır.';

  @override
  String get spark17 => 'İki dakika sürecekse, o iki dakika şimdi olsun.';

  @override
  String get spark18 => 'Güneş sessizce doğar. İyi iş de öyle.';

  @override
  String get spark19 => 'Günü bitir ve orada bırak.';

  @override
  String get spark20 => 'Merak seni baskıdan daha uzağa götürür.';

  @override
  String get spark21 => 'Yaz, zihnin de bıraksın gitsin.';

  @override
  String get hubTitle => 'Alanlar';

  @override
  String get hubPlan => 'Planla';

  @override
  String get hubReflect => 'Düşün';

  @override
  String get hubGrow => 'Geliş';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bugün $count etkinlik',
      one: 'Bugün $count etkinlik',
      zero: 'Bugün etkinlik yok',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count etkin hedef',
      one: '$count etkin hedef',
      zero: 'Etkin hedef yok',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count not',
      one: '$count not',
      zero: 'Henüz not yok',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return 'Bu ay harcanan: $amount';
  }

  @override
  String hubFocus(String time) {
    return 'Bugün $time';
  }

  @override
  String get hubFocusRunning => 'Seans sürüyor';

  @override
  String get hubJournalToday => 'Bugün yazıldı';

  @override
  String get hubJournalOpen => 'Bugün yazılmadı';

  @override
  String hubReview(String day) {
    return '$day haftası';
  }

  @override
  String hubAchievements(String level) {
    return 'Seviye $level';
  }

  @override
  String hubTimelineSince(String date) {
    return '$date tarihinden beri';
  }

  @override
  String get hubStatistics => 'Raporlar ve gelişim';

  @override
  String get hubSettings => 'Görünüm, hatırlatma, yedek';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsName => 'Adın';

  @override
  String get settingsNameHint => 'Vaelo sana nasıl seslensin';

  @override
  String get settingsNameNone => 'Belirlenmedi';

  @override
  String get settingsAppearance => 'Görünüm';

  @override
  String get settingsThemeSystem => 'Sistem';

  @override
  String get settingsThemeLight => 'Açık';

  @override
  String get settingsThemeDark => 'Koyu';

  @override
  String get settingsPureBlack => 'Tam siyah';

  @override
  String get settingsPureBlackDetail => 'OLED ekranlarda pil tasarrufu sağlar';

  @override
  String get settingsReducedEffects => 'Efektleri azalt';

  @override
  String get settingsReducedEffectsDetail =>
      'Daha az bulanıklık ve hareket, eski telefonlarda daha akıcı';

  @override
  String get settingsCelebrations => 'Kutlamalar';

  @override
  String get settingsCelebrationsDetail => 'Her yeni seviye ve rozet için bir mesaj gösterir';

  @override
  String get settingsRegion => 'Dil ve bölge';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsLanguageName => 'Türkçe';

  @override
  String get settingsLanguageSystem => 'Cihazla aynı';

  @override
  String get settingsCurrency => 'Para birimi';

  @override
  String get settingsCurrencyDetail => 'Yalnızca simge değişir, tutarlar aynı kalır';

  @override
  String get settingsOrganize => 'Düzen';

  @override
  String get settingsNotifications => 'Bildirimler';

  @override
  String get settingsNotificationsOn => 'Açık';

  @override
  String get settingsNotificationsOff => 'Kapalı';

  @override
  String get settingsData => 'Veri ve yedek';

  @override
  String get settingsAbout => 'Vaelo hakkında';

  @override
  String get settingsMore => 'Diğer';

  @override
  String get settingsFirstWeekday => 'Haftanın ilk günü';

  @override
  String get settingsDayHours => 'Günüm';

  @override
  String get settingsDayHoursDetail =>
      'Bugün sayfasındaki yay, ilk saatten ikinci saate kadar ilerler.';

  @override
  String get settingsSwipeRight => 'Görevi sağa kaydırınca';

  @override
  String get settingsSwipeLeft => 'Görevi sola kaydırınca';

  @override
  String get settingsDayStart => 'Günüm şu saatte başlar';

  @override
  String get settingsDayEnd => 'Günüm şu saatte biter';

  @override
  String get settingsLock => 'Uygulama kilidi';

  @override
  String get settingsLockDetail => 'Parmak izi, yüz veya telefonunun PIN koduyla açılır';

  @override
  String get settingsLockMissing => 'Önce telefonunda bir ekran kilidi ayarla.';

  @override
  String get settingsLockAfter => 'Kilitlenme süresi';

  @override
  String get settingsHideButtons => 'Hatırlatıcılarda düğme olmasın';

  @override
  String get settingsHideButtonsDetail =>
      'Uygulamayı açmayan biri hiçbir şeyi işaretleyemez veya erteleyemez.';

  @override
  String get settingsLockAtOnce => 'Hemen';

  @override
  String get settingsHide => 'Son uygulamalarda gizle';

  @override
  String get settingsHideDetail =>
      'Orada boş bir kart görünür. Android 12 ve öncesinde ekran görüntüsü almayı da engeller.';

  @override
  String get settingsHideTitles => 'Hatırlatıcılarda ve widget\'larda başlıkları gizle';

  @override
  String get settingsHideTitlesDetail =>
      'Yalnızca bir şeyin zamanı geldiğini söylerler, ne olduğunu değil.';

  @override
  String get settingsPromise => 'Verilerin nasıl korunuyor';

  @override
  String get notifTitle => 'Bildirimler';

  @override
  String get notifBlockedTitle => 'Bildirimler kapalı';

  @override
  String get notifBlockedMessage =>
      'Android şu anda Vaelo\'nun bildirim göndermesine izin vermiyor.';

  @override
  String get notifAllow => 'İzin ver';

  @override
  String get notifTopics => 'Bana şunları hatırlat';

  @override
  String get notifTopicTasks => 'Görevler';

  @override
  String get notifTopicHabits => 'Alışkanlıklar';

  @override
  String get notifTopicEvents => 'Etkinlikler';

  @override
  String get notifTopicSubscriptions => 'Abonelik yenilemeleri';

  @override
  String get notifTopicFocus => 'Odak seansları ve molalar';

  @override
  String get notifTopicBudgets => 'Dolmak üzere olan bütçeler';

  @override
  String get notifTopicGoals => 'Hedefler ve aşamalar';

  @override
  String get notifSummary => 'Günün özeti';

  @override
  String get notifSummaryDetail => 'Planladıkların, her gün bu saatte';

  @override
  String get notifSnooze => 'Erteleme süresi';

  @override
  String get notifSnoozeDetail => 'Bir hatırlatıcıyı ertelediğinde';

  @override
  String get notifAllDay => 'Tüm gün süren kayıtların saati';

  @override
  String get notifAllDayDetail => 'Saati olmayan görev ve etkinlikler ile yenilemeler';

  @override
  String get notifExact => 'Tam zamanlama';

  @override
  String get notifExactOn => 'Hatırlatıcılar dakikası dakikasına çalar';

  @override
  String get notifExactOff => 'Android hatırlatıcıları birkaç dakika geciktirebilir';

  @override
  String get notifLocal =>
      'Bütün hatırlatıcılar bu cihazda oluşturulur. İnternete hiçbir şey gönderilmez.';

  @override
  String get notifJournalDetail => 'Zaten yazmadıysan her gün';

  @override
  String get notifReviewDetail => 'Haftanın son gününde';

  @override
  String get notifBackupDetail => 'Son yedekten 30 gün sonra';

  @override
  String get dataTitle => 'Veri ve yedek';

  @override
  String get dataBackup => 'Yedek';

  @override
  String get dataBackupCreate => 'Yedek oluştur';

  @override
  String get dataBackupPlain => 'Parola yoksa dosyayı ele geçiren herkes okuyabilir.';

  @override
  String get dataBackupSaved => 'Yedek kaydedildi';

  @override
  String get dataRestore => 'Yedeği geri yükle';

  @override
  String get dataRestoreDetail => 'Bu cihazdakilerin yerine geçer';

  @override
  String get dataRestoreParts => 'Neler geri gelsin?';

  @override
  String get dataRestoreTitle => 'Bu yedek geri yüklensin mi?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return '$date tarihli yedek ($rows). Şu anda Vaelo\'da olan her şeyin yerine geçer.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return '$date tarihli yedekte bu bölümler için ne varsa şu anda olanın yerine geçer: $parts. Geri kalan her şey olduğu gibi kalır.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count kayıt');
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Geri yükle';

  @override
  String get dataRestored => 'Yedek geri yüklendi';

  @override
  String get dataExport => 'Dışa aktar';

  @override
  String get dataExportDetail => 'Hesap tabloları için CSV dosyaları';

  @override
  String get dataExportTasks => 'Görevler';

  @override
  String get dataExportHabits => 'Alışkanlık kayıtları';

  @override
  String get dataExportMoney => 'Finans kayıtları';

  @override
  String get dataExportFocus => 'Odak seansları';

  @override
  String get dataExportSaved => 'Dosya kaydedildi';

  @override
  String get dataExportPages => 'PDF veya metin dosyaları';

  @override
  String get dataExportNotesPhotos =>
      'Fotoğraflar olmadan. Tek bir not, fotoğraflarıyla birlikte kaydedilebilir.';

  @override
  String get exportFormat => 'Kayıt biçimi';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Kâğıtta ve her ekranda güzel görünür';

  @override
  String get exportText => 'Metin dosyası';

  @override
  String get exportTextDetail => 'Yalnızca yazılar, her yerde açılır';

  @override
  String get exportNothing => 'Henüz kaydedilecek bir şey yok.';

  @override
  String get calendarFileExport => 'Takvimi dışa aktar';

  @override
  String get calendarFileExportDetail =>
      'Diğer takvim uygulamaları için etkinlikler ve açık görevler (.ics)';

  @override
  String get calendarFileImport => 'Takvim içe aktar';

  @override
  String get calendarFileImportDetail =>
      'Bir .ics dosyasındaki etkinlikleri ve görevleri ekler';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kayıt eklensin mi?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Vaelo\'da zaten olanlar olduğu gibi kalır.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kayıt zaten var ve atlanacak.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kayıt Vaelo\'nun bilmediği bir şekilde tekrarlanıyor. Yalnızca ilk tarihleri eklenecek.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kayıt eklendi',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'Bu dosyada yeni bir şey yok.';

  @override
  String get calendarFileError => 'Bu dosya bir takvim değil.';

  @override
  String get dataReset => 'Baştan başla';

  @override
  String get dataResetAction => 'Tüm verileri sil';

  @override
  String get dataResetDetail => 'Bütün görevleri, notları, kayıtları ve ayarları temizler';

  @override
  String get dataResetTitle => 'Her şey silinsin mi?';

  @override
  String get dataResetMessage =>
      'Vaelo\'daki tüm veriler bu cihazdan kalıcı olarak silinir. Gerekebilecekse önce bir yedek oluştur.';

  @override
  String get dataResetAgainTitle => 'Emin misin?';

  @override
  String get dataResetAgainMessage => 'Bu son adım. Geri alınamaz.';

  @override
  String get dataResetConfirm => 'Tümünü sil';

  @override
  String get dataErrorNotJson => 'Bu dosya bir Vaelo yedeği değil.';

  @override
  String get dataErrorNewer =>
      'Bu yedek Vaelo\'nun daha yeni bir sürümünden. Lütfen önce uygulamayı güncelle.';

  @override
  String get dataErrorCorrupted => 'Bu yedek hasarlı. Mevcut verilerin değişmedi.';

  @override
  String get dataErrorSave => 'Dosya kaydedilemedi.';

  @override
  String get dataErrorRead => 'Dosya okunamadı.';

  @override
  String get dataErrorPassword => 'Bu parola yedeği açmıyor.';

  @override
  String get dataErrorTooLarge => 'Bu dosya Vaelo için çok büyük.';

  @override
  String get passwordField => 'Parola';

  @override
  String get passwordRepeat => 'Parolayı tekrarla';

  @override
  String get passwordShow => 'Parolayı göster';

  @override
  String get passwordHide => 'Parolayı gizle';

  @override
  String passwordShort(int count) {
    return 'En az $count karakter kullan';
  }

  @override
  String get passwordDiffers => 'İki parola birbirinden farklı';

  @override
  String get dataBackupWithPassword => 'Parolayla kaydet';

  @override
  String get dataBackupWithout => 'Parolasız kaydet';

  @override
  String get dataBackupPasswordNote =>
      'Yedek yalnızca bu parolayla açılır. Parolayı kimse kurtaramaz; güvenli bir yerde sakla.';

  @override
  String get dataBackupNone => 'Henüz yedek yok';

  @override
  String dataBackupLast(String date) {
    return 'Son yedek: $date';
  }

  @override
  String get autoBackup => 'Otomatik yedek';

  @override
  String get autoBackupOff => 'Seçtiğin klasöre her gün bir kopya kaydeder';

  @override
  String autoBackupOn(String folder) {
    return 'Her gün “$folder” klasörüne. Son günlerin, haftaların ve ayların kopyaları saklanır.';
  }

  @override
  String get autoBackupFailed => 'Son kopya kaydedilemedi';

  @override
  String get autoBackupNow => 'Şimdi bir kopya kaydet';

  @override
  String get autoBackupChange => 'Klasörü veya parolayı değiştir';

  @override
  String get autoBackupStop => 'Kapat';

  @override
  String get autoBackupStarted => 'Otomatik yedek açık';

  @override
  String get autoBackupFolderError =>
      'Vaelo bu klasöre bir şey kaydedemiyor. Lütfen başka bir klasör seç.';

  @override
  String get autoBackupToast => 'Otomatik yedek kaydedilemedi. Lütfen klasörü kontrol et.';

  @override
  String get autoBackupLost => 'Otomatik yedekleme durdu. Lütfen yeniden kur.';

  @override
  String get dataPasswordTitle => 'Bu yedeğin parolası var';

  @override
  String get dataPasswordOpen => 'Aç';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Bunu $days gün boyunca geri alabilirsin.';
  }

  @override
  String get dataUndoRestore => 'Son geri yüklemeyi geri al';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Geri yüklendi: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Geri yüklemeden önce Vaelo\'da ne varsa geri gelir ve şimdikinin yerine geçer.';

  @override
  String get vaultAside => 'Açılamayan veriler';

  @override
  String vaultAsideDetail(String day) {
    return 'Kenara ayrıldı: $day. Yeniden denemek için dokun.';
  }

  @override
  String get vaultAsideTitle => 'Bu veriler geri gelsin mi?';

  @override
  String get vaultAsideMessage => 'Şu anda Vaelo\'da olan her şeyin yerini alır.';

  @override
  String get vaultAsideFailed => 'Bu veriler hâlâ açılamıyor.';

  @override
  String get dataSamples => 'Örnek verileri sil';

  @override
  String get dataSamplesDetail => 'Kendi eklediklerin ve düzenlediklerin kalır';

  @override
  String get dataSamplesTitle => 'Örnek veriler silinsin mi?';

  @override
  String get dataSamplesMessage =>
      'Düzenlemediğin bütün örnekler, kazandırdıkları XP ve rozetlerle birlikte kalıcı olarak silinir. Kendi kayıtların kalır.';

  @override
  String get dataSamplesDone => 'Örnek veriler silindi';

  @override
  String get searchHint => 'Her yerde ara';

  @override
  String get searchIdleTitle => 'Ne arıyorsun?';

  @override
  String get searchIdleMessage =>
      'Görevler, alışkanlıklar, hedefler, notlar, etkinlikler, finans ve günlük tek yerde.';

  @override
  String get searchNothingMessage => 'Başka ya da daha kısa bir kelime dene.';

  @override
  String get searchRecent => 'Son aramalar';

  @override
  String get searchForget => 'Temizle';

  @override
  String get widgetAllDone => 'Bugünlük her şey tamam';

  @override
  String get widgetFree => 'Plan yok';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Yapılacak $count şey',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Gününü görmek için Vaelo\'yu aç';

  @override
  String get lockTitle => 'Vaelo kilitli';

  @override
  String get lockOpen => 'Kilidi aç';

  @override
  String get lockReason => 'Vaelo\'nun kilidini aç';

  @override
  String get lockGone =>
      'Bu telefonda artık ekran kilidi olmadığı için uygulama kilidi kapatıldı.';

  @override
  String get trashToast => 'Silindi';

  @override
  String get trashRestored => 'Geri getirildi';

  @override
  String get trashTitle => 'Son silinenler';

  @override
  String trashNote(int days) {
    return '$days gün içinde Veri ve yedek bölümünden geri getirebilirsin.';
  }

  @override
  String get trashDayTaken => 'Bu gün için zaten bir kayıt var. Önce onu sil.';

  @override
  String get trashEventGone => 'Bu günün ait olduğu etkinlik artık yok. Önce onu geri getir.';

  @override
  String get trashEmptyAction => 'Boşalt';

  @override
  String get trashEmptyTitle => 'Burada bir şey yok';

  @override
  String trashEmptyMessage(int days) {
    return 'Sildiklerin kalıcı olarak gitmeden önce $days gün burada kalır.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Silindi: $day';
  }

  @override
  String get csvDate => 'Tarih';

  @override
  String get csvTitle => 'Başlık';

  @override
  String get csvDone => 'Bitti';

  @override
  String get csvDue => 'Bitiş tarihi';

  @override
  String get csvPriority => 'Öncelik';

  @override
  String get csvCategory => 'Kategori';

  @override
  String get csvTags => 'Etiketler';

  @override
  String get csvHabit => 'Alışkanlık';

  @override
  String get csvCount => 'Sayı';

  @override
  String get csvTarget => 'Hedef';

  @override
  String get csvProgress => 'Yüzde olarak ilerleme';

  @override
  String get csvRating => 'Puan';

  @override
  String get csvText => 'Metin';

  @override
  String get csvType => 'Tür';

  @override
  String get csvAmount => 'Tutar';

  @override
  String get csvCurrency => 'Para birimi';

  @override
  String get csvDescription => 'Açıklama';

  @override
  String get csvStart => 'Başlangıç';

  @override
  String get csvEnd => 'Bitiş';

  @override
  String get csvMinutes => 'Dakika';

  @override
  String get csvTask => 'Görev';

  @override
  String get csvYes => 'evet';

  @override
  String get csvNo => 'hayır';

  @override
  String get aboutTitle => 'Hakkında';

  @override
  String get aboutTagline => 'Günün, doğru ışıkta.';

  @override
  String aboutVersion(String version, String build) {
    return 'Sürüm $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo; görevleri, alışkanlıkları, hedefleri, notları, bütçeyi ve odağı tek bir sakin yerde toplar. Hesapsız ve internetsiz çalışır.';

  @override
  String get aboutPrivacy => 'Gizlilik';

  @override
  String get aboutLicenses => 'Açık kaynak lisansları';

  @override
  String get errorsTitle => 'Hata listesi';

  @override
  String get errorsNote =>
      'Bu liste telefonunda kalır. Yalnızca uygulamanın neresinde bir şeyin ters gittiğini söyler, yazdığın hiçbir şeyi içermez. Bir sorun bildirirsen listeyi kaydedip gönderebilirsin.';

  @override
  String get errorsEmptyTitle => 'Hata yok';

  @override
  String get errorsEmptyMessage => 'Bir şey ters giderse buraya yazılır.';

  @override
  String get errorsClear => 'Listeyi temizle';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count lisans');
    return '$_temp0';
  }

  @override
  String get aboutSource => 'MIT Lisansı ile özgür ve açık kaynak';

  @override
  String get creditsTitle => 'Emeği geçenler';

  @override
  String get creditsRole => 'Geliştirici';

  @override
  String creditsText(String name) {
    return 'Vaelo, $name tarafından tasarlandı ve geliştirildi.';
  }

  @override
  String get creditsOpen => 'GitHub profilini aç';

  @override
  String get creditsFailed => 'Bağlantıyı açabilecek bir uygulama yok.';

  @override
  String get privacyTitle => 'Gizlilik';

  @override
  String get privacyIntro => 'Vaelo, hayatın sana ait kalsın diye yapıldı.';

  @override
  String get privacyLocalTitle => 'Her şey burada kalır';

  @override
  String get privacyLocal =>
      'Verilerin yalnızca bu cihazda saklanır. Hesap yok, sunucu yok, bulut yok.';

  @override
  String get privacyEncryptedTitle => 'Saklanırken şifreli';

  @override
  String get privacyEncrypted =>
      'Veritabanı, Android Keystore\'un koruduğu rastgele bir anahtarla şifrelenir.';

  @override
  String get privacyOfflineTitle => 'İnternet izni yok';

  @override
  String get privacyOffline => 'Vaelo çevrimiçi olamaz. Analiz yok, reklam yok, izleme yok.';

  @override
  String get privacyRemindersTitle => 'Yerel hatırlatıcılar';

  @override
  String get privacyReminders =>
      'Bildirimler cihazında oluşturulur. Android\'de öyle ayarladıysan kilit ekranında içeriklerini gizler. Hatırlatıcılar ve widget için gösterilecek başlıklar ayrıca şifreli veritabanının dışında, diğer uygulamaların okuyamadığı bir klasörde tutulur.';

  @override
  String get privacyBackupTitle => 'Kopyalara sen karar verirsin';

  @override
  String get privacyBackup =>
      'Veriler Vaelo\'dan yalnızca sen yedek oluşturduğunda, otomatik yedek için bir klasör seçtiğinde ya da bir şeyi dosya olarak kaydettiğinde çıkar. Android\'in otomatik bulut yedeği bu uygulama için kapalıdır.';

  @override
  String get welcomeTitle => 'Vaelo\'ya hoş geldin';

  @override
  String get welcomeMessage =>
      'Görevler, alışkanlıklar, hedefler, notlar, bütçe ve odak. Tek bir sakin yer, tümüyle telefonunda.';

  @override
  String get welcomeStart => 'Başla';

  @override
  String get welcomePointOffline => 'İnternet ya da hesap olmadan çalışır';

  @override
  String get welcomePointPrivate => 'Şifreli ve yalnızca bu cihazda';

  @override
  String get welcomePointTogether => 'Her şey tek görünümde bağlı';

  @override
  String get setupTitle => 'Sana göre olsun';

  @override
  String get setupName => 'Vaelo sana nasıl seslensin?';

  @override
  String get setupNameHint => 'Adın (isteğe bağlı)';

  @override
  String get setupTheme => 'Hangi ışığı seversin?';

  @override
  String get setupCurrency => 'Para birimin';

  @override
  String get setupContinue => 'Devam et';

  @override
  String get readyTitle => 'Hazır olduğunda başla';

  @override
  String get readyMessage => 'Temiz bir sayfayla başla ya da önce örnek verilerle göz at.';

  @override
  String get readyFresh => 'Temiz başla';

  @override
  String get readySample => 'Örnek verilerle keşfet';

  @override
  String get readySampleNote =>
      'Örnek verileri istediğin zaman Ayarlar, Veri ve yedek bölümünden silebilirsin.';

  @override
  String get readyRestore => 'Yedeğim var';

  @override
  String get readyLoading => 'Günün hazırlanıyor…';

  @override
  String get sampleHabitWalk => 'Sabah yürüyüşü';

  @override
  String get sampleHabitRead => '20 sayfa oku';

  @override
  String get sampleHabitWater => 'Su iç';

  @override
  String get sampleHabitStrength => 'Kuvvet antrenmanı';

  @override
  String get sampleHabitMeditate => 'Meditasyon yap';

  @override
  String get sampleHabitPlan => 'Yarını planla';

  @override
  String get sampleGoalRun => '10 kilometre koş';

  @override
  String get sampleGoalRunInfo => 'Yavaş yavaş artır; haftada iki rahat, bir uzun koşu.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Portfolyomu yayınla';

  @override
  String get sampleGoalPortfolioInfo => 'Gurur duyduğum beş projeyle küçük bir site.';

  @override
  String get sampleGoalPortfolioStep1 => 'Beş proje seç';

  @override
  String get sampleGoalPortfolioStep2 => 'Proje yazılarını yaz';

  @override
  String get sampleGoalPortfolioStep3 => 'Ana sayfayı tasarla';

  @override
  String get sampleGoalPortfolioStep4 => 'Telefonda kur ve dene';

  @override
  String get sampleGoalPortfolioStep5 => 'Yayınla ve paylaş';

  @override
  String get sampleGoalTrip => 'Japonya için birikim';

  @override
  String get sampleGoalTripInfo => 'Baharda iki hafta: Tokyo, Kyoto ve kıyılar.';

  @override
  String get sampleGoalPhoto => 'Fotoğraf kursunu bitir';

  @override
  String get sampleGoalPhotoStep1 => 'Işık ve kompozisyon';

  @override
  String get sampleGoalPhotoStep2 => 'Sokak fotoğrafçılığı';

  @override
  String get sampleGoalPhotoStep3 => 'Bitirme projesi';

  @override
  String get sampleTaskSlides => 'Üç aylık sunumu bitir';

  @override
  String get sampleTaskSlidesInfo => 'On slaytı geçme. Müşteri hikâyesiyle başla.';

  @override
  String get sampleTaskSlidesStep1 => 'Rakamları güncelle';

  @override
  String get sampleTaskSlidesStep2 => 'Grafikleri sadeleştir';

  @override
  String get sampleTaskSlidesStep3 => 'Bir kez sesli prova yap';

  @override
  String get sampleTaskInbox => 'Üç önemli e-postayı yanıtla';

  @override
  String get sampleTaskStandup => 'Ekip toplantısı';

  @override
  String get sampleTaskCase => 'İkinci proje yazısını yaz';

  @override
  String get sampleTaskGroceries => 'Haftalık market alışverişi';

  @override
  String get sampleTaskPlants => 'Çiçekleri sula';

  @override
  String get sampleTaskCall => 'Anneannemi ara';

  @override
  String get sampleTaskDentist => 'Araç muayenesi randevusu al';

  @override
  String get sampleTaskBill => 'Faturayı gönder';

  @override
  String get sampleTaskHero => 'Portfolyo ana sayfasını çiz';

  @override
  String get sampleTaskShoes => 'Yeni koşu ayakkabısı al';

  @override
  String get sampleTaskHotel => 'Kyoto otellerini karşılaştır';

  @override
  String get sampleTaskReport => 'Ekip raporunu incele';

  @override
  String get sampleTaskPassport => 'Pasaportumu yenile';

  @override
  String get samplePast1 => 'Toplantı gündemini hazırla';

  @override
  String get samplePast2 => 'Masaüstünü temizle';

  @override
  String get samplePast3 => 'Elektrik faturasını öde';

  @override
  String get samplePast4 => 'Blog yazısının taslağını çıkar';

  @override
  String get samplePast5 => 'Mutfak lambasını onar';

  @override
  String get samplePast6 => 'Fotoğrafları yedekle';

  @override
  String get samplePast7 => 'Tasarım ekibine geri bildirim ver';

  @override
  String get samplePast8 => 'Kargoyu al';

  @override
  String get samplePast9 => 'Hafta sonu gezisini planla';

  @override
  String get samplePast10 => 'Proje takvimini güncelle';

  @override
  String get samplePast11 => 'Çalışma alanını topla';

  @override
  String get samplePast12 => 'On yeni kelime öğren';

  @override
  String get samplePast13 => 'Yarının öğle yemeğini hazırla';

  @override
  String get samplePast14 => 'Sürüm notlarını yaz';

  @override
  String get samplePast15 => 'Kütüphane kitaplarını iade et';

  @override
  String get samplePast16 => 'On dakika esne';

  @override
  String get sampleTagDeep => 'derin çalışma';

  @override
  String get sampleTagQuick => 'hızlı';

  @override
  String get sampleTagTravel => 'gezi';

  @override
  String get sampleTagKitchen => 'mutfak';

  @override
  String get sampleNoteKyotoTitle => 'Dört günde Kyoto';

  @override
  String get sampleNoteKyoto =>
      'Erken başla\n• Fushimi Inari sekizden önce\n• İkinci gün Uji\'de çay\n• Bir öğleden sonrayı plansız bırak\nEn güzeli, tapınakların ardındaki sessiz sokaklar.';

  @override
  String get sampleNoteIdeasTitle => 'Portfolyo fikirleri';

  @override
  String get sampleNoteIdeas =>
      'Yalnızca sonucu değil, süreci de göster.\nHer projeye bir sayfa, neden önemli olduğunu anlatan tek bir cümle.';

  @override
  String get sampleNoteMarketTitle => 'Hafta sonu pazarı';

  @override
  String get sampleNoteMarket1 => 'Domates';

  @override
  String get sampleNoteMarket2 => 'Taze fesleğen';

  @override
  String get sampleNoteMarket3 => 'Ekşi mayalı ekmek';

  @override
  String get sampleNoteMarket4 => 'Zeytin';

  @override
  String get sampleNotePastaTitle => 'Limonlu makarna';

  @override
  String get sampleNotePasta =>
      'Önce kabuğu, en son suyu. Makarna suyundan bir bardak ayır ve hepsini tavada birleştir.';

  @override
  String get sampleNoteBooksTitle => 'Okunacak kitaplar';

  @override
  String get sampleNoteBooks1 => 'Deniz kıyısında geçen bir roman';

  @override
  String get sampleNoteBooks2 => 'Mimarlık üzerine bir şey';

  @override
  String get sampleNoteBooks3 => 'Tren için denemeler';

  @override
  String get sampleNoteMeetingTitle => 'Ekip atölyesi';

  @override
  String get sampleNoteMeeting =>
      'Kararlar\n• Önce yeni karşılama ekranını yayınla\n• Ay bitmeden beş kişiyle dene';

  @override
  String get sampleNoteQuoteTitle => 'Akılda kalsın';

  @override
  String get sampleNoteQuote => 'Netlik, yapmayı düşünmekten değil, yapmaktan gelir.';

  @override
  String get sampleMoneySalary => 'Maaş';

  @override
  String get sampleMoneyFreelance => 'Logo tasarımı';

  @override
  String get sampleMoneyRent => 'Kira';

  @override
  String get sampleMoneyMarket => 'Semt pazarı';

  @override
  String get sampleMoneySupermarket => 'Süpermarket';

  @override
  String get sampleMoneyTrain => 'Tren bileti';

  @override
  String get sampleMoneyFuel => 'Yakıt';

  @override
  String get sampleMoneyCoffee => 'Arkadaşla kahve';

  @override
  String get sampleMoneyDinner => 'Dışarıda akşam yemeği';

  @override
  String get sampleMoneyLunch => 'Köşedeki lokantada öğle yemeği';

  @override
  String get sampleMoneyCinema => 'Sinema';

  @override
  String get sampleMoneyBooks => 'Kitapçı';

  @override
  String get sampleMoneyPharmacy => 'Eczane';

  @override
  String get sampleMoneyShoes => 'Kışlık mont';

  @override
  String get sampleSubMusic => 'Müzik servisi';

  @override
  String get sampleSubCloud => 'Bulut depolama';

  @override
  String get sampleSubGym => 'Tırmanış salonu';

  @override
  String get sampleSubMagazine => 'Tasarım dergisi';

  @override
  String get sampleAccountBank => 'Vadesiz hesap';

  @override
  String get sampleAccountCash => 'Nakit';

  @override
  String get sampleAccountSavings => 'Birikim';

  @override
  String get sampleEventDinner => 'Maya ile akşam yemeği';

  @override
  String get sampleEventDinnerPlace => 'Küçük Bahçe';

  @override
  String get sampleEventWorkshop => 'Ekip atölyesi';

  @override
  String get sampleEventWorkshopPlace => 'Oda 4';

  @override
  String get sampleEventDentist => 'Dişçi';

  @override
  String get sampleEventTrip => 'Dağda hafta sonu';

  @override
  String get sampleEventConcert => 'Açık hava konseri';

  @override
  String get sampleDay1 => 'Kimse uyanmadan güneşte bir kahve.';

  @override
  String get sampleDay2 => 'Sunum beklediğimden iyi geçti.';

  @override
  String get sampleDay3 => 'Eski bir dostla uzun bir telefon konuşması.';

  @override
  String get sampleDay4 => 'Bir haftadır başımızı ağrıtan hatayı buldum.';

  @override
  String get sampleDay5 => 'Yeni bir yemek denedim, güzel oldu.';

  @override
  String get sampleDay6 => 'Şimdiye kadarki en uzun koşum.';

  @override
  String get sampleDay7 => 'Ekransız bir akşam.';

  @override
  String get sampleDay8 => 'Biri, unuttuğum küçük bir şey için teşekkür etti.';

  @override
  String get sampleDay9 => 'Çok iyi bir kitabın ilk sayfası.';

  @override
  String get sampleDay10 => 'Camda yağmur, gidilecek hiçbir yer yok.';

  @override
  String get sampleReflection1 =>
      'Sakin bir gün. Telefon başka odadayken daha iyi çalıştığımı fark ettim.';

  @override
  String get sampleReflection2 =>
      'Çok fazla toplantı vardı ama eve yürürken her şey yerine oturdu.';

  @override
  String get sampleReflection3 =>
      'Sabahları yavaş tutmak istiyorum. Günün kalanını onlar belirliyor.';

  @override
  String get sampleAnswer1 => 'Bugün yeterince zaman olduğuna.';

  @override
  String get sampleAnswer2 => 'Başlamak işin çoğudur.';

  @override
  String get sampleWin1 => 'Yürüyüş serisini korudum ve sunumu bitirdim.';

  @override
  String get sampleWin2 => 'Üç akşam portfolyoya gerçekten odaklandım.';

  @override
  String get sampleLesson1 => 'Pazartesileri daha az şey planla.';

  @override
  String get sampleLesson2 => 'Sabah odak, öğleden sonra toplantı.';

  @override
  String get sampleIntention1 => 'İkinci proje yazısını bitir';

  @override
  String get sampleIntention2 => 'İki koşu ve uzun bir yürüyüş';

  @override
  String get sampleIntention3 => 'Bir akşam çevrimdışı';
}

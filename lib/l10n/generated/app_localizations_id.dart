// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Tutup';

  @override
  String get commonBack => 'Kembali';

  @override
  String get commonCancel => 'Batal';

  @override
  String get commonSave => 'Simpan';

  @override
  String get commonDone => 'Selesai';

  @override
  String get commonDelete => 'Hapus';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonClear => 'Kosongkan';

  @override
  String get commonUndo => 'Urungkan';

  @override
  String get commonRedo => 'Ulangi';

  @override
  String get commonAdd => 'Tambah';

  @override
  String get tasksDuplicate => 'Duplikat';

  @override
  String get commonNone => 'Tidak ada';

  @override
  String get commonAll => 'Semua';

  @override
  String get commonMore => 'Opsi lainnya';

  @override
  String get commonSearch => 'Cari';

  @override
  String get commonFilter => 'Filter';

  @override
  String get commonLoading => 'Memuat';

  @override
  String get commonSeeAll => 'Lihat semua';

  @override
  String get commonOff => 'Nonaktif';

  @override
  String get commonOn => 'Aktif';

  @override
  String get commonDecrease => 'Kurangi';

  @override
  String get commonIncrease => 'Tambah';

  @override
  String get commonRequired => 'Kolom ini wajib diisi';

  @override
  String get commonDiscardTitle => 'Buang perubahan?';

  @override
  String get commonDiscardMessage => 'Yang kamu ubah di sini tidak akan disimpan.';

  @override
  String get commonDiscard => 'Buang';

  @override
  String get commonNoResults => 'Tidak ada hasil';

  @override
  String get commonNoResultsMessage => 'Coba kata lain atau kurangi filter.';

  @override
  String get errorTitle => 'Itu tidak berhasil';

  @override
  String get errorMessage => 'Datamu aman di perangkat ini. Silakan coba lagi.';

  @override
  String get errorRetry => 'Coba lagi';

  @override
  String get vaultTitle => 'Vaelo tidak bisa membuka datamu';

  @override
  String get vaultMessage =>
      'Kunci yang melindungi datamu tidak bisa dibaca. Tidak ada yang dihapus. Memulai ulang ponsel sering membantu.';

  @override
  String get vaultMessageKeyGone =>
      'Kunci yang melindungi datamu sudah tidak ada, jadi tidak ada yang bisa membuka data ini lagi. Hanya cadangan yang bisa mengembalikannya.';

  @override
  String get vaultMessageFull =>
      'Tidak ada ruang lagi di ponsel ini. Tidak ada yang dihapus. Kosongkan sedikit ruang, lalu coba lagi.';

  @override
  String get vaultMessageUpgrade =>
      'Datamu tidak bisa disiapkan untuk versi Vaelo ini. Datanya masih ada, persis seperti semula. Mulai ulang ponsel, lalu coba lagi.';

  @override
  String get vaultMessageOther =>
      'Ada yang salah saat membuka datamu. Tidak ada yang dihapus. Memulai ulang ponsel sering membantu.';

  @override
  String get vaultRetry => 'Coba lagi';

  @override
  String get saveFailed => 'Tidak dapat disimpan. Silakan coba lagi.';

  @override
  String get saveRetrying => 'Belum tersimpan. Vaelo terus mencoba.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teks yang belum tersimpan kini menjadi catatan.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Data yang tidak bisa dibuka akan dihapus dan diganti dengan cadangan dari $date dengan $rows.';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Data yang tidak bisa dibuka disisihkan selama $days hari dan diganti dengan cadangan dari $date dengan $rows.';
  }

  @override
  String get vaultResetMessage =>
      'Data yang tidak bisa dibuka akan dihapus selamanya, dan Vaelo mulai dari kosong.';

  @override
  String vaultResetAside(int days) {
    return 'Data yang tidak bisa dibuka disisihkan selama $days hari, dan Vaelo mulai dari kosong. Di Setelan → Data dan cadangan kamu bisa mencoba membukanya lagi.';
  }

  @override
  String get dayToday => 'Hari ini';

  @override
  String get dayTomorrow => 'Besok';

  @override
  String get dayYesterday => 'Kemarin';

  @override
  String get dayNextWeek => 'Minggu depan';

  @override
  String get timeAllDay => 'Sepanjang hari';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes mnt');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds dtk');
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours jam');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours j');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes mnt');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => 'Pilih tanggal';

  @override
  String get pickerTime => 'Pilih waktu';

  @override
  String get pickerHour => 'Jam';

  @override
  String get pickerMinute => 'Menit';

  @override
  String pickerUseTime(String time) {
    return 'Pakai $time';
  }

  @override
  String get pickerPreviousMonth => 'Bulan sebelumnya';

  @override
  String get pickerNextMonth => 'Bulan berikutnya';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Ikon $_temp0';
  }

  @override
  String get hueDawn => 'Jingga fajar';

  @override
  String get hueTide => 'Hijau laut';

  @override
  String get hueGold => 'Emas';

  @override
  String get hueSky => 'Biru langit';

  @override
  String get hueLeaf => 'Hijau daun';

  @override
  String get hueRose => 'Merah mawar';

  @override
  String get hueIris => 'Ungu iris';

  @override
  String get hueClay => 'Tanah liat';

  @override
  String get navToday => 'Hari ini';

  @override
  String get navTasks => 'Tugas';

  @override
  String get navHabits => 'Kebiasaan';

  @override
  String get navSpaces => 'Ruang';

  @override
  String get navCreate => 'Buat yang baru';

  @override
  String get moduleCalendar => 'Kalender';

  @override
  String get moduleGoals => 'Tujuan';

  @override
  String get moduleNotes => 'Catatan';

  @override
  String get moduleFinance => 'Uang';

  @override
  String get moduleFocus => 'Fokus';

  @override
  String get moduleJournal => 'Jurnal';

  @override
  String get moduleReview => 'Ulasan mingguan';

  @override
  String get moduleAchievements => 'Pencapaian';

  @override
  String get moduleTimeline => 'Garis hidup';

  @override
  String get moduleStatistics => 'Statistik';

  @override
  String get moduleSettings => 'Setelan';

  @override
  String get categoryPersonal => 'Pribadi';

  @override
  String get categoryWork => 'Pekerjaan';

  @override
  String get categoryHome => 'Rumah';

  @override
  String get categoryErrands => 'Urusan';

  @override
  String get categoryStudy => 'Belajar';

  @override
  String get categoryHealth => 'Kesehatan';

  @override
  String get categoryMind => 'Pikiran';

  @override
  String get categoryMovement => 'Gerak';

  @override
  String get categoryGrowth => 'Perkembangan';

  @override
  String get categoryCareer => 'Karier';

  @override
  String get categoryWellbeing => 'Kesejahteraan';

  @override
  String get categoryLearning => 'Pembelajaran';

  @override
  String get categoryFinances => 'Keuangan';

  @override
  String get categoryRelationships => 'Hubungan';

  @override
  String get categoryIdeas => 'Ide';

  @override
  String get categoryReference => 'Referensi';

  @override
  String get categoryGroceries => 'Belanja dapur';

  @override
  String get categoryHousing => 'Tempat tinggal';

  @override
  String get categoryTransport => 'Transportasi';

  @override
  String get categoryDining => 'Makan di luar';

  @override
  String get categoryLeisure => 'Hiburan';

  @override
  String get categoryShopping => 'Belanja';

  @override
  String get categorySubscriptions => 'Langganan';

  @override
  String get categorySalary => 'Gaji';

  @override
  String get categoryFreelance => 'Kerja lepas';

  @override
  String get categoryGifts => 'Hadiah';

  @override
  String get categoryOtherIncome => 'Pemasukan lain';

  @override
  String get categoryNone => 'Tanpa kategori';

  @override
  String get categoryField => 'Kategori';

  @override
  String get categoryNew => 'Kategori baru';

  @override
  String get categoryEdit => 'Edit kategori';

  @override
  String get categoryName => 'Nama';

  @override
  String get categoryNameHint => 'Misalnya Kebun';

  @override
  String get categoryColor => 'Warna';

  @override
  String get categoryIcon => 'Ikon';

  @override
  String get categoryDeleteTitle => 'Hapus kategori ini?';

  @override
  String get categoryDeleteMessage =>
      'Isinya tetap ada, hanya kategorinya yang hilang. Anggarannya ikut dihapus.';

  @override
  String get categoriesTitle => 'Kategori';

  @override
  String get categoriesTasks => 'Tugas';

  @override
  String get categoriesHabits => 'Kebiasaan';

  @override
  String get categoriesGoals => 'Tujuan';

  @override
  String get categoriesNotes => 'Catatan';

  @override
  String get reminderField => 'Pengingat';

  @override
  String get reminderAdd => 'Tambah jam';

  @override
  String get reminderNone => 'Tanpa pengingat';

  @override
  String get reminderAtTime => 'Tepat waktu';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit sebelumnya',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours jam sebelumnya',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days hari sebelumnya',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Izinkan notifikasi?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo perlu izinmu untuk mengingatkan. Pengingat hanya dibuat di perangkat ini.';

  @override
  String get reminderPermissionAllow => 'Izinkan';

  @override
  String get reminderBlocked => 'Notifikasi Vaelo diblokir di setelan Android.';

  @override
  String get reminderOpenSettings => 'Buka setelan';

  @override
  String get tagsField => 'Tag';

  @override
  String get tagsHint => 'Tambah tag';

  @override
  String tagsRemove(String name) {
    return 'Hapus tag $name';
  }

  @override
  String get tagsEmptyTitle => 'Belum ada tag';

  @override
  String get tagsEmptyMessage => 'Tag yang kamu beri pada tugas dan catatan terkumpul di sini.';

  @override
  String get tagsPageDetail => 'Ganti nama, gabungkan, atau hapus';

  @override
  String get tagsEdit => 'Edit tag';

  @override
  String tagsMerge(String name) {
    return 'Gabungkan dengan #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Semua yang bertanda #$tag akan mendapat #$name sebagai gantinya.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Hapus #$name di mana-mana?';
  }

  @override
  String get tagsRemoveMessage => 'Tugas dan catatannya sendiri tetap ada.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count tugas');
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Ini sudah tidak ada di sini';

  @override
  String get commonMissingMessage =>
      'Mungkin sudah dihapus. Kembali untuk melihat yang lainnya.';

  @override
  String dayAtTime(String day, String time) {
    return '$day pukul $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Tenggat: $when';
  }

  @override
  String get notifyHabitBody => 'Langkah kecil juga berarti. Mulai saat kamu siap.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Rentetan $days harimu menunggu hari ini.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name segera diperpanjang';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Anggaran habis';

  @override
  String get notifyBudgetCloseTitle => 'Anggaran hampir habis';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: $spent dari $budget terpakai bulan ini.';
  }

  @override
  String get notifyFocusDoneTitle => 'Sesi fokus selesai';

  @override
  String get notifyFocusDoneBody => 'Bagus. Saatnya istirahat.';

  @override
  String get notifyBreakDoneTitle => 'Istirahat selesai';

  @override
  String get notifyBreakDoneBody => 'Siap untuk ronde berikutnya?';

  @override
  String get notifyFocusRunning => 'Sedang fokus';

  @override
  String get notifyBreakRunning => 'Sedang istirahat';

  @override
  String get notifyFocusLiveBody => 'Ketuk untuk kembali ke Vaelo.';

  @override
  String get channelTasks => 'Pengingat tugas';

  @override
  String get channelHabits => 'Pengingat kebiasaan';

  @override
  String get channelEvents => 'Pengingat acara';

  @override
  String get channelSubscriptions => 'Perpanjangan langganan';

  @override
  String get channelFocus => 'Fokus dan istirahat';

  @override
  String get channelFocusLive => 'Timer berjalan';

  @override
  String get channelBudgets => 'Peringatan anggaran';

  @override
  String get channelJournal => 'Pengingat jurnal';

  @override
  String get channelReview => 'Pengingat ulasan mingguan';

  @override
  String get channelBackup => 'Pengingat cadangan';

  @override
  String get channelGoals => 'Pengingat tujuan';

  @override
  String get channelSummary => 'Ringkasan hari ini';

  @override
  String get notifyActionDone => 'Selesai';

  @override
  String notifyActionSnooze(String time) {
    return '$time lagi';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name segera masuk';
  }

  @override
  String get notifyJournalTitle => 'Bagaimana harimu?';

  @override
  String get notifyJournalBody => 'Beberapa kata di jurnal sudah cukup.';

  @override
  String get notifyReviewTitle => 'Saatnya melihat kembali';

  @override
  String get notifyReviewBody => 'Minggumu siap diulas.';

  @override
  String get notifyBackupTitle => 'Saatnya membuat cadangan';

  @override
  String get notifyBackupNever => 'Kamu belum punya cadangan.';

  @override
  String notifyBackupLast(String date) {
    return 'Cadangan terakhirmu dari $date.';
  }

  @override
  String get notifySummaryTitle => 'Harimu';

  @override
  String get notifyHidden => 'Buka Vaelo untuk melihatnya.';

  @override
  String get tasksTitle => 'Tugas';

  @override
  String get tasksViewToday => 'Hari ini';

  @override
  String get tasksViewUpcoming => 'Mendatang';

  @override
  String get tasksViewOverdue => 'Terlambat';

  @override
  String get tasksViewAll => 'Terbuka';

  @override
  String get tasksViewDone => 'Selesai';

  @override
  String get tasksSearchHint => 'Cari tugas, tag, dan langkah';

  @override
  String get tasksQuickAdd => 'Tambah tugas untuk hari ini';

  @override
  String get tasksQuickAddAny => 'Tambah tugas';

  @override
  String tasksQuickHelp(String time) {
    return 'Tulis hari seperti “besok”, pengulangan seperti “setiap senin”, jam seperti $time, #kata untuk tag, atau !, !! dan !!! untuk prioritas';
  }

  @override
  String get tasksQuickDays =>
      'setiap, tiap | lalu, depan, kemarin | hari ini | besok | lusa | senin, hari senin | selasa, hari selasa | rabu, hari rabu | kamis, hari kamis | jumat, hari jumat | sabtu, hari sabtu | hari minggu';

  @override
  String get tasksQuickRepeats =>
      'setiap hari, tiap hari, harian | setiap minggu, tiap minggu, mingguan | setiap bulan, tiap bulan, bulanan | setiap tahun, tiap tahun, tahunan | setiap hari kerja, tiap hari kerja | setiap senin, tiap senin, setiap hari senin | setiap selasa, tiap selasa, setiap hari selasa | setiap rabu, tiap rabu, setiap hari rabu | setiap kamis, tiap kamis, setiap hari kamis | setiap jumat, tiap jumat, setiap hari jumat | setiap sabtu, tiap sabtu, setiap hari sabtu | setiap hari minggu, tiap hari minggu | setiap # hari, tiap # hari | setiap # minggu, tiap # minggu | setiap # bulan, tiap # bulan';

  @override
  String tasksQuickAdded(String day) {
    return 'Tugas ditambahkan: $day';
  }

  @override
  String get tasksNew => 'Tugas baru';

  @override
  String get tasksEdit => 'Edit tugas';

  @override
  String get tasksFieldTitle => 'Judul';

  @override
  String get tasksFieldTitleHint => 'Apa yang perlu dikerjakan?';

  @override
  String get tasksFieldDescription => 'Deskripsi';

  @override
  String get tasksFieldDescriptionHint => 'Detail, tautan, konteks';

  @override
  String get tasksFieldPriority => 'Prioritas';

  @override
  String get tasksFieldDue => 'Tenggat';

  @override
  String get tasksFieldTime => 'Waktu';

  @override
  String get tasksFieldRepeat => 'Ulangi';

  @override
  String get tasksFieldGoal => 'Tujuan';

  @override
  String get tasksFieldSteps => 'Langkah';

  @override
  String get tasksNoGoal => 'Tidak terhubung ke tujuan';

  @override
  String get tasksNoDate => 'Tanpa tanggal';

  @override
  String get tasksNoTime => 'Kapan saja';

  @override
  String get tasksStepHint => 'Tambah langkah';

  @override
  String get tasksStepRemove => 'Hapus langkah';

  @override
  String get tasksPriorityNone => 'Tidak ada';

  @override
  String get tasksPriorityLow => 'Rendah';

  @override
  String get tasksPriorityMedium => 'Sedang';

  @override
  String get tasksPriorityHigh => 'Tinggi';

  @override
  String tasksPriorityLabel(String level) {
    return 'Prioritas: $level';
  }

  @override
  String get tasksRepeatNever => 'Tidak berulang';

  @override
  String get tasksRepeatDaily => 'Setiap hari';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count hari',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Setiap minggu';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count minggu',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Setiap bulan';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count bulan',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Setiap tahun';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count tahun',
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
      'first': '$name pertama',
      'second': '$name kedua',
      'third': '$name ketiga',
      'fourth': '$name keempat',
      'other': '$name terakhir',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return 'Tanggal $day';
  }

  @override
  String get tasksRepeatFromDone => 'setelah selesai';

  @override
  String get tasksRepeatUnitDay => 'Hari';

  @override
  String get tasksRepeatUnitWeek => 'Minggu';

  @override
  String get tasksRepeatUnitMonth => 'Bulan';

  @override
  String get tasksRepeatUnitYear => 'Tahun';

  @override
  String get tasksRepeatEvery => 'Setiap';

  @override
  String get tasksRepeatWeekdays => 'Pada hari-hari ini';

  @override
  String get tasksRepeatWhichDay => 'Hari yang mana';

  @override
  String get tasksRepeatAfterDone => 'Hitung dari saat selesai';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'Tanggal berikutnya mengikuti hari kamu menyelesaikannya, bukan hari yang direncanakan.';

  @override
  String get tasksRepeatEndDate => 'Sampai tanggal tertentu';

  @override
  String get tasksRepeatEndTimes => 'Beberapa kali';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kali',
      one: 'Sekali',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Jangan ulangi';

  @override
  String get tasksComplete => 'Tandai selesai';

  @override
  String get tasksReopen => 'Buka lagi';

  @override
  String get tasksCompletedToast => 'Selesai. Kerja bagus.';

  @override
  String tasksCompletedNext(String day) {
    return 'Selesai. Berikutnya: $day';
  }

  @override
  String get tasksPostponedToast => 'Dipindah ke besok';

  @override
  String get tasksDeleteTitle => 'Hapus tugas ini?';

  @override
  String tasksSkippedToast(String day) {
    return 'Dilewati. Berikutnya: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Tidak ada sisa untuk hari ini';

  @override
  String get tasksEmptyTodayMessage => 'Nikmati waktu luangmu, atau rencanakan hal kecil.';

  @override
  String get tasksEmptyUpcomingTitle => 'Jalan di depan lapang';

  @override
  String get tasksEmptyUpcomingMessage => 'Tugas dengan tanggal nanti akan menunggu di sini.';

  @override
  String get tasksEmptyOverdueTitle => 'Semua tepat waktu';

  @override
  String get tasksEmptyOverdueMessage => 'Tidak ada tugas yang lewat tanggal.';

  @override
  String get tasksEmptyUndatedTitle => 'Setiap tugas punya tanggal';

  @override
  String get tasksEmptyUndatedMessage =>
      'Ide dan tugas untuk suatu hari nanti menunggu di sini tanpa tanggal.';

  @override
  String get tasksEmptyAllTitle => 'Mulai dengan satu tugas';

  @override
  String get tasksEmptyAllMessage => 'Tulis yang ada di pikiranmu. Detailnya bisa menyusul.';

  @override
  String get tasksEmptyDoneTitle => 'Belum ada yang selesai';

  @override
  String get tasksEmptyDoneMessage => 'Tugas yang selesai terkumpul di sini.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done dari $total langkah';
  }

  @override
  String get tasksDetail => 'Tugas';

  @override
  String tasksCompletedOn(String day) {
    return 'Selesai: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Dibuat: $day';
  }

  @override
  String get tasksStartFocus => 'Fokus pada ini';

  @override
  String get tasksFilterTitle => 'Urutkan dan filter';

  @override
  String get tasksFilterReset => 'Atur ulang filter';

  @override
  String filterRemove(String name) {
    return 'Hapus filter: $name';
  }

  @override
  String get tasksSavedFilters => 'Filter tersimpan';

  @override
  String get tasksFilterName => 'Simpan filter ini sebagai…';

  @override
  String get tasksChange => 'Ubah';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tugas diubah',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Perkiraan waktu';

  @override
  String get tasksNoPlanned => 'Tanpa perkiraan';

  @override
  String get tasksSwipePostpone => 'Tunda';

  @override
  String get tasksSwipeMove => 'Pilih hari lain';

  @override
  String get tasksSort => 'Urutkan menurut';

  @override
  String get tasksSortOwn => 'Urutanku sendiri';

  @override
  String get tasksSortDue => 'Tenggat';

  @override
  String get tasksSortPriority => 'Prioritas';

  @override
  String get tasksSortTitle => 'Judul';

  @override
  String get tasksSortNewest => 'Terbaru dulu';

  @override
  String get tasksSelect => 'Pilih tugas';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count dipilih');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Pilih semua';

  @override
  String get tasksMove => 'Pindahkan';

  @override
  String tasksMovedTo(String day) {
    return 'Tanggal baru: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tugas selesai',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hapus $count tugas?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Terlambat';

  @override
  String get habitsTitle => 'Kebiasaan';

  @override
  String get habitsNew => 'Kebiasaan baru';

  @override
  String get habitsEdit => 'Edit kebiasaan';

  @override
  String get habitsDetail => 'Kebiasaan';

  @override
  String habitsProgressToday(String done, String total) {
    return '$done dari $total selesai';
  }

  @override
  String get habitsAllDone => 'Semua kebiasaan selesai. Indah.';

  @override
  String get habitsKeepGoing => 'Satu langkah kecil setiap kali.';

  @override
  String get habitsNoneDue => 'Tidak ada jadwal untuk hari ini.';

  @override
  String get habitsEmptyTitle => 'Tumbuhkan kebiasaan pertamamu';

  @override
  String get habitsEmptyMessage =>
      'Pilih yang cukup kecil untuk dilakukan bahkan di hari terburukmu.';

  @override
  String get habitsFieldName => 'Nama';

  @override
  String get habitsFieldNameHint => 'Misalnya Baca 10 halaman';

  @override
  String get habitsFieldDescription => 'Kenapa ini penting';

  @override
  String get habitsFieldDescriptionHint => 'Alasan untuk kembali';

  @override
  String get habitsFieldSchedule => 'Seberapa sering';

  @override
  String get habitsFieldTarget => 'Kali per hari';

  @override
  String get habitsFieldUnit => 'Satuan';

  @override
  String get habitsFieldUnitHint => 'gelas, menit, halaman…';

  @override
  String get habitsReachTarget => 'Penuhi sampai target';

  @override
  String get habitsFocusMinutes => 'Fokus dihitung dalam menit';

  @override
  String get habitsFocusMinutesDetail =>
      'Sesi fokus menambahkan menitnya. Jika tidak, dihitung sekali.';

  @override
  String get habitsFieldStart => 'Tanggal mulai';

  @override
  String get habitsFieldReminder => 'Pengingat harian';

  @override
  String get habitsFieldColor => 'Warna';

  @override
  String get habitsFieldIcon => 'Ikon';

  @override
  String get habitsScheduleDaily => 'Harian';

  @override
  String get habitsScheduleWeekdays => 'Hari';

  @override
  String get habitsSchedulePerWeek => 'Mingguan';

  @override
  String get habitsScheduleInterval => 'Khusus';

  @override
  String get habitsScheduleTimesPerWeek => 'Kali per minggu';

  @override
  String get habitsScheduleEveryDays => 'Selang hari';

  @override
  String get habitsLabelDaily => 'Setiap hari';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kali seminggu',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count hari',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'Akhir pekan';

  @override
  String get habitsLabelWorkdays => 'Hari kerja';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
      zero: 'Belum ada rentetan',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minggu',
      zero: 'Belum ada rentetan',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Rentetan saat ini';

  @override
  String get habitsStatBest => 'Rentetan terbaik';

  @override
  String get habitsStatMonth => '30 hari terakhir';

  @override
  String get habitsStatWeek => 'Minggu ini';

  @override
  String get habitsStatTotal => 'Total';

  @override
  String get habitsHistoryHint => 'Ketuk hari yang lalu untuk mengubahnya.';

  @override
  String get habitsWeeklyChart => 'Keberhasilan per minggu';

  @override
  String get habitsWeeklyChartLabel => 'Tingkat keberhasilan tiap minggu belakangan ini';

  @override
  String habitsMark(String name) {
    return 'Tandai $name selesai';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: $done dari $total hari ini. Tambah satu';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: $done dari $total hari ini. Ubah jumlahnya';
  }

  @override
  String habitsUnmark(String name) {
    return 'Kosongkan $name untuk hari ini';
  }

  @override
  String get habitsArchive => 'Arsipkan';

  @override
  String get habitsRestore => 'Pulihkan';

  @override
  String get habitsArchived => 'Kebiasaan terarsip';

  @override
  String get habitsArchivedToast => 'Kebiasaan diarsipkan';

  @override
  String get habitsRestoredToast => 'Kebiasaan dipulihkan';

  @override
  String get habitsArchivedEmpty => 'Tidak ada kebiasaan terarsip';

  @override
  String get habitsArchivedEmptyMessage =>
      'Kebiasaan yang kamu arsipkan beristirahat di sini bersama riwayatnya.';

  @override
  String get habitsDeleteTitle => 'Hapus kebiasaan ini?';

  @override
  String get habitsDeleteMessage =>
      'Seluruh riwayatnya juga dihapus. Arsipkan saja jika ingin menyimpan catatannya.';

  @override
  String get habitsDone => 'Selesai';

  @override
  String get habitsNotDone => 'Belum selesai';

  @override
  String habitsWeekOf(String day) {
    return 'Minggu $day';
  }

  @override
  String get habitsReorder => 'Ubah urutan';

  @override
  String habitsPausedUntil(String day) {
    return 'Dijeda sampai $day';
  }

  @override
  String get habitsPauseTitle => 'Berapa lama kamu ingin menjeda?';

  @override
  String get habitsPauseOpen => 'Sampai kulanjutkan';

  @override
  String get habitsPauseDetail => 'Rentetanmu tetap seperti sekarang';

  @override
  String get goalsTitle => 'Tujuan';

  @override
  String get goalsNew => 'Tujuan baru';

  @override
  String get goalsEdit => 'Edit tujuan';

  @override
  String get goalsDetail => 'Tujuan';

  @override
  String get goalsActive => 'Aktif';

  @override
  String get goalsCompleted => 'Tercapai';

  @override
  String get goalsShortTerm => 'Jangka pendek';

  @override
  String get goalsLongTerm => 'Jangka panjang';

  @override
  String get goalsEmptyTitle => 'Beri nama puncakmu berikutnya';

  @override
  String get goalsEmptyMessage =>
      'Tetapkan tujuan, bagi menjadi tonggak, dan lihat ia bergerak.';

  @override
  String get goalsEmptyCompletedTitle => 'Arsipmu menunggu';

  @override
  String get goalsEmptyCompletedMessage => 'Tujuan yang tercapai disimpan di sini.';

  @override
  String get goalsFieldTitle => 'Judul';

  @override
  String get goalsFieldTitleHint => 'Misalnya Lari setengah maraton';

  @override
  String get goalsFieldDescription => 'Deskripsi';

  @override
  String get goalsFieldDescriptionHint => 'Apa yang akan berbeda saat kamu sampai di sana?';

  @override
  String get goalsFieldHorizon => 'Jangka';

  @override
  String get goalsFieldStart => 'Mulai';

  @override
  String get goalsFieldEnd => 'Tanggal target';

  @override
  String get goalsFieldNoEnd => 'Tanpa batas';

  @override
  String get goalsFieldTracking => 'Ukur kemajuan dengan';

  @override
  String get goalsFieldTarget => 'Nilai target';

  @override
  String get goalsFieldUnit => 'Satuan';

  @override
  String get goalsFieldUnitHint => 'km, halaman, …';

  @override
  String get goalsFieldMilestones => 'Tonggak';

  @override
  String get goalsTrackMilestones => 'Tonggak';

  @override
  String get goalsTrackTasks => 'Tugas';

  @override
  String get goalsTrackValue => 'Angka';

  @override
  String get goalsMilestoneHint => 'Tambah tonggak';

  @override
  String get goalsMilestoneRemove => 'Hapus tonggak';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done dari $total tonggak';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done dari $total tugas';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value dari $target';
  }

  @override
  String get goalsTargetInvalid => 'Masukkan angka di atas nol';

  @override
  String get goalsEndBeforeStart => 'Tanggal target lebih awal dari tanggal mulai';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days hari lagi',
      zero: 'Tenggat hari ini',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: 'Lewat $days hari');
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Perbarui nilai';

  @override
  String get goalsCurrentValue => 'Nilai saat ini';

  @override
  String get goalsComplete => 'Selesaikan tujuan';

  @override
  String get goalsReopen => 'Buka lagi tujuan';

  @override
  String goalsCompletedOn(String day) {
    return 'Tercapai: $day';
  }

  @override
  String get goalsReadyTitle => 'Kamu berhasil';

  @override
  String get goalsReadyMessage =>
      'Semuanya beres. Selesaikan tujuan ini agar tersimpan di arsipmu.';

  @override
  String get goalsLinkedTasks => 'Tugas terkait';

  @override
  String get goalsAddTask => 'Tambah tugas';

  @override
  String get goalsNoTasks => 'Belum ada tugas. Tambahkan langkah berikutnya.';

  @override
  String get goalsNoMilestones => 'Belum ada tonggak. Edit tujuan untuk menambahkannya.';

  @override
  String get goalsChart => 'Kemajuan dari waktu ke waktu';

  @override
  String get goalsDeleteTitle => 'Hapus tujuan ini?';

  @override
  String get goalsDeleteMessage => 'Tonggaknya dihapus. Tugas terkait tetap ada.';

  @override
  String get goalsCelebrate => 'Tujuan tercapai. Itu butuh keteguhan.';

  @override
  String get goalsLinkedHabits => 'Kebiasaan terhubung';

  @override
  String get goalsNoHabits =>
      'Hubungkan kebiasaan saat mengeditnya, lalu setiap hari yang selesai dihitung di sini.';

  @override
  String get goalsTargetSame => 'Nilai awal dan target tidak boleh sama';

  @override
  String get goalsFieldTimes => 'Jumlah hari selesai yang dituju';

  @override
  String get goalsHabitsHint =>
      'Setiap hari kamu menyelesaikan kebiasaan terhubung dihitung satu.';

  @override
  String get goalsFieldStartValue => 'Nilai awal';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done dari $total hari';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, turun ke $target';
  }

  @override
  String get notesTitle => 'Catatan';

  @override
  String get notesNew => 'Catatan baru';

  @override
  String get notesNewChecklist => 'Daftar baru';

  @override
  String get notesActive => 'Catatan';

  @override
  String get notesFavorites => 'Favorit';

  @override
  String get notesArchived => 'Arsip';

  @override
  String get notesSearchHint => 'Cari catatan dan tag';

  @override
  String get notesPinned => 'Disematkan';

  @override
  String get notesOthers => 'Lainnya';

  @override
  String get notesSortEdited => 'Terakhir diedit';

  @override
  String get notesEmptyTitle => 'Halaman yang tenang';

  @override
  String get notesEmptyMessage =>
      'Ide, daftar, dan hal yang layak disimpan. Vaelo menyimpan saat kamu mengetik.';

  @override
  String get notesEmptyFavorites => 'Belum ada favorit';

  @override
  String get notesEmptyFavoritesMessage => 'Ketuk bintang di catatan agar selalu dekat.';

  @override
  String get notesEmptyArchive => 'Arsip kosong';

  @override
  String get notesEmptyArchiveMessage => 'Catatan yang kamu simpan tetap bisa dicari di sini.';

  @override
  String get notesTitleHint => 'Judul';

  @override
  String get notesBodyHint => 'Mulai menulis…';

  @override
  String get notesItemHint => 'Tambah item';

  @override
  String get notesItemRemove => 'Hapus item';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hapus $count butir yang selesai',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count butir dihapus',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Pindahkan yang selesai ke bawah';

  @override
  String get notesToChecklist => 'Ubah menjadi daftar centang';

  @override
  String get notesToText => 'Ubah menjadi teks';

  @override
  String get notesNowChecklist => 'Catatan ini kini daftar centang';

  @override
  String get notesNowText => 'Daftar centang ini kini teks';

  @override
  String get notesMakeTask => 'Jadikan tugas';

  @override
  String get notesMakeTasks => 'Jadikan butir sebagai tugas';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tugas ditambahkan',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Tidak ada butir yang belum selesai';

  @override
  String get notesUntitled => 'Tanpa judul';

  @override
  String notesEditedAt(String when) {
    return 'Diedit: $when';
  }

  @override
  String get notesSaving => 'Menyimpan…';

  @override
  String get notesPin => 'Sematkan';

  @override
  String get notesUnpin => 'Lepas sematan';

  @override
  String get notesFavorite => 'Tambah ke favorit';

  @override
  String get notesUnfavorite => 'Hapus dari favorit';

  @override
  String get notesArchive => 'Arsipkan';

  @override
  String get notesUnarchive => 'Keluarkan dari arsip';

  @override
  String get notesArchivedToast => 'Catatan diarsipkan';

  @override
  String get notesRestoredToast => 'Catatan dipulihkan';

  @override
  String get notesDetails => 'Detail';

  @override
  String get notesColor => 'Warna';

  @override
  String get notesNoColor => 'Tanpa warna';

  @override
  String get notesDeleteTitle => 'Hapus catatan ini?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done dari $total';
  }

  @override
  String get notesFormatBold => 'Tebal';

  @override
  String get notesFormatItalic => 'Miring';

  @override
  String get notesFormatUnderline => 'Garis bawah';

  @override
  String get notesFormatStrike => 'Coret';

  @override
  String get notesFormatHighlight => 'Sorot';

  @override
  String get notesFormatHeading => 'Judul';

  @override
  String get notesFormatBullets => 'Daftar poin';

  @override
  String get notesSaveAs => 'Simpan sebagai file';

  @override
  String get notesPhotosAdd => 'Tambah foto';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Foto $number dari $count';
  }

  @override
  String get notesPhotoRemoved => 'Foto dihapus';

  @override
  String photosFull(String count) {
    return 'Tidak muat lebih dari $count foto di sini';
  }

  @override
  String get notesPhotosFailed => 'Foto tidak dapat ditambahkan';

  @override
  String get notesFormatQuote => 'Kutipan';

  @override
  String get financeTitle => 'Uang';

  @override
  String get financeAdd => 'Catatan baru';

  @override
  String get financeEdit => 'Edit catatan';

  @override
  String get financeNet => 'Sisa bulan ini';

  @override
  String get financeNetPast => 'Sisa';

  @override
  String get financeIncome => 'Pemasukan';

  @override
  String get financeExpense => 'Pengeluaran';

  @override
  String get financeExpenses => 'Pengeluaran';

  @override
  String get financeIncomes => 'Pemasukan';

  @override
  String get financeOverallBudget => 'Sebulan penuh';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$spent dari $budget terpakai';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'Sisa $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Termasuk $amount sisa bulan lalu';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Termasuk $amount sisa bulan-bulan sebelumnya';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount melebihi anggaran';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name melebihi anggaran bulanan sebesar $amount.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name hampir habis. Sisa $amount.';
  }

  @override
  String get financeBudgets => 'Anggaran';

  @override
  String get financeBudgetsEdit => 'Edit';

  @override
  String get financeBudgetsEmpty =>
      'Tetapkan batas bulanan dan Vaelo memberi tahu saat mulai menipis.';

  @override
  String get financeBudgetsSet => 'Tetapkan anggaran';

  @override
  String get financeBudgetsIntro =>
      'Batas berlaku setiap bulan. Biarkan kosong jika tidak perlu batas.';

  @override
  String get financeMonthStart => 'Bulan dimulai pada';

  @override
  String get financeMonthStartDetail =>
      'Misalnya pada hari gajian. Semua angka uang sebulan mengikutinya.';

  @override
  String get financeCarryOver => 'Bawa sisanya';

  @override
  String get financeCarryOverDetail => 'Sisa anggaran bulan lalu ditambahkan ke bulan ini.';

  @override
  String get financeCarryLast => 'Hanya dari bulan lalu';

  @override
  String get financeCarryAll => 'Terkumpul setiap bulan';

  @override
  String financeBudgetField(String name) {
    return 'Batas bulanan untuk $name';
  }

  @override
  String get financeBudgetRemove => 'Hapus batas';

  @override
  String get financeNoLimit => 'Tanpa batas';

  @override
  String get financeCategories => 'Ke mana perginya';

  @override
  String get financeOther => 'Lainnya';

  @override
  String get financeTrend => 'Pengeluaran per bulan';

  @override
  String get financeRecent => 'Catatan terbaru';

  @override
  String get financeHistory => 'Riwayat';

  @override
  String get financeHistorySearch => 'Cari di deskripsi';

  @override
  String get financeEmptyTitle => 'Awal yang bersih';

  @override
  String get financeEmptyMessage =>
      'Catat yang masuk dan yang keluar. Totalnya terhitung sendiri.';

  @override
  String get financeFieldAmount => 'Jumlah';

  @override
  String get financeAmountInvalid => 'Masukkan jumlah di atas nol';

  @override
  String get financeFieldDescription => 'Deskripsi';

  @override
  String get financeFieldDescriptionHint => 'Untuk apa itu?';

  @override
  String get financeFieldDay => 'Tanggal';

  @override
  String get financeFieldStarred => 'Penting';

  @override
  String get financeFieldStarredDetail => 'Juga tampil di Garis hidupmu';

  @override
  String get financeFromSubscription => 'Dicatat dari langganan';

  @override
  String get financeDeleteTitle => 'Hapus catatan ini?';

  @override
  String get financeDeleteMessage => 'Catatan ini hilang dari semua total.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Perpanjangan yang masih akan datang bulan ini: $amount';
  }

  @override
  String get entryPartAdd => 'Pisahkan sebagian';

  @override
  String get entryPartAddDetail => 'Misalnya sabun di antara belanja makanan';

  @override
  String get entryPartsTooMuch => 'Jumlah bagian melebihi totalnya';

  @override
  String get entryReceipt => 'Struk';

  @override
  String get rulesTitle => 'Aturan kategori';

  @override
  String get rulesIntro =>
      'Pembayaran dari bankmu dengan kata-kata ini mendapat kategorinya secara otomatis.';

  @override
  String get rulesNew => 'Aturan baru';

  @override
  String get rulesWords => 'Kata dalam pembayaran';

  @override
  String get rulesWordsHint => 'Misalnya nama toko';

  @override
  String get rangeAny => 'Kapan saja';

  @override
  String get rangeOwn => 'Pilih hari';

  @override
  String get rangeFirst => 'Hari pertama';

  @override
  String get rangeLast => 'Hari terakhir';

  @override
  String get accountsTitle => 'Rekening';

  @override
  String get accountsField => 'Rekening';

  @override
  String get accountsNone => 'Tanpa rekening';

  @override
  String get accountsNew => 'Rekening baru';

  @override
  String get accountsEdit => 'Edit rekening';

  @override
  String get accountsTotal => 'Semua rekening digabung';

  @override
  String get accountsBalance => 'Saldo';

  @override
  String get accountsEmptyTitle => 'Di mana uangmu berada';

  @override
  String get accountsEmptyMessage =>
      'Tambahkan rekening bank, kartu, dan uang tunai untuk melihat isinya.';

  @override
  String get accountsNameHint => 'Misalnya Rekening utama';

  @override
  String get accountsOpening => 'Isinya di awal';

  @override
  String get accountsOpeningDetail => 'Sebelum catatan pertama yang kamu tambahkan di Vaelo.';

  @override
  String get accountsHas => 'Uang';

  @override
  String get accountsOwes => 'Utang';

  @override
  String get accountsGone => 'Rekening dihapus';

  @override
  String get accountsNoMoves => 'Yang keluar dari atau masuk ke rekening ini muncul di sini.';

  @override
  String get accountsDeleteTitle => 'Hapus rekening ini?';

  @override
  String get accountsDeleteMessage =>
      'Catatannya tetap ada, tetapi tidak lagi milik rekening mana pun.';

  @override
  String get transfersTitle => 'Transfer';

  @override
  String get transferNew => 'Transfer uang';

  @override
  String get transferEdit => 'Edit transfer';

  @override
  String get transferFrom => 'Dari';

  @override
  String get transferTo => 'Ke';

  @override
  String transferWay(String from, String to) {
    return '$from ke $to';
  }

  @override
  String transferFromName(String name) {
    return 'Dari $name';
  }

  @override
  String transferToName(String name) {
    return 'Ke $name';
  }

  @override
  String get transferSame => 'Pilih dua rekening yang berbeda';

  @override
  String get transferNote => 'Transfer tidak dihitung sebagai pemasukan maupun pengeluaran.';

  @override
  String get transferDeleteTitle => 'Hapus transfer ini?';

  @override
  String get statementTitle => 'Rekening koran';

  @override
  String get statementImport => 'Impor rekening koran';

  @override
  String get statementImportDetail =>
      'Menambahkan pembayaran dari file bankmu: CSV, OFX, QIF, CAMT, atau MT940';

  @override
  String get statementEmpty =>
      'Tidak ada pembayaran yang ditemukan. Pilih file CSV, OFX, QIF, CAMT, atau MT940 dari bankmu.';

  @override
  String get statementNothing => 'Tidak ada pembayaran dengan kolom ini';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pembayaran baru',
      zero: 'Tidak ada pembayaran baru',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pembayaran sudah ada di Vaelo dan dilewati.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pembayaran ditambahkan',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Kolom dalam file';

  @override
  String statementColumn(String number) {
    return 'Kolom $number';
  }

  @override
  String get statementOrder => 'Urutan dalam tanggal';

  @override
  String get statementDayFirst => 'Hari, lalu bulan';

  @override
  String get statementMonthFirst => 'Bulan, lalu hari';

  @override
  String get statementIncome => 'Kolom terpisah untuk pemasukan';

  @override
  String get statementPlus => 'Jumlah tanpa tanda minus';

  @override
  String get subsTitle => 'Langganan';

  @override
  String get subsNew => 'Langganan baru';

  @override
  String get subsEdit => 'Edit langganan';

  @override
  String get subsPerMonth => 'Per bulan';

  @override
  String get subsPerYear => 'Per tahun';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count langganan aktif',
      zero: 'Tidak ada langganan aktif',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Berikutnya: $name, $day';
  }

  @override
  String get subsUpcoming => 'Segera datang';

  @override
  String get subsPaused => 'Dijeda';

  @override
  String get subsOver => 'Berakhir';

  @override
  String subsInstalment(String number, String total) {
    return '$number dari $total';
  }

  @override
  String get subsEmptyTitle => 'Belum ada yang diperpanjang';

  @override
  String get subsEmptyMessage =>
      'Tambahkan yang kamu bayar secara rutin. Tiap perpanjangan dicatat sebagai satu pengeluaran pada harinya.';

  @override
  String get subsFieldName => 'Nama';

  @override
  String get subsFieldNameHint => 'Misalnya Streaming musik';

  @override
  String get subsFieldCycle => 'Siklus tagihan';

  @override
  String get subsWeekly => 'Mingguan';

  @override
  String get subsMonthly => 'Bulanan';

  @override
  String get subsQuarterly => 'Triwulanan';

  @override
  String get subsYearly => 'Tahunan';

  @override
  String get subsPerWeekShort => '/ minggu';

  @override
  String get subsPerMonthShort => '/ bulan';

  @override
  String get subsPerQuarterShort => '/ triwulan';

  @override
  String get subsPerYearShort => '/ tahun';

  @override
  String get subsFieldStart => 'Pembayaran pertama';

  @override
  String get subsFieldStartDetail => 'Perpanjangan sebelum hari ini tidak dicatat';

  @override
  String get subsFieldNote => 'Catatan';

  @override
  String get subsFieldNoteHint => 'Paket, akun, atau cara membatalkan';

  @override
  String get subsReminderDay => 'Pada harinya';

  @override
  String get subsPause => 'Jeda';

  @override
  String get subsResume => 'Lanjutkan';

  @override
  String get subsPausedToast => 'Dijeda. Tidak ada perpanjangan sampai kamu melanjutkannya.';

  @override
  String get subsResumedToast => 'Dilanjutkan';

  @override
  String get subsDeleteTitle => 'Hapus langganan ini?';

  @override
  String get subsDeleteMessage => 'Pembayaran yang sudah dicatat tetap ada di riwayatmu.';

  @override
  String subsRenews(String day) {
    return 'Diperpanjang: $day';
  }

  @override
  String get subsBookedOnce =>
      'Perpanjangan masuk ke pengeluaran secara otomatis, tepat satu kali.';

  @override
  String get subsIncome => 'Pemasukan rutin';

  @override
  String get subsIncomeNew => 'Pemasukan rutin baru';

  @override
  String get subsIncomeEdit => 'Edit pemasukan rutin';

  @override
  String subsIncomeNext(String day) {
    return 'Pembayaran berikutnya: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Hapus pemasukan rutin ini?';

  @override
  String get calendarTitle => 'Kalender';

  @override
  String get calendarMonth => 'Bulan';

  @override
  String get calendarWeek => 'Minggu';

  @override
  String get calendarDay => 'Hari';

  @override
  String get calendarPreviousDay => 'Hari sebelumnya';

  @override
  String get calendarNextDay => 'Hari berikutnya';

  @override
  String get calendarNewEvent => 'Acara baru';

  @override
  String get calendarEditEvent => 'Edit acara';

  @override
  String get calendarToday => 'Ke hari ini';

  @override
  String get calendarEvents => 'Acara';

  @override
  String get calendarFilterTasks => 'Tugas';

  @override
  String get calendarFilterHabits => 'Kebiasaan';

  @override
  String get calendarFilterGoals => 'Tujuan';

  @override
  String get calendarFilterMoney => 'Perpanjangan';

  @override
  String get calendarNothing => 'Tidak ada rencana';

  @override
  String get calendarNothingMessage => 'Hari yang bebas. Nikmati atau isi.';

  @override
  String get calendarUpcoming => 'Acara mendatang';

  @override
  String get calendarNoUpcoming => 'Tidak ada acara dalam 60 hari ke depan.';

  @override
  String get calendarFieldTitle => 'Judul';

  @override
  String get calendarFieldTitleHint => 'Ada acara apa?';

  @override
  String get calendarFieldAllDay => 'Sepanjang hari';

  @override
  String get calendarFieldStarts => 'Mulai';

  @override
  String get calendarFieldEnds => 'Berakhir';

  @override
  String get calendarFieldLocation => 'Tempat';

  @override
  String get calendarFieldLocationHint => 'Di mana?';

  @override
  String get calendarFieldNotes => 'Catatan';

  @override
  String get calendarFieldNotesHint => 'Hal yang perlu diingat';

  @override
  String get calendarEndInvalid => 'Waktu berakhir lebih awal dari waktu mulai';

  @override
  String get calendarDeleteTitle => 'Hapus acara ini?';

  @override
  String get calendarDeleteMessage => 'Acara dan pengingatnya dihapus.';

  @override
  String get calendarGoalDue => 'Tanggal target tujuan';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Tonggak dari $goal';
  }

  @override
  String get calendarHabitDone => 'Selesai';

  @override
  String get calendarRenewal => 'Perpanjangan langganan';

  @override
  String get calendarPreviousWeek => 'Minggu sebelumnya';

  @override
  String get calendarNextWeek => 'Minggu berikutnya';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item',
      zero: 'tidak ada rencana',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'sampai $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Hanya $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day dan setelahnya';
  }

  @override
  String get calendarDeleteAll => 'Semua tanggal';

  @override
  String get calendarFieldUntil => 'Ulangi sampai';

  @override
  String get calendarSaveTitle => 'Apa yang mau diubah?';

  @override
  String get focusTitle => 'Fokus';

  @override
  String get focusToday => 'Fokus hari ini';

  @override
  String focusGoalOf(String goal) {
    return 'target $goal';
  }

  @override
  String get focusStart => 'Mulai fokus';

  @override
  String get focusPhaseFocus => 'Fokus';

  @override
  String get focusPhaseShortBreak => 'Istirahat singkat';

  @override
  String get focusPhaseLongBreak => 'Istirahat panjang';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Ronde $round dari $rounds';
  }

  @override
  String get focusPause => 'Jeda';

  @override
  String get focusResume => 'Lanjutkan';

  @override
  String get focusFinish => 'Akhiri sekarang';

  @override
  String get focusSkipBreak => 'Lewati istirahat';

  @override
  String get focusFinishTitle => 'Akhiri sesi ini?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Waktu fokusmu sejauh ini, $minutes, tetap disimpan.';
  }

  @override
  String get focusFinishShortMessage => 'Belum sampai satu menit, jadi tidak ada yang dicatat.';

  @override
  String get focusPausedState => 'Dijeda';

  @override
  String get focusReturn => 'Buka sesi';

  @override
  String focusEndsAt(String time) {
    return 'Berakhir pukul $time';
  }

  @override
  String focusSince(String time) {
    return 'Sejak $time';
  }

  @override
  String get focusPlanTitle => 'Ritme';

  @override
  String get focusPlanEdit => 'Atur ritme';

  @override
  String get focusFieldLength => 'Fokus';

  @override
  String get focusFieldShortBreak => 'Istirahat singkat';

  @override
  String get focusFieldLongBreak => 'Istirahat panjang';

  @override
  String get focusFieldRounds => 'Ronde sebelum istirahat panjang';

  @override
  String get focusFieldGoal => 'Target harian';

  @override
  String get focusOpenEnded => 'Stopwatch';

  @override
  String get focusOpenEndedDetail => 'Menghitung maju sampai kamu selesai';

  @override
  String get focusPresets => 'Ritme milikmu';

  @override
  String get focusPresetName => 'Simpan ritme ini sebagai…';

  @override
  String get focusAutoStart => 'Lanjut sendiri';

  @override
  String get focusAutoStartDetail =>
      'Istirahat dan ronde berlanjut tanpa ketukan selama Vaelo terbuka';

  @override
  String get focusKeepAwake => 'Biarkan layar menyala';

  @override
  String get focusKeepAwakeDetail => 'Selama timer tampil di layar';

  @override
  String get focusTask => 'Mengerjakan';

  @override
  String get focusTaskNone => 'Tidak ada yang khusus';

  @override
  String get focusTaskPick => 'Apa yang akan kamu kerjakan?';

  @override
  String get focusDoneTitle => 'Bagus sekali';

  @override
  String focusDoneMessage(String time) {
    return '$time perhatian penuh.';
  }

  @override
  String get focusBreakDoneTitle => 'Sudah segar?';

  @override
  String get focusBreakDoneMessage => 'Istirahatmu selesai. Mulai saat kamu siap.';

  @override
  String get focusStartShortBreak => 'Mulai istirahat singkat';

  @override
  String get focusStartLongBreak => 'Mulai istirahat panjang';

  @override
  String get focusStartNext => 'Mulai ronde berikutnya';

  @override
  String get focusLeave => 'Cukup untuk sekarang';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Minggu ini';

  @override
  String get focusGoalLine => 'Target';

  @override
  String get focusHistory => 'Riwayat sesi';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesi',
      zero: 'Tidak ada sesi',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Tambah sesi';

  @override
  String get focusSessionEdit => 'Edit sesi';

  @override
  String get focusSessionLength => 'Waktu fokus';

  @override
  String get focusSessionAhead => 'Sesi ini akan berakhir di masa depan';

  @override
  String get focusAverage => 'Rata-rata per hari aktif';

  @override
  String get focusBestDay => 'Hari terbaik';

  @override
  String get focusSessionFull => 'Tuntas';

  @override
  String get focusSessionPart => 'Berakhir lebih awal';

  @override
  String get focusDeleteTitle => 'Hapus sesi ini?';

  @override
  String get focusDeleteMessage => 'Waktu dan XP-nya dihapus.';

  @override
  String get focusEmptyTitle => 'Ruang untuk berpikir';

  @override
  String get focusEmptyMessage =>
      'Pilih satu hal, mulai timer, dan biarkan yang lain menunggu.';

  @override
  String get focusExactTitle => 'Biarkan timer berbunyi tepat waktu';

  @override
  String get focusExactMessage =>
      'Android bisa menunda tanda selesai kecuali Vaelo diizinkan menyetel alarm tepat waktu.';

  @override
  String get focusExactAllow => 'Izinkan';

  @override
  String get focusMinimize => 'Kecilkan';

  @override
  String get journalTitle => 'Jurnal';

  @override
  String get journalToday => 'Bagaimana harimu?';

  @override
  String get journalWrite => 'Tulis jurnal hari ini';

  @override
  String get journalContinue => 'Lanjutkan jurnal hari ini';

  @override
  String get journalSearch => 'Cari di jurnalmu';

  @override
  String get journalMoodQuestion => 'Bagaimana perasaanmu?';

  @override
  String get journalMoodRough => 'Berat';

  @override
  String get journalMoodLow => 'Sedih';

  @override
  String get journalMoodSteady => 'Biasa';

  @override
  String get journalMoodGood => 'Baik';

  @override
  String get journalMoodRadiant => 'Cerah';

  @override
  String get journalHighlight => 'Momen terbaik hari ini';

  @override
  String get journalHighlightHint => 'Hal kecil juga berarti';

  @override
  String get journalRating => 'Secara keseluruhan, bagaimana harimu?';

  @override
  String journalRatingValue(String rating) {
    return '$rating dari 10';
  }

  @override
  String get journalQuestions => 'Tiga pertanyaan';

  @override
  String get journalOwnQuestions => 'Pertanyaanmu sendiri';

  @override
  String get journalOwnIntro => 'Jurnal menanyakannya setiap hari.';

  @override
  String get journalQuestionNew => 'Pertanyaan baru';

  @override
  String get journalQuestionEdit => 'Edit pertanyaan';

  @override
  String get journalQuestionHint => 'Misalnya: Apa yang membuatku tertawa?';

  @override
  String get journalQuestionDrop => 'Berhenti menanyakan';

  @override
  String get journalQuestionsAside => 'Tidak ditanyakan lagi';

  @override
  String get journalQuestionAgain => 'Tanyakan lagi';

  @override
  String get journalVaeloQuestions => 'Pertanyaan dari Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Tiga setiap hari, selalu berbeda';

  @override
  String get journalAnswerHint => 'Jawabanmu';

  @override
  String get journalReflection => 'Ada lagi yang kamu pikirkan?';

  @override
  String get journalReflectionHint => 'Tulis dengan bebas. Ini tetap di perangkatmu.';

  @override
  String get journalPromptGrateful => 'Apa yang kamu syukuri hari ini?';

  @override
  String get journalPromptLearned => 'Apa yang kamu pelajari hari ini?';

  @override
  String get journalPromptProud => 'Apa yang membuatmu bangga hari ini?';

  @override
  String get journalPromptChallenge => 'Apa yang sulit, dan bagaimana kamu menghadapinya?';

  @override
  String get journalPromptEnergy => 'Apa yang memberimu energi, dan apa yang mengurasnya?';

  @override
  String get journalPromptKindness => 'Siapa yang baik padamu, atau siapa yang kamu bantu?';

  @override
  String get journalPromptDifferently => 'Apa yang akan kamu lakukan secara berbeda?';

  @override
  String get journalPromptLookingForward => 'Apa yang kamu nantikan?';

  @override
  String get journalPromptLetGo => 'Apa yang bisa kamu lepaskan malam ini?';

  @override
  String get journalEmptyTitle => 'Ceritamu dimulai di sini';

  @override
  String get journalEmptyMessage =>
      'Beberapa baris jujur setiap hari. Terenkripsi, dan hanya di perangkat ini.';

  @override
  String get journalEntries => 'Tulisan';

  @override
  String get journalMonthEmpty => 'Tidak ada tulisan di bulan ini.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days hari berturut-turut',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Hapus tulisan ini?';

  @override
  String get journalNoWords => 'Hanya suasana hati';

  @override
  String get journalPrivate => 'Pribadi. Tidak pernah keluar dari perangkat ini.';

  @override
  String get journalFuture => 'Hari ini belum tiba.';

  @override
  String get reviewTitle => 'Ulasan mingguan';

  @override
  String get reviewScore => 'Skor minggu ini';

  @override
  String reviewScoreUp(String points) {
    return 'Naik $points poin dari minggu sebelumnya';
  }

  @override
  String reviewScoreDown(String points) {
    return 'Turun $points poin dari minggu sebelumnya';
  }

  @override
  String get reviewScoreSame => 'Sama dengan minggu sebelumnya';

  @override
  String get reviewScoreNone =>
      'Data belum cukup. Skor muncul setelah kamu merencanakan, mencatat, atau fokus.';

  @override
  String get reviewCompleted => 'Selesai';

  @override
  String get reviewPostponed => 'Ditunda';

  @override
  String get reviewHabitRate => 'Kebiasaan terjaga';

  @override
  String get reviewFocusTime => 'Waktu fokus';

  @override
  String get reviewCompletedTasks => 'Yang kamu selesaikan';

  @override
  String get reviewPostponedTasks => 'Yang bergeser';

  @override
  String get reviewNoCompleted => 'Tidak ada tugas yang selesai minggu ini.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'dan $count lagi');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Kebiasaan';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done dari $expected';
  }

  @override
  String get reviewGoals => 'Tujuan yang bergerak';

  @override
  String reviewGoalChange(String before, String after) {
    return '$before ke $after';
  }

  @override
  String get reviewNoGoals => 'Tidak ada tujuan yang bergerak minggu ini.';

  @override
  String get reviewMoney => 'Uang';

  @override
  String get reviewMoneyNet => 'Sisa';

  @override
  String get reviewMood => 'Rata-rata suasana hati';

  @override
  String get reviewNotes => 'Catatanmu';

  @override
  String get reviewWins => 'Apa yang berjalan baik?';

  @override
  String get reviewWinsHint => 'Keberhasilan, besar dan kecil';

  @override
  String get reviewLessons => 'Apa yang kamu bawa?';

  @override
  String get reviewLessonsHint => 'Hal untuk dipertahankan, diubah, atau dihentikan';

  @override
  String get reviewIntentions => 'Niat minggu ini';

  @override
  String get reviewNextIntentions => 'Tetapkan untuk minggu depan';

  @override
  String get reviewIntentionHint => 'Satu hal yang penting';

  @override
  String get reviewIntentionRemove => 'Hapus niat';

  @override
  String get reviewIntention => 'Niat';

  @override
  String get reviewNoIntentions => 'Belum ada yang ditetapkan untuk minggu ini.';

  @override
  String get achTitle => 'Pencapaian';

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
    return '$xp XP ke level $level';
  }

  @override
  String get achBadges => 'Lencana';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked dari $total';
  }

  @override
  String get achGroupTasks => 'Menuntaskan tugas';

  @override
  String get achGroupHabits => 'Kebiasaan';

  @override
  String get achGroupFocus => 'Fokus';

  @override
  String get achGroupGoals => 'Tujuan';

  @override
  String get achGroupReflection => 'Refleksi';

  @override
  String get achGroupConsistency => 'Konsistensi';

  @override
  String achProgress(String value, String target) {
    return '$value dari $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Diraih: $day';
  }

  @override
  String get achLocked => 'Belum diraih';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Dunia warna';

  @override
  String get achRewardsMessage => 'Level baru membuka warna baru untuk seluruh aplikasi.';

  @override
  String achRewardLocked(String level) {
    return 'Terbuka di level $level';
  }

  @override
  String get achRewardApplied => 'Dipakai';

  @override
  String get achHistory => 'Riwayat XP';

  @override
  String get achHistoryEmpty => 'XP muncul di sini begitu kamu menyelesaikan sesuatu.';

  @override
  String get achXpWeek => 'XP dalam 7 hari terakhir';

  @override
  String get achSourceTask => 'Tugas selesai';

  @override
  String get achSourceHabit => 'Kebiasaan terjaga';

  @override
  String get achSourceFocus => 'Sesi fokus';

  @override
  String get achSourceGoal => 'Tujuan tercapai';

  @override
  String get achSourceMilestone => 'Tonggak tercapai';

  @override
  String get achSourceJournal => 'Tulisan jurnal';

  @override
  String get achSourceReview => 'Ulasan mingguan';

  @override
  String get achSourceAchievement => 'Lencana diraih';

  @override
  String get achUnlockedTitle => 'Lencana diraih';

  @override
  String achLevelUpTitle(String level) {
    return 'Level $level';
  }

  @override
  String get achLevelUpMessage => 'Ketekunanmu mulai terlihat.';

  @override
  String achLevelUpReward(String name) {
    return '$name kini tersedia di Dunia warna.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lencana diraih',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Kamu sibuk sekali. Temukan semuanya di Pencapaian.';

  @override
  String get achContinue => 'Lanjutkan';

  @override
  String get achView => 'Lihat semua';

  @override
  String get auraDawn => 'Fajar';

  @override
  String get auraTide => 'Pasang';

  @override
  String get auraPolar => 'Kutub';

  @override
  String get auraRosewood => 'Kayu mawar';

  @override
  String get auraMeadow => 'Padang rumput';

  @override
  String get auraTwilight => 'Senja';

  @override
  String get auraSolar => 'Surya';

  @override
  String get badgeFirstStep => 'Langkah pertama';

  @override
  String get badgeFirstStepInfo => 'Selesaikan tugas pertamamu';

  @override
  String get badgeSteadyHands => 'Tangan mantap';

  @override
  String get badgeSteadyHandsInfo => 'Selesaikan 25 tugas';

  @override
  String get badgeCentury => 'Seratus';

  @override
  String get badgeCenturyInfo => 'Selesaikan 100 tugas';

  @override
  String get badgeUnstoppable => 'Tak terhentikan';

  @override
  String get badgeUnstoppableInfo => 'Selesaikan 500 tugas';

  @override
  String get badgeEyeOnTheBall => 'Mata pada sasaran';

  @override
  String get badgeEyeOnTheBallInfo => 'Selesaikan 20 tugas prioritas tinggi';

  @override
  String get badgeThreeInARow => 'Tiga beruntun';

  @override
  String get badgeThreeInARowInfo => 'Selesaikan tugas 3 hari berturut-turut';

  @override
  String get badgeWeekOfWins => 'Pekan kemenangan';

  @override
  String get badgeWeekOfWinsInfo => 'Selesaikan tugas 7 hari berturut-turut';

  @override
  String get badgeMonthOfWins => 'Bulan kemenangan';

  @override
  String get badgeMonthOfWinsInfo => 'Selesaikan tugas 30 hari berturut-turut';

  @override
  String get badgeSeedPlanted => 'Benih ditanam';

  @override
  String get badgeSeedPlantedInfo => 'Centang kebiasaan untuk pertama kali';

  @override
  String get badgeWeekStreak => 'Irama';

  @override
  String get badgeWeekStreakInfo => 'Capai rentetan kebiasaan 7';

  @override
  String get badgeTakingRoot => 'Mulai berakar';

  @override
  String get badgeTakingRootInfo => 'Capai rentetan kebiasaan 21';

  @override
  String get badgeSecondNature => 'Sudah mendarah daging';

  @override
  String get badgeSecondNatureInfo => 'Capai rentetan kebiasaan 66';

  @override
  String get badgeHundredCheckIns => 'Seratus kali';

  @override
  String get badgeHundredCheckInsInfo => 'Centang kebiasaan 100 kali';

  @override
  String get badgeDeepBreath => 'Napas dalam';

  @override
  String get badgeDeepBreathInfo => 'Selesaikan sesi fokus pertamamu';

  @override
  String get badgeInTheZone => 'Larut dalam fokus';

  @override
  String get badgeInTheZoneInfo => 'Fokus 2 jam dalam satu hari';

  @override
  String get badgeTenHours => 'Sepuluh jam mendalam';

  @override
  String get badgeTenHoursInfo => 'Fokus total 10 jam';

  @override
  String get badgeFiftyHours => 'Ahli ketenangan';

  @override
  String get badgeFiftyHoursInfo => 'Fokus total 50 jam';

  @override
  String get badgeFirstMilestone => 'Ada di peta';

  @override
  String get badgeFirstMilestoneInfo => 'Capai tonggak pertamamu';

  @override
  String get badgeSummit => 'Puncak';

  @override
  String get badgeSummitInfo => 'Capai satu tujuan';

  @override
  String get badgeMountainRange => 'Deretan gunung';

  @override
  String get badgeMountainRangeInfo => 'Capai 5 tujuan';

  @override
  String get badgeDearDiary => 'Diari tersayang';

  @override
  String get badgeDearDiaryInfo => 'Tulis jurnal pertamamu';

  @override
  String get badgeHonestWeek => 'Pekan yang jujur';

  @override
  String get badgeHonestWeekInfo => 'Tulis jurnal 7 hari berturut-turut';

  @override
  String get badgePenInHand => 'Pena di tangan';

  @override
  String get badgePenInHandInfo => 'Tulis 25 catatan';

  @override
  String get badgeLookingBack => 'Menoleh ke belakang';

  @override
  String get badgeLookingBackInfo => 'Tulis ulasan mingguan pertamamu';

  @override
  String get badgeFourSundays => 'Empat hari Minggu';

  @override
  String get badgeFourSundaysInfo => 'Tulis 4 ulasan mingguan';

  @override
  String get badgeLevelFive => 'Menanjak';

  @override
  String get badgeLevelFiveInfo => 'Capai level 5';

  @override
  String get badgeLevelTen => 'Tengah hari';

  @override
  String get badgeLevelTenInfo => 'Capai level 10';

  @override
  String get badgeSaveTheDate => 'Tanggal dicatat';

  @override
  String get badgeSaveTheDateInfo => 'Tambahkan acara pertamamu ke kalender';

  @override
  String get badgeWellPlanned => 'Terencana baik';

  @override
  String get badgeWellPlannedInfo => 'Tambahkan 25 acara ke kalender';

  @override
  String get badgeEveryCoin => 'Setiap rupiah berarti';

  @override
  String get badgeEveryCoinInfo => 'Catat pemasukan atau pengeluaran pertamamu';

  @override
  String get badgeClearView => 'Gambaran jelas';

  @override
  String get badgeClearViewInfo => 'Catat pemasukan atau pengeluaran pada 30 hari berbeda';

  @override
  String get badgeInThePlus => 'Surplus';

  @override
  String get badgeInThePlusInfo =>
      'Akhiri sebulan dengan pemasukan lebih besar dari pengeluaran';

  @override
  String get timelineTitle => 'Garis hidup';

  @override
  String get timelineTasks => 'Tugas';

  @override
  String get timelineHabits => 'Kebiasaan';

  @override
  String get timelineGoals => 'Tujuan';

  @override
  String get timelineFocus => 'Fokus';

  @override
  String get timelineJournal => 'Jurnal';

  @override
  String get timelineNotes => 'Catatan';

  @override
  String get timelineMoney => 'Uang';

  @override
  String get timelineBadges => 'Lencana';

  @override
  String get timelineTaskDone => 'Menyelesaikan tugas';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mencapai rentetan $days',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Mencapai tonggak';

  @override
  String get timelineGoal => 'Mencapai tujuan';

  @override
  String timelineFocused(String time) {
    return 'Fokus selama $time';
  }

  @override
  String get timelineJournalWritten => 'Menulis di jurnal';

  @override
  String get timelineNoteWritten => 'Menulis catatan';

  @override
  String get timelineEvent => 'Acara';

  @override
  String get timelineReview => 'Menengok kembali satu minggu';

  @override
  String timelineMoneyIn(String amount) {
    return 'Menerima $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Mengeluarkan $amount';
  }

  @override
  String get timelineBadge => 'Meraih lencana';

  @override
  String get timelineEmptyTitle => 'Garismu dimulai hari ini';

  @override
  String get timelineEmptyMessage =>
      'Tugas selesai, rentetan, catatan, dan tonggak berkumpul di sini.';

  @override
  String get timelineAllTime => 'Sepanjang waktu';

  @override
  String get statsTitle => 'Statistik';

  @override
  String get statsDay => 'Hari';

  @override
  String get statsWeek => 'Minggu';

  @override
  String get statsMonth => 'Bulan';

  @override
  String get statsYear => 'Tahun';

  @override
  String statsYearTitle(String year) {
    return '$year milikmu';
  }

  @override
  String get statsYearBest => 'Bulan terkuat';

  @override
  String get statsYearHabit => 'Kebiasaan paling terjaga';

  @override
  String get statsScore => 'Skor produktivitas';

  @override
  String get statsScoreInfo => 'Cara kerja skor';

  @override
  String get statsScoreExplain =>
      'Skor menimbang tugas selesai (40), kebiasaan terjaga (30), fokus terhadap targetmu (20), dan hari berjurnal (10). Bagian yang tidak kamu pakai tidak dihitung, jadi tidak pernah menurunkan skor.';

  @override
  String get statsNoData => 'Tidak ada catatan di periode ini';

  @override
  String get statsNoDataMessage => 'Rencanakan tugas, centang kebiasaan, atau fokus sebentar.';

  @override
  String get statsGrowth => 'Perkembangan dari waktu ke waktu';

  @override
  String get statsTasks => 'Tugas';

  @override
  String get statsTaskRate => 'Tingkat penyelesaian';

  @override
  String get statsTasksDone => 'Selesai per hari';

  @override
  String get statsTasksDoneMonth => 'Selesai per bulan';

  @override
  String statsDoneOf(String done, String total) {
    return '$done dari $total selesai';
  }

  @override
  String get statsHabits => 'Kebiasaan';

  @override
  String get statsHabitRate => 'Tingkat keberhasilan';

  @override
  String statsHabitDone(String done, String expected) {
    return '$done dari $expected terjaga';
  }

  @override
  String get statsFocus => 'Fokus';

  @override
  String get statsFocusPerDay => 'Fokus per hari';

  @override
  String get statsFocusPerMonth => 'Fokus per bulan';

  @override
  String get statsGoals => 'Kemajuan tujuan';

  @override
  String get statsMoney => 'Uang';

  @override
  String get statsMoneyPerDay => 'Pengeluaran per hari';

  @override
  String get statsMood => 'Suasana hati';

  @override
  String get statsPrevious => 'Periode sebelumnya';

  @override
  String get statsNext => 'Periode berikutnya';

  @override
  String statsPoints(String points) {
    return '$points poin';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points dibanding periode sebelumnya';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points dibanding periode sebelumnya';
  }

  @override
  String get statsVersusSame => 'Tidak berubah dari periode sebelumnya';

  @override
  String get dashMorning => 'Selamat pagi';

  @override
  String get dashAfternoon => 'Selamat siang';

  @override
  String get dashEvening => 'Selamat malam';

  @override
  String get dashNight => 'Selamat beristirahat';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'hari ini selesai';

  @override
  String get dashNothingPlanned => 'Belum ada rencana';

  @override
  String get dashClear => 'Semua beres untuk hari ini';

  @override
  String get dashArcLabel => 'Kemajuan hari ini';

  @override
  String get dashAgenda => 'Berikutnya';

  @override
  String get dashAgendaEmpty => 'Harimu masih kosong. Tambahkan yang paling penting.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count prioritas');
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Segera datang';

  @override
  String get dashOverdue => 'Terlambat';

  @override
  String get dashOverdueMove => 'Pindahkan semua ke hari ini';

  @override
  String get dashOverdueMoved => 'Dipindah ke hari ini';

  @override
  String get dashHabits => 'Kebiasaan';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done dari $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kebiasaan terlewat kemarin',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Mulai dengan satu kebiasaan kecil.';

  @override
  String get dashGoals => 'Tujuan';

  @override
  String get dashGoalsEmpty => 'Apa yang ingin kamu capai?';

  @override
  String get dashFocus => 'Fokus hari ini';

  @override
  String get dashFocusStart => 'Mulai';

  @override
  String get dashMoney => 'Uang bulan ini';

  @override
  String dashMoneySpent(String month) {
    return 'terpakai di bulan $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Catat pengeluaran pertama di bulan $month.';
  }

  @override
  String get dashMood => 'Apa kabar?';

  @override
  String get dashReviewReady => 'Ulasan mingguanmu siap';

  @override
  String get dashReviewReadyMessage =>
      'Lihat bagaimana minggumu berjalan dan siapkan yang berikutnya.';

  @override
  String get dashIntentions => 'Niat minggu ini';

  @override
  String get dashIntentionsEmpty => 'Pilih yang penting minggu ini.';

  @override
  String get dashSpark => 'Renungan hari ini';

  @override
  String get dashMemories => 'Pada hari ini';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bulan lalu',
      one: '1 bulan lalu',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tahun lalu',
      one: '1 tahun lalu',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Sesuaikan Hari ini';

  @override
  String get dashCustomizeMessage =>
      'Seret untuk mengurutkan. Matikan yang tidak kamu perlukan.';

  @override
  String get dashQuickTask => 'Tugas';

  @override
  String get dashQuickHabit => 'Kebiasaan';

  @override
  String get dashQuickGoal => 'Tujuan';

  @override
  String get dashQuickNote => 'Catatan';

  @override
  String get dashQuickExpense => 'Pengeluaran';

  @override
  String get dashQuickIncome => 'Pemasukan';

  @override
  String get dashQuickEvent => 'Acara';

  @override
  String get dashQuickFocus => 'Fokus';

  @override
  String get dashQuickJournal => 'Jurnal';

  @override
  String get dashCreateTitle => 'Apa yang ada di pikiranmu?';

  @override
  String get shareTitle => 'Mau dijadikan apa?';

  @override
  String get shareUnknown => 'Vaelo tidak bisa membuka file ini.';

  @override
  String get spark1 => 'Satu hal yang selesai mengalahkan lima yang baru dimulai.';

  @override
  String get spark2 => 'Langkah kecil setiap hari berubah menjadi jarak.';

  @override
  String get spark3 => 'Mulailah sebelum merasa siap.';

  @override
  String get spark4 => 'Istirahat adalah bagian dari kerja, bukan pelarian darinya.';

  @override
  String get spark5 => 'Kerjakan yang sulit selagi hari masih muda.';

  @override
  String get spark6 => 'Yang kamu ulangi adalah dirimu nantinya.';

  @override
  String get spark7 => 'Sisakan sedikit ruang dalam hari untuk keberuntungan.';

  @override
  String get spark8 =>
      'Kemajuan suka ditemani. Pasangkan kebiasaan dengan hal yang sudah biasa kamu lakukan.';

  @override
  String get spark9 => 'Rencana yang jelas adalah sejenis ketenangan.';

  @override
  String get spark10 => 'Kamu tidak harus melakukan semuanya. Cukup hal berikutnya.';

  @override
  String get spark11 => 'Perhatian adalah hadiah paling langka. Berikan pada satu hal.';

  @override
  String get spark12 => 'Kemarin adalah pelajaran, bukan hukuman.';

  @override
  String get spark13 => 'Buatlah mudah dimulai dan sulit dilewatkan.';

  @override
  String get spark14 => 'Katakan tidak sekali, dan kamu berkata ya pada yang lebih baik.';

  @override
  String get spark15 => 'Pelan itu mulus, dan yang mulus akan sampai.';

  @override
  String get spark16 => 'Rayakan hari-hari biasa. Merekalah yang menopang sisanya.';

  @override
  String get spark17 => 'Jika hanya butuh dua menit, lakukan dua menit itu sekarang.';

  @override
  String get spark18 => 'Matahari terbit dalam diam. Begitu juga kerja yang baik.';

  @override
  String get spark19 => 'Selesaikan harimu, lalu lepaskan.';

  @override
  String get spark20 => 'Rasa ingin tahu membawamu lebih jauh daripada tekanan.';

  @override
  String get spark21 => 'Tuliskan, dan pikiranmu bisa melepaskannya.';

  @override
  String get hubTitle => 'Ruang';

  @override
  String get hubPlan => 'Rencanakan';

  @override
  String get hubReflect => 'Renungkan';

  @override
  String get hubGrow => 'Bertumbuh';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count acara hari ini',
      zero: 'Tidak ada acara hari ini',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tujuan aktif',
      zero: 'Tidak ada tujuan aktif',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count catatan',
      zero: 'Belum ada catatan',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '$amount terpakai bulan ini';
  }

  @override
  String hubFocus(String time) {
    return '$time hari ini';
  }

  @override
  String get hubFocusRunning => 'Sesi berjalan';

  @override
  String get hubJournalToday => 'Sudah ditulis hari ini';

  @override
  String get hubJournalOpen => 'Belum ditulis hari ini';

  @override
  String hubReview(String day) {
    return 'Minggu $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Level $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Sejak $date';
  }

  @override
  String get hubStatistics => 'Laporan dan perkembangan';

  @override
  String get hubSettings => 'Tampilan, pengingat, cadangan';

  @override
  String get settingsTitle => 'Setelan';

  @override
  String get settingsName => 'Namamu';

  @override
  String get settingsNameHint => 'Cara Vaelo menyapamu';

  @override
  String get settingsNameNone => 'Belum diatur';

  @override
  String get settingsAppearance => 'Tampilan';

  @override
  String get settingsThemeSystem => 'Sistem';

  @override
  String get settingsThemeLight => 'Terang';

  @override
  String get settingsThemeDark => 'Gelap';

  @override
  String get settingsPureBlack => 'Hitam pekat';

  @override
  String get settingsPureBlackDetail => 'Menghemat baterai di layar OLED';

  @override
  String get settingsReducedEffects => 'Kurangi efek';

  @override
  String get settingsReducedEffectsDetail =>
      'Lebih sedikit blur dan gerakan, lebih lancar di ponsel lama';

  @override
  String get settingsCelebrations => 'Perayaan';

  @override
  String get settingsCelebrationsDetail =>
      'Menampilkan pesan untuk setiap level dan lencana baru';

  @override
  String get settingsRegion => 'Bahasa dan wilayah';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsLanguageName => 'Bahasa Indonesia';

  @override
  String get settingsLanguageSystem => 'Sama dengan perangkat';

  @override
  String get settingsCurrency => 'Mata uang';

  @override
  String get settingsCurrencyDetail => 'Mengubah simbol, jumlahnya tetap sama';

  @override
  String get settingsOrganize => 'Atur';

  @override
  String get settingsNotifications => 'Notifikasi';

  @override
  String get settingsNotificationsOn => 'Aktif';

  @override
  String get settingsNotificationsOff => 'Nonaktif';

  @override
  String get settingsData => 'Data dan cadangan';

  @override
  String get settingsAbout => 'Tentang Vaelo';

  @override
  String get settingsMore => 'Lainnya';

  @override
  String get settingsFirstWeekday => 'Minggu dimulai pada';

  @override
  String get settingsDayHours => 'Hariku';

  @override
  String get settingsDayHoursDetail =>
      'Busur di Hari ini berjalan dari waktu pertama ke waktu kedua.';

  @override
  String get settingsSwipeRight => 'Geser tugas ke kanan';

  @override
  String get settingsSwipeLeft => 'Geser tugas ke kiri';

  @override
  String get settingsDayStart => 'Hariku dimulai pukul';

  @override
  String get settingsDayEnd => 'Hariku berakhir pukul';

  @override
  String get settingsLock => 'Kunci aplikasi';

  @override
  String get settingsLockDetail => 'Terbuka dengan sidik jari, wajah, atau PIN ponselmu';

  @override
  String get settingsLockMissing => 'Atur kunci layar di ponselmu dulu.';

  @override
  String get settingsLockAfter => 'Kunci setelah';

  @override
  String get settingsHideButtons => 'Pengingat tanpa tombol';

  @override
  String get settingsHideButtonsDetail =>
      'Tanpa membuka aplikasi, tak seorang pun bisa mencentang atau menunda apa pun.';

  @override
  String get settingsLockAtOnce => 'Langsung';

  @override
  String get settingsHide => 'Sembunyikan di aplikasi terbaru';

  @override
  String get settingsHideDetail =>
      'Menampilkan kartu kosong di sana. Di Android 12 dan yang lebih lama, tangkapan layar juga diblokir.';

  @override
  String get settingsHideTitles => 'Sembunyikan judul di pengingat dan widget';

  @override
  String get settingsHideTitlesDetail => 'Hanya memberi tahu bahwa ada sesuatu, bukan apa.';

  @override
  String get settingsPromise => 'Cara datamu dilindungi';

  @override
  String get notifTitle => 'Notifikasi';

  @override
  String get notifBlockedTitle => 'Notifikasi nonaktif';

  @override
  String get notifBlockedMessage => 'Saat ini Android tidak mengizinkan Vaelo memberi tahumu.';

  @override
  String get notifAllow => 'Izinkan';

  @override
  String get notifTopics => 'Ingatkan saya tentang';

  @override
  String get notifTopicTasks => 'Tugas';

  @override
  String get notifTopicHabits => 'Kebiasaan';

  @override
  String get notifTopicEvents => 'Acara';

  @override
  String get notifTopicSubscriptions => 'Perpanjangan langganan';

  @override
  String get notifTopicFocus => 'Sesi fokus dan istirahat';

  @override
  String get notifTopicBudgets => 'Anggaran yang hampir habis';

  @override
  String get notifTopicGoals => 'Tujuan dan tonggak';

  @override
  String get notifSummary => 'Ringkasan hari ini';

  @override
  String get notifSummaryDetail => 'Apa yang direncanakan, setiap hari pada jam ini';

  @override
  String get notifSnooze => 'Lama penundaan';

  @override
  String get notifSnoozeDetail => 'Saat kamu menunda pengingat';

  @override
  String get notifAllDay => 'Waktu untuk item sepanjang hari';

  @override
  String get notifAllDayDetail => 'Tugas dan acara tanpa waktu, serta perpanjangan';

  @override
  String get notifExact => 'Waktu tepat';

  @override
  String get notifExactOn => 'Pengingat berbunyi tepat pada menitnya';

  @override
  String get notifExactOff => 'Android bisa menunda pengingat beberapa menit';

  @override
  String get notifLocal =>
      'Setiap pengingat dibuat di perangkat ini. Tidak ada yang dikirim lewat internet.';

  @override
  String get notifJournalDetail => 'Setiap hari, kecuali kamu sudah menulis';

  @override
  String get notifReviewDetail => 'Pada hari terakhir minggu itu';

  @override
  String get notifBackupDetail => '30 hari setelah yang terakhir';

  @override
  String get dataTitle => 'Data dan cadangan';

  @override
  String get dataBackup => 'Cadangan';

  @override
  String get dataBackupCreate => 'Buat cadangan';

  @override
  String get dataBackupPlain =>
      'Tanpa kata sandi, siapa pun yang memiliki filenya bisa membacanya.';

  @override
  String get dataBackupSaved => 'Cadangan disimpan';

  @override
  String get dataRestore => 'Pulihkan cadangan';

  @override
  String get dataRestoreDetail => 'Menggantikan yang ada di perangkat ini';

  @override
  String get dataRestoreParts => 'Apa yang ingin dikembalikan?';

  @override
  String get dataRestoreTitle => 'Pulihkan cadangan ini?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Cadangan dari $date dengan $rows. Semua yang ada di Vaelo saat ini akan diganti.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Isi cadangan tanggal $date untuk bagian ini akan mengganti yang ada sekarang: $parts. Yang lain tetap seperti semula.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count catatan');
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Pulihkan';

  @override
  String get dataRestored => 'Cadangan dipulihkan';

  @override
  String get dataExport => 'Ekspor';

  @override
  String get dataExportDetail => 'File CSV untuk spreadsheet';

  @override
  String get dataExportTasks => 'Tugas';

  @override
  String get dataExportHabits => 'Catatan kebiasaan';

  @override
  String get dataExportMoney => 'Catatan uang';

  @override
  String get dataExportFocus => 'Sesi fokus';

  @override
  String get dataExportSaved => 'File disimpan';

  @override
  String get dataExportPages => 'File PDF atau teks';

  @override
  String get dataExportNotesPhotos => 'Tanpa foto. Satu catatan bisa disimpan bersama fotonya.';

  @override
  String get exportFormat => 'Simpan sebagai';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Tampak bagus di kertas dan di setiap layar';

  @override
  String get exportText => 'File teks';

  @override
  String get exportTextDetail => 'Hanya kata-katanya, bisa dibuka di mana saja';

  @override
  String get exportNothing => 'Belum ada yang bisa disimpan.';

  @override
  String get calendarFileExport => 'Ekspor kalender';

  @override
  String get calendarFileExportDetail =>
      'Acara dan tugas yang belum selesai untuk aplikasi kalender lain (.ics)';

  @override
  String get calendarFileImport => 'Impor kalender';

  @override
  String get calendarFileImportDetail => 'Menambahkan acara dan tugas dari file .ics';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tambahkan $count entri?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Yang sudah ada di Vaelo tetap seperti semula.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entri sudah ada dan dilewati.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count entri berulang dengan cara yang tidak dikenal Vaelo. Hanya tanggal pertamanya yang ditambahkan.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entri ditambahkan',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'Tidak ada yang baru di file ini.';

  @override
  String get calendarFileError => 'File ini bukan kalender.';

  @override
  String get dataReset => 'Mulai dari awal';

  @override
  String get dataResetAction => 'Hapus semua data';

  @override
  String get dataResetDetail => 'Menghapus semua tugas, catatan, transaksi, dan setelan';

  @override
  String get dataResetTitle => 'Hapus semuanya?';

  @override
  String get dataResetMessage =>
      'Semua data di Vaelo dihapus dari perangkat ini selamanya. Buat cadangan dulu jika mungkin kamu memerlukannya.';

  @override
  String get dataResetAgainTitle => 'Kamu yakin?';

  @override
  String get dataResetAgainMessage => 'Ini langkah terakhir. Tidak bisa dibatalkan.';

  @override
  String get dataResetConfirm => 'Hapus semua';

  @override
  String get dataErrorNotJson => 'File ini bukan cadangan Vaelo.';

  @override
  String get dataErrorNewer =>
      'Cadangan ini berasal dari versi Vaelo yang lebih baru. Perbarui aplikasinya dulu.';

  @override
  String get dataErrorCorrupted => 'Cadangan ini rusak. Datamu saat ini tidak berubah.';

  @override
  String get dataErrorSave => 'File tidak bisa disimpan.';

  @override
  String get dataErrorRead => 'File tidak bisa dibaca.';

  @override
  String get dataErrorPassword => 'Kata sandi itu tidak membuka cadangan ini.';

  @override
  String get dataErrorTooLarge => 'File ini terlalu besar untuk Vaelo.';

  @override
  String get passwordField => 'Kata sandi';

  @override
  String get passwordRepeat => 'Ulangi kata sandi';

  @override
  String get passwordShow => 'Tampilkan kata sandi';

  @override
  String get passwordHide => 'Sembunyikan kata sandi';

  @override
  String passwordShort(int count) {
    return 'Gunakan minimal $count karakter';
  }

  @override
  String get passwordDiffers => 'Kedua kata sandi berbeda';

  @override
  String get dataBackupWithPassword => 'Simpan dengan kata sandi';

  @override
  String get dataBackupWithout => 'Simpan tanpa kata sandi';

  @override
  String get dataBackupPasswordNote =>
      'Cadangan hanya terbuka dengan kata sandi ini. Tidak ada yang bisa memulihkannya, jadi simpan di tempat aman.';

  @override
  String get dataBackupNone => 'Belum ada cadangan';

  @override
  String dataBackupLast(String date) {
    return 'Cadangan terakhir: $date';
  }

  @override
  String get autoBackup => 'Cadangan otomatis';

  @override
  String get autoBackupOff => 'Menyimpan salinan setiap hari di folder pilihanmu';

  @override
  String autoBackupOn(String folder) {
    return 'Setiap hari di “$folder”. Salinan dari beberapa hari, minggu, dan bulan terakhir disimpan.';
  }

  @override
  String get autoBackupFailed => 'Salinan terakhir tidak bisa disimpan';

  @override
  String get autoBackupNow => 'Simpan salinan sekarang';

  @override
  String get autoBackupChange => 'Ubah folder atau kata sandi';

  @override
  String get autoBackupStop => 'Matikan';

  @override
  String get autoBackupStarted => 'Cadangan otomatis aktif';

  @override
  String get autoBackupFolderError =>
      'Vaelo tidak bisa menyimpan apa pun di folder ini. Pilih folder lain.';

  @override
  String get autoBackupToast => 'Cadangan otomatis tidak bisa disimpan. Periksa foldernya.';

  @override
  String get autoBackupLost => 'Cadangan otomatis berhenti. Silakan atur lagi.';

  @override
  String get dataPasswordTitle => 'Cadangan ini punya kata sandi';

  @override
  String get dataPasswordOpen => 'Buka';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Kamu bisa mengurungkannya selama $days hari.';
  }

  @override
  String get dataUndoRestore => 'Urungkan pemulihan terakhir';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Dipulihkan: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Isi Vaelo sebelum pemulihan akan kembali dan menggantikan isi yang sekarang.';

  @override
  String get vaultAside => 'Data yang tidak bisa dibuka';

  @override
  String vaultAsideDetail(String day) {
    return 'Disisihkan: $day. Ketuk untuk mencoba lagi.';
  }

  @override
  String get vaultAsideTitle => 'Kembalikan data ini?';

  @override
  String get vaultAsideMessage => 'Data ini menggantikan semua yang ada di Vaelo sekarang.';

  @override
  String get vaultAsideFailed => 'Data ini masih tidak bisa dibuka.';

  @override
  String get dataSamples => 'Hapus data contoh';

  @override
  String get dataSamplesDetail => 'Yang kamu tambahkan atau edit sendiri tetap ada';

  @override
  String get dataSamplesTitle => 'Hapus data contoh?';

  @override
  String get dataSamplesMessage =>
      'Semua contoh yang belum kamu edit dihapus selamanya, beserta XP dan lencana yang didapat darinya. Milikmu sendiri tetap ada.';

  @override
  String get dataSamplesDone => 'Data contoh dihapus';

  @override
  String get searchHint => 'Cari di mana saja';

  @override
  String get searchIdleTitle => 'Apa yang kamu cari?';

  @override
  String get searchIdleMessage =>
      'Tugas, kebiasaan, tujuan, catatan, acara, uang, dan jurnal di satu tempat.';

  @override
  String get searchNothingMessage => 'Coba kata lain atau yang lebih pendek.';

  @override
  String get searchRecent => 'Pencarian terakhir';

  @override
  String get searchForget => 'Bersihkan';

  @override
  String get widgetAllDone => 'Semua selesai untuk hari ini';

  @override
  String get widgetFree => 'Tidak ada rencana';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hal untuk dilakukan',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Buka Vaelo untuk melihat harimu';

  @override
  String get lockTitle => 'Vaelo terkunci';

  @override
  String get lockOpen => 'Buka kunci';

  @override
  String get lockReason => 'Buka kunci Vaelo';

  @override
  String get lockGone =>
      'Kunci aplikasi dimatikan karena ponsel ini tidak lagi punya kunci layar.';

  @override
  String get trashToast => 'Dihapus';

  @override
  String get trashRestored => 'Dikembalikan';

  @override
  String get trashTitle => 'Baru saja dihapus';

  @override
  String trashNote(int days) {
    return 'Kamu bisa mengembalikannya selama $days hari di Data dan cadangan.';
  }

  @override
  String get trashDayTaken => 'Sudah ada catatan untuk hari ini. Hapus yang itu dulu.';

  @override
  String get trashEventGone =>
      'Acara dari tanggal ini sudah tidak ada. Kembalikan acara itu dulu.';

  @override
  String get trashEmptyAction => 'Kosongkan';

  @override
  String get trashEmptyTitle => 'Tidak ada apa-apa di sini';

  @override
  String trashEmptyMessage(int days) {
    return 'Yang kamu hapus tetap di sini selama $days hari sebelum hilang selamanya.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Dihapus: $day';
  }

  @override
  String get csvDate => 'Tanggal';

  @override
  String get csvTitle => 'Judul';

  @override
  String get csvDone => 'Selesai';

  @override
  String get csvDue => 'Tenggat';

  @override
  String get csvPriority => 'Prioritas';

  @override
  String get csvCategory => 'Kategori';

  @override
  String get csvTags => 'Tag';

  @override
  String get csvHabit => 'Kebiasaan';

  @override
  String get csvCount => 'Jumlah kali';

  @override
  String get csvTarget => 'Target';

  @override
  String get csvProgress => 'Kemajuan dalam persen';

  @override
  String get csvRating => 'Penilaian';

  @override
  String get csvText => 'Teks';

  @override
  String get csvType => 'Jenis';

  @override
  String get csvAmount => 'Jumlah';

  @override
  String get csvCurrency => 'Mata uang';

  @override
  String get csvDescription => 'Deskripsi';

  @override
  String get csvStart => 'Mulai';

  @override
  String get csvEnd => 'Berakhir';

  @override
  String get csvMinutes => 'Menit';

  @override
  String get csvTask => 'Tugas';

  @override
  String get csvYes => 'ya';

  @override
  String get csvNo => 'tidak';

  @override
  String get aboutTitle => 'Tentang';

  @override
  String get aboutTagline => 'Harimu, dalam cahaya yang tepat.';

  @override
  String aboutVersion(String version, String build) {
    return 'Versi $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo menyatukan tugas, kebiasaan, tujuan, catatan, uang, dan fokus di satu tempat yang tenang. Berfungsi tanpa akun dan tanpa internet.';

  @override
  String get aboutPrivacy => 'Privasi';

  @override
  String get aboutLicenses => 'Lisensi sumber terbuka';

  @override
  String get errorsTitle => 'Daftar kesalahan';

  @override
  String get errorsNote =>
      'Daftar ini tetap di ponselmu. Isinya hanya tempat di aplikasi saat sesuatu gagal, dan tidak memuat apa pun yang kamu tulis. Jika melaporkan masalah, kamu bisa menyimpan dan mengirimkannya.';

  @override
  String get errorsEmptyTitle => 'Tidak ada kesalahan';

  @override
  String get errorsEmptyMessage => 'Jika ada yang gagal, akan dicatat di sini.';

  @override
  String get errorsClear => 'Bersihkan daftar';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count lisensi');
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Gratis dan bersumber terbuka di bawah Lisensi MIT';

  @override
  String get creditsTitle => 'Kredit';

  @override
  String get creditsRole => 'Pengembang';

  @override
  String creditsText(String name) {
    return 'Vaelo dirancang dan dikembangkan oleh $name.';
  }

  @override
  String get creditsOpen => 'Buka profil GitHub';

  @override
  String get creditsFailed => 'Tidak ada aplikasi yang bisa membuka tautan ini.';

  @override
  String get privacyTitle => 'Privasi';

  @override
  String get privacyIntro => 'Vaelo dibuat agar hidupmu tetap milikmu.';

  @override
  String get privacyLocalTitle => 'Semuanya tetap di sini';

  @override
  String get privacyLocal =>
      'Datamu hanya disimpan di perangkat ini. Tidak ada akun, server, atau cloud.';

  @override
  String get privacyEncryptedTitle => 'Penyimpanan terenkripsi';

  @override
  String get privacyEncrypted =>
      'Basis data dienkripsi dengan kunci acak yang dilindungi Android Keystore.';

  @override
  String get privacyOfflineTitle => 'Tanpa izin internet';

  @override
  String get privacyOffline =>
      'Vaelo tidak bisa online. Tanpa analitik, tanpa iklan, tanpa pelacakan.';

  @override
  String get privacyRemindersTitle => 'Pengingat lokal';

  @override
  String get privacyReminders =>
      'Notifikasi dibuat di perangkatmu dan menyembunyikan isinya di layar kunci jika Android diatur begitu. Untuk pengingat dan widget, judul yang ditampilkan juga disimpan di luar database terenkripsi, di folder yang tidak bisa dibaca aplikasi lain.';

  @override
  String get privacyBackupTitle => 'Kamu yang menentukan salinannya';

  @override
  String get privacyBackup =>
      'Data keluar dari Vaelo hanya saat kamu membuat cadangan, memilih folder untuk cadangan otomatis, atau menyimpan sesuatu sebagai file. Pencadangan cloud otomatis Android dimatikan untuk aplikasi ini.';

  @override
  String get welcomeTitle => 'Selamat datang di Vaelo';

  @override
  String get welcomeMessage =>
      'Tugas, kebiasaan, tujuan, catatan, uang, dan fokus. Satu tempat yang tenang, sepenuhnya di ponselmu.';

  @override
  String get welcomeStart => 'Mulai';

  @override
  String get welcomePointOffline => 'Berfungsi tanpa internet atau akun';

  @override
  String get welcomePointPrivate => 'Terenkripsi dan hanya di perangkat ini';

  @override
  String get welcomePointTogether => 'Semuanya terhubung dalam satu tampilan';

  @override
  String get setupTitle => 'Jadikan milikmu';

  @override
  String get setupName => 'Vaelo memanggilmu siapa?';

  @override
  String get setupNameHint => 'Namamu (opsional)';

  @override
  String get setupTheme => 'Cahaya mana yang kamu suka?';

  @override
  String get setupCurrency => 'Mata uangmu';

  @override
  String get setupContinue => 'Lanjutkan';

  @override
  String get readyTitle => 'Mulai saat kamu siap';

  @override
  String get readyMessage =>
      'Mulai dengan halaman bersih, atau lihat-lihat dulu dengan data contoh.';

  @override
  String get readyFresh => 'Mulai dari nol';

  @override
  String get readySample => 'Jelajahi dengan data contoh';

  @override
  String get readySampleNote =>
      'Kamu bisa menghapus data contoh kapan saja di Setelan, Data dan cadangan.';

  @override
  String get readyRestore => 'Aku punya cadangan';

  @override
  String get readyLoading => 'Menyiapkan harimu…';

  @override
  String get sampleHabitWalk => 'Jalan pagi';

  @override
  String get sampleHabitRead => 'Baca 20 halaman';

  @override
  String get sampleHabitWater => 'Minum air';

  @override
  String get sampleHabitStrength => 'Latihan kekuatan';

  @override
  String get sampleHabitMeditate => 'Meditasi';

  @override
  String get sampleHabitPlan => 'Rencanakan esok';

  @override
  String get sampleGoalRun => 'Lari 10 kilometer';

  @override
  String get sampleGoalRunInfo =>
      'Tingkatkan perlahan: dua lari ringan dan satu lari jauh tiap minggu.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Luncurkan portofolioku';

  @override
  String get sampleGoalPortfolioInfo => 'Situs kecil berisi lima proyek yang kubanggakan.';

  @override
  String get sampleGoalPortfolioStep1 => 'Pilih lima proyek';

  @override
  String get sampleGoalPortfolioStep2 => 'Tulis studi kasusnya';

  @override
  String get sampleGoalPortfolioStep3 => 'Desain halaman utama';

  @override
  String get sampleGoalPortfolioStep4 => 'Bangun dan uji di ponsel';

  @override
  String get sampleGoalPortfolioStep5 => 'Terbitkan dan bagikan';

  @override
  String get sampleGoalTrip => 'Menabung untuk Jepang';

  @override
  String get sampleGoalTripInfo => 'Dua minggu di musim semi: Tokyo, Kyoto, dan pesisir.';

  @override
  String get sampleGoalPhoto => 'Selesaikan kursus fotografi';

  @override
  String get sampleGoalPhotoStep1 => 'Cahaya dan komposisi';

  @override
  String get sampleGoalPhotoStep2 => 'Fotografi jalanan';

  @override
  String get sampleGoalPhotoStep3 => 'Proyek akhir';

  @override
  String get sampleTaskSlides => 'Selesaikan presentasi triwulan';

  @override
  String get sampleTaskSlidesInfo => 'Cukup sepuluh slide. Mulai dengan cerita pelanggan.';

  @override
  String get sampleTaskSlidesStep1 => 'Perbarui angkanya';

  @override
  String get sampleTaskSlidesStep2 => 'Sederhanakan grafiknya';

  @override
  String get sampleTaskSlidesStep3 => 'Latihan sekali dengan suara lantang';

  @override
  String get sampleTaskInbox => 'Balas tiga email penting';

  @override
  String get sampleTaskStandup => 'Rapat singkat tim';

  @override
  String get sampleTaskCase => 'Tulis studi kasus kedua';

  @override
  String get sampleTaskGroceries => 'Belanja kebutuhan seminggu';

  @override
  String get sampleTaskPlants => 'Siram tanaman';

  @override
  String get sampleTaskCall => 'Telepon nenek';

  @override
  String get sampleTaskDentist => 'Pesan jadwal servis mobil';

  @override
  String get sampleTaskBill => 'Kirim faktur';

  @override
  String get sampleTaskHero => 'Buat sketsa halaman portofolio';

  @override
  String get sampleTaskShoes => 'Beli sepatu lari baru';

  @override
  String get sampleTaskHotel => 'Bandingkan hotel di Kyoto';

  @override
  String get sampleTaskReport => 'Tinjau laporan tim';

  @override
  String get sampleTaskPassport => 'Perpanjang paspor';

  @override
  String get samplePast1 => 'Siapkan agenda rapat';

  @override
  String get samplePast2 => 'Rapikan desktop';

  @override
  String get samplePast3 => 'Bayar tagihan listrik';

  @override
  String get samplePast4 => 'Susun kerangka tulisan blog';

  @override
  String get samplePast5 => 'Perbaiki lampu dapur';

  @override
  String get samplePast6 => 'Cadangkan foto-foto';

  @override
  String get samplePast7 => 'Kirim masukan ke tim desain';

  @override
  String get samplePast8 => 'Ambil paket';

  @override
  String get samplePast9 => 'Rencanakan perjalanan akhir pekan';

  @override
  String get samplePast10 => 'Perbarui jadwal proyek';

  @override
  String get samplePast11 => 'Rapikan meja kerja';

  @override
  String get samplePast12 => 'Pelajari sepuluh kata baru';

  @override
  String get samplePast13 => 'Siapkan makan siang untuk besok';

  @override
  String get samplePast14 => 'Tulis catatan rilis';

  @override
  String get samplePast15 => 'Kembalikan buku perpustakaan';

  @override
  String get samplePast16 => 'Peregangan sepuluh menit';

  @override
  String get sampleTagDeep => 'kerja mendalam';

  @override
  String get sampleTagQuick => 'cepat';

  @override
  String get sampleTagTravel => 'perjalanan';

  @override
  String get sampleTagKitchen => 'dapur';

  @override
  String get sampleNoteKyotoTitle => 'Kyoto dalam empat hari';

  @override
  String get sampleNoteKyoto =>
      'Berangkat pagi\n• Fushimi Inari sebelum pukul delapan\n• Minum teh di Uji pada hari kedua\n• Sisakan satu sore tanpa rencana\nJalan-jalan sunyi di belakang kuil adalah bagian terbaiknya.';

  @override
  String get sampleNoteIdeasTitle => 'Ide portofolio';

  @override
  String get sampleNoteIdeas =>
      'Tunjukkan prosesnya, bukan hanya hasilnya.\nSatu halaman per proyek, satu kalimat tentang kenapa itu penting.';

  @override
  String get sampleNoteMarketTitle => 'Pasar akhir pekan';

  @override
  String get sampleNoteMarket1 => 'Tomat';

  @override
  String get sampleNoteMarket2 => 'Basil segar';

  @override
  String get sampleNoteMarket3 => 'Roti sourdough';

  @override
  String get sampleNoteMarket4 => 'Zaitun';

  @override
  String get sampleNotePastaTitle => 'Pasta lemon';

  @override
  String get sampleNotePasta =>
      'Parutan kulit dulu, airnya belakangan. Sisihkan secangkir air rebusan pasta dan selesaikan semuanya di wajan.';

  @override
  String get sampleNoteBooksTitle => 'Buku untuk dibaca';

  @override
  String get sampleNoteBooks1 => 'Novel berlatar laut';

  @override
  String get sampleNoteBooks2 => 'Sesuatu tentang arsitektur';

  @override
  String get sampleNoteBooks3 => 'Esai untuk di kereta';

  @override
  String get sampleNoteMeetingTitle => 'Lokakarya tim';

  @override
  String get sampleNoteMeeting =>
      'Keputusan\n• Rilis halaman sambutan baru lebih dulu\n• Uji dengan lima orang sebelum akhir bulan';

  @override
  String get sampleNoteQuoteTitle => 'Layak diingat';

  @override
  String get sampleNoteQuote =>
      'Kejelasan datang dari melakukan, bukan dari memikirkan untuk melakukan.';

  @override
  String get sampleMoneySalary => 'Gaji';

  @override
  String get sampleMoneyFreelance => 'Desain logo';

  @override
  String get sampleMoneyRent => 'Sewa rumah';

  @override
  String get sampleMoneyMarket => 'Pasar tani';

  @override
  String get sampleMoneySupermarket => 'Supermarket';

  @override
  String get sampleMoneyTrain => 'Tiket kereta';

  @override
  String get sampleMoneyFuel => 'Bensin';

  @override
  String get sampleMoneyCoffee => 'Ngopi bersama teman';

  @override
  String get sampleMoneyDinner => 'Makan malam di luar';

  @override
  String get sampleMoneyLunch => 'Makan siang di warung pojok';

  @override
  String get sampleMoneyCinema => 'Bioskop';

  @override
  String get sampleMoneyBooks => 'Toko buku';

  @override
  String get sampleMoneyPharmacy => 'Apotek';

  @override
  String get sampleMoneyShoes => 'Jaket musim dingin';

  @override
  String get sampleSubMusic => 'Streaming musik';

  @override
  String get sampleSubCloud => 'Penyimpanan cloud';

  @override
  String get sampleSubGym => 'Gym panjat tebing';

  @override
  String get sampleSubMagazine => 'Majalah desain';

  @override
  String get sampleAccountBank => 'Rekening utama';

  @override
  String get sampleAccountCash => 'Tunai';

  @override
  String get sampleAccountSavings => 'Tabungan';

  @override
  String get sampleEventDinner => 'Makan malam dengan Maya';

  @override
  String get sampleEventDinnerPlace => 'Kebun Kecil';

  @override
  String get sampleEventWorkshop => 'Lokakarya tim';

  @override
  String get sampleEventWorkshopPlace => 'Ruang 4';

  @override
  String get sampleEventDentist => 'Dokter gigi';

  @override
  String get sampleEventTrip => 'Akhir pekan di pegunungan';

  @override
  String get sampleEventConcert => 'Konser terbuka';

  @override
  String get sampleDay1 => 'Kopi di bawah matahari sebelum yang lain bangun.';

  @override
  String get sampleDay2 => 'Presentasinya berjalan lebih baik dari dugaan.';

  @override
  String get sampleDay3 => 'Telepon panjang dengan teman lama.';

  @override
  String get sampleDay4 => 'Menemukan bug yang mengganggu kami seminggu ini.';

  @override
  String get sampleDay5 => 'Memasak sesuatu yang baru, dan berhasil.';

  @override
  String get sampleDay6 => 'Berlari lebih jauh dari sebelumnya.';

  @override
  String get sampleDay7 => 'Satu malam tanpa layar.';

  @override
  String get sampleDay8 => 'Seseorang berterima kasih atas hal kecil yang sudah kulupakan.';

  @override
  String get sampleDay9 => 'Halaman pertama dari buku yang sangat bagus.';

  @override
  String get sampleDay10 => 'Hujan di jendela dan tidak harus ke mana-mana.';

  @override
  String get sampleReflection1 =>
      'Hari yang tenang. Aku sadar bekerja lebih baik saat ponsel ada di ruangan lain.';

  @override
  String get sampleReflection2 =>
      'Terlalu banyak rapat, tapi jalan kaki pulang mengembalikan semuanya ke tempatnya.';

  @override
  String get sampleReflection3 =>
      'Aku ingin menjaga pagi tetap pelan. Pagi menentukan sisanya.';

  @override
  String get sampleAnswer1 => 'Bahwa hari ini ada cukup waktu.';

  @override
  String get sampleAnswer2 => 'Memulai adalah sebagian besar pekerjaannya.';

  @override
  String get sampleWin1 => 'Rentetan jalan kaki terjaga dan presentasinya selesai.';

  @override
  String get sampleWin2 => 'Tiga malam fokus sungguhan pada portofolio.';

  @override
  String get sampleLesson1 => 'Kurangi rencana di hari Senin.';

  @override
  String get sampleLesson2 => 'Fokus di pagi hari, rapat di sore hari.';

  @override
  String get sampleIntention1 => 'Selesaikan studi kasus kedua';

  @override
  String get sampleIntention2 => 'Dua kali lari dan satu jalan kaki panjang';

  @override
  String get sampleIntention3 => 'Satu malam tanpa internet';
}

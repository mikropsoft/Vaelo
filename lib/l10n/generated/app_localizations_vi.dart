// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Đóng';

  @override
  String get commonBack => 'Quay lại';

  @override
  String get commonCancel => 'Hủy';

  @override
  String get commonSave => 'Lưu';

  @override
  String get commonDone => 'Xong';

  @override
  String get commonDelete => 'Xóa';

  @override
  String get commonEdit => 'Sửa';

  @override
  String get commonClear => 'Xóa trống';

  @override
  String get commonUndo => 'Hoàn tác';

  @override
  String get commonRedo => 'Làm lại';

  @override
  String get commonAdd => 'Thêm';

  @override
  String get tasksDuplicate => 'Nhân đôi';

  @override
  String get commonNone => 'Không có';

  @override
  String get commonAll => 'Tất cả';

  @override
  String get commonMore => 'Tùy chọn khác';

  @override
  String get commonSearch => 'Tìm kiếm';

  @override
  String get commonFilter => 'Lọc';

  @override
  String get commonLoading => 'Đang tải';

  @override
  String get commonSeeAll => 'Xem tất cả';

  @override
  String get commonOff => 'Tắt';

  @override
  String get commonOn => 'Bật';

  @override
  String get commonDecrease => 'Giảm';

  @override
  String get commonIncrease => 'Tăng';

  @override
  String get commonRequired => 'Cần điền mục này';

  @override
  String get commonDiscardTitle => 'Bỏ các thay đổi?';

  @override
  String get commonDiscardMessage => 'Những gì bạn vừa đổi ở đây sẽ không được lưu.';

  @override
  String get commonDiscard => 'Bỏ thay đổi';

  @override
  String get commonNoResults => 'Không tìm thấy gì';

  @override
  String get commonNoResultsMessage => 'Thử từ khác hoặc bớt bộ lọc.';

  @override
  String get errorTitle => 'Chưa thực hiện được';

  @override
  String get errorMessage => 'Dữ liệu của bạn vẫn an toàn trên thiết bị này. Vui lòng thử lại.';

  @override
  String get errorRetry => 'Thử lại';

  @override
  String get vaultTitle => 'Vaelo không mở được dữ liệu của bạn';

  @override
  String get vaultMessage =>
      'Không đọc được khóa bảo vệ dữ liệu của bạn. Chưa có gì bị xóa. Khởi động lại điện thoại thường sẽ giúp được.';

  @override
  String get vaultMessageKeyGone =>
      'Khóa bảo vệ dữ liệu của bạn không còn nữa nên không ai mở được dữ liệu này. Chỉ một bản sao lưu mới có thể đưa chúng trở lại.';

  @override
  String get vaultMessageFull =>
      'Điện thoại này đã hết chỗ trống. Chưa có gì bị xóa. Hãy giải phóng một ít dung lượng rồi thử lại.';

  @override
  String get vaultMessageUpgrade =>
      'Không thể chuẩn bị dữ liệu của bạn cho phiên bản Vaelo này. Dữ liệu vẫn còn đó, nguyên như cũ. Hãy khởi động lại điện thoại rồi thử lại.';

  @override
  String get vaultMessageOther =>
      'Đã có lỗi khi mở dữ liệu của bạn. Chưa có gì bị xóa. Khởi động lại điện thoại thường sẽ giúp được.';

  @override
  String get vaultRetry => 'Thử lại';

  @override
  String get saveFailed => 'Không lưu được. Vui lòng thử lại.';

  @override
  String get saveRetrying => 'Chưa lưu được. Vaelo vẫn đang thử lại.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đoạn văn bản chưa được lưu nay đã thành ghi chú.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Dữ liệu không mở được sẽ bị xóa và thay bằng bản sao lưu ngày $date với $rows.';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Dữ liệu không mở được sẽ được để riêng trong $days ngày và thay bằng bản sao lưu ngày $date với $rows.';
  }

  @override
  String get vaultResetMessage =>
      'Dữ liệu không mở được sẽ bị xóa vĩnh viễn và Vaelo bắt đầu lại từ đầu.';

  @override
  String vaultResetAside(int days) {
    return 'Dữ liệu không mở được sẽ được để riêng trong $days ngày và Vaelo bắt đầu lại từ đầu. Trong Cài đặt → Dữ liệu và sao lưu, bạn có thể thử mở lại.';
  }

  @override
  String get dayToday => 'Hôm nay';

  @override
  String get dayTomorrow => 'Ngày mai';

  @override
  String get dayYesterday => 'Hôm qua';

  @override
  String get dayNextWeek => 'Tuần sau';

  @override
  String get timeAllDay => 'Cả ngày';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes phút');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds giây');
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours giờ');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours giờ');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes phút');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => 'Chọn ngày';

  @override
  String get pickerTime => 'Chọn giờ';

  @override
  String get pickerHour => 'Giờ';

  @override
  String get pickerMinute => 'Phút';

  @override
  String pickerUseTime(String time) {
    return 'Đặt $time';
  }

  @override
  String get pickerPreviousMonth => 'Tháng trước';

  @override
  String get pickerNextMonth => 'Tháng sau';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Biểu tượng $_temp0';
  }

  @override
  String get hueDawn => 'Cam bình minh';

  @override
  String get hueTide => 'Xanh biển';

  @override
  String get hueGold => 'Vàng kim';

  @override
  String get hueSky => 'Xanh da trời';

  @override
  String get hueLeaf => 'Xanh lá';

  @override
  String get hueRose => 'Hồng';

  @override
  String get hueIris => 'Tím diên vĩ';

  @override
  String get hueClay => 'Đất sét';

  @override
  String get navToday => 'Hôm nay';

  @override
  String get navTasks => 'Việc';

  @override
  String get navHabits => 'Thói quen';

  @override
  String get navSpaces => 'Không gian';

  @override
  String get navCreate => 'Tạo mới';

  @override
  String get moduleCalendar => 'Lịch';

  @override
  String get moduleGoals => 'Mục tiêu';

  @override
  String get moduleNotes => 'Ghi chú';

  @override
  String get moduleFinance => 'Tiền';

  @override
  String get moduleFocus => 'Tập trung';

  @override
  String get moduleJournal => 'Nhật ký';

  @override
  String get moduleReview => 'Nhìn lại tuần';

  @override
  String get moduleAchievements => 'Thành tựu';

  @override
  String get moduleTimeline => 'Dòng thời gian';

  @override
  String get moduleStatistics => 'Thống kê';

  @override
  String get moduleSettings => 'Cài đặt';

  @override
  String get categoryPersonal => 'Cá nhân';

  @override
  String get categoryWork => 'Công việc';

  @override
  String get categoryHome => 'Nhà cửa';

  @override
  String get categoryErrands => 'Việc vặt';

  @override
  String get categoryStudy => 'Học hành';

  @override
  String get categoryHealth => 'Sức khỏe';

  @override
  String get categoryMind => 'Tinh thần';

  @override
  String get categoryMovement => 'Vận động';

  @override
  String get categoryGrowth => 'Phát triển';

  @override
  String get categoryCareer => 'Sự nghiệp';

  @override
  String get categoryWellbeing => 'An yên';

  @override
  String get categoryLearning => 'Học hỏi';

  @override
  String get categoryFinances => 'Tài chính';

  @override
  String get categoryRelationships => 'Mối quan hệ';

  @override
  String get categoryIdeas => 'Ý tưởng';

  @override
  String get categoryReference => 'Tham khảo';

  @override
  String get categoryGroceries => 'Đi chợ';

  @override
  String get categoryHousing => 'Nhà ở';

  @override
  String get categoryTransport => 'Đi lại';

  @override
  String get categoryDining => 'Ăn ngoài';

  @override
  String get categoryLeisure => 'Giải trí';

  @override
  String get categoryShopping => 'Mua sắm';

  @override
  String get categorySubscriptions => 'Gói đăng ký';

  @override
  String get categorySalary => 'Lương';

  @override
  String get categoryFreelance => 'Làm tự do';

  @override
  String get categoryGifts => 'Quà tặng';

  @override
  String get categoryOtherIncome => 'Thu nhập khác';

  @override
  String get categoryNone => 'Không phân loại';

  @override
  String get categoryField => 'Danh mục';

  @override
  String get categoryNew => 'Danh mục mới';

  @override
  String get categoryEdit => 'Sửa danh mục';

  @override
  String get categoryName => 'Tên';

  @override
  String get categoryNameHint => 'Ví dụ: Vườn';

  @override
  String get categoryColor => 'Màu';

  @override
  String get categoryIcon => 'Biểu tượng';

  @override
  String get categoryDeleteTitle => 'Xóa danh mục này?';

  @override
  String get categoryDeleteMessage =>
      'Các mục bên trong vẫn còn, chỉ mất danh mục. Ngân sách của danh mục này sẽ bị gỡ.';

  @override
  String get categoriesTitle => 'Danh mục';

  @override
  String get categoriesTasks => 'Việc';

  @override
  String get categoriesHabits => 'Thói quen';

  @override
  String get categoriesGoals => 'Mục tiêu';

  @override
  String get categoriesNotes => 'Ghi chú';

  @override
  String get reminderField => 'Nhắc nhở';

  @override
  String get reminderAdd => 'Thêm giờ';

  @override
  String get reminderNone => 'Không nhắc';

  @override
  String get reminderAtTime => 'Đúng giờ';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Trước $minutes phút',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: 'Trước $hours giờ');
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: 'Trước $days ngày');
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Cho phép thông báo?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo cần bạn cho phép để nhắc bạn. Lời nhắc chỉ được tạo trên thiết bị này.';

  @override
  String get reminderPermissionAllow => 'Cho phép';

  @override
  String get reminderBlocked => 'Thông báo của Vaelo đang bị chặn trong cài đặt Android.';

  @override
  String get reminderOpenSettings => 'Mở cài đặt';

  @override
  String get tagsField => 'Thẻ';

  @override
  String get tagsHint => 'Thêm thẻ';

  @override
  String tagsRemove(String name) {
    return 'Gỡ thẻ $name';
  }

  @override
  String get tagsEmptyTitle => 'Chưa có thẻ nào';

  @override
  String get tagsEmptyMessage => 'Các thẻ bạn gắn cho việc và ghi chú được gom ở đây.';

  @override
  String get tagsPageDetail => 'Đổi tên, gộp hoặc gỡ bỏ';

  @override
  String get tagsEdit => 'Sửa thẻ';

  @override
  String tagsMerge(String name) {
    return 'Gộp với #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Mọi thứ có #$tag sẽ nhận #$name thay vào đó.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Gỡ #$name ở mọi nơi?';
  }

  @override
  String get tagsRemoveMessage => 'Các việc và ghi chú vẫn được giữ lại.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count việc');
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Mục này không còn ở đây';

  @override
  String get commonMissingMessage =>
      'Có thể mục này đã bị xóa. Quay lại để xem những mục khác.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Hạn: $when';
  }

  @override
  String get notifyHabitBody => 'Một bước nhỏ cũng đáng giá. Bắt đầu khi bạn sẵn sàng.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Chuỗi $days ngày của bạn đang chờ hôm nay.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name sắp gia hạn';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Đã hết ngân sách';

  @override
  String get notifyBudgetCloseTitle => 'Ngân sách sắp hết';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: đã chi $spent trên $budget trong tháng này.';
  }

  @override
  String get notifyFocusDoneTitle => 'Đã xong phiên tập trung';

  @override
  String get notifyFocusDoneBody => 'Tốt lắm. Đến lúc nghỉ rồi.';

  @override
  String get notifyBreakDoneTitle => 'Hết giờ nghỉ';

  @override
  String get notifyBreakDoneBody => 'Sẵn sàng cho vòng tiếp theo chưa?';

  @override
  String get notifyFocusRunning => 'Đang tập trung';

  @override
  String get notifyBreakRunning => 'Đang nghỉ';

  @override
  String get notifyFocusLiveBody => 'Chạm để quay lại Vaelo.';

  @override
  String get channelTasks => 'Nhắc việc';

  @override
  String get channelHabits => 'Nhắc thói quen';

  @override
  String get channelEvents => 'Nhắc sự kiện';

  @override
  String get channelSubscriptions => 'Gia hạn gói đăng ký';

  @override
  String get channelFocus => 'Tập trung và nghỉ';

  @override
  String get channelFocusLive => 'Đồng hồ đang chạy';

  @override
  String get channelBudgets => 'Cảnh báo ngân sách';

  @override
  String get channelJournal => 'Nhắc viết nhật ký';

  @override
  String get channelReview => 'Nhắc nhìn lại tuần';

  @override
  String get channelBackup => 'Nhắc sao lưu';

  @override
  String get channelGoals => 'Nhắc mục tiêu';

  @override
  String get channelSummary => 'Tổng quan trong ngày';

  @override
  String get notifyActionDone => 'Xong';

  @override
  String notifyActionSnooze(String time) {
    return 'Sau $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name sắp đến';
  }

  @override
  String get notifyJournalTitle => 'Hôm nay của bạn thế nào?';

  @override
  String get notifyJournalBody => 'Chỉ cần vài chữ trong nhật ký.';

  @override
  String get notifyReviewTitle => 'Đến lúc nhìn lại';

  @override
  String get notifyReviewBody => 'Tuần của bạn đã sẵn sàng để nhìn lại.';

  @override
  String get notifyBackupTitle => 'Đến lúc sao lưu';

  @override
  String get notifyBackupNever => 'Bạn chưa có bản sao lưu nào.';

  @override
  String notifyBackupLast(String date) {
    return 'Bản sao lưu gần nhất của bạn là ngày $date.';
  }

  @override
  String get notifySummaryTitle => 'Ngày của bạn';

  @override
  String get notifyHidden => 'Mở Vaelo để xem.';

  @override
  String get tasksTitle => 'Việc';

  @override
  String get tasksViewToday => 'Hôm nay';

  @override
  String get tasksViewUpcoming => 'Sắp tới';

  @override
  String get tasksViewOverdue => 'Quá hạn';

  @override
  String get tasksViewAll => 'Chưa xong';

  @override
  String get tasksViewDone => 'Đã xong';

  @override
  String get tasksSearchHint => 'Tìm việc, thẻ và bước';

  @override
  String get tasksQuickAdd => 'Thêm việc cho hôm nay';

  @override
  String get tasksQuickAddAny => 'Thêm việc';

  @override
  String tasksQuickHelp(String time) {
    return 'Nhập ngày như “ngày mai”, nhịp lặp như “thứ hai hằng tuần”, giờ như $time, #từ cho thẻ, hoặc !, !! và !!! cho mức ưu tiên';
  }

  @override
  String get tasksQuickDays =>
      'lần, người, mỗi, bài, phần, tập, vòng, tầng, ngày, sáng, chương | tuần, trước, sau, hàng | hôm nay | ngày mai | ngày kia, ngày mốt | thứ hai, vào thứ hai, thứ hai này | thứ ba, vào thứ ba, thứ ba này | thứ tư, vào thứ tư, thứ tư này | thứ năm, vào thứ năm, thứ năm này | thứ sáu, vào thứ sáu, thứ sáu này | thứ bảy, vào thứ bảy, thứ bảy này | chủ nhật, vào chủ nhật, chủ nhật này';

  @override
  String get tasksQuickRepeats =>
      'hằng ngày, hàng ngày, mỗi ngày | hằng tuần, hàng tuần, mỗi tuần | hằng tháng, hàng tháng, mỗi tháng | hằng năm, hàng năm, mỗi năm | mỗi ngày làm việc, các ngày làm việc | thứ hai hằng tuần, thứ hai hàng tuần, mỗi thứ hai | thứ ba hằng tuần, thứ ba hàng tuần, mỗi thứ ba | thứ tư hằng tuần, thứ tư hàng tuần, mỗi thứ tư | thứ năm hằng tuần, thứ năm hàng tuần, mỗi thứ năm | thứ sáu hằng tuần, thứ sáu hàng tuần, mỗi thứ sáu | thứ bảy hằng tuần, thứ bảy hàng tuần, mỗi thứ bảy | chủ nhật hằng tuần, chủ nhật hàng tuần, mỗi chủ nhật | mỗi # ngày, # ngày một lần | mỗi # tuần, # tuần một lần | mỗi # tháng, # tháng một lần';

  @override
  String tasksQuickAdded(String day) {
    return 'Đã thêm việc: $day';
  }

  @override
  String get tasksNew => 'Việc mới';

  @override
  String get tasksEdit => 'Sửa việc';

  @override
  String get tasksFieldTitle => 'Tiêu đề';

  @override
  String get tasksFieldTitleHint => 'Cần làm gì?';

  @override
  String get tasksFieldDescription => 'Mô tả';

  @override
  String get tasksFieldDescriptionHint => 'Chi tiết, liên kết, bối cảnh';

  @override
  String get tasksFieldPriority => 'Ưu tiên';

  @override
  String get tasksFieldDue => 'Hạn';

  @override
  String get tasksFieldTime => 'Giờ';

  @override
  String get tasksFieldRepeat => 'Lặp lại';

  @override
  String get tasksFieldGoal => 'Mục tiêu';

  @override
  String get tasksFieldSteps => 'Các bước';

  @override
  String get tasksNoGoal => 'Không gắn với mục tiêu';

  @override
  String get tasksNoDate => 'Không có ngày';

  @override
  String get tasksNoTime => 'Bất cứ lúc nào';

  @override
  String get tasksStepHint => 'Thêm bước';

  @override
  String get tasksStepRemove => 'Xóa bước';

  @override
  String get tasksPriorityNone => 'Không';

  @override
  String get tasksPriorityLow => 'Thấp';

  @override
  String get tasksPriorityMedium => 'Vừa';

  @override
  String get tasksPriorityHigh => 'Cao';

  @override
  String tasksPriorityLabel(String level) {
    return 'Ưu tiên: $level';
  }

  @override
  String get tasksRepeatNever => 'Không lặp lại';

  @override
  String get tasksRepeatDaily => 'Hằng ngày';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Mỗi $count ngày');
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Hằng tuần';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Mỗi $count tuần');
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Hằng tháng';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Mỗi $count tháng');
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Hằng năm';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Mỗi $count năm');
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule: $days';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(nth, {
      'first': '$name đầu tiên',
      'second': '$name lần 2',
      'third': '$name lần 3',
      'fourth': '$name lần 4',
      'other': '$name cuối cùng',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return 'Ngày $day';
  }

  @override
  String get tasksRepeatFromDone => 'sau khi hoàn thành';

  @override
  String get tasksRepeatUnitDay => 'Ngày';

  @override
  String get tasksRepeatUnitWeek => 'Tuần';

  @override
  String get tasksRepeatUnitMonth => 'Tháng';

  @override
  String get tasksRepeatUnitYear => 'Năm';

  @override
  String get tasksRepeatEvery => 'Mỗi';

  @override
  String get tasksRepeatWeekdays => 'Vào những ngày này';

  @override
  String get tasksRepeatWhichDay => 'Ngày nào';

  @override
  String get tasksRepeatAfterDone => 'Tính từ lúc hoàn thành';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'Ngày tiếp theo tính từ ngày bạn làm xong, không phải ngày đã định.';

  @override
  String get tasksRepeatEndDate => 'Đến một ngày';

  @override
  String get tasksRepeatEndTimes => 'Một số lần';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lần',
      one: 'Một lần',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Không lặp lại';

  @override
  String get tasksComplete => 'Đánh dấu đã xong';

  @override
  String get tasksReopen => 'Mở lại';

  @override
  String get tasksCompletedToast => 'Xong. Làm tốt lắm.';

  @override
  String tasksCompletedNext(String day) {
    return 'Xong. Lần tới: $day';
  }

  @override
  String get tasksPostponedToast => 'Đã chuyển sang ngày mai';

  @override
  String get tasksDeleteTitle => 'Xóa việc này?';

  @override
  String tasksSkippedToast(String day) {
    return 'Đã bỏ qua. Lần tới: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Hôm nay không còn gì';

  @override
  String get tasksEmptyTodayMessage => 'Tận hưởng lúc thảnh thơi, hoặc lên một kế hoạch nhỏ.';

  @override
  String get tasksEmptyUpcomingTitle => 'Con đường phía trước đang trống';

  @override
  String get tasksEmptyUpcomingMessage => 'Những việc có ngày muộn hơn sẽ chờ ở đây.';

  @override
  String get tasksEmptyOverdueTitle => 'Mọi thứ đều đúng hạn';

  @override
  String get tasksEmptyOverdueMessage => 'Không có việc nào quá hạn.';

  @override
  String get tasksEmptyUndatedTitle => 'Việc nào cũng có ngày';

  @override
  String get tasksEmptyUndatedMessage =>
      'Ý tưởng và việc để một ngày nào đó chờ ở đây, không cần ngày.';

  @override
  String get tasksEmptyAllTitle => 'Bắt đầu với một việc';

  @override
  String get tasksEmptyAllMessage =>
      'Viết ra điều đang nghĩ trong đầu. Chi tiết có thể thêm sau.';

  @override
  String get tasksEmptyDoneTitle => 'Chưa có gì hoàn thành';

  @override
  String get tasksEmptyDoneMessage => 'Những việc đã xong sẽ tụ về đây.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done trên $total bước';
  }

  @override
  String get tasksDetail => 'Việc';

  @override
  String tasksCompletedOn(String day) {
    return 'Xong: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Tạo: $day';
  }

  @override
  String get tasksStartFocus => 'Tập trung vào việc này';

  @override
  String get tasksFilterTitle => 'Sắp xếp và lọc';

  @override
  String get tasksFilterReset => 'Đặt lại bộ lọc';

  @override
  String filterRemove(String name) {
    return 'Bỏ bộ lọc: $name';
  }

  @override
  String get tasksSavedFilters => 'Bộ lọc đã lưu';

  @override
  String get tasksFilterName => 'Lưu bộ lọc này với tên…';

  @override
  String get tasksChange => 'Thay đổi';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã thay đổi $count việc',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Thời gian ước tính';

  @override
  String get tasksNoPlanned => 'Không ước tính';

  @override
  String get tasksSwipePostpone => 'Hoãn';

  @override
  String get tasksSwipeMove => 'Chọn ngày khác';

  @override
  String get tasksSort => 'Sắp xếp theo';

  @override
  String get tasksSortOwn => 'Thứ tự của tôi';

  @override
  String get tasksSortDue => 'Hạn';

  @override
  String get tasksSortPriority => 'Ưu tiên';

  @override
  String get tasksSortTitle => 'Tiêu đề';

  @override
  String get tasksSortNewest => 'Mới nhất trước';

  @override
  String get tasksSelect => 'Chọn việc';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Đã chọn $count');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Chọn tất cả';

  @override
  String get tasksMove => 'Chuyển';

  @override
  String tasksMovedTo(String day) {
    return 'Ngày mới: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã xong $count việc',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Xóa $count việc?');
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Quá hạn';

  @override
  String get habitsTitle => 'Thói quen';

  @override
  String get habitsNew => 'Thói quen mới';

  @override
  String get habitsEdit => 'Sửa thói quen';

  @override
  String get habitsDetail => 'Thói quen';

  @override
  String habitsProgressToday(String done, String total) {
    return 'Đã xong $done trên $total';
  }

  @override
  String get habitsAllDone => 'Mọi thói quen đã xong. Tuyệt đẹp.';

  @override
  String get habitsKeepGoing => 'Mỗi lần một bước nhỏ.';

  @override
  String get habitsNoneDue => 'Ngày này không có gì trong lịch.';

  @override
  String get habitsEmptyTitle => 'Gieo thói quen đầu tiên';

  @override
  String get habitsEmptyMessage => 'Chọn điều đủ nhỏ để làm được cả trong ngày tệ nhất.';

  @override
  String get habitsFieldName => 'Tên';

  @override
  String get habitsFieldNameHint => 'Ví dụ: Đọc 10 trang sách';

  @override
  String get habitsFieldDescription => 'Vì sao quan trọng';

  @override
  String get habitsFieldDescriptionHint => 'Một lý do để quay lại';

  @override
  String get habitsFieldSchedule => 'Bao lâu một lần';

  @override
  String get habitsFieldTarget => 'Số lần mỗi ngày';

  @override
  String get habitsFieldUnit => 'Đơn vị';

  @override
  String get habitsFieldUnitHint => 'cốc, phút, trang…';

  @override
  String get habitsReachTarget => 'Điền đủ mục tiêu';

  @override
  String get habitsFocusMinutes => 'Tập trung tính theo phút';

  @override
  String get habitsFocusMinutesDetail =>
      'Phiên tập trung cộng số phút của nó. Nếu không, chỉ tính một lần.';

  @override
  String get habitsFieldStart => 'Ngày bắt đầu';

  @override
  String get habitsFieldReminder => 'Nhắc hằng ngày';

  @override
  String get habitsFieldColor => 'Màu';

  @override
  String get habitsFieldIcon => 'Biểu tượng';

  @override
  String get habitsScheduleDaily => 'Hằng ngày';

  @override
  String get habitsScheduleWeekdays => 'Thứ';

  @override
  String get habitsSchedulePerWeek => 'Hằng tuần';

  @override
  String get habitsScheduleInterval => 'Khác';

  @override
  String get habitsScheduleTimesPerWeek => 'Số lần mỗi tuần';

  @override
  String get habitsScheduleEveryDays => 'Cách mấy ngày';

  @override
  String get habitsLabelDaily => 'Hằng ngày';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lần một tuần',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Mỗi $count ngày');
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'Cuối tuần';

  @override
  String get habitsLabelWorkdays => 'Ngày thường';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày',
      zero: 'Chưa có chuỗi',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tuần',
      zero: 'Chưa có chuỗi',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Chuỗi hiện tại';

  @override
  String get habitsStatBest => 'Chuỗi dài nhất';

  @override
  String get habitsStatMonth => '30 ngày qua';

  @override
  String get habitsStatWeek => 'Tuần này';

  @override
  String get habitsStatTotal => 'Tổng số lần';

  @override
  String get habitsHistoryHint => 'Chạm vào một ngày đã qua để thay đổi.';

  @override
  String get habitsWeeklyChart => 'Kết quả theo tuần';

  @override
  String get habitsWeeklyChartLabel => 'Tỷ lệ hoàn thành của từng tuần gần đây';

  @override
  String habitsMark(String name) {
    return 'Đánh dấu $name đã xong';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: hôm nay $done trên $total. Thêm một lần';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: hôm nay $done trên $total. Đổi số lượng';
  }

  @override
  String habitsUnmark(String name) {
    return 'Xóa $name của ngày này';
  }

  @override
  String get habitsArchive => 'Lưu trữ';

  @override
  String get habitsRestore => 'Khôi phục';

  @override
  String get habitsArchived => 'Thói quen đã lưu trữ';

  @override
  String get habitsArchivedToast => 'Đã lưu trữ thói quen';

  @override
  String get habitsRestoredToast => 'Đã khôi phục thói quen';

  @override
  String get habitsArchivedEmpty => 'Không có thói quen nào được lưu trữ';

  @override
  String get habitsArchivedEmptyMessage =>
      'Những thói quen bạn lưu trữ sẽ nghỉ ở đây cùng lịch sử của chúng.';

  @override
  String get habitsDeleteTitle => 'Xóa thói quen này?';

  @override
  String get habitsDeleteMessage =>
      'Toàn bộ lịch sử cũng bị xóa. Hãy lưu trữ nếu bạn muốn giữ lại.';

  @override
  String get habitsDone => 'Đã làm';

  @override
  String get habitsNotDone => 'Chưa làm';

  @override
  String habitsWeekOf(String day) {
    return 'Tuần $day';
  }

  @override
  String get habitsReorder => 'Đổi thứ tự';

  @override
  String habitsPausedUntil(String day) {
    return 'Tạm dừng đến $day';
  }

  @override
  String get habitsPauseTitle => 'Bạn muốn tạm dừng bao lâu?';

  @override
  String get habitsPauseOpen => 'Đến khi tôi tiếp tục';

  @override
  String get habitsPauseDetail => 'Chuỗi của bạn vẫn giữ nguyên';

  @override
  String get goalsTitle => 'Mục tiêu';

  @override
  String get goalsNew => 'Mục tiêu mới';

  @override
  String get goalsEdit => 'Sửa mục tiêu';

  @override
  String get goalsDetail => 'Mục tiêu';

  @override
  String get goalsActive => 'Đang theo';

  @override
  String get goalsCompleted => 'Đã đạt';

  @override
  String get goalsShortTerm => 'Ngắn hạn';

  @override
  String get goalsLongTerm => 'Dài hạn';

  @override
  String get goalsEmptyTitle => 'Đặt tên cho đỉnh cao tiếp theo';

  @override
  String get goalsEmptyMessage => 'Đặt mục tiêu, chia thành các cột mốc và nhìn nó tiến lên.';

  @override
  String get goalsEmptyCompletedTitle => 'Kho lưu trữ đang chờ bạn';

  @override
  String get goalsEmptyCompletedMessage => 'Mục tiêu đã đạt được giữ ở đây.';

  @override
  String get goalsFieldTitle => 'Tiêu đề';

  @override
  String get goalsFieldTitleHint => 'Ví dụ: Chạy bán marathon';

  @override
  String get goalsFieldDescription => 'Mô tả';

  @override
  String get goalsFieldDescriptionHint => 'Điều gì sẽ khác khi bạn đến đích?';

  @override
  String get goalsFieldHorizon => 'Thời hạn';

  @override
  String get goalsFieldStart => 'Bắt đầu';

  @override
  String get goalsFieldEnd => 'Ngày đích';

  @override
  String get goalsFieldNoEnd => 'Không có hạn';

  @override
  String get goalsFieldTracking => 'Đo tiến độ bằng';

  @override
  String get goalsFieldTarget => 'Giá trị đích';

  @override
  String get goalsFieldUnit => 'Đơn vị';

  @override
  String get goalsFieldUnitHint => 'km, trang, …';

  @override
  String get goalsFieldMilestones => 'Cột mốc';

  @override
  String get goalsTrackMilestones => 'Cột mốc';

  @override
  String get goalsTrackTasks => 'Việc';

  @override
  String get goalsTrackValue => 'Con số';

  @override
  String get goalsMilestoneHint => 'Thêm cột mốc';

  @override
  String get goalsMilestoneRemove => 'Xóa cột mốc';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done trên $total cột mốc';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done trên $total việc';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value trên $target';
  }

  @override
  String get goalsTargetInvalid => 'Nhập số lớn hơn không';

  @override
  String get goalsEndBeforeStart => 'Ngày đích sớm hơn ngày bắt đầu';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Còn $days ngày',
      zero: 'Hạn hôm nay',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: 'Quá $days ngày');
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Cập nhật giá trị';

  @override
  String get goalsCurrentValue => 'Giá trị hiện tại';

  @override
  String get goalsComplete => 'Hoàn thành mục tiêu';

  @override
  String get goalsReopen => 'Mở lại mục tiêu';

  @override
  String goalsCompletedOn(String day) {
    return 'Đã đạt: $day';
  }

  @override
  String get goalsReadyTitle => 'Bạn đã làm được';

  @override
  String get goalsReadyMessage =>
      'Mọi thứ đã xong. Hoàn thành mục tiêu để giữ trong kho lưu trữ.';

  @override
  String get goalsLinkedTasks => 'Việc liên quan';

  @override
  String get goalsAddTask => 'Thêm việc';

  @override
  String get goalsNoTasks => 'Chưa có việc nào. Hãy thêm bước tiếp theo.';

  @override
  String get goalsNoMilestones => 'Chưa có cột mốc nào. Sửa mục tiêu để thêm.';

  @override
  String get goalsChart => 'Tiến độ theo thời gian';

  @override
  String get goalsDeleteTitle => 'Xóa mục tiêu này?';

  @override
  String get goalsDeleteMessage => 'Các cột mốc sẽ bị xóa. Việc liên quan vẫn còn.';

  @override
  String get goalsCelebrate => 'Đã đạt mục tiêu. Bạn thật bền bỉ.';

  @override
  String get goalsLinkedHabits => 'Thói quen liên kết';

  @override
  String get goalsNoHabits =>
      'Hãy liên kết thói quen khi sửa chúng, mỗi ngày hoàn thành sẽ được tính ở đây.';

  @override
  String get goalsTargetSame => 'Giá trị đầu và mục tiêu không được giống nhau';

  @override
  String get goalsFieldTimes => 'Số ngày hoàn thành cần đạt';

  @override
  String get goalsHabitsHint =>
      'Mỗi ngày bạn hoàn thành một thói quen liên kết được tính là một.';

  @override
  String get goalsFieldStartValue => 'Giá trị ban đầu';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done trên $total ngày';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, giảm xuống $target';
  }

  @override
  String get notesTitle => 'Ghi chú';

  @override
  String get notesNew => 'Ghi chú mới';

  @override
  String get notesNewChecklist => 'Danh sách mới';

  @override
  String get notesActive => 'Ghi chú';

  @override
  String get notesFavorites => 'Yêu thích';

  @override
  String get notesArchived => 'Lưu trữ';

  @override
  String get notesSearchHint => 'Tìm ghi chú và thẻ';

  @override
  String get notesPinned => 'Đã ghim';

  @override
  String get notesOthers => 'Còn lại';

  @override
  String get notesSortEdited => 'Sửa gần đây';

  @override
  String get notesEmptyTitle => 'Một trang yên tĩnh';

  @override
  String get notesEmptyMessage =>
      'Ý tưởng, danh sách và những điều đáng giữ. Vaelo tự lưu khi bạn gõ.';

  @override
  String get notesEmptyFavorites => 'Chưa có mục yêu thích';

  @override
  String get notesEmptyFavoritesMessage => 'Chạm vào ngôi sao trong ghi chú để giữ nó ở gần.';

  @override
  String get notesEmptyArchive => 'Kho lưu trữ đang trống';

  @override
  String get notesEmptyArchiveMessage => 'Những ghi chú bạn cất đi vẫn tìm được ở đây.';

  @override
  String get notesTitleHint => 'Tiêu đề';

  @override
  String get notesBodyHint => 'Bắt đầu viết…';

  @override
  String get notesItemHint => 'Thêm mục';

  @override
  String get notesItemRemove => 'Xóa mục';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Xóa $count mục đã xong',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã xóa $count mục',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Chuyển mục đã xong xuống dưới';

  @override
  String get notesToChecklist => 'Chuyển thành danh sách';

  @override
  String get notesToText => 'Chuyển thành văn bản';

  @override
  String get notesNowChecklist => 'Ghi chú nay là danh sách';

  @override
  String get notesNowText => 'Danh sách nay là văn bản';

  @override
  String get notesMakeTask => 'Biến thành việc';

  @override
  String get notesMakeTasks => 'Biến các mục thành việc';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã thêm $count việc',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Không có mục nào chưa xong';

  @override
  String get notesUntitled => 'Chưa có tiêu đề';

  @override
  String notesEditedAt(String when) {
    return 'Sửa: $when';
  }

  @override
  String get notesSaving => 'Đang lưu…';

  @override
  String get notesPin => 'Ghim';

  @override
  String get notesUnpin => 'Bỏ ghim';

  @override
  String get notesFavorite => 'Thêm vào yêu thích';

  @override
  String get notesUnfavorite => 'Bỏ khỏi yêu thích';

  @override
  String get notesArchive => 'Lưu trữ';

  @override
  String get notesUnarchive => 'Lấy ra khỏi lưu trữ';

  @override
  String get notesArchivedToast => 'Đã lưu trữ ghi chú';

  @override
  String get notesRestoredToast => 'Đã khôi phục ghi chú';

  @override
  String get notesDetails => 'Chi tiết';

  @override
  String get notesColor => 'Màu';

  @override
  String get notesNoColor => 'Không màu';

  @override
  String get notesDeleteTitle => 'Xóa ghi chú này?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done trên $total';
  }

  @override
  String get notesFormatBold => 'Đậm';

  @override
  String get notesFormatItalic => 'Nghiêng';

  @override
  String get notesFormatUnderline => 'Gạch chân';

  @override
  String get notesFormatStrike => 'Gạch ngang';

  @override
  String get notesFormatHighlight => 'Tô sáng';

  @override
  String get notesFormatHeading => 'Tiêu đề';

  @override
  String get notesFormatBullets => 'Danh sách dấu đầu dòng';

  @override
  String get notesSaveAs => 'Lưu thành tệp';

  @override
  String get notesPhotosAdd => 'Thêm ảnh';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Ảnh $number trên $count';
  }

  @override
  String get notesPhotoRemoved => 'Đã xóa ảnh';

  @override
  String photosFull(String count) {
    return 'Ở đây chỉ chứa tối đa $count ảnh';
  }

  @override
  String get notesPhotosFailed => 'Không thể thêm ảnh';

  @override
  String get notesFormatQuote => 'Trích dẫn';

  @override
  String get financeTitle => 'Tiền';

  @override
  String get financeAdd => 'Khoản mới';

  @override
  String get financeEdit => 'Sửa khoản';

  @override
  String get financeNet => 'Còn lại tháng này';

  @override
  String get financeNetPast => 'Còn lại';

  @override
  String get financeIncome => 'Khoản thu';

  @override
  String get financeExpense => 'Khoản chi';

  @override
  String get financeExpenses => 'Khoản chi';

  @override
  String get financeIncomes => 'Khoản thu';

  @override
  String get financeOverallBudget => 'Cả tháng';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return 'Đã chi $spent trên $budget';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'Còn $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Gồm $amount còn lại từ tháng trước';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Gồm $amount còn lại từ các tháng trước';
  }

  @override
  String financeBudgetOver(String amount) {
    return 'Vượt ngân sách $amount';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name đã vượt ngân sách tháng $amount.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name sắp hết. Còn $amount.';
  }

  @override
  String get financeBudgets => 'Ngân sách';

  @override
  String get financeBudgetsEdit => 'Sửa';

  @override
  String get financeBudgetsEmpty => 'Đặt giới hạn tháng, Vaelo sẽ báo khi sắp chạm mức.';

  @override
  String get financeBudgetsSet => 'Đặt ngân sách';

  @override
  String get financeBudgetsIntro =>
      'Giới hạn áp dụng cho mọi tháng. Để trống nếu không cần giới hạn.';

  @override
  String get financeMonthStart => 'Tháng bắt đầu vào';

  @override
  String get financeMonthStartDetail =>
      'Ví dụ ngày nhận lương. Mọi số tiền trong tháng đều tính theo ngày đó.';

  @override
  String get financeCarryOver => 'Chuyển phần còn lại';

  @override
  String get financeCarryOverDetail =>
      'Phần ngân sách còn lại của tháng trước được cộng vào tháng này.';

  @override
  String get financeCarryLast => 'Chỉ từ tháng trước';

  @override
  String get financeCarryAll => 'Cộng dồn mỗi tháng';

  @override
  String financeBudgetField(String name) {
    return 'Giới hạn tháng cho $name';
  }

  @override
  String get financeBudgetRemove => 'Bỏ giới hạn';

  @override
  String get financeNoLimit => 'Không giới hạn';

  @override
  String get financeCategories => 'Tiền đi đâu';

  @override
  String get financeOther => 'Khác';

  @override
  String get financeTrend => 'Chi tiêu theo tháng';

  @override
  String get financeRecent => 'Khoản gần đây';

  @override
  String get financeHistory => 'Lịch sử';

  @override
  String get financeHistorySearch => 'Tìm trong mô tả';

  @override
  String get financeEmptyTitle => 'Khởi đầu gọn gàng';

  @override
  String get financeEmptyMessage => 'Ghi lại tiền vào và tiền ra. Tổng tháng tự cộng.';

  @override
  String get financeFieldAmount => 'Số tiền';

  @override
  String get financeAmountInvalid => 'Nhập số tiền lớn hơn không';

  @override
  String get financeFieldDescription => 'Mô tả';

  @override
  String get financeFieldDescriptionHint => 'Khoản này cho việc gì?';

  @override
  String get financeFieldDay => 'Ngày';

  @override
  String get financeFieldStarred => 'Quan trọng';

  @override
  String get financeFieldStarredDetail => 'Cũng hiện trên Dòng thời gian của bạn';

  @override
  String get financeFromSubscription => 'Ghi từ gói đăng ký';

  @override
  String get financeDeleteTitle => 'Xóa khoản này?';

  @override
  String get financeDeleteMessage => 'Khoản này biến mất khỏi mọi tổng số.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Gia hạn còn lại trong tháng này: $amount';
  }

  @override
  String get entryPartAdd => 'Tách một phần';

  @override
  String get entryPartAddDetail => 'Ví dụ xà phòng trong đồ đi chợ';

  @override
  String get entryPartsTooMuch => 'Các phần cộng lại lớn hơn số tiền';

  @override
  String get entryReceipt => 'Biên lai';

  @override
  String get rulesTitle => 'Quy tắc danh mục';

  @override
  String get rulesIntro => 'Khoản thanh toán từ ngân hàng có những từ này sẽ tự nhận danh mục.';

  @override
  String get rulesNew => 'Quy tắc mới';

  @override
  String get rulesWords => 'Từ trong khoản thanh toán';

  @override
  String get rulesWordsHint => 'Ví dụ tên một cửa hàng';

  @override
  String get rangeAny => 'Bất cứ lúc nào';

  @override
  String get rangeOwn => 'Chọn ngày';

  @override
  String get rangeFirst => 'Ngày đầu';

  @override
  String get rangeLast => 'Ngày cuối';

  @override
  String get accountsTitle => 'Tài khoản';

  @override
  String get accountsField => 'Tài khoản';

  @override
  String get accountsNone => 'Không có tài khoản';

  @override
  String get accountsNew => 'Tài khoản mới';

  @override
  String get accountsEdit => 'Sửa tài khoản';

  @override
  String get accountsTotal => 'Tất cả tài khoản cộng lại';

  @override
  String get accountsBalance => 'Số dư';

  @override
  String get accountsEmptyTitle => 'Tiền của bạn ở đâu';

  @override
  String get accountsEmptyMessage =>
      'Thêm tài khoản ngân hàng, thẻ và tiền mặt để biết trong đó có bao nhiêu.';

  @override
  String get accountsNameHint => 'Ví dụ Tài khoản chính';

  @override
  String get accountsOpening => 'Số tiền lúc đầu';

  @override
  String get accountsOpeningDetail => 'Trước khoản đầu tiên bạn thêm vào Vaelo.';

  @override
  String get accountsHas => 'Tiền';

  @override
  String get accountsOwes => 'Nợ';

  @override
  String get accountsGone => 'Tài khoản đã xóa';

  @override
  String get accountsNoMoves => 'Tiền ra khỏi hoặc vào tài khoản này sẽ hiện ở đây.';

  @override
  String get accountsDeleteTitle => 'Xóa tài khoản này?';

  @override
  String get accountsDeleteMessage => 'Các khoản vẫn còn nhưng không thuộc tài khoản nào nữa.';

  @override
  String get transfersTitle => 'Chuyển khoản';

  @override
  String get transferNew => 'Chuyển tiền';

  @override
  String get transferEdit => 'Sửa chuyển khoản';

  @override
  String get transferFrom => 'Từ';

  @override
  String get transferTo => 'Đến';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return 'Từ $name';
  }

  @override
  String transferToName(String name) {
    return 'Đến $name';
  }

  @override
  String get transferSame => 'Chọn hai tài khoản khác nhau';

  @override
  String get transferNote => 'Chuyển khoản không tính là khoản thu hay khoản chi.';

  @override
  String get transferDeleteTitle => 'Xóa chuyển khoản này?';

  @override
  String get statementTitle => 'Sao kê ngân hàng';

  @override
  String get statementImport => 'Nhập sao kê ngân hàng';

  @override
  String get statementImportDetail =>
      'Thêm các khoản thanh toán từ tệp của ngân hàng: CSV, OFX, QIF, CAMT hoặc MT940';

  @override
  String get statementEmpty =>
      'Không tìm thấy khoản thanh toán nào. Hãy chọn tệp CSV, OFX, QIF, CAMT hoặc MT940 của ngân hàng.';

  @override
  String get statementNothing => 'Không có khoản nào với các cột này';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count khoản mới',
      zero: 'Không có khoản mới',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count khoản đã có trong Vaelo và sẽ được bỏ qua.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã thêm $count khoản',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Các cột trong tệp';

  @override
  String statementColumn(String number) {
    return 'Cột $number';
  }

  @override
  String get statementOrder => 'Thứ tự trong ngày tháng';

  @override
  String get statementDayFirst => 'Ngày rồi đến tháng';

  @override
  String get statementMonthFirst => 'Tháng rồi đến ngày';

  @override
  String get statementIncome => 'Cột riêng cho khoản thu';

  @override
  String get statementPlus => 'Số tiền không có dấu trừ';

  @override
  String get subsTitle => 'Gói đăng ký';

  @override
  String get subsNew => 'Gói mới';

  @override
  String get subsEdit => 'Sửa gói đăng ký';

  @override
  String get subsPerMonth => 'Mỗi tháng';

  @override
  String get subsPerYear => 'Mỗi năm';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gói đang dùng',
      zero: 'Không có gói nào đang dùng',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Tiếp theo: $name, $day';
  }

  @override
  String get subsUpcoming => 'Sắp tới';

  @override
  String get subsPaused => 'Tạm dừng';

  @override
  String get subsOver => 'Đã kết thúc';

  @override
  String subsInstalment(String number, String total) {
    return '$number trên $total';
  }

  @override
  String get subsEmptyTitle => 'Chưa có gì cần gia hạn';

  @override
  String get subsEmptyMessage =>
      'Thêm những gì bạn trả định kỳ. Mỗi lần gia hạn được ghi thành một khoản chi vào đúng ngày.';

  @override
  String get subsFieldName => 'Tên';

  @override
  String get subsFieldNameHint => 'Ví dụ: Nghe nhạc trực tuyến';

  @override
  String get subsFieldCycle => 'Kỳ thanh toán';

  @override
  String get subsWeekly => 'Hằng tuần';

  @override
  String get subsMonthly => 'Hằng tháng';

  @override
  String get subsQuarterly => 'Hằng quý';

  @override
  String get subsYearly => 'Hằng năm';

  @override
  String get subsPerWeekShort => '/ tuần';

  @override
  String get subsPerMonthShort => '/ tháng';

  @override
  String get subsPerQuarterShort => '/ quý';

  @override
  String get subsPerYearShort => '/ năm';

  @override
  String get subsFieldStart => 'Lần trả đầu tiên';

  @override
  String get subsFieldStartDetail => 'Gia hạn trước hôm nay không được ghi';

  @override
  String get subsFieldNote => 'Ghi chú';

  @override
  String get subsFieldNoteHint => 'Gói, tài khoản hoặc cách hủy';

  @override
  String get subsReminderDay => 'Đúng ngày đó';

  @override
  String get subsPause => 'Tạm dừng';

  @override
  String get subsResume => 'Tiếp tục';

  @override
  String get subsPausedToast => 'Đã tạm dừng. Không gia hạn cho đến khi bạn tiếp tục.';

  @override
  String get subsResumedToast => 'Đã tiếp tục';

  @override
  String get subsDeleteTitle => 'Xóa gói đăng ký này?';

  @override
  String get subsDeleteMessage => 'Các khoản đã ghi vẫn ở trong lịch sử.';

  @override
  String subsRenews(String day) {
    return 'Gia hạn: $day';
  }

  @override
  String get subsBookedOnce => 'Gia hạn tự được thêm vào khoản chi, đúng một lần.';

  @override
  String get subsIncome => 'Khoản thu đều đặn';

  @override
  String get subsIncomeNew => 'Khoản thu đều đặn mới';

  @override
  String get subsIncomeEdit => 'Sửa khoản thu đều đặn';

  @override
  String subsIncomeNext(String day) {
    return 'Lần nhận tiếp theo: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Xóa khoản thu đều đặn này?';

  @override
  String get calendarTitle => 'Lịch';

  @override
  String get calendarMonth => 'Tháng';

  @override
  String get calendarWeek => 'Tuần';

  @override
  String get calendarDay => 'Ngày';

  @override
  String get calendarPreviousDay => 'Ngày trước';

  @override
  String get calendarNextDay => 'Ngày sau';

  @override
  String get calendarNewEvent => 'Sự kiện mới';

  @override
  String get calendarEditEvent => 'Sửa sự kiện';

  @override
  String get calendarToday => 'Về hôm nay';

  @override
  String get calendarEvents => 'Sự kiện';

  @override
  String get calendarFilterTasks => 'Việc';

  @override
  String get calendarFilterHabits => 'Thói quen';

  @override
  String get calendarFilterGoals => 'Mục tiêu';

  @override
  String get calendarFilterMoney => 'Gia hạn';

  @override
  String get calendarNothing => 'Chưa có kế hoạch';

  @override
  String get calendarNothingMessage => 'Một ngày trống. Hãy tận hưởng hoặc lấp đầy.';

  @override
  String get calendarUpcoming => 'Sự kiện sắp tới';

  @override
  String get calendarNoUpcoming => 'Không có sự kiện nào trong 60 ngày tới.';

  @override
  String get calendarFieldTitle => 'Tiêu đề';

  @override
  String get calendarFieldTitleHint => 'Có chuyện gì?';

  @override
  String get calendarFieldAllDay => 'Cả ngày';

  @override
  String get calendarFieldStarts => 'Bắt đầu';

  @override
  String get calendarFieldEnds => 'Kết thúc';

  @override
  String get calendarFieldLocation => 'Địa điểm';

  @override
  String get calendarFieldLocationHint => 'Ở đâu?';

  @override
  String get calendarFieldNotes => 'Ghi chú';

  @override
  String get calendarFieldNotesHint => 'Điều cần nhớ';

  @override
  String get calendarEndInvalid => 'Giờ kết thúc sớm hơn giờ bắt đầu';

  @override
  String get calendarDeleteTitle => 'Xóa sự kiện này?';

  @override
  String get calendarDeleteMessage => 'Sự kiện và lời nhắc của nó sẽ bị gỡ.';

  @override
  String get calendarGoalDue => 'Ngày đích của mục tiêu';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Cột mốc của $goal';
  }

  @override
  String get calendarHabitDone => 'Đã làm';

  @override
  String get calendarRenewal => 'Gia hạn gói đăng ký';

  @override
  String get calendarPreviousWeek => 'Tuần trước';

  @override
  String get calendarNextWeek => 'Tuần sau';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục',
      zero: 'chưa có kế hoạch',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'đến $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Chỉ $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day trở đi';
  }

  @override
  String get calendarDeleteAll => 'Mọi ngày';

  @override
  String get calendarFieldUntil => 'Lặp lại đến';

  @override
  String get calendarSaveTitle => 'Bạn muốn đổi gì?';

  @override
  String get focusTitle => 'Tập trung';

  @override
  String get focusToday => 'Tập trung hôm nay';

  @override
  String focusGoalOf(String goal) {
    return 'mục tiêu $goal';
  }

  @override
  String get focusStart => 'Bắt đầu';

  @override
  String get focusPhaseFocus => 'Tập trung';

  @override
  String get focusPhaseShortBreak => 'Nghỉ ngắn';

  @override
  String get focusPhaseLongBreak => 'Nghỉ dài';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Vòng $round trên $rounds';
  }

  @override
  String get focusPause => 'Tạm dừng';

  @override
  String get focusResume => 'Tiếp tục';

  @override
  String get focusFinish => 'Kết thúc ngay';

  @override
  String get focusSkipBreak => 'Bỏ qua nghỉ';

  @override
  String get focusFinishTitle => 'Kết thúc phiên này?';

  @override
  String focusFinishMessage(String minutes) {
    return 'Thời gian tập trung đến giờ vẫn được giữ: $minutes.';
  }

  @override
  String get focusFinishShortMessage => 'Chưa đến một phút nên không có gì được ghi.';

  @override
  String get focusPausedState => 'Đang tạm dừng';

  @override
  String get focusReturn => 'Mở phiên';

  @override
  String focusEndsAt(String time) {
    return 'Kết thúc lúc $time';
  }

  @override
  String focusSince(String time) {
    return 'Từ $time';
  }

  @override
  String get focusPlanTitle => 'Nhịp điệu';

  @override
  String get focusPlanEdit => 'Chỉnh nhịp điệu';

  @override
  String get focusFieldLength => 'Tập trung';

  @override
  String get focusFieldShortBreak => 'Nghỉ ngắn';

  @override
  String get focusFieldLongBreak => 'Nghỉ dài';

  @override
  String get focusFieldRounds => 'Số vòng trước khi nghỉ dài';

  @override
  String get focusFieldGoal => 'Mục tiêu mỗi ngày';

  @override
  String get focusOpenEnded => 'Đồng hồ bấm giờ';

  @override
  String get focusOpenEndedDetail => 'Đếm lên cho đến khi bạn xong';

  @override
  String get focusPresets => 'Nhịp của bạn';

  @override
  String get focusPresetName => 'Lưu nhịp này với tên…';

  @override
  String get focusAutoStart => 'Tự động tiếp tục';

  @override
  String get focusAutoStartDetail =>
      'Các vòng và giờ nghỉ nối tiếp nhau mà không cần chạm khi Vaelo đang mở';

  @override
  String get focusKeepAwake => 'Giữ màn hình sáng';

  @override
  String get focusKeepAwakeDetail => 'Khi đồng hồ đang hiện trên màn hình';

  @override
  String get focusTask => 'Đang làm';

  @override
  String get focusTaskNone => 'Không có gì cụ thể';

  @override
  String get focusTaskPick => 'Bạn sẽ làm việc gì?';

  @override
  String get focusDoneTitle => 'Tốt lắm';

  @override
  String focusDoneMessage(String time) {
    return '$time trọn vẹn chú tâm.';
  }

  @override
  String get focusBreakDoneTitle => 'Đỡ mệt chưa?';

  @override
  String get focusBreakDoneMessage => 'Hết giờ nghỉ. Bắt đầu khi bạn sẵn sàng.';

  @override
  String get focusStartShortBreak => 'Bắt đầu nghỉ ngắn';

  @override
  String get focusStartLongBreak => 'Bắt đầu nghỉ dài';

  @override
  String get focusStartNext => 'Bắt đầu vòng tiếp theo';

  @override
  String get focusLeave => 'Tạm đủ rồi';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Tuần này';

  @override
  String get focusGoalLine => 'Mục tiêu';

  @override
  String get focusHistory => 'Lịch sử phiên';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phiên',
      zero: 'Không có phiên nào',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Thêm phiên';

  @override
  String get focusSessionEdit => 'Sửa phiên';

  @override
  String get focusSessionLength => 'Thời gian tập trung';

  @override
  String get focusSessionAhead => 'Phiên này sẽ kết thúc trong tương lai';

  @override
  String get focusAverage => 'Trung bình mỗi ngày hoạt động';

  @override
  String get focusBestDay => 'Ngày tốt nhất';

  @override
  String get focusSessionFull => 'Trọn vẹn';

  @override
  String get focusSessionPart => 'Kết thúc sớm';

  @override
  String get focusDeleteTitle => 'Xóa phiên này?';

  @override
  String get focusDeleteMessage => 'Thời gian và XP của phiên sẽ bị gỡ.';

  @override
  String get focusEmptyTitle => 'Khoảng trống để nghĩ';

  @override
  String get focusEmptyMessage => 'Chọn một việc, bật đồng hồ và để những việc khác chờ.';

  @override
  String get focusExactTitle => 'Để đồng hồ reo đúng giờ';

  @override
  String get focusExactMessage =>
      'Android có thể báo kết thúc trễ nếu Vaelo không được phép đặt báo thức chính xác.';

  @override
  String get focusExactAllow => 'Cho phép';

  @override
  String get focusMinimize => 'Thu nhỏ';

  @override
  String get journalTitle => 'Nhật ký';

  @override
  String get journalToday => 'Hôm nay thế nào?';

  @override
  String get journalWrite => 'Viết nhật ký hôm nay';

  @override
  String get journalContinue => 'Viết tiếp nhật ký hôm nay';

  @override
  String get journalSearch => 'Tìm trong nhật ký';

  @override
  String get journalMoodQuestion => 'Bạn thấy thế nào?';

  @override
  String get journalMoodRough => 'Tệ';

  @override
  String get journalMoodLow => 'Buồn';

  @override
  String get journalMoodSteady => 'Ổn';

  @override
  String get journalMoodGood => 'Vui';

  @override
  String get journalMoodRadiant => 'Rạng rỡ';

  @override
  String get journalHighlight => 'Khoảnh khắc đẹp nhất trong ngày';

  @override
  String get journalHighlightHint => 'Điều nhỏ cũng đáng kể';

  @override
  String get journalRating => 'Nhìn chung hôm nay ra sao?';

  @override
  String journalRatingValue(String rating) {
    return '$rating trên 10';
  }

  @override
  String get journalQuestions => 'Ba câu hỏi';

  @override
  String get journalOwnQuestions => 'Câu hỏi của riêng bạn';

  @override
  String get journalOwnIntro => 'Nhật ký hỏi những câu này mỗi ngày.';

  @override
  String get journalQuestionNew => 'Câu hỏi mới';

  @override
  String get journalQuestionEdit => 'Sửa câu hỏi';

  @override
  String get journalQuestionHint => 'Ví dụ: Điều gì đã làm mình cười?';

  @override
  String get journalQuestionDrop => 'Ngừng hỏi';

  @override
  String get journalQuestionsAside => 'Không còn hỏi nữa';

  @override
  String get journalQuestionAgain => 'Hỏi lại';

  @override
  String get journalVaeloQuestions => 'Câu hỏi từ Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Ba câu mỗi ngày, luôn khác nhau';

  @override
  String get journalAnswerHint => 'Câu trả lời của bạn';

  @override
  String get journalReflection => 'Còn điều gì trong lòng không?';

  @override
  String get journalReflectionHint => 'Cứ viết thoải mái. Mọi thứ ở lại trên thiết bị của bạn.';

  @override
  String get journalPromptGrateful => 'Hôm nay bạn biết ơn điều gì?';

  @override
  String get journalPromptLearned => 'Hôm nay bạn học được gì?';

  @override
  String get journalPromptProud => 'Hôm nay bạn tự hào về điều gì?';

  @override
  String get journalPromptChallenge => 'Điều gì khó khăn, và bạn đã xử lý ra sao?';

  @override
  String get journalPromptEnergy => 'Điều gì cho bạn năng lượng, điều gì lấy đi?';

  @override
  String get journalPromptKindness => 'Ai đã tử tế với bạn, hay bạn đã giúp ai?';

  @override
  String get journalPromptDifferently => 'Bạn sẽ làm khác đi điều gì?';

  @override
  String get journalPromptLookingForward => 'Bạn đang mong chờ điều gì?';

  @override
  String get journalPromptLetGo => 'Tối nay bạn có thể buông bỏ điều gì?';

  @override
  String get journalEmptyTitle => 'Câu chuyện của bạn bắt đầu ở đây';

  @override
  String get journalEmptyMessage =>
      'Vài dòng chân thật mỗi ngày. Được mã hóa và chỉ có trên thiết bị này.';

  @override
  String get journalEntries => 'Trang nhật ký';

  @override
  String get journalMonthEmpty => 'Tháng này chưa có trang nào.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days ngày liên tiếp',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Xóa trang này?';

  @override
  String get journalNoWords => 'Chỉ có tâm trạng';

  @override
  String get journalPrivate => 'Riêng tư. Không bao giờ rời thiết bị này.';

  @override
  String get journalFuture => 'Ngày này chưa đến.';

  @override
  String get reviewTitle => 'Nhìn lại tuần';

  @override
  String get reviewScore => 'Điểm của tuần';

  @override
  String reviewScoreUp(String points) {
    return 'Tăng $points điểm so với tuần trước đó';
  }

  @override
  String reviewScoreDown(String points) {
    return 'Giảm $points điểm so với tuần trước đó';
  }

  @override
  String get reviewScoreSame => 'Bằng tuần trước đó';

  @override
  String get reviewScoreNone =>
      'Chưa đủ dữ liệu. Điểm sẽ hiện khi bạn lên kế hoạch, ghi lại hoặc tập trung.';

  @override
  String get reviewCompleted => 'Đã xong';

  @override
  String get reviewPostponed => 'Đã dời';

  @override
  String get reviewHabitRate => 'Giữ thói quen';

  @override
  String get reviewFocusTime => 'Giờ tập trung';

  @override
  String get reviewCompletedTasks => 'Những việc bạn đã làm xong';

  @override
  String get reviewPostponedTasks => 'Những việc đã dời lại';

  @override
  String get reviewNoCompleted => 'Tuần này chưa xong việc nào.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'và $count mục nữa',
    );
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Thói quen';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done trên $expected';
  }

  @override
  String get reviewGoals => 'Mục tiêu có tiến triển';

  @override
  String reviewGoalChange(String before, String after) {
    return '$before lên $after';
  }

  @override
  String get reviewNoGoals => 'Tuần này chưa mục tiêu nào tiến triển.';

  @override
  String get reviewMoney => 'Tiền';

  @override
  String get reviewMoneyNet => 'Còn lại';

  @override
  String get reviewMood => 'Tâm trạng trung bình';

  @override
  String get reviewNotes => 'Ghi chú của bạn';

  @override
  String get reviewWins => 'Điều gì đã suôn sẻ?';

  @override
  String get reviewWinsHint => 'Thành công lớn và nhỏ';

  @override
  String get reviewLessons => 'Bạn mang theo điều gì?';

  @override
  String get reviewLessonsHint => 'Điều nên giữ, nên đổi hoặc nên dừng';

  @override
  String get reviewIntentions => 'Dự định tuần này';

  @override
  String get reviewNextIntentions => 'Đặt cho tuần sau';

  @override
  String get reviewIntentionHint => 'Một điều quan trọng';

  @override
  String get reviewIntentionRemove => 'Xóa dự định';

  @override
  String get reviewIntention => 'Dự định';

  @override
  String get reviewNoIntentions => 'Chưa đặt gì cho tuần này.';

  @override
  String get achTitle => 'Thành tựu';

  @override
  String achLevel(String level) {
    return 'Cấp $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return 'Còn $xp XP đến cấp $level';
  }

  @override
  String get achBadges => 'Huy hiệu';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked trên $total';
  }

  @override
  String get achGroupTasks => 'Làm xong việc';

  @override
  String get achGroupHabits => 'Thói quen';

  @override
  String get achGroupFocus => 'Tập trung';

  @override
  String get achGroupGoals => 'Mục tiêu';

  @override
  String get achGroupReflection => 'Suy ngẫm';

  @override
  String get achGroupConsistency => 'Bền bỉ';

  @override
  String achProgress(String value, String target) {
    return '$value trên $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Nhận: $day';
  }

  @override
  String get achLocked => 'Chưa nhận được';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Thế giới màu';

  @override
  String get achRewardsMessage => 'Lên cấp sẽ mở màu mới cho toàn bộ ứng dụng.';

  @override
  String achRewardLocked(String level) {
    return 'Mở ở cấp $level';
  }

  @override
  String get achRewardApplied => 'Đang dùng';

  @override
  String get achHistory => 'Lịch sử XP';

  @override
  String get achHistoryEmpty => 'XP hiện ở đây ngay khi bạn làm xong điều gì đó.';

  @override
  String get achXpWeek => 'XP trong 7 ngày qua';

  @override
  String get achSourceTask => 'Xong việc';

  @override
  String get achSourceHabit => 'Giữ thói quen';

  @override
  String get achSourceFocus => 'Phiên tập trung';

  @override
  String get achSourceGoal => 'Đạt mục tiêu';

  @override
  String get achSourceMilestone => 'Đạt cột mốc';

  @override
  String get achSourceJournal => 'Trang nhật ký';

  @override
  String get achSourceReview => 'Nhìn lại tuần';

  @override
  String get achSourceAchievement => 'Nhận huy hiệu';

  @override
  String get achUnlockedTitle => 'Nhận huy hiệu';

  @override
  String achLevelUpTitle(String level) {
    return 'Cấp $level';
  }

  @override
  String get achLevelUpMessage => 'Sự bền bỉ của bạn đang lộ rõ.';

  @override
  String achLevelUpReward(String name) {
    return '$name đã có trong Thế giới màu.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nhận $count huy hiệu',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Bạn đã rất chăm chỉ. Xem tất cả trong Thành tựu.';

  @override
  String get achContinue => 'Tiếp tục';

  @override
  String get achView => 'Xem tất cả';

  @override
  String get auraDawn => 'Bình minh';

  @override
  String get auraTide => 'Thủy triều';

  @override
  String get auraPolar => 'Địa cực';

  @override
  String get auraRosewood => 'Gỗ hồng';

  @override
  String get auraMeadow => 'Đồng cỏ';

  @override
  String get auraTwilight => 'Chạng vạng';

  @override
  String get auraSolar => 'Mặt trời';

  @override
  String get badgeFirstStep => 'Bước đầu tiên';

  @override
  String get badgeFirstStepInfo => 'Hoàn thành việc đầu tiên';

  @override
  String get badgeSteadyHands => 'Vững tay';

  @override
  String get badgeSteadyHandsInfo => 'Hoàn thành 25 việc';

  @override
  String get badgeCentury => 'Tròn trăm';

  @override
  String get badgeCenturyInfo => 'Hoàn thành 100 việc';

  @override
  String get badgeUnstoppable => 'Không gì cản nổi';

  @override
  String get badgeUnstoppableInfo => 'Hoàn thành 500 việc';

  @override
  String get badgeEyeOnTheBall => 'Đúng trọng tâm';

  @override
  String get badgeEyeOnTheBallInfo => 'Hoàn thành 20 việc ưu tiên cao';

  @override
  String get badgeThreeInARow => 'Ba ngày liền';

  @override
  String get badgeThreeInARowInfo => 'Hoàn thành việc 3 ngày liên tiếp';

  @override
  String get badgeWeekOfWins => 'Tuần thắng lợi';

  @override
  String get badgeWeekOfWinsInfo => 'Hoàn thành việc 7 ngày liên tiếp';

  @override
  String get badgeMonthOfWins => 'Tháng thắng lợi';

  @override
  String get badgeMonthOfWinsInfo => 'Hoàn thành việc 30 ngày liên tiếp';

  @override
  String get badgeSeedPlanted => 'Gieo hạt';

  @override
  String get badgeSeedPlantedInfo => 'Đánh dấu một thói quen lần đầu tiên';

  @override
  String get badgeWeekStreak => 'Nhịp điệu';

  @override
  String get badgeWeekStreakInfo => 'Đạt chuỗi thói quen 7';

  @override
  String get badgeTakingRoot => 'Bén rễ';

  @override
  String get badgeTakingRootInfo => 'Đạt chuỗi thói quen 21';

  @override
  String get badgeSecondNature => 'Bản tính thứ hai';

  @override
  String get badgeSecondNatureInfo => 'Đạt chuỗi thói quen 66';

  @override
  String get badgeHundredCheckIns => 'Một trăm lần';

  @override
  String get badgeHundredCheckInsInfo => 'Đánh dấu thói quen 100 lần';

  @override
  String get badgeDeepBreath => 'Hít thở sâu';

  @override
  String get badgeDeepBreathInfo => 'Hoàn thành phiên tập trung đầu tiên';

  @override
  String get badgeInTheZone => 'Nhập tâm';

  @override
  String get badgeInTheZoneInfo => 'Tập trung 2 giờ trong một ngày';

  @override
  String get badgeTenHours => 'Mười giờ lắng sâu';

  @override
  String get badgeTenHoursInfo => 'Tập trung tổng cộng 10 giờ';

  @override
  String get badgeFiftyHours => 'Bậc thầy tĩnh lặng';

  @override
  String get badgeFiftyHoursInfo => 'Tập trung tổng cộng 50 giờ';

  @override
  String get badgeFirstMilestone => 'Có trên bản đồ';

  @override
  String get badgeFirstMilestoneInfo => 'Đạt cột mốc đầu tiên';

  @override
  String get badgeSummit => 'Đỉnh núi';

  @override
  String get badgeSummitInfo => 'Đạt một mục tiêu';

  @override
  String get badgeMountainRange => 'Dãy núi';

  @override
  String get badgeMountainRangeInfo => 'Đạt 5 mục tiêu';

  @override
  String get badgeDearDiary => 'Nhật ký thân mến';

  @override
  String get badgeDearDiaryInfo => 'Viết trang nhật ký đầu tiên';

  @override
  String get badgeHonestWeek => 'Tuần chân thật';

  @override
  String get badgeHonestWeekInfo => 'Viết nhật ký 7 ngày liên tiếp';

  @override
  String get badgePenInHand => 'Bút trong tay';

  @override
  String get badgePenInHandInfo => 'Viết 25 ghi chú';

  @override
  String get badgeLookingBack => 'Ngoảnh lại';

  @override
  String get badgeLookingBackInfo => 'Viết bài nhìn lại tuần đầu tiên';

  @override
  String get badgeFourSundays => 'Bốn Chủ nhật';

  @override
  String get badgeFourSundaysInfo => 'Viết 4 bài nhìn lại tuần';

  @override
  String get badgeLevelFive => 'Đang lên';

  @override
  String get badgeLevelFiveInfo => 'Đạt cấp 5';

  @override
  String get badgeLevelTen => 'Giữa trưa';

  @override
  String get badgeLevelTenInfo => 'Đạt cấp 10';

  @override
  String get badgeSaveTheDate => 'Đã ghi ngày';

  @override
  String get badgeSaveTheDateInfo => 'Thêm sự kiện đầu tiên vào lịch';

  @override
  String get badgeWellPlanned => 'Kế hoạch chu đáo';

  @override
  String get badgeWellPlannedInfo => 'Thêm 25 sự kiện vào lịch';

  @override
  String get badgeEveryCoin => 'Từng đồng đều đáng giá';

  @override
  String get badgeEveryCoinInfo => 'Ghi khoản thu hoặc chi đầu tiên';

  @override
  String get badgeClearView => 'Nhìn rõ';

  @override
  String get badgeClearViewInfo => 'Ghi thu hoặc chi trong 30 ngày khác nhau';

  @override
  String get badgeInThePlus => 'Có dư';

  @override
  String get badgeInThePlusInfo => 'Kết thúc một tháng thu nhiều hơn chi';

  @override
  String get timelineTitle => 'Dòng thời gian';

  @override
  String get timelineTasks => 'Việc';

  @override
  String get timelineHabits => 'Thói quen';

  @override
  String get timelineGoals => 'Mục tiêu';

  @override
  String get timelineFocus => 'Tập trung';

  @override
  String get timelineJournal => 'Nhật ký';

  @override
  String get timelineNotes => 'Ghi chú';

  @override
  String get timelineMoney => 'Tiền';

  @override
  String get timelineBadges => 'Huy hiệu';

  @override
  String get timelineTaskDone => 'Hoàn thành một việc';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: 'Đạt chuỗi $days');
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Đạt một cột mốc';

  @override
  String get timelineGoal => 'Đạt một mục tiêu';

  @override
  String timelineFocused(String time) {
    return 'Tập trung $time';
  }

  @override
  String get timelineJournalWritten => 'Viết nhật ký';

  @override
  String get timelineNoteWritten => 'Viết một ghi chú';

  @override
  String get timelineEvent => 'Sự kiện';

  @override
  String get timelineReview => 'Nhìn lại một tuần';

  @override
  String timelineMoneyIn(String amount) {
    return 'Nhận $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Chi $amount';
  }

  @override
  String get timelineBadge => 'Nhận một huy hiệu';

  @override
  String get timelineEmptyTitle => 'Dòng thời gian bắt đầu từ hôm nay';

  @override
  String get timelineEmptyMessage => 'Việc đã xong, chuỗi ngày, ghi chú và cột mốc tụ về đây.';

  @override
  String get timelineAllTime => 'Toàn bộ';

  @override
  String get statsTitle => 'Thống kê';

  @override
  String get statsDay => 'Ngày';

  @override
  String get statsWeek => 'Tuần';

  @override
  String get statsMonth => 'Tháng';

  @override
  String get statsYear => 'Năm';

  @override
  String statsYearTitle(String year) {
    return 'Năm $year của bạn';
  }

  @override
  String get statsYearBest => 'Tháng tốt nhất';

  @override
  String get statsYearHabit => 'Thói quen bền nhất';

  @override
  String get statsScore => 'Điểm năng suất';

  @override
  String get statsScoreInfo => 'Cách tính điểm';

  @override
  String get statsScoreExplain =>
      'Điểm được tính từ việc đã xong (40), thói quen giữ được (30), tập trung so với mục tiêu (20) và ngày viết nhật ký (10). Phần bạn không dùng sẽ không tính, nên không bao giờ kéo điểm xuống.';

  @override
  String get statsNoData => 'Không có gì được ghi trong kỳ này';

  @override
  String get statsNoDataMessage =>
      'Lên một việc, đánh dấu một thói quen hoặc tập trung một lúc.';

  @override
  String get statsGrowth => 'Phát triển theo thời gian';

  @override
  String get statsTasks => 'Việc';

  @override
  String get statsTaskRate => 'Tỷ lệ hoàn thành';

  @override
  String get statsTasksDone => 'Số việc xong mỗi ngày';

  @override
  String get statsTasksDoneMonth => 'Số việc xong mỗi tháng';

  @override
  String statsDoneOf(String done, String total) {
    return 'Đã xong $done trên $total';
  }

  @override
  String get statsHabits => 'Thói quen';

  @override
  String get statsHabitRate => 'Tỷ lệ thành công';

  @override
  String statsHabitDone(String done, String expected) {
    return 'Giữ $done trên $expected';
  }

  @override
  String get statsFocus => 'Tập trung';

  @override
  String get statsFocusPerDay => 'Tập trung mỗi ngày';

  @override
  String get statsFocusPerMonth => 'Tập trung mỗi tháng';

  @override
  String get statsGoals => 'Tiến độ mục tiêu';

  @override
  String get statsMoney => 'Tiền';

  @override
  String get statsMoneyPerDay => 'Chi mỗi ngày';

  @override
  String get statsMood => 'Tâm trạng';

  @override
  String get statsPrevious => 'Kỳ trước';

  @override
  String get statsNext => 'Kỳ sau';

  @override
  String statsPoints(String points) {
    return '$points điểm';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points so với kỳ trước';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points so với kỳ trước';
  }

  @override
  String get statsVersusSame => 'Không đổi so với kỳ trước';

  @override
  String get dashMorning => 'Chào buổi sáng';

  @override
  String get dashAfternoon => 'Chào buổi chiều';

  @override
  String get dashEvening => 'Chào buổi tối';

  @override
  String get dashNight => 'Đêm an lành';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'của hôm nay đã xong';

  @override
  String get dashNothingPlanned => 'Chưa có kế hoạch';

  @override
  String get dashClear => 'Hôm nay đã xong hết';

  @override
  String get dashArcLabel => 'Tiến độ hôm nay';

  @override
  String get dashAgenda => 'Tiếp theo';

  @override
  String get dashAgendaEmpty => 'Ngày của bạn đang trống. Hãy thêm điều quan trọng nhất.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count việc ưu tiên',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Sắp tới';

  @override
  String get dashOverdue => 'Quá hạn';

  @override
  String get dashOverdueMove => 'Chuyển tất cả sang hôm nay';

  @override
  String get dashOverdueMoved => 'Đã chuyển sang hôm nay';

  @override
  String get dashHabits => 'Thói quen';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done trên $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hôm qua lỡ $count thói quen',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Bắt đầu với một thói quen nhỏ.';

  @override
  String get dashGoals => 'Mục tiêu';

  @override
  String get dashGoalsEmpty => 'Bạn muốn đạt được điều gì?';

  @override
  String get dashFocus => 'Tập trung hôm nay';

  @override
  String get dashFocusStart => 'Bắt đầu';

  @override
  String get dashMoney => 'Tiền tháng này';

  @override
  String dashMoneySpent(String month) {
    return 'đã chi trong $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Ghi khoản chi đầu tiên của $month.';
  }

  @override
  String get dashMood => 'Bạn thế nào?';

  @override
  String get dashReviewReady => 'Bài nhìn lại tuần đã sẵn sàng';

  @override
  String get dashReviewReadyMessage => 'Xem tuần qua ra sao và chuẩn bị cho tuần tới.';

  @override
  String get dashIntentions => 'Dự định tuần này';

  @override
  String get dashIntentionsEmpty => 'Chọn điều quan trọng trong tuần này.';

  @override
  String get dashSpark => 'Một suy nghĩ cho hôm nay';

  @override
  String get dashMemories => 'Ngày này trước đây';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tháng trước',
      one: '1 tháng trước',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count năm trước',
      one: '1 năm trước',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Tùy chỉnh Hôm nay';

  @override
  String get dashCustomizeMessage => 'Kéo để sắp xếp. Tắt những gì bạn không cần.';

  @override
  String get dashQuickTask => 'Việc';

  @override
  String get dashQuickHabit => 'Thói quen';

  @override
  String get dashQuickGoal => 'Mục tiêu';

  @override
  String get dashQuickNote => 'Ghi chú';

  @override
  String get dashQuickExpense => 'Khoản chi';

  @override
  String get dashQuickIncome => 'Khoản thu';

  @override
  String get dashQuickEvent => 'Sự kiện';

  @override
  String get dashQuickFocus => 'Tập trung';

  @override
  String get dashQuickJournal => 'Nhật ký';

  @override
  String get dashCreateTitle => 'Bạn đang nghĩ gì?';

  @override
  String get shareTitle => 'Bạn muốn biến nó thành gì?';

  @override
  String get shareUnknown => 'Vaelo không mở được tệp này.';

  @override
  String get spark1 => 'Một việc làm xong hơn năm việc mới bắt đầu.';

  @override
  String get spark2 => 'Những bước nhỏ mỗi ngày sẽ thành quãng đường dài.';

  @override
  String get spark3 => 'Hãy bắt đầu trước khi thấy sẵn sàng.';

  @override
  String get spark4 => 'Nghỉ ngơi là một phần của công việc, không phải trốn khỏi nó.';

  @override
  String get spark5 => 'Làm việc khó khi ngày còn sớm.';

  @override
  String get spark6 => 'Điều bạn lặp lại chính là con người bạn sẽ thành.';

  @override
  String get spark7 => 'Chừa một chút chỗ trong ngày cho may mắn.';

  @override
  String get spark8 => 'Tiến bộ thích có bạn. Ghép thói quen với điều bạn vốn đã làm.';

  @override
  String get spark9 => 'Một kế hoạch rõ ràng cũng là một kiểu bình yên.';

  @override
  String get spark10 => 'Bạn không cần làm hết. Chỉ cần làm việc tiếp theo.';

  @override
  String get spark11 => 'Sự chú tâm là món quà hiếm nhất. Hãy dành nó cho một việc.';

  @override
  String get spark12 => 'Hôm qua là bài học, không phải bản án.';

  @override
  String get spark13 => 'Hãy làm cho nó dễ bắt đầu và khó bỏ qua.';

  @override
  String get spark14 => 'Nói không một lần là nói có với điều tốt hơn.';

  @override
  String get spark15 => 'Chậm thì êm, mà êm thì sẽ tới.';

  @override
  String get spark16 =>
      'Hãy trân trọng những ngày bình thường. Chúng nâng đỡ những ngày còn lại.';

  @override
  String get spark17 => 'Nếu chỉ mất hai phút, hãy dành hai phút đó ngay bây giờ.';

  @override
  String get spark18 => 'Mặt trời mọc trong lặng lẽ. Việc tốt cũng vậy.';

  @override
  String get spark19 => 'Khép lại ngày hôm nay và để nó trôi qua.';

  @override
  String get spark20 => 'Sự tò mò đưa bạn đi xa hơn áp lực.';

  @override
  String get spark21 => 'Viết ra, và tâm trí bạn có thể buông nó xuống.';

  @override
  String get hubTitle => 'Không gian';

  @override
  String get hubPlan => 'Lên kế hoạch';

  @override
  String get hubReflect => 'Suy ngẫm';

  @override
  String get hubGrow => 'Phát triển';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sự kiện hôm nay',
      zero: 'Hôm nay không có sự kiện',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục tiêu đang theo',
      zero: 'Chưa có mục tiêu nào',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ghi chú',
      zero: 'Chưa có ghi chú',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return 'Đã chi $amount tháng này';
  }

  @override
  String hubFocus(String time) {
    return '$time hôm nay';
  }

  @override
  String get hubFocusRunning => 'Phiên đang chạy';

  @override
  String get hubJournalToday => 'Hôm nay đã viết';

  @override
  String get hubJournalOpen => 'Hôm nay chưa viết gì';

  @override
  String hubReview(String day) {
    return 'Tuần $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Cấp $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Từ $date';
  }

  @override
  String get hubStatistics => 'Báo cáo và phát triển';

  @override
  String get hubSettings => 'Giao diện, nhắc nhở, sao lưu';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsName => 'Tên của bạn';

  @override
  String get settingsNameHint => 'Cách Vaelo chào bạn';

  @override
  String get settingsNameNone => 'Chưa đặt';

  @override
  String get settingsAppearance => 'Giao diện';

  @override
  String get settingsThemeSystem => 'Hệ thống';

  @override
  String get settingsThemeLight => 'Sáng';

  @override
  String get settingsThemeDark => 'Tối';

  @override
  String get settingsPureBlack => 'Đen tuyền';

  @override
  String get settingsPureBlackDetail => 'Tiết kiệm pin trên màn hình OLED';

  @override
  String get settingsReducedEffects => 'Giảm hiệu ứng';

  @override
  String get settingsReducedEffectsDetail =>
      'Bớt mờ và chuyển động, mượt hơn trên điện thoại cũ';

  @override
  String get settingsCelebrations => 'Chúc mừng';

  @override
  String get settingsCelebrationsDetail => 'Hiện thông báo khi có cấp mới và huy hiệu mới';

  @override
  String get settingsRegion => 'Ngôn ngữ và khu vực';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get settingsLanguageName => 'Tiếng Việt';

  @override
  String get settingsLanguageSystem => 'Theo thiết bị';

  @override
  String get settingsCurrency => 'Tiền tệ';

  @override
  String get settingsCurrencyDetail => 'Chỉ đổi ký hiệu, số tiền giữ nguyên';

  @override
  String get settingsOrganize => 'Sắp xếp';

  @override
  String get settingsNotifications => 'Thông báo';

  @override
  String get settingsNotificationsOn => 'Bật';

  @override
  String get settingsNotificationsOff => 'Tắt';

  @override
  String get settingsData => 'Dữ liệu và sao lưu';

  @override
  String get settingsAbout => 'Về Vaelo';

  @override
  String get settingsMore => 'Thêm';

  @override
  String get settingsFirstWeekday => 'Tuần bắt đầu vào';

  @override
  String get settingsDayHours => 'Ngày của tôi';

  @override
  String get settingsDayHoursDetail =>
      'Vòng cung ở Hôm nay chạy từ giờ thứ nhất đến giờ thứ hai.';

  @override
  String get settingsSwipeRight => 'Vuốt việc sang phải';

  @override
  String get settingsSwipeLeft => 'Vuốt việc sang trái';

  @override
  String get settingsDayStart => 'Ngày của tôi bắt đầu lúc';

  @override
  String get settingsDayEnd => 'Ngày của tôi kết thúc lúc';

  @override
  String get settingsLock => 'Khóa ứng dụng';

  @override
  String get settingsLockDetail => 'Mở bằng vân tay, khuôn mặt hoặc mã PIN của điện thoại';

  @override
  String get settingsLockMissing => 'Trước hết hãy đặt khóa màn hình cho điện thoại.';

  @override
  String get settingsLockAfter => 'Khóa sau';

  @override
  String get settingsHideButtons => 'Nhắc nhở không có nút';

  @override
  String get settingsHideButtonsDetail =>
      'Nếu không mở ứng dụng, không ai có thể đánh dấu xong hay hoãn điều gì.';

  @override
  String get settingsLockAtOnce => 'Ngay lập tức';

  @override
  String get settingsHide => 'Ẩn trong ứng dụng gần đây';

  @override
  String get settingsHideDetail =>
      'Ở đó sẽ hiện một thẻ trống. Trên Android 12 trở xuống, việc chụp màn hình cũng bị chặn.';

  @override
  String get settingsHideTitles => 'Ẩn tiêu đề trong nhắc nhở và tiện ích';

  @override
  String get settingsHideTitlesDetail => 'Chỉ báo rằng có việc cần làm, không nói là việc gì.';

  @override
  String get settingsPromise => 'Dữ liệu của bạn được bảo vệ thế nào';

  @override
  String get notifTitle => 'Thông báo';

  @override
  String get notifBlockedTitle => 'Thông báo đang tắt';

  @override
  String get notifBlockedMessage => 'Hiện Android không cho Vaelo gửi thông báo cho bạn.';

  @override
  String get notifAllow => 'Cho phép';

  @override
  String get notifTopics => 'Nhắc tôi về';

  @override
  String get notifTopicTasks => 'Việc';

  @override
  String get notifTopicHabits => 'Thói quen';

  @override
  String get notifTopicEvents => 'Sự kiện';

  @override
  String get notifTopicSubscriptions => 'Gia hạn gói đăng ký';

  @override
  String get notifTopicFocus => 'Phiên tập trung và nghỉ';

  @override
  String get notifTopicBudgets => 'Ngân sách sắp hết';

  @override
  String get notifTopicGoals => 'Mục tiêu và cột mốc';

  @override
  String get notifSummary => 'Tổng quan trong ngày';

  @override
  String get notifSummaryDetail => 'Những gì đã lên kế hoạch, mỗi ngày vào giờ này';

  @override
  String get notifSnooze => 'Thời gian hoãn';

  @override
  String get notifSnoozeDetail => 'Khi bạn hoãn một lời nhắc';

  @override
  String get notifAllDay => 'Giờ nhắc cho mục cả ngày';

  @override
  String get notifAllDayDetail => 'Việc và sự kiện không có giờ, cùng các lần gia hạn';

  @override
  String get notifExact => 'Đúng giờ chính xác';

  @override
  String get notifExactOn => 'Lời nhắc reo đúng từng phút';

  @override
  String get notifExactOff => 'Android có thể nhắc trễ vài phút';

  @override
  String get notifLocal =>
      'Mọi lời nhắc đều được tạo trên thiết bị này. Không có gì được gửi qua internet.';

  @override
  String get notifJournalDetail => 'Mỗi ngày, trừ khi bạn đã viết rồi';

  @override
  String get notifReviewDetail => 'Vào ngày cuối tuần';

  @override
  String get notifBackupDetail => '30 ngày sau lần gần nhất';

  @override
  String get dataTitle => 'Dữ liệu và sao lưu';

  @override
  String get dataBackup => 'Bản sao lưu';

  @override
  String get dataBackupCreate => 'Tạo bản sao lưu';

  @override
  String get dataBackupPlain => 'Nếu không có mật khẩu, ai có tệp cũng đọc được.';

  @override
  String get dataBackupSaved => 'Đã lưu bản sao lưu';

  @override
  String get dataRestore => 'Khôi phục bản sao lưu';

  @override
  String get dataRestoreDetail => 'Thay thế những gì có trên thiết bị này';

  @override
  String get dataRestoreParts => 'Bạn muốn lấy lại phần nào?';

  @override
  String get dataRestoreTitle => 'Khôi phục bản sao lưu này?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Bản sao lưu ngày $date với $rows. Mọi thứ hiện có trong Vaelo sẽ bị thay thế.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Những gì bản sao lưu ngày $date có cho các phần này sẽ thay thế nội dung hiện tại: $parts. Mọi thứ khác giữ nguyên.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count bản ghi');
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Khôi phục';

  @override
  String get dataRestored => 'Đã khôi phục bản sao lưu';

  @override
  String get dataExport => 'Xuất';

  @override
  String get dataExportDetail => 'Tệp CSV cho bảng tính';

  @override
  String get dataExportTasks => 'Việc';

  @override
  String get dataExportHabits => 'Lịch sử thói quen';

  @override
  String get dataExportMoney => 'Các khoản tiền';

  @override
  String get dataExportFocus => 'Phiên tập trung';

  @override
  String get dataExportSaved => 'Đã lưu tệp';

  @override
  String get dataExportPages => 'Tệp PDF hoặc văn bản';

  @override
  String get dataExportNotesPhotos =>
      'Không kèm ảnh. Có thể lưu riêng một ghi chú cùng ảnh của nó.';

  @override
  String get exportFormat => 'Lưu dưới dạng';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Đẹp trên giấy và trên mọi màn hình';

  @override
  String get exportText => 'Tệp văn bản';

  @override
  String get exportTextDetail => 'Chỉ có chữ, mở được ở mọi nơi';

  @override
  String get exportNothing => 'Chưa có gì để lưu.';

  @override
  String get calendarFileExport => 'Xuất lịch';

  @override
  String get calendarFileExportDetail =>
      'Sự kiện và việc chưa xong cho ứng dụng lịch khác (.ics)';

  @override
  String get calendarFileImport => 'Nhập lịch';

  @override
  String get calendarFileImportDetail => 'Thêm sự kiện và việc từ một tệp .ics';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Thêm $count mục?');
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Những gì đã có trong Vaelo giữ nguyên.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục đã có sẵn và được bỏ qua.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục lặp lại theo cách Vaelo không biết. Chỉ ngày đầu tiên được thêm.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã thêm $count mục',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'Không có gì mới trong tệp này.';

  @override
  String get calendarFileError => 'Tệp này không phải là lịch.';

  @override
  String get dataReset => 'Bắt đầu lại';

  @override
  String get dataResetAction => 'Xóa mọi dữ liệu';

  @override
  String get dataResetDetail => 'Xóa hết việc, ghi chú, khoản tiền và cài đặt';

  @override
  String get dataResetTitle => 'Xóa tất cả?';

  @override
  String get dataResetMessage =>
      'Mọi dữ liệu trong Vaelo sẽ bị xóa vĩnh viễn khỏi thiết bị này. Hãy tạo bản sao lưu trước nếu bạn có thể cần đến.';

  @override
  String get dataResetAgainTitle => 'Bạn chắc chứ?';

  @override
  String get dataResetAgainMessage => 'Đây là bước cuối cùng. Không thể hoàn tác.';

  @override
  String get dataResetConfirm => 'Xóa tất cả';

  @override
  String get dataErrorNotJson => 'Tệp này không phải bản sao lưu của Vaelo.';

  @override
  String get dataErrorNewer =>
      'Bản sao lưu này đến từ phiên bản Vaelo mới hơn. Hãy cập nhật ứng dụng trước.';

  @override
  String get dataErrorCorrupted =>
      'Bản sao lưu này bị hỏng. Dữ liệu hiện tại của bạn không thay đổi.';

  @override
  String get dataErrorSave => 'Không lưu được tệp.';

  @override
  String get dataErrorRead => 'Không đọc được tệp.';

  @override
  String get dataErrorPassword => 'Mật khẩu đó không mở được bản sao lưu này.';

  @override
  String get dataErrorTooLarge => 'Tệp này quá lớn đối với Vaelo.';

  @override
  String get passwordField => 'Mật khẩu';

  @override
  String get passwordRepeat => 'Nhập lại mật khẩu';

  @override
  String get passwordShow => 'Hiện mật khẩu';

  @override
  String get passwordHide => 'Ẩn mật khẩu';

  @override
  String passwordShort(int count) {
    return 'Dùng ít nhất $count ký tự';
  }

  @override
  String get passwordDiffers => 'Hai mật khẩu khác nhau';

  @override
  String get dataBackupWithPassword => 'Lưu có mật khẩu';

  @override
  String get dataBackupWithout => 'Lưu không có mật khẩu';

  @override
  String get dataBackupPasswordNote =>
      'Bản sao lưu chỉ mở được bằng mật khẩu này. Không ai khôi phục được nó, vì vậy hãy cất giữ ở nơi an toàn.';

  @override
  String get dataBackupNone => 'Chưa có bản sao lưu';

  @override
  String dataBackupLast(String date) {
    return 'Bản sao lưu gần nhất: $date';
  }

  @override
  String get autoBackup => 'Sao lưu tự động';

  @override
  String get autoBackupOff => 'Mỗi ngày lưu một bản sao vào thư mục bạn chọn';

  @override
  String autoBackupOn(String folder) {
    return 'Mỗi ngày vào “$folder”. Giữ lại các bản của những ngày, tuần và tháng gần đây.';
  }

  @override
  String get autoBackupFailed => 'Không lưu được bản sao gần nhất';

  @override
  String get autoBackupNow => 'Lưu một bản sao ngay';

  @override
  String get autoBackupChange => 'Đổi thư mục hoặc mật khẩu';

  @override
  String get autoBackupStop => 'Tắt';

  @override
  String get autoBackupStarted => 'Đã bật sao lưu tự động';

  @override
  String get autoBackupFolderError =>
      'Vaelo không lưu được gì vào thư mục này. Hãy chọn thư mục khác.';

  @override
  String get autoBackupToast => 'Không lưu được bản sao lưu tự động. Hãy kiểm tra thư mục.';

  @override
  String get autoBackupLost => 'Sao lưu tự động đã dừng. Hãy thiết lập lại.';

  @override
  String get dataPasswordTitle => 'Bản sao lưu này có mật khẩu';

  @override
  String get dataPasswordOpen => 'Mở';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Bạn có thể hoàn tác trong $days ngày.';
  }

  @override
  String get dataUndoRestore => 'Hoàn tác lần khôi phục gần nhất';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Đã khôi phục: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Những gì có trong Vaelo trước khi khôi phục sẽ trở lại và thay thế những gì đang có.';

  @override
  String get vaultAside => 'Dữ liệu không mở được';

  @override
  String vaultAsideDetail(String day) {
    return 'Để riêng: $day. Chạm để thử lại.';
  }

  @override
  String get vaultAsideTitle => 'Khôi phục dữ liệu này?';

  @override
  String get vaultAsideMessage => 'Dữ liệu này sẽ thay thế mọi thứ hiện có trong Vaelo.';

  @override
  String get vaultAsideFailed => 'Vẫn chưa mở được dữ liệu này.';

  @override
  String get dataSamples => 'Xóa dữ liệu mẫu';

  @override
  String get dataSamplesDetail => 'Những gì bạn tự thêm hoặc sửa vẫn được giữ';

  @override
  String get dataSamplesTitle => 'Xóa dữ liệu mẫu?';

  @override
  String get dataSamplesMessage =>
      'Mọi mục mẫu bạn chưa sửa sẽ bị xóa vĩnh viễn, cùng với XP và huy hiệu chúng mang lại. Những gì của bạn vẫn được giữ.';

  @override
  String get dataSamplesDone => 'Đã xóa dữ liệu mẫu';

  @override
  String get searchHint => 'Tìm mọi thứ';

  @override
  String get searchIdleTitle => 'Bạn đang tìm gì?';

  @override
  String get searchIdleMessage =>
      'Việc, thói quen, mục tiêu, ghi chú, sự kiện, tiền và nhật ký ở cùng một nơi.';

  @override
  String get searchNothingMessage => 'Hãy thử một từ khác hoặc ngắn hơn.';

  @override
  String get searchRecent => 'Tìm kiếm gần đây';

  @override
  String get searchForget => 'Xóa';

  @override
  String get widgetAllDone => 'Hôm nay đã xong hết';

  @override
  String get widgetFree => 'Chưa có gì trong kế hoạch';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count việc cần làm',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Mở Vaelo để xem ngày của bạn';

  @override
  String get lockTitle => 'Vaelo đang khóa';

  @override
  String get lockOpen => 'Mở khóa';

  @override
  String get lockReason => 'Mở khóa Vaelo';

  @override
  String get lockGone => 'Khóa ứng dụng đã tắt vì điện thoại này không còn khóa màn hình.';

  @override
  String get trashToast => 'Đã xóa';

  @override
  String get trashRestored => 'Đã lấy lại';

  @override
  String get trashTitle => 'Đã xóa gần đây';

  @override
  String trashNote(int days) {
    return 'Bạn có thể lấy lại trong $days ngày tại Dữ liệu và sao lưu.';
  }

  @override
  String get trashDayTaken => 'Ngày này đã có một mục. Hãy xóa mục đó trước.';

  @override
  String get trashEventGone =>
      'Sự kiện chứa ngày này không còn nữa. Hãy khôi phục sự kiện đó trước.';

  @override
  String get trashEmptyAction => 'Dọn sạch';

  @override
  String get trashEmptyTitle => 'Không có gì ở đây';

  @override
  String trashEmptyMessage(int days) {
    return 'Những gì bạn xóa sẽ ở lại đây $days ngày trước khi mất hẳn.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Đã xóa: $day';
  }

  @override
  String get csvDate => 'Ngày';

  @override
  String get csvTitle => 'Tiêu đề';

  @override
  String get csvDone => 'Đã xong';

  @override
  String get csvDue => 'Hạn';

  @override
  String get csvPriority => 'Ưu tiên';

  @override
  String get csvCategory => 'Danh mục';

  @override
  String get csvTags => 'Thẻ';

  @override
  String get csvHabit => 'Thói quen';

  @override
  String get csvCount => 'Số lần';

  @override
  String get csvTarget => 'Mục tiêu';

  @override
  String get csvProgress => 'Tiến độ theo phần trăm';

  @override
  String get csvRating => 'Đánh giá';

  @override
  String get csvText => 'Văn bản';

  @override
  String get csvType => 'Loại';

  @override
  String get csvAmount => 'Số tiền';

  @override
  String get csvCurrency => 'Tiền tệ';

  @override
  String get csvDescription => 'Mô tả';

  @override
  String get csvStart => 'Bắt đầu';

  @override
  String get csvEnd => 'Kết thúc';

  @override
  String get csvMinutes => 'Phút';

  @override
  String get csvTask => 'Việc';

  @override
  String get csvYes => 'có';

  @override
  String get csvNo => 'không';

  @override
  String get aboutTitle => 'Giới thiệu';

  @override
  String get aboutTagline => 'Ngày của bạn, trong ánh sáng vừa vặn.';

  @override
  String aboutVersion(String version, String build) {
    return 'Phiên bản $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo gom việc, thói quen, mục tiêu, ghi chú, tiền và sự tập trung vào một nơi yên tĩnh. Dùng được mà không cần tài khoản hay internet.';

  @override
  String get aboutPrivacy => 'Quyền riêng tư';

  @override
  String get aboutLicenses => 'Giấy phép mã nguồn mở';

  @override
  String get errorsTitle => 'Danh sách lỗi';

  @override
  String get errorsNote =>
      'Danh sách này ở lại trên điện thoại của bạn. Nó chỉ ghi vị trí trong ứng dụng nơi có sự cố và không chứa gì bạn đã viết. Khi báo sự cố, bạn có thể lưu và gửi kèm danh sách này.';

  @override
  String get errorsEmptyTitle => 'Không có lỗi';

  @override
  String get errorsEmptyMessage => 'Nếu có sự cố, nó sẽ được ghi lại ở đây.';

  @override
  String get errorsClear => 'Xóa danh sách';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count giấy phép');
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Miễn phí và mã nguồn mở theo Giấy phép MIT';

  @override
  String get creditsTitle => 'Ghi công';

  @override
  String get creditsRole => 'Phát triển';

  @override
  String creditsText(String name) {
    return 'Vaelo được thiết kế và phát triển bởi $name.';
  }

  @override
  String get creditsOpen => 'Mở hồ sơ GitHub';

  @override
  String get creditsFailed => 'Không có ứng dụng nào mở được liên kết này.';

  @override
  String get privacyTitle => 'Quyền riêng tư';

  @override
  String get privacyIntro => 'Vaelo được làm ra để cuộc sống của bạn vẫn là của bạn.';

  @override
  String get privacyLocalTitle => 'Mọi thứ ở lại đây';

  @override
  String get privacyLocal =>
      'Dữ liệu của bạn chỉ được lưu trên thiết bị này. Không tài khoản, không máy chủ, không đám mây.';

  @override
  String get privacyEncryptedTitle => 'Lưu trữ được mã hóa';

  @override
  String get privacyEncrypted =>
      'Cơ sở dữ liệu được mã hóa bằng khóa ngẫu nhiên do Android Keystore bảo vệ.';

  @override
  String get privacyOfflineTitle => 'Không có quyền internet';

  @override
  String get privacyOffline =>
      'Vaelo không thể lên mạng. Không phân tích, không quảng cáo, không theo dõi.';

  @override
  String get privacyRemindersTitle => 'Nhắc nhở tại chỗ';

  @override
  String get privacyReminders =>
      'Thông báo được tạo trên thiết bị của bạn và ẩn nội dung trên màn hình khóa nếu Android được đặt như vậy. Để nhắc việc và hiển thị tiện ích, các tiêu đề cần hiện cũng được giữ ngoài cơ sở dữ liệu mã hóa, trong một thư mục mà ứng dụng khác không đọc được.';

  @override
  String get privacyBackupTitle => 'Bạn quyết định về bản sao';

  @override
  String get privacyBackup =>
      'Dữ liệu chỉ rời Vaelo khi bạn tạo bản sao lưu, chọn thư mục để sao lưu tự động hoặc lưu thứ gì đó thành tệp. Tính năng tự sao lưu lên đám mây của Android đã tắt cho ứng dụng này.';

  @override
  String get welcomeTitle => 'Chào mừng đến với Vaelo';

  @override
  String get welcomeMessage =>
      'Việc, thói quen, mục tiêu, ghi chú, tiền và sự tập trung. Một nơi yên tĩnh, trọn vẹn trên điện thoại của bạn.';

  @override
  String get welcomeStart => 'Bắt đầu';

  @override
  String get welcomePointOffline => 'Không cần internet hay tài khoản';

  @override
  String get welcomePointPrivate => 'Được mã hóa và chỉ có trên thiết bị này';

  @override
  String get welcomePointTogether => 'Mọi thứ kết nối trong một góc nhìn';

  @override
  String get setupTitle => 'Biến nó thành của bạn';

  @override
  String get setupName => 'Vaelo nên gọi bạn là gì?';

  @override
  String get setupNameHint => 'Tên của bạn (không bắt buộc)';

  @override
  String get setupTheme => 'Bạn thích ánh sáng nào?';

  @override
  String get setupCurrency => 'Tiền tệ của bạn';

  @override
  String get setupContinue => 'Tiếp tục';

  @override
  String get readyTitle => 'Bắt đầu khi bạn sẵn sàng';

  @override
  String get readyMessage => 'Bắt đầu với trang trắng, hoặc xem thử với dữ liệu mẫu trước.';

  @override
  String get readyFresh => 'Bắt đầu mới';

  @override
  String get readySample => 'Khám phá với dữ liệu mẫu';

  @override
  String get readySampleNote =>
      'Bạn có thể xóa dữ liệu mẫu bất cứ lúc nào trong Cài đặt, Dữ liệu và sao lưu.';

  @override
  String get readyRestore => 'Tôi có bản sao lưu';

  @override
  String get readyLoading => 'Đang chuẩn bị ngày của bạn…';

  @override
  String get sampleHabitWalk => 'Đi bộ buổi sáng';

  @override
  String get sampleHabitRead => 'Đọc 20 trang sách';

  @override
  String get sampleHabitWater => 'Uống nước';

  @override
  String get sampleHabitStrength => 'Tập sức mạnh';

  @override
  String get sampleHabitMeditate => 'Thiền';

  @override
  String get sampleHabitPlan => 'Lên kế hoạch ngày mai';

  @override
  String get sampleGoalRun => 'Chạy 10 km';

  @override
  String get sampleGoalRunInfo => 'Tăng dần: mỗi tuần hai buổi chạy nhẹ và một buổi chạy dài.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Ra mắt portfolio của mình';

  @override
  String get sampleGoalPortfolioInfo => 'Một trang nhỏ với năm dự án mà mình tự hào.';

  @override
  String get sampleGoalPortfolioStep1 => 'Chọn năm dự án';

  @override
  String get sampleGoalPortfolioStep2 => 'Viết bài giới thiệu dự án';

  @override
  String get sampleGoalPortfolioStep3 => 'Thiết kế trang chủ';

  @override
  String get sampleGoalPortfolioStep4 => 'Dựng và thử trên điện thoại';

  @override
  String get sampleGoalPortfolioStep5 => 'Đăng và chia sẻ';

  @override
  String get sampleGoalTrip => 'Để dành tiền đi Nhật';

  @override
  String get sampleGoalTripInfo => 'Hai tuần mùa xuân: Tokyo, Kyoto và bờ biển.';

  @override
  String get sampleGoalPhoto => 'Học xong khóa nhiếp ảnh';

  @override
  String get sampleGoalPhotoStep1 => 'Ánh sáng và bố cục';

  @override
  String get sampleGoalPhotoStep2 => 'Ảnh đường phố';

  @override
  String get sampleGoalPhotoStep3 => 'Bài cuối khóa';

  @override
  String get sampleTaskSlides => 'Làm xong bài thuyết trình quý';

  @override
  String get sampleTaskSlidesInfo => 'Tối đa mười trang. Mở đầu bằng câu chuyện khách hàng.';

  @override
  String get sampleTaskSlidesStep1 => 'Cập nhật số liệu';

  @override
  String get sampleTaskSlidesStep2 => 'Đơn giản hóa biểu đồ';

  @override
  String get sampleTaskSlidesStep3 => 'Tập nói thành tiếng một lần';

  @override
  String get sampleTaskInbox => 'Trả lời ba email quan trọng';

  @override
  String get sampleTaskStandup => 'Họp nhanh với nhóm';

  @override
  String get sampleTaskCase => 'Viết bài giới thiệu dự án thứ hai';

  @override
  String get sampleTaskGroceries => 'Mua đồ ăn cho cả tuần';

  @override
  String get sampleTaskPlants => 'Tưới cây';

  @override
  String get sampleTaskCall => 'Gọi điện cho bà';

  @override
  String get sampleTaskDentist => 'Đặt lịch kiểm tra xe';

  @override
  String get sampleTaskBill => 'Gửi hóa đơn';

  @override
  String get sampleTaskHero => 'Phác thảo trang chủ portfolio';

  @override
  String get sampleTaskShoes => 'Mua giày chạy mới';

  @override
  String get sampleTaskHotel => 'So sánh khách sạn ở Kyoto';

  @override
  String get sampleTaskReport => 'Xem lại báo cáo của nhóm';

  @override
  String get sampleTaskPassport => 'Gia hạn hộ chiếu';

  @override
  String get samplePast1 => 'Chuẩn bị nội dung cuộc họp';

  @override
  String get samplePast2 => 'Dọn màn hình máy tính';

  @override
  String get samplePast3 => 'Trả tiền điện';

  @override
  String get samplePast4 => 'Lên dàn ý bài blog';

  @override
  String get samplePast5 => 'Sửa đèn bếp';

  @override
  String get samplePast6 => 'Sao lưu ảnh';

  @override
  String get samplePast7 => 'Gửi góp ý cho nhóm thiết kế';

  @override
  String get samplePast8 => 'Lấy bưu kiện';

  @override
  String get samplePast9 => 'Lên kế hoạch chuyến đi cuối tuần';

  @override
  String get samplePast10 => 'Cập nhật tiến độ dự án';

  @override
  String get samplePast11 => 'Dọn góc làm việc';

  @override
  String get samplePast12 => 'Học mười từ mới';

  @override
  String get samplePast13 => 'Chuẩn bị bữa trưa ngày mai';

  @override
  String get samplePast14 => 'Viết ghi chú phát hành';

  @override
  String get samplePast15 => 'Trả sách thư viện';

  @override
  String get samplePast16 => 'Giãn cơ mười phút';

  @override
  String get sampleTagDeep => 'làm sâu';

  @override
  String get sampleTagQuick => 'nhanh';

  @override
  String get sampleTagTravel => 'du lịch';

  @override
  String get sampleTagKitchen => 'bếp';

  @override
  String get sampleNoteKyotoTitle => 'Kyoto trong bốn ngày';

  @override
  String get sampleNoteKyoto =>
      'Đi sớm\n• Fushimi Inari trước tám giờ\n• Uống trà ở Uji vào ngày thứ hai\n• Để trống một buổi chiều không kế hoạch\nNhững con phố yên tĩnh sau các ngôi chùa là phần tuyệt nhất.';

  @override
  String get sampleNoteIdeasTitle => 'Ý tưởng portfolio';

  @override
  String get sampleNoteIdeas =>
      'Cho thấy quá trình, không chỉ kết quả.\nMỗi dự án một trang, một câu nói rõ vì sao nó quan trọng.';

  @override
  String get sampleNoteMarketTitle => 'Chợ cuối tuần';

  @override
  String get sampleNoteMarket1 => 'Cà chua';

  @override
  String get sampleNoteMarket2 => 'Húng quế tươi';

  @override
  String get sampleNoteMarket3 => 'Bánh mì men tự nhiên';

  @override
  String get sampleNoteMarket4 => 'Ô liu';

  @override
  String get sampleNotePastaTitle => 'Mì Ý chanh';

  @override
  String get sampleNotePasta =>
      'Vỏ bào trước, nước cốt sau cùng. Giữ lại một cốc nước luộc mì và hoàn tất mọi thứ trong chảo.';

  @override
  String get sampleNoteBooksTitle => 'Sách muốn đọc';

  @override
  String get sampleNoteBooks1 => 'Một tiểu thuyết bên bờ biển';

  @override
  String get sampleNoteBooks2 => 'Gì đó về kiến trúc';

  @override
  String get sampleNoteBooks3 => 'Tản văn đọc trên tàu';

  @override
  String get sampleNoteMeetingTitle => 'Buổi làm việc nhóm';

  @override
  String get sampleNoteMeeting =>
      'Quyết định\n• Ra mắt màn hình chào mới trước\n• Thử với năm người trước cuối tháng';

  @override
  String get sampleNoteQuoteTitle => 'Đáng nhớ';

  @override
  String get sampleNoteQuote =>
      'Sự rõ ràng đến từ việc làm, không phải từ việc nghĩ về việc làm.';

  @override
  String get sampleMoneySalary => 'Lương';

  @override
  String get sampleMoneyFreelance => 'Thiết kế logo';

  @override
  String get sampleMoneyRent => 'Tiền thuê nhà';

  @override
  String get sampleMoneyMarket => 'Chợ nông sản';

  @override
  String get sampleMoneySupermarket => 'Siêu thị';

  @override
  String get sampleMoneyTrain => 'Vé tàu';

  @override
  String get sampleMoneyFuel => 'Xăng';

  @override
  String get sampleMoneyCoffee => 'Cà phê với bạn';

  @override
  String get sampleMoneyDinner => 'Ăn tối ở ngoài';

  @override
  String get sampleMoneyLunch => 'Ăn trưa quán đầu ngõ';

  @override
  String get sampleMoneyCinema => 'Xem phim';

  @override
  String get sampleMoneyBooks => 'Hiệu sách';

  @override
  String get sampleMoneyPharmacy => 'Hiệu thuốc';

  @override
  String get sampleMoneyShoes => 'Áo khoác mùa đông';

  @override
  String get sampleSubMusic => 'Nghe nhạc trực tuyến';

  @override
  String get sampleSubCloud => 'Lưu trữ đám mây';

  @override
  String get sampleSubGym => 'Phòng tập leo núi';

  @override
  String get sampleSubMagazine => 'Tạp chí thiết kế';

  @override
  String get sampleAccountBank => 'Tài khoản chính';

  @override
  String get sampleAccountCash => 'Tiền mặt';

  @override
  String get sampleAccountSavings => 'Tiết kiệm';

  @override
  String get sampleEventDinner => 'Ăn tối với Maya';

  @override
  String get sampleEventDinnerPlace => 'Khu vườn nhỏ';

  @override
  String get sampleEventWorkshop => 'Buổi làm việc nhóm';

  @override
  String get sampleEventWorkshopPlace => 'Phòng 4';

  @override
  String get sampleEventDentist => 'Nha sĩ';

  @override
  String get sampleEventTrip => 'Cuối tuần trên núi';

  @override
  String get sampleEventConcert => 'Hòa nhạc ngoài trời';

  @override
  String get sampleDay1 => 'Cà phê dưới nắng trước khi mọi người thức dậy.';

  @override
  String get sampleDay2 => 'Bài thuyết trình suôn sẻ hơn mong đợi.';

  @override
  String get sampleDay3 => 'Một cuộc gọi dài với người bạn cũ.';

  @override
  String get sampleDay4 => 'Tìm ra lỗi đã làm phiền cả nhóm suốt một tuần.';

  @override
  String get sampleDay5 => 'Nấu một món mới, và thành công.';

  @override
  String get sampleDay6 => 'Chạy xa hơn bao giờ hết.';

  @override
  String get sampleDay7 => 'Một buổi tối không màn hình.';

  @override
  String get sampleDay8 => 'Có người cảm ơn mình vì một việc nhỏ mình đã quên.';

  @override
  String get sampleDay9 => 'Trang đầu của một cuốn sách rất hay.';

  @override
  String get sampleDay10 => 'Mưa bên cửa sổ và không phải đi đâu.';

  @override
  String get sampleReflection1 =>
      'Một ngày êm đềm. Mình nhận ra mình làm việc tốt hơn khi để điện thoại ở phòng khác.';

  @override
  String get sampleReflection2 =>
      'Quá nhiều cuộc họp, nhưng đi bộ về nhà đã đưa mọi thứ về đúng chỗ.';

  @override
  String get sampleReflection3 =>
      'Mình muốn giữ buổi sáng thật chậm. Nó quyết định phần còn lại của ngày.';

  @override
  String get sampleAnswer1 => 'Rằng hôm nay có đủ thời gian.';

  @override
  String get sampleAnswer2 => 'Bắt đầu là phần lớn công việc.';

  @override
  String get sampleWin1 => 'Giữ được chuỗi đi bộ và làm xong bài thuyết trình.';

  @override
  String get sampleWin2 => 'Ba buổi tối thật sự tập trung vào portfolio.';

  @override
  String get sampleLesson1 => 'Bớt kế hoạch vào thứ Hai.';

  @override
  String get sampleLesson2 => 'Buổi sáng tập trung, buổi chiều họp.';

  @override
  String get sampleIntention1 => 'Làm xong bài giới thiệu dự án thứ hai';

  @override
  String get sampleIntention2 => 'Hai buổi chạy và một lần đi bộ dài';

  @override
  String get sampleIntention3 => 'Một buổi tối không lên mạng';
}

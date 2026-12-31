// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => '关闭';

  @override
  String get commonBack => '返回';

  @override
  String get commonCancel => '取消';

  @override
  String get commonSave => '保存';

  @override
  String get commonDone => '完成';

  @override
  String get commonDelete => '删除';

  @override
  String get commonEdit => '编辑';

  @override
  String get commonClear => '清除';

  @override
  String get commonUndo => '撤销';

  @override
  String get commonRedo => '重做';

  @override
  String get commonAdd => '添加';

  @override
  String get tasksDuplicate => '复制一份';

  @override
  String get commonNone => '无';

  @override
  String get commonAll => '全部';

  @override
  String get commonMore => '更多选项';

  @override
  String get commonSearch => '搜索';

  @override
  String get commonFilter => '筛选';

  @override
  String get commonLoading => '加载中';

  @override
  String get commonSeeAll => '查看全部';

  @override
  String get commonOff => '关';

  @override
  String get commonOn => '开';

  @override
  String get commonDecrease => '减少';

  @override
  String get commonIncrease => '增加';

  @override
  String get commonRequired => '此项为必填';

  @override
  String get commonDiscardTitle => '放弃更改？';

  @override
  String get commonDiscardMessage => '在这里做的更改不会保存。';

  @override
  String get commonDiscard => '放弃';

  @override
  String get commonNoResults => '没有找到结果';

  @override
  String get commonNoResultsMessage => '换个词试试，或减少筛选条件。';

  @override
  String get errorTitle => '出了点问题';

  @override
  String get errorMessage => '你的数据安全地保存在这台设备上。请再试一次。';

  @override
  String get errorRetry => '重试';

  @override
  String get vaultTitle => 'Vaelo 无法打开你的数据';

  @override
  String get vaultMessage => '无法读取保护数据的密钥。没有任何内容被删除。重启手机通常就能解决。';

  @override
  String get vaultMessageKeyGone => '保护数据的密钥已不存在，因此再也没有人能打开这些数据。只有备份才能找回。';

  @override
  String get vaultMessageFull => '手机没有剩余空间了。没有任何内容被删除。请腾出一些空间，然后重试。';

  @override
  String get vaultMessageUpgrade => '无法为此版本的 Vaelo 准备你的数据。数据仍在原处，没有变化。请重启手机，然后重试。';

  @override
  String get vaultMessageOther => '打开数据时出了问题。没有任何内容被删除。重启手机通常就能解决。';

  @override
  String get vaultRetry => '重试';

  @override
  String get saveFailed => '无法保存，请重试。';

  @override
  String get saveRetrying => '尚未保存，Vaelo 会继续尝试。';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 段未保存的文字已存为笔记。',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return '无法打开的数据将被删除，并替换为 $date 的备份（$rows）。';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return '无法打开的数据将另外保留 $days 天，并替换为 $date 的备份（$rows）。';
  }

  @override
  String get vaultResetMessage => '无法打开的数据将被永久删除，Vaelo 会从空白开始。';

  @override
  String vaultResetAside(int days) {
    return '无法打开的数据将另外保留 $days 天，Vaelo 会从空白开始。你可以在“设置 → 数据与备份”中再次尝试打开。';
  }

  @override
  String get dayToday => '今天';

  @override
  String get dayTomorrow => '明天';

  @override
  String get dayYesterday => '昨天';

  @override
  String get dayNextWeek => '下周';

  @override
  String get timeAllDay => '全天';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes 分钟');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds 秒');
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours 小时');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours 小时');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes 分');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => '选择日期';

  @override
  String get pickerTime => '选择时间';

  @override
  String get pickerHour => '时';

  @override
  String get pickerMinute => '分';

  @override
  String pickerUseTime(String time) {
    return '使用 $time';
  }

  @override
  String get pickerPreviousMonth => '上个月';

  @override
  String get pickerNextMonth => '下个月';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return '图标 $_temp0';
  }

  @override
  String get hueDawn => '晨曦橙';

  @override
  String get hueTide => '潮汐绿';

  @override
  String get hueGold => '金色';

  @override
  String get hueSky => '天空蓝';

  @override
  String get hueLeaf => '叶子绿';

  @override
  String get hueRose => '玫瑰色';

  @override
  String get hueIris => '鸢尾紫';

  @override
  String get hueClay => '陶土色';

  @override
  String get navToday => '今天';

  @override
  String get navTasks => '任务';

  @override
  String get navHabits => '习惯';

  @override
  String get navSpaces => '空间';

  @override
  String get navCreate => '新建';

  @override
  String get moduleCalendar => '日历';

  @override
  String get moduleGoals => '目标';

  @override
  String get moduleNotes => '笔记';

  @override
  String get moduleFinance => '财务';

  @override
  String get moduleFocus => '专注';

  @override
  String get moduleJournal => '日记';

  @override
  String get moduleReview => '每周回顾';

  @override
  String get moduleAchievements => '成就';

  @override
  String get moduleTimeline => '人生时间线';

  @override
  String get moduleStatistics => '统计';

  @override
  String get moduleSettings => '设置';

  @override
  String get categoryPersonal => '个人';

  @override
  String get categoryWork => '工作';

  @override
  String get categoryHome => '家庭';

  @override
  String get categoryErrands => '杂事';

  @override
  String get categoryStudy => '学习';

  @override
  String get categoryHealth => '健康';

  @override
  String get categoryMind => '心灵';

  @override
  String get categoryMovement => '运动';

  @override
  String get categoryGrowth => '成长';

  @override
  String get categoryCareer => '职业';

  @override
  String get categoryWellbeing => '身心';

  @override
  String get categoryLearning => '知识';

  @override
  String get categoryFinances => '理财';

  @override
  String get categoryRelationships => '人际关系';

  @override
  String get categoryIdeas => '灵感';

  @override
  String get categoryReference => '参考资料';

  @override
  String get categoryGroceries => '食品杂货';

  @override
  String get categoryHousing => '住房';

  @override
  String get categoryTransport => '交通';

  @override
  String get categoryDining => '外出就餐';

  @override
  String get categoryLeisure => '休闲';

  @override
  String get categoryShopping => '购物';

  @override
  String get categorySubscriptions => '订阅';

  @override
  String get categorySalary => '工资';

  @override
  String get categoryFreelance => '自由职业';

  @override
  String get categoryGifts => '礼物';

  @override
  String get categoryOtherIncome => '其他收入';

  @override
  String get categoryNone => '无类别';

  @override
  String get categoryField => '类别';

  @override
  String get categoryNew => '新建类别';

  @override
  String get categoryEdit => '编辑类别';

  @override
  String get categoryName => '名称';

  @override
  String get categoryNameHint => '例如：花园';

  @override
  String get categoryColor => '颜色';

  @override
  String get categoryIcon => '图标';

  @override
  String get categoryDeleteTitle => '删除这个类别？';

  @override
  String get categoryDeleteMessage => '其中的内容会保留，只是不再有类别。它的预算会被移除。';

  @override
  String get categoriesTitle => '类别';

  @override
  String get categoriesTasks => '任务';

  @override
  String get categoriesHabits => '习惯';

  @override
  String get categoriesGoals => '目标';

  @override
  String get categoriesNotes => '笔记';

  @override
  String get reminderField => '提醒';

  @override
  String get reminderAdd => '添加时间';

  @override
  String get reminderNone => '不提醒';

  @override
  String get reminderAtTime => '准时';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '提前 $minutes 分钟');
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '提前 $hours 小时');
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '提前 $days 天');
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => '允许通知？';

  @override
  String get reminderPermissionMessage => 'Vaelo 需要你的许可才能提醒你。提醒只在这台设备上创建。';

  @override
  String get reminderPermissionAllow => '允许';

  @override
  String get reminderBlocked => 'Vaelo 的通知已在 Android 设置中被屏蔽。';

  @override
  String get reminderOpenSettings => '打开设置';

  @override
  String get tagsField => '标签';

  @override
  String get tagsHint => '添加标签';

  @override
  String tagsRemove(String name) {
    return '移除标签“$name”';
  }

  @override
  String get tagsEmptyTitle => '还没有标签';

  @override
  String get tagsEmptyMessage => '你给任务和笔记加的标签都会汇集在这里。';

  @override
  String get tagsPageDetail => '重命名、合并或移除';

  @override
  String get tagsEdit => '编辑标签';

  @override
  String tagsMerge(String name) {
    return '合并到 #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return '所有带 #$tag 的内容都会改为 #$name。';
  }

  @override
  String tagsRemoveTitle(String name) {
    return '要从所有地方移除 #$name 吗？';
  }

  @override
  String get tagsRemoveMessage => '任务和笔记本身会保留。';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 个任务');
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => '这项内容已不存在';

  @override
  String get commonMissingMessage => '它可能已被删除。返回即可查看其他内容。';

  @override
  String dayAtTime(String day, String time) {
    return '$day $time';
  }

  @override
  String notifyTaskBody(String when) {
    return '截止：$when';
  }

  @override
  String get notifyHabitBody => '一小步也算数。准备好就开始吧。';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '你已坚持 $days 天，就等今天了。',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name 即将续订';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount，$day';
  }

  @override
  String get notifyBudgetTitle => '预算已用完';

  @override
  String get notifyBudgetCloseTitle => '预算快用完了';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name：本月已花 $spent，预算 $budget。';
  }

  @override
  String get notifyFocusDoneTitle => '专注完成';

  @override
  String get notifyFocusDoneBody => '做得好。该休息一下了。';

  @override
  String get notifyBreakDoneTitle => '休息结束';

  @override
  String get notifyBreakDoneBody => '准备好下一轮了吗？';

  @override
  String get notifyFocusRunning => '专注中';

  @override
  String get notifyBreakRunning => '休息中';

  @override
  String get notifyFocusLiveBody => '点按返回 Vaelo。';

  @override
  String get channelTasks => '任务提醒';

  @override
  String get channelHabits => '习惯提醒';

  @override
  String get channelEvents => '日程提醒';

  @override
  String get channelSubscriptions => '订阅续订';

  @override
  String get channelFocus => '专注与休息';

  @override
  String get channelFocusLive => '正在计时';

  @override
  String get channelBudgets => '预算提醒';

  @override
  String get channelJournal => '日记提醒';

  @override
  String get channelReview => '每周回顾提醒';

  @override
  String get channelBackup => '备份提醒';

  @override
  String get channelGoals => '目标提醒';

  @override
  String get channelSummary => '每日概览';

  @override
  String get notifyActionDone => '完成';

  @override
  String notifyActionSnooze(String time) {
    return '$time后';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name 即将到账';
  }

  @override
  String get notifyJournalTitle => '今天过得怎么样？';

  @override
  String get notifyJournalBody => '在日记里写几句就够了。';

  @override
  String get notifyReviewTitle => '是时候回顾了';

  @override
  String get notifyReviewBody => '这一周可以回顾了。';

  @override
  String get notifyBackupTitle => '该备份了';

  @override
  String get notifyBackupNever => '你还没有备份。';

  @override
  String notifyBackupLast(String date) {
    return '你上次备份是在 $date。';
  }

  @override
  String get notifySummaryTitle => '你的一天';

  @override
  String get notifyHidden => '打开 Vaelo 查看。';

  @override
  String get tasksTitle => '任务';

  @override
  String get tasksViewToday => '今天';

  @override
  String get tasksViewUpcoming => '即将到来';

  @override
  String get tasksViewOverdue => '已逾期';

  @override
  String get tasksViewAll => '未完成';

  @override
  String get tasksViewDone => '已完成';

  @override
  String get tasksSearchHint => '搜索任务、标签和步骤';

  @override
  String get tasksQuickAdd => '为今天添加任务';

  @override
  String get tasksQuickAddAny => '添加任务';

  @override
  String tasksQuickHelp(String time) {
    return '可以输入“明天”这样的日期、“每周一”这样的重复、$time 这样的时间，用 #词语 添加标签，用 !、!! 和 !!! 设置优先级，中间用空格隔开';
  }

  @override
  String get tasksQuickDays =>
      '每, 上, 下, 每个, 上个, 下个 |  | 今天 | 明天 | 后天 | 星期一, 周一, 礼拜一 | 星期二, 周二, 礼拜二 | 星期三, 周三, 礼拜三 | 星期四, 周四, 礼拜四 | 星期五, 周五, 礼拜五 | 星期六, 周六, 礼拜六 | 星期日, 星期天, 周日, 礼拜天';

  @override
  String get tasksQuickRepeats =>
      '每天, 每日 | 每周, 每星期 | 每月, 每个月 | 每年 | 每个工作日, 工作日 | 每周一, 每星期一 | 每周二, 每星期二 | 每周三, 每星期三 | 每周四, 每星期四 | 每周五, 每星期五 | 每周六, 每星期六 | 每周日, 每星期日, 每星期天, 每周天 | 每#天, 每 # 天 | 每#周, 每 # 周, 每#个星期 | 每#个月, 每 # 个月';

  @override
  String tasksQuickAdded(String day) {
    return '已添加任务：$day';
  }

  @override
  String get tasksNew => '新建任务';

  @override
  String get tasksEdit => '编辑任务';

  @override
  String get tasksFieldTitle => '标题';

  @override
  String get tasksFieldTitleHint => '需要做什么？';

  @override
  String get tasksFieldDescription => '描述';

  @override
  String get tasksFieldDescriptionHint => '细节、链接、背景';

  @override
  String get tasksFieldPriority => '优先级';

  @override
  String get tasksFieldDue => '截止日期';

  @override
  String get tasksFieldTime => '时间';

  @override
  String get tasksFieldRepeat => '重复';

  @override
  String get tasksFieldGoal => '目标';

  @override
  String get tasksFieldSteps => '步骤';

  @override
  String get tasksNoGoal => '未关联目标';

  @override
  String get tasksNoDate => '无日期';

  @override
  String get tasksNoTime => '任意时间';

  @override
  String get tasksStepHint => '添加步骤';

  @override
  String get tasksStepRemove => '移除步骤';

  @override
  String get tasksPriorityNone => '无';

  @override
  String get tasksPriorityLow => '低';

  @override
  String get tasksPriorityMedium => '中';

  @override
  String get tasksPriorityHigh => '高';

  @override
  String tasksPriorityLabel(String level) {
    return '优先级：$level';
  }

  @override
  String get tasksRepeatNever => '不重复';

  @override
  String get tasksRepeatDaily => '每天';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '每 $count 天');
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => '每周';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '每 $count 周');
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => '每月';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '每 $count 个月');
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => '每年';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '每 $count 年');
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule：$days';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(nth, {
      'first': '第一个$name',
      'second': '第二个$name',
      'third': '第三个$name',
      'fourth': '第四个$name',
      'other': '最后一个$name',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return '$day 日';
  }

  @override
  String get tasksRepeatFromDone => '从完成时算起';

  @override
  String get tasksRepeatUnitDay => '天';

  @override
  String get tasksRepeatUnitWeek => '周';

  @override
  String get tasksRepeatUnitMonth => '月';

  @override
  String get tasksRepeatUnitYear => '年';

  @override
  String get tasksRepeatEvery => '间隔';

  @override
  String get tasksRepeatWeekdays => '在这些日子';

  @override
  String get tasksRepeatWhichDay => '哪一天';

  @override
  String get tasksRepeatAfterDone => '从完成时算起';

  @override
  String get tasksRepeatAfterDoneDetail => '下一个日期按你完成的那天计算，而不是按计划的日期。';

  @override
  String get tasksRepeatEndDate => '到某个日期';

  @override
  String get tasksRepeatEndTimes => '指定次数';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
      one: '一次',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => '不再重复';

  @override
  String get tasksComplete => '标记为完成';

  @override
  String get tasksReopen => '重新打开';

  @override
  String get tasksCompletedToast => '完成了，做得好。';

  @override
  String tasksCompletedNext(String day) {
    return '完成了。下一次：$day';
  }

  @override
  String get tasksPostponedToast => '已移到明天';

  @override
  String get tasksDeleteTitle => '删除这个任务？';

  @override
  String tasksSkippedToast(String day) {
    return '已跳过。下一次：$day';
  }

  @override
  String get tasksEmptyTodayTitle => '今天没有剩下的事了';

  @override
  String get tasksEmptyTodayMessage => '享受这份空闲，或计划一件小事。';

  @override
  String get tasksEmptyUpcomingTitle => '前路畅通';

  @override
  String get tasksEmptyUpcomingMessage => '日期较晚的任务会在这里等你。';

  @override
  String get tasksEmptyOverdueTitle => '一切按时';

  @override
  String get tasksEmptyOverdueMessage => '没有逾期的任务。';

  @override
  String get tasksEmptyUndatedTitle => '每个任务都有日期';

  @override
  String get tasksEmptyUndatedMessage => '想法和以后再做的任务可以不带日期放在这里。';

  @override
  String get tasksEmptyAllTitle => '从一个任务开始';

  @override
  String get tasksEmptyAllMessage => '写下你心里惦记的事。细节可以以后再补。';

  @override
  String get tasksEmptyDoneTitle => '还没有完成的任务';

  @override
  String get tasksEmptyDoneMessage => '完成的任务会汇集在这里。';

  @override
  String tasksStepsProgress(String done, String total) {
    return '步骤 $done / $total';
  }

  @override
  String get tasksDetail => '任务';

  @override
  String tasksCompletedOn(String day) {
    return '完成于 $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return '创建于 $day';
  }

  @override
  String get tasksStartFocus => '专注做这件事';

  @override
  String get tasksFilterTitle => '排序和筛选';

  @override
  String get tasksFilterReset => '重置筛选';

  @override
  String filterRemove(String name) {
    return '移除筛选：$name';
  }

  @override
  String get tasksSavedFilters => '已保存的筛选';

  @override
  String get tasksFilterName => '将此筛选另存为…';

  @override
  String get tasksChange => '更改';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已更改 $count 个任务');
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => '预计用时';

  @override
  String get tasksNoPlanned => '无预计';

  @override
  String get tasksSwipePostpone => '推迟';

  @override
  String get tasksSwipeMove => '选择其他日期';

  @override
  String get tasksSort => '排序方式';

  @override
  String get tasksSortOwn => '我的顺序';

  @override
  String get tasksSortDue => '截止日期';

  @override
  String get tasksSortPriority => '优先级';

  @override
  String get tasksSortTitle => '标题';

  @override
  String get tasksSortNewest => '最新的在前';

  @override
  String get tasksSelect => '选择任务';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已选择 $count 项');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => '全选';

  @override
  String get tasksMove => '移动';

  @override
  String tasksMovedTo(String day) {
    return '新日期：$day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已完成 $count 个任务');
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '要删除 $count 个任务吗？');
    return '$_temp0';
  }

  @override
  String get tasksOverdue => '已逾期';

  @override
  String get habitsTitle => '习惯';

  @override
  String get habitsNew => '新建习惯';

  @override
  String get habitsEdit => '编辑习惯';

  @override
  String get habitsDetail => '习惯';

  @override
  String habitsProgressToday(String done, String total) {
    return '已完成 $done / $total';
  }

  @override
  String get habitsAllDone => '所有习惯都完成了，真棒。';

  @override
  String get habitsKeepGoing => '一次迈一小步。';

  @override
  String get habitsNoneDue => '这一天没有安排。';

  @override
  String get habitsEmptyTitle => '培养你的第一个习惯';

  @override
  String get habitsEmptyMessage => '选一件足够小的事，小到最糟的一天也能做到。';

  @override
  String get habitsFieldName => '名称';

  @override
  String get habitsFieldNameHint => '例如：读 10 页书';

  @override
  String get habitsFieldDescription => '为什么重要';

  @override
  String get habitsFieldDescriptionHint => '一个让你回来的理由';

  @override
  String get habitsFieldSchedule => '频率';

  @override
  String get habitsFieldTarget => '每天次数';

  @override
  String get habitsFieldUnit => '单位';

  @override
  String get habitsFieldUnitHint => '杯、分钟、页…';

  @override
  String get habitsReachTarget => '直接补满目标';

  @override
  String get habitsFocusMinutes => '专注按分钟计入';

  @override
  String get habitsFocusMinutesDetail => '每次专注会加上对应的分钟数，否则只计一次。';

  @override
  String get habitsFieldStart => '开始日期';

  @override
  String get habitsFieldReminder => '每日提醒';

  @override
  String get habitsFieldColor => '颜色';

  @override
  String get habitsFieldIcon => '图标';

  @override
  String get habitsScheduleDaily => '每天';

  @override
  String get habitsScheduleWeekdays => '星期';

  @override
  String get habitsSchedulePerWeek => '每周';

  @override
  String get habitsScheduleInterval => '自定义';

  @override
  String get habitsScheduleTimesPerWeek => '每周次数';

  @override
  String get habitsScheduleEveryDays => '间隔天数';

  @override
  String get habitsLabelDaily => '每天';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '每周 $count 次');
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '每 $count 天');
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => '周末';

  @override
  String get habitsLabelWorkdays => '工作日';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
      zero: '还没有连续记录',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 周',
      zero: '还没有连续记录',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => '当前连续';

  @override
  String get habitsStatBest => '最长连续';

  @override
  String get habitsStatMonth => '最近 30 天';

  @override
  String get habitsStatWeek => '本周';

  @override
  String get habitsStatTotal => '累计次数';

  @override
  String get habitsHistoryHint => '点按过去的日期即可修改。';

  @override
  String get habitsWeeklyChart => '每周完成情况';

  @override
  String get habitsWeeklyChartLabel => '最近几周每周的完成率';

  @override
  String habitsMark(String name) {
    return '将“$name”标记为完成';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name：今天 $done / $total。再加一次';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name：今天 $done/$total。更改次数';
  }

  @override
  String habitsUnmark(String name) {
    return '清除这一天的“$name”';
  }

  @override
  String get habitsArchive => '归档';

  @override
  String get habitsRestore => '恢复';

  @override
  String get habitsArchived => '已归档的习惯';

  @override
  String get habitsArchivedToast => '习惯已归档';

  @override
  String get habitsRestoredToast => '习惯已恢复';

  @override
  String get habitsArchivedEmpty => '没有已归档的习惯';

  @override
  String get habitsArchivedEmptyMessage => '归档的习惯会连同历史记录一起留在这里。';

  @override
  String get habitsDeleteTitle => '删除这个习惯？';

  @override
  String get habitsDeleteMessage => '它的全部历史也会被删除。如果想保留记录，请改为归档。';

  @override
  String get habitsDone => '已完成';

  @override
  String get habitsNotDone => '未完成';

  @override
  String habitsWeekOf(String day) {
    return '$day 那一周';
  }

  @override
  String get habitsReorder => '调整顺序';

  @override
  String habitsPausedUntil(String day) {
    return '暂停至 $day';
  }

  @override
  String get habitsPauseTitle => '想暂停多久？';

  @override
  String get habitsPauseOpen => '直到我恢复';

  @override
  String get habitsPauseDetail => '连续记录保持不变';

  @override
  String get goalsTitle => '目标';

  @override
  String get goalsNew => '新建目标';

  @override
  String get goalsEdit => '编辑目标';

  @override
  String get goalsDetail => '目标';

  @override
  String get goalsActive => '进行中';

  @override
  String get goalsCompleted => '已达成';

  @override
  String get goalsShortTerm => '短期';

  @override
  String get goalsLongTerm => '长期';

  @override
  String get goalsEmptyTitle => '为你的下一座山峰命名';

  @override
  String get goalsEmptyMessage => '设定目标，分成几个里程碑，看着它向前推进。';

  @override
  String get goalsEmptyCompletedTitle => '你的档案正等着你';

  @override
  String get goalsEmptyCompletedMessage => '达成的目标会保存在这里。';

  @override
  String get goalsFieldTitle => '标题';

  @override
  String get goalsFieldTitleHint => '例如：跑一次半程马拉松';

  @override
  String get goalsFieldDescription => '描述';

  @override
  String get goalsFieldDescriptionHint => '到达那一刻，会有什么不同？';

  @override
  String get goalsFieldHorizon => '期限';

  @override
  String get goalsFieldStart => '开始';

  @override
  String get goalsFieldEnd => '目标日期';

  @override
  String get goalsFieldNoEnd => '无截止日期';

  @override
  String get goalsFieldTracking => '进度衡量方式';

  @override
  String get goalsFieldTarget => '目标值';

  @override
  String get goalsFieldUnit => '单位';

  @override
  String get goalsFieldUnitHint => '公里、页、…';

  @override
  String get goalsFieldMilestones => '里程碑';

  @override
  String get goalsTrackMilestones => '里程碑';

  @override
  String get goalsTrackTasks => '任务';

  @override
  String get goalsTrackValue => '数值';

  @override
  String get goalsMilestoneHint => '添加里程碑';

  @override
  String get goalsMilestoneRemove => '移除里程碑';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '里程碑 $done / $total';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '任务 $done / $total';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value / $target';
  }

  @override
  String get goalsTargetInvalid => '请输入大于零的数字';

  @override
  String get goalsEndBeforeStart => '目标日期早于开始日期';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '还剩 $days 天',
      zero: '今天截止',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '已超过 $days 天');
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => '更新数值';

  @override
  String get goalsCurrentValue => '当前数值';

  @override
  String get goalsComplete => '达成目标';

  @override
  String get goalsReopen => '重新打开目标';

  @override
  String goalsCompletedOn(String day) {
    return '达成于 $day';
  }

  @override
  String get goalsReadyTitle => '你做到了';

  @override
  String get goalsReadyMessage => '一切都完成了。将目标标记为达成，把它留在档案里。';

  @override
  String get goalsLinkedTasks => '关联的任务';

  @override
  String get goalsAddTask => '添加任务';

  @override
  String get goalsNoTasks => '还没有任务。添加下一步吧。';

  @override
  String get goalsNoMilestones => '还没有里程碑。编辑目标来添加。';

  @override
  String get goalsChart => '进度变化';

  @override
  String get goalsDeleteTitle => '删除这个目标？';

  @override
  String get goalsDeleteMessage => '它的里程碑会被删除，关联的任务会保留。';

  @override
  String get goalsCelebrate => '目标达成，这需要毅力。';

  @override
  String get goalsLinkedHabits => '关联的习惯';

  @override
  String get goalsNoHabits => '在编辑习惯时关联，每个完成的日子都会计入这里。';

  @override
  String get goalsTargetSame => '起始值和目标值不能相同';

  @override
  String get goalsFieldTimes => '要达到的完成天数';

  @override
  String get goalsHabitsHint => '每完成一天关联的习惯就计为一。';

  @override
  String get goalsFieldStartValue => '起始值';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done / $total 天';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value，降至 $target';
  }

  @override
  String get notesTitle => '笔记';

  @override
  String get notesNew => '新建笔记';

  @override
  String get notesNewChecklist => '新建清单';

  @override
  String get notesActive => '笔记';

  @override
  String get notesFavorites => '收藏';

  @override
  String get notesArchived => '归档';

  @override
  String get notesSearchHint => '搜索笔记和标签';

  @override
  String get notesPinned => '已置顶';

  @override
  String get notesOthers => '其他';

  @override
  String get notesSortEdited => '最近编辑';

  @override
  String get notesEmptyTitle => '安静的一页';

  @override
  String get notesEmptyMessage => '灵感、清单和值得留下的东西。Vaelo 会边写边保存。';

  @override
  String get notesEmptyFavorites => '还没有收藏';

  @override
  String get notesEmptyFavoritesMessage => '点按笔记中的星标，让它随手可及。';

  @override
  String get notesEmptyArchive => '归档是空的';

  @override
  String get notesEmptyArchiveMessage => '收起来的笔记仍可在这里搜索到。';

  @override
  String get notesTitleHint => '标题';

  @override
  String get notesBodyHint => '开始书写…';

  @override
  String get notesItemHint => '添加一项';

  @override
  String get notesItemRemove => '移除此项';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '移除 $count 个已完成的项目',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已移除 $count 个项目');
    return '$_temp0';
  }

  @override
  String get notesDoneLast => '将已完成的项目移到下方';

  @override
  String get notesToChecklist => '转为清单';

  @override
  String get notesToText => '转为文本';

  @override
  String get notesNowChecklist => '笔记现在是清单';

  @override
  String get notesNowText => '清单现在是文本';

  @override
  String get notesMakeTask => '变成任务';

  @override
  String get notesMakeTasks => '将项目变成任务';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已添加 $count 个任务');
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => '没有未完成的项目';

  @override
  String get notesUntitled => '无标题';

  @override
  String notesEditedAt(String when) {
    return '编辑于 $when';
  }

  @override
  String get notesSaving => '正在保存…';

  @override
  String get notesPin => '置顶';

  @override
  String get notesUnpin => '取消置顶';

  @override
  String get notesFavorite => '加入收藏';

  @override
  String get notesUnfavorite => '取消收藏';

  @override
  String get notesArchive => '归档';

  @override
  String get notesUnarchive => '移出归档';

  @override
  String get notesArchivedToast => '笔记已归档';

  @override
  String get notesRestoredToast => '笔记已恢复';

  @override
  String get notesDetails => '详情';

  @override
  String get notesColor => '颜色';

  @override
  String get notesNoColor => '无颜色';

  @override
  String get notesDeleteTitle => '删除这条笔记？';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get notesFormatBold => '粗体';

  @override
  String get notesFormatItalic => '斜体';

  @override
  String get notesFormatUnderline => '下划线';

  @override
  String get notesFormatStrike => '删除线';

  @override
  String get notesFormatHighlight => '高亮';

  @override
  String get notesFormatHeading => '标题';

  @override
  String get notesFormatBullets => '项目符号列表';

  @override
  String get notesSaveAs => '保存为文件';

  @override
  String get notesPhotosAdd => '添加照片';

  @override
  String notesPhotoOf(String number, String count) {
    return '第 $number 张，共 $count 张';
  }

  @override
  String get notesPhotoRemoved => '照片已删除';

  @override
  String photosFull(String count) {
    return '这里最多放 $count 张照片';
  }

  @override
  String get notesPhotosFailed => '无法添加照片';

  @override
  String get notesFormatQuote => '引用';

  @override
  String get financeTitle => '财务';

  @override
  String get financeAdd => '新建记录';

  @override
  String get financeEdit => '编辑记录';

  @override
  String get financeNet => '本月剩余';

  @override
  String get financeNetPast => '结余';

  @override
  String get financeIncome => '收入';

  @override
  String get financeExpense => '支出';

  @override
  String get financeExpenses => '支出';

  @override
  String get financeIncomes => '收入';

  @override
  String get financeOverallBudget => '整个月';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '已花 $spent，预算 $budget';
  }

  @override
  String financeBudgetLeft(String amount) {
    return '还剩 $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return '包含上月剩余的 $amount';
  }

  @override
  String financeBudgetSaved(String amount) {
    return '包含前几个月剩余的 $amount';
  }

  @override
  String financeBudgetOver(String amount) {
    return '超出预算 $amount';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name 已超出每月预算 $amount。';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name 的预算快用完了，还剩 $amount。';
  }

  @override
  String get financeBudgets => '预算';

  @override
  String get financeBudgetsEdit => '编辑';

  @override
  String get financeBudgetsEmpty => '设定每月上限，快用完时 Vaelo 会告诉你。';

  @override
  String get financeBudgetsSet => '设定预算';

  @override
  String get financeBudgetsIntro => '上限每个月都适用。留空表示不设上限。';

  @override
  String get financeMonthStart => '每月开始于';

  @override
  String get financeMonthStartDetail => '例如发薪日。当月的所有金额都按这一天计算。';

  @override
  String get financeCarryOver => '结转剩余';

  @override
  String get financeCarryOverDetail => '上个月预算剩下的部分会加到这个月。';

  @override
  String get financeCarryLast => '仅上个月的剩余';

  @override
  String get financeCarryAll => '逐月累积';

  @override
  String financeBudgetField(String name) {
    return '$name 的每月上限';
  }

  @override
  String get financeBudgetRemove => '移除上限';

  @override
  String get financeNoLimit => '无上限';

  @override
  String get financeCategories => '钱花在哪里';

  @override
  String get financeOther => '其他';

  @override
  String get financeTrend => '每月支出';

  @override
  String get financeRecent => '最近记录';

  @override
  String get financeHistory => '历史';

  @override
  String get financeHistorySearch => '搜索描述';

  @override
  String get financeEmptyTitle => '清爽的开始';

  @override
  String get financeEmptyMessage => '记下收入和支出，每月合计会自动算好。';

  @override
  String get financeFieldAmount => '金额';

  @override
  String get financeAmountInvalid => '请输入大于零的金额';

  @override
  String get financeFieldDescription => '描述';

  @override
  String get financeFieldDescriptionHint => '花在什么上？';

  @override
  String get financeFieldDay => '日期';

  @override
  String get financeFieldStarred => '重要';

  @override
  String get financeFieldStarredDetail => '也会显示在人生时间线上';

  @override
  String get financeFromSubscription => '由订阅自动记录';

  @override
  String get financeDeleteTitle => '删除这条记录？';

  @override
  String get financeDeleteMessage => '它会从所有合计中消失。';

  @override
  String financeUpcomingRenewals(String amount) {
    return '本月还有待续订：$amount';
  }

  @override
  String get entryPartAdd => '拆出一部分';

  @override
  String get entryPartAddDetail => '例如买菜时一起买的肥皂';

  @override
  String get entryPartsTooMuch => '各部分之和超过了总额';

  @override
  String get entryReceipt => '收据';

  @override
  String get rulesTitle => '分类规则';

  @override
  String get rulesIntro => '银行付款中含有这些词时，会自动归入对应分类。';

  @override
  String get rulesNew => '新规则';

  @override
  String get rulesWords => '付款中的词';

  @override
  String get rulesWordsHint => '例如商店名称';

  @override
  String get rangeAny => '任何时间';

  @override
  String get rangeOwn => '选择日期范围';

  @override
  String get rangeFirst => '第一天';

  @override
  String get rangeLast => '最后一天';

  @override
  String get accountsTitle => '账户';

  @override
  String get accountsField => '账户';

  @override
  String get accountsNone => '无账户';

  @override
  String get accountsNew => '新建账户';

  @override
  String get accountsEdit => '编辑账户';

  @override
  String get accountsTotal => '所有账户合计';

  @override
  String get accountsBalance => '余额';

  @override
  String get accountsEmptyTitle => '你的钱都在哪里';

  @override
  String get accountsEmptyMessage => '添加银行账户、银行卡和现金，随时查看里面有多少。';

  @override
  String get accountsNameHint => '例如：活期账户';

  @override
  String get accountsOpening => '最初的金额';

  @override
  String get accountsOpeningDetail => '在 Vaelo 中添加第一条记录之前的金额。';

  @override
  String get accountsHas => '存款';

  @override
  String get accountsOwes => '欠款';

  @override
  String get accountsGone => '已删除的账户';

  @override
  String get accountsNoMoves => '从此账户支出或存入的款项会显示在这里。';

  @override
  String get accountsDeleteTitle => '删除这个账户？';

  @override
  String get accountsDeleteMessage => '它的记录会保留，但不再属于任何账户。';

  @override
  String get transfersTitle => '转账';

  @override
  String get transferNew => '转账';

  @override
  String get transferEdit => '编辑转账';

  @override
  String get transferFrom => '转出';

  @override
  String get transferTo => '转入';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return '从 $name 转出';
  }

  @override
  String transferToName(String name) {
    return '转入 $name';
  }

  @override
  String get transferSame => '请选择两个不同的账户';

  @override
  String get transferNote => '转账既不算收入，也不算支出。';

  @override
  String get transferDeleteTitle => '删除这笔转账？';

  @override
  String get statementTitle => '银行账单';

  @override
  String get statementImport => '导入银行账单';

  @override
  String get statementImportDetail => '从银行文件添加付款：CSV、OFX、QIF、CAMT 或 MT940';

  @override
  String get statementEmpty => '没有找到付款。请选择银行的 CSV、OFX、QIF、CAMT 或 MT940 文件。';

  @override
  String get statementNothing => '按这些列找不到付款';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 笔新付款',
      zero: '没有新的付款',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 笔付款已在 Vaelo 中，将被跳过。',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已添加 $count 笔付款');
    return '$_temp0';
  }

  @override
  String get statementColumns => '文件中的列';

  @override
  String statementColumn(String number) {
    return '第 $number 列';
  }

  @override
  String get statementOrder => '日期顺序';

  @override
  String get statementDayFirst => '先日后月';

  @override
  String get statementMonthFirst => '先月后日';

  @override
  String get statementIncome => '收入单独一列';

  @override
  String get statementPlus => '没有负号的金额';

  @override
  String get subsTitle => '订阅';

  @override
  String get subsNew => '新建订阅';

  @override
  String get subsEdit => '编辑订阅';

  @override
  String get subsPerMonth => '每月';

  @override
  String get subsPerYear => '每年';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个使用中的订阅',
      zero: '没有使用中的订阅',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return '下一个：$name，$day';
  }

  @override
  String get subsUpcoming => '即将续订';

  @override
  String get subsPaused => '已暂停';

  @override
  String get subsOver => '已结束';

  @override
  String subsInstalment(String number, String total) {
    return '$number/$total';
  }

  @override
  String get subsEmptyTitle => '还没有要续订的内容';

  @override
  String get subsEmptyMessage => '添加你定期支付的项目。每次续订都会在当天记为一笔支出。';

  @override
  String get subsFieldName => '名称';

  @override
  String get subsFieldNameHint => '例如：音乐流媒体';

  @override
  String get subsFieldCycle => '付款周期';

  @override
  String get subsWeekly => '每周';

  @override
  String get subsMonthly => '每月';

  @override
  String get subsQuarterly => '每季度';

  @override
  String get subsYearly => '每年';

  @override
  String get subsPerWeekShort => '/ 周';

  @override
  String get subsPerMonthShort => '/ 月';

  @override
  String get subsPerQuarterShort => '/ 季度';

  @override
  String get subsPerYearShort => '/ 年';

  @override
  String get subsFieldStart => '首次付款';

  @override
  String get subsFieldStartDetail => '今天之前的续订不会记录';

  @override
  String get subsFieldNote => '备注';

  @override
  String get subsFieldNoteHint => '套餐、账号或取消方式';

  @override
  String get subsReminderDay => '当天';

  @override
  String get subsPause => '暂停';

  @override
  String get subsResume => '继续';

  @override
  String get subsPausedToast => '已暂停。继续之前不会续订。';

  @override
  String get subsResumedToast => '已继续';

  @override
  String get subsDeleteTitle => '删除这个订阅？';

  @override
  String get subsDeleteMessage => '已记录的付款会保留在历史中。';

  @override
  String subsRenews(String day) {
    return '续订日：$day';
  }

  @override
  String get subsBookedOnce => '续订会自动计入支出，且只计一次。';

  @override
  String get subsIncome => '固定收入';

  @override
  String get subsIncomeNew => '新建固定收入';

  @override
  String get subsIncomeEdit => '编辑固定收入';

  @override
  String subsIncomeNext(String day) {
    return '下次到账：$day';
  }

  @override
  String get subsIncomeDeleteTitle => '删除这项固定收入？';

  @override
  String get calendarTitle => '日历';

  @override
  String get calendarMonth => '月';

  @override
  String get calendarWeek => '周';

  @override
  String get calendarDay => '日';

  @override
  String get calendarPreviousDay => '前一天';

  @override
  String get calendarNextDay => '后一天';

  @override
  String get calendarNewEvent => '新建日程';

  @override
  String get calendarEditEvent => '编辑日程';

  @override
  String get calendarToday => '回到今天';

  @override
  String get calendarEvents => '日程';

  @override
  String get calendarFilterTasks => '任务';

  @override
  String get calendarFilterHabits => '习惯';

  @override
  String get calendarFilterGoals => '目标';

  @override
  String get calendarFilterMoney => '续订';

  @override
  String get calendarNothing => '没有安排';

  @override
  String get calendarNothingMessage => '自由的一天。享受它，或填满它。';

  @override
  String get calendarUpcoming => '即将到来的日程';

  @override
  String get calendarNoUpcoming => '未来 60 天没有日程。';

  @override
  String get calendarFieldTitle => '标题';

  @override
  String get calendarFieldTitleHint => '有什么安排？';

  @override
  String get calendarFieldAllDay => '全天';

  @override
  String get calendarFieldStarts => '开始';

  @override
  String get calendarFieldEnds => '结束';

  @override
  String get calendarFieldLocation => '地点';

  @override
  String get calendarFieldLocationHint => '在哪里？';

  @override
  String get calendarFieldNotes => '备注';

  @override
  String get calendarFieldNotesHint => '需要记住的事';

  @override
  String get calendarEndInvalid => '结束早于开始';

  @override
  String get calendarDeleteTitle => '删除这个日程？';

  @override
  String get calendarDeleteMessage => '日程及其提醒将被移除。';

  @override
  String get calendarGoalDue => '目标日期';

  @override
  String calendarMilestoneDue(String goal) {
    return '“$goal”的里程碑';
  }

  @override
  String get calendarHabitDone => '已完成';

  @override
  String get calendarRenewal => '订阅续订';

  @override
  String get calendarPreviousWeek => '上一周';

  @override
  String get calendarNextWeek => '下一周';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项',
      zero: '没有安排',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return '至 $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return '仅 $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day 及以后';
  }

  @override
  String get calendarDeleteAll => '所有日期';

  @override
  String get calendarFieldUntil => '重复截止日期';

  @override
  String get calendarSaveTitle => '要更改什么？';

  @override
  String get focusTitle => '专注';

  @override
  String get focusToday => '今日专注';

  @override
  String focusGoalOf(String goal) {
    return '目标 $goal';
  }

  @override
  String get focusStart => '开始专注';

  @override
  String get focusPhaseFocus => '专注';

  @override
  String get focusPhaseShortBreak => '短休息';

  @override
  String get focusPhaseLongBreak => '长休息';

  @override
  String focusRoundOf(String round, String rounds) {
    return '第 $round / $rounds 轮';
  }

  @override
  String get focusPause => '暂停';

  @override
  String get focusResume => '继续';

  @override
  String get focusFinish => '立即结束';

  @override
  String get focusSkipBreak => '跳过休息';

  @override
  String get focusFinishTitle => '结束这次专注？';

  @override
  String focusFinishMessage(String minutes) {
    return '已专注的 $minutes会保留下来。';
  }

  @override
  String get focusFinishShortMessage => '还不到一分钟，所以不会记录。';

  @override
  String get focusPausedState => '已暂停';

  @override
  String get focusReturn => '打开计时器';

  @override
  String focusEndsAt(String time) {
    return '$time 结束';
  }

  @override
  String focusSince(String time) {
    return '从 $time 起';
  }

  @override
  String get focusPlanTitle => '节奏';

  @override
  String get focusPlanEdit => '调整节奏';

  @override
  String get focusFieldLength => '专注';

  @override
  String get focusFieldShortBreak => '短休息';

  @override
  String get focusFieldLongBreak => '长休息';

  @override
  String get focusFieldRounds => '长休息前的轮数';

  @override
  String get focusFieldGoal => '每日目标';

  @override
  String get focusOpenEnded => '秒表';

  @override
  String get focusOpenEndedDetail => '一直计时，直到你完成';

  @override
  String get focusPresets => '你的节奏';

  @override
  String get focusPresetName => '将此节奏另存为…';

  @override
  String get focusAutoStart => '自动继续';

  @override
  String get focusAutoStartDetail => 'Vaelo 打开时，休息和专注轮次会自动衔接，无需点按';

  @override
  String get focusKeepAwake => '保持屏幕常亮';

  @override
  String get focusKeepAwakeDetail => '当计时器显示在屏幕上时';

  @override
  String get focusTask => '正在做';

  @override
  String get focusTaskNone => '不指定';

  @override
  String get focusTaskPick => '你要做什么？';

  @override
  String get focusDoneTitle => '做得好';

  @override
  String focusDoneMessage(String time) {
    return '全神贯注 $time。';
  }

  @override
  String get focusBreakDoneTitle => '精神好些了吗？';

  @override
  String get focusBreakDoneMessage => '休息结束。准备好就开始吧。';

  @override
  String get focusStartShortBreak => '开始短休息';

  @override
  String get focusStartLongBreak => '开始长休息';

  @override
  String get focusStartNext => '开始下一轮';

  @override
  String get focusLeave => '先到这里';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => '本周';

  @override
  String get focusGoalLine => '目标';

  @override
  String get focusHistory => '专注历史';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
      zero: '没有记录',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => '添加记录';

  @override
  String get focusSessionEdit => '编辑记录';

  @override
  String get focusSessionLength => '专注时长';

  @override
  String get focusSessionAhead => '这条记录的结束时间会在未来';

  @override
  String get focusAverage => '活跃日平均';

  @override
  String get focusBestDay => '最佳的一天';

  @override
  String get focusSessionFull => '完整完成';

  @override
  String get focusSessionPart => '提前结束';

  @override
  String get focusDeleteTitle => '删除这条记录？';

  @override
  String get focusDeleteMessage => '它的时长和 XP 会被移除。';

  @override
  String get focusEmptyTitle => '思考的空间';

  @override
  String get focusEmptyMessage => '选一件事，启动计时，其他的先等等。';

  @override
  String get focusExactTitle => '让计时器准时响起';

  @override
  String get focusExactMessage => '如果不允许设置精确闹钟，结束提示可能会延迟。';

  @override
  String get focusExactAllow => '允许';

  @override
  String get focusMinimize => '最小化';

  @override
  String get journalTitle => '日记';

  @override
  String get journalToday => '今天过得怎么样？';

  @override
  String get journalWrite => '写今天的日记';

  @override
  String get journalContinue => '继续写今天的日记';

  @override
  String get journalSearch => '搜索日记';

  @override
  String get journalMoodQuestion => '你感觉如何？';

  @override
  String get journalMoodRough => '难熬';

  @override
  String get journalMoodLow => '低落';

  @override
  String get journalMoodSteady => '平稳';

  @override
  String get journalMoodGood => '不错';

  @override
  String get journalMoodRadiant => '极好';

  @override
  String get journalHighlight => '今天最美好的时刻';

  @override
  String get journalHighlightHint => '小事也算';

  @override
  String get journalRating => '总的来说，今天过得怎样？';

  @override
  String journalRatingValue(String rating) {
    return '$rating / 10';
  }

  @override
  String get journalQuestions => '三个问题';

  @override
  String get journalOwnQuestions => '你自己的问题';

  @override
  String get journalOwnIntro => '日记每天都会问这些问题。';

  @override
  String get journalQuestionNew => '新问题';

  @override
  String get journalQuestionEdit => '编辑问题';

  @override
  String get journalQuestionHint => '例如：今天什么让我笑了？';

  @override
  String get journalQuestionDrop => '不再询问';

  @override
  String get journalQuestionsAside => '不再询问的问题';

  @override
  String get journalQuestionAgain => '重新询问';

  @override
  String get journalVaeloQuestions => 'Vaelo 的问题';

  @override
  String get journalVaeloQuestionsDetail => '每天三个，总是不同';

  @override
  String get journalAnswerHint => '你的回答';

  @override
  String get journalReflection => '还有什么想说的？';

  @override
  String get journalReflectionHint => '随意写。内容只留在你的设备上。';

  @override
  String get journalPromptGrateful => '今天你感恩什么？';

  @override
  String get journalPromptLearned => '今天你学到了什么？';

  @override
  String get journalPromptProud => '今天你为什么感到自豪？';

  @override
  String get journalPromptChallenge => '什么事很难？你是怎么应对的？';

  @override
  String get journalPromptEnergy => '什么给了你能量，什么消耗了它？';

  @override
  String get journalPromptKindness => '谁对你很好，或者你帮助了谁？';

  @override
  String get journalPromptDifferently => '如果重来，你会怎么做？';

  @override
  String get journalPromptLookingForward => '你在期待什么？';

  @override
  String get journalPromptLetGo => '今晚你可以放下什么？';

  @override
  String get journalEmptyTitle => '你的故事从这里开始';

  @override
  String get journalEmptyMessage => '每天几行真诚的话。已加密，只保存在这台设备上。';

  @override
  String get journalEntries => '日记';

  @override
  String get journalMonthEmpty => '这个月没有日记。';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '连续 $days 天');
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => '删除这篇日记？';

  @override
  String get journalNoWords => '只有心情';

  @override
  String get journalPrivate => '私密。永远不会离开这台设备。';

  @override
  String get journalFuture => '这一天还没有到来。';

  @override
  String get reviewTitle => '每周回顾';

  @override
  String get reviewScore => '本周得分';

  @override
  String reviewScoreUp(String points) {
    return '比前一周高 $points 分';
  }

  @override
  String reviewScoreDown(String points) {
    return '比前一周低 $points 分';
  }

  @override
  String get reviewScoreSame => '与前一周相同';

  @override
  String get reviewScoreNone => '数据还不够。开始计划、记录或专注后，得分就会出现。';

  @override
  String get reviewCompleted => '已完成';

  @override
  String get reviewPostponed => '已推迟';

  @override
  String get reviewHabitRate => '坚持的习惯';

  @override
  String get reviewFocusTime => '专注时间';

  @override
  String get reviewCompletedTasks => '你完成的事';

  @override
  String get reviewPostponedTasks => '推迟的事';

  @override
  String get reviewNoCompleted => '本周没有完成的任务。';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '还有 $count 项');
    return '$_temp0';
  }

  @override
  String get reviewHabits => '习惯';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done / $expected';
  }

  @override
  String get reviewGoals => '有进展的目标';

  @override
  String reviewGoalChange(String before, String after) {
    return '$before → $after';
  }

  @override
  String get reviewNoGoals => '本周没有目标有进展。';

  @override
  String get reviewMoney => '财务';

  @override
  String get reviewMoneyNet => '结余';

  @override
  String get reviewMood => '平均心情';

  @override
  String get reviewNotes => '你的笔记';

  @override
  String get reviewWins => '哪些事进展顺利？';

  @override
  String get reviewWinsHint => '大大小小的收获';

  @override
  String get reviewLessons => '你带走了什么？';

  @override
  String get reviewLessonsHint => '值得保留、改变或停止的事';

  @override
  String get reviewIntentions => '本周打算';

  @override
  String get reviewNextIntentions => '为下周设定';

  @override
  String get reviewIntentionHint => '一件重要的事';

  @override
  String get reviewIntentionRemove => '移除这项打算';

  @override
  String get reviewIntention => '打算';

  @override
  String get reviewNoIntentions => '本周没有设定。';

  @override
  String get achTitle => '成就';

  @override
  String achLevel(String level) {
    return '$level 级';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '距离 $level 级还差 $xp XP';
  }

  @override
  String get achBadges => '徽章';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked / $total';
  }

  @override
  String get achGroupTasks => '把事做完';

  @override
  String get achGroupHabits => '习惯';

  @override
  String get achGroupFocus => '专注';

  @override
  String get achGroupGoals => '目标';

  @override
  String get achGroupReflection => '反思';

  @override
  String get achGroupConsistency => '坚持';

  @override
  String achProgress(String value, String target) {
    return '$value / $target';
  }

  @override
  String achUnlockedOn(String day) {
    return '获得于 $day';
  }

  @override
  String get achLocked => '尚未获得';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => '色彩世界';

  @override
  String get achRewardsMessage => '升级可为整个应用解锁新的颜色。';

  @override
  String achRewardLocked(String level) {
    return '$level 级解锁';
  }

  @override
  String get achRewardApplied => '使用中';

  @override
  String get achHistory => 'XP 历史';

  @override
  String get achHistoryEmpty => '只要完成一件事，XP 就会出现在这里。';

  @override
  String get achXpWeek => '最近 7 天的 XP';

  @override
  String get achSourceTask => '完成任务';

  @override
  String get achSourceHabit => '坚持习惯';

  @override
  String get achSourceFocus => '专注';

  @override
  String get achSourceGoal => '达成目标';

  @override
  String get achSourceMilestone => '到达里程碑';

  @override
  String get achSourceJournal => '日记';

  @override
  String get achSourceReview => '每周回顾';

  @override
  String get achSourceAchievement => '获得徽章';

  @override
  String get achUnlockedTitle => '获得徽章';

  @override
  String achLevelUpTitle(String level) {
    return '$level 级';
  }

  @override
  String get achLevelUpMessage => '你的坚持正在显现成果。';

  @override
  String achLevelUpReward(String name) {
    return '“$name”现已可在色彩世界中使用。';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '获得 $count 枚徽章');
    return '$_temp0';
  }

  @override
  String get achManyMessage => '最近收获满满。在“成就”里可以看到全部。';

  @override
  String get achContinue => '继续';

  @override
  String get achView => '查看全部';

  @override
  String get auraDawn => '晨曦';

  @override
  String get auraTide => '潮汐';

  @override
  String get auraPolar => '极光';

  @override
  String get auraRosewood => '玫瑰木';

  @override
  String get auraMeadow => '草地';

  @override
  String get auraTwilight => '暮光';

  @override
  String get auraSolar => '日光';

  @override
  String get badgeFirstStep => '第一步';

  @override
  String get badgeFirstStepInfo => '完成你的第一个任务';

  @override
  String get badgeSteadyHands => '稳稳的手';

  @override
  String get badgeSteadyHandsInfo => '完成 25 个任务';

  @override
  String get badgeCentury => '满一百';

  @override
  String get badgeCenturyInfo => '完成 100 个任务';

  @override
  String get badgeUnstoppable => '势不可挡';

  @override
  String get badgeUnstoppableInfo => '完成 500 个任务';

  @override
  String get badgeEyeOnTheBall => '盯紧目标';

  @override
  String get badgeEyeOnTheBallInfo => '完成 20 个高优先级任务';

  @override
  String get badgeThreeInARow => '连续三天';

  @override
  String get badgeThreeInARowInfo => '连续 3 天完成任务';

  @override
  String get badgeWeekOfWins => '胜利之周';

  @override
  String get badgeWeekOfWinsInfo => '连续 7 天完成任务';

  @override
  String get badgeMonthOfWins => '胜利之月';

  @override
  String get badgeMonthOfWinsInfo => '连续 30 天完成任务';

  @override
  String get badgeSeedPlanted => '播下种子';

  @override
  String get badgeSeedPlantedInfo => '第一次打卡一个习惯';

  @override
  String get badgeWeekStreak => '节奏';

  @override
  String get badgeWeekStreakInfo => '习惯连续达到 7';

  @override
  String get badgeTakingRoot => '扎下根来';

  @override
  String get badgeTakingRootInfo => '习惯连续达到 21';

  @override
  String get badgeSecondNature => '第二天性';

  @override
  String get badgeSecondNatureInfo => '习惯连续达到 66';

  @override
  String get badgeHundredCheckIns => '一百次';

  @override
  String get badgeHundredCheckInsInfo => '习惯打卡 100 次';

  @override
  String get badgeDeepBreath => '深呼吸';

  @override
  String get badgeDeepBreathInfo => '完成你的第一次专注';

  @override
  String get badgeInTheZone => '渐入佳境';

  @override
  String get badgeInTheZoneInfo => '一天内专注 2 小时';

  @override
  String get badgeTenHours => '深潜十小时';

  @override
  String get badgeTenHoursInfo => '累计专注 10 小时';

  @override
  String get badgeFiftyHours => '宁静大师';

  @override
  String get badgeFiftyHoursInfo => '累计专注 50 小时';

  @override
  String get badgeFirstMilestone => '踏上地图';

  @override
  String get badgeFirstMilestoneInfo => '到达你的第一个里程碑';

  @override
  String get badgeSummit => '顶峰';

  @override
  String get badgeSummitInfo => '达成一个目标';

  @override
  String get badgeMountainRange => '群山';

  @override
  String get badgeMountainRangeInfo => '达成 5 个目标';

  @override
  String get badgeDearDiary => '亲爱的日记';

  @override
  String get badgeDearDiaryInfo => '写下第一篇日记';

  @override
  String get badgeHonestWeek => '真诚的一周';

  @override
  String get badgeHonestWeekInfo => '连续 7 天写日记';

  @override
  String get badgePenInHand => '笔在手中';

  @override
  String get badgePenInHandInfo => '写 25 条笔记';

  @override
  String get badgeLookingBack => '回头看看';

  @override
  String get badgeLookingBackInfo => '写下第一次每周回顾';

  @override
  String get badgeFourSundays => '四个星期天';

  @override
  String get badgeFourSundaysInfo => '写 4 次每周回顾';

  @override
  String get badgeLevelFive => '冉冉升起';

  @override
  String get badgeLevelFiveInfo => '达到 5 级';

  @override
  String get badgeLevelTen => '正午时分';

  @override
  String get badgeLevelTenInfo => '达到 10 级';

  @override
  String get badgeSaveTheDate => '记下日子';

  @override
  String get badgeSaveTheDateInfo => '在日历中添加第一个日程';

  @override
  String get badgeWellPlanned => '井井有条';

  @override
  String get badgeWellPlannedInfo => '在日历中添加 25 个日程';

  @override
  String get badgeEveryCoin => '一分不差';

  @override
  String get badgeEveryCoinInfo => '记录第一笔收入或支出';

  @override
  String get badgeClearView => '心中有数';

  @override
  String get badgeClearViewInfo => '在 30 个不同的日子记录收支';

  @override
  String get badgeInThePlus => '有结余';

  @override
  String get badgeInThePlusInfo => '完成一个收入大于支出的月份';

  @override
  String get timelineTitle => '人生时间线';

  @override
  String get timelineTasks => '任务';

  @override
  String get timelineHabits => '习惯';

  @override
  String get timelineGoals => '目标';

  @override
  String get timelineFocus => '专注';

  @override
  String get timelineJournal => '日记';

  @override
  String get timelineNotes => '笔记';

  @override
  String get timelineMoney => '财务';

  @override
  String get timelineBadges => '徽章';

  @override
  String get timelineTaskDone => '完成了一个任务';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '连续记录达到 $days');
    return '$_temp0';
  }

  @override
  String get timelineMilestone => '到达一个里程碑';

  @override
  String get timelineGoal => '达成了一个目标';

  @override
  String timelineFocused(String time) {
    return '专注了 $time';
  }

  @override
  String get timelineJournalWritten => '写了日记';

  @override
  String get timelineNoteWritten => '写了一条笔记';

  @override
  String get timelineEvent => '日程';

  @override
  String get timelineReview => '回顾了一周';

  @override
  String timelineMoneyIn(String amount) {
    return '收入 $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return '支出 $amount';
  }

  @override
  String get timelineBadge => '获得了一枚徽章';

  @override
  String get timelineEmptyTitle => '你的时间线从今天开始';

  @override
  String get timelineEmptyMessage => '完成的任务、连续记录、笔记和里程碑都会汇集在这里。';

  @override
  String get timelineAllTime => '全部时间';

  @override
  String get statsTitle => '统计';

  @override
  String get statsDay => '日';

  @override
  String get statsWeek => '周';

  @override
  String get statsMonth => '月';

  @override
  String get statsYear => '年';

  @override
  String statsYearTitle(String year) {
    return '你的 $year';
  }

  @override
  String get statsYearBest => '最佳月份';

  @override
  String get statsYearHabit => '坚持最多的习惯';

  @override
  String get statsScore => '效率得分';

  @override
  String get statsScoreInfo => '得分如何计算';

  @override
  String get statsScoreExplain =>
      '得分由完成的任务（40）、坚持的习惯（30）、对照目标的专注（20）和写日记的天数（10）组成。你不使用的部分不计入，因此不会拉低得分。';

  @override
  String get statsNoData => '这段时间没有记录';

  @override
  String get statsNoDataMessage => '计划一个任务、打卡一个习惯，或专注一会儿。';

  @override
  String get statsGrowth => '成长趋势';

  @override
  String get statsTasks => '任务';

  @override
  String get statsTaskRate => '完成率';

  @override
  String get statsTasksDone => '每日完成数';

  @override
  String get statsTasksDoneMonth => '每月完成数';

  @override
  String statsDoneOf(String done, String total) {
    return '已完成 $done / $total';
  }

  @override
  String get statsHabits => '习惯';

  @override
  String get statsHabitRate => '成功率';

  @override
  String statsHabitDone(String done, String expected) {
    return '坚持 $done / $expected';
  }

  @override
  String get statsFocus => '专注';

  @override
  String get statsFocusPerDay => '每日专注';

  @override
  String get statsFocusPerMonth => '每月专注';

  @override
  String get statsGoals => '目标进度';

  @override
  String get statsMoney => '财务';

  @override
  String get statsMoneyPerDay => '每日支出';

  @override
  String get statsMood => '心情';

  @override
  String get statsPrevious => '上一时段';

  @override
  String get statsNext => '下一时段';

  @override
  String statsPoints(String points) {
    return '$points 分';
  }

  @override
  String statsVersusUp(String points) {
    return '比上一时段 +$points';
  }

  @override
  String statsVersusDown(String points) {
    return '比上一时段 −$points';
  }

  @override
  String get statsVersusSame => '与上一时段持平';

  @override
  String get dashMorning => '早上好';

  @override
  String get dashAfternoon => '下午好';

  @override
  String get dashEvening => '晚上好';

  @override
  String get dashNight => '夜深了';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$name，$greeting';
  }

  @override
  String get dashDone => '今日已完成';

  @override
  String get dashNothingPlanned => '还没有安排';

  @override
  String get dashClear => '今天的事都完成了';

  @override
  String get dashArcLabel => '今日进度';

  @override
  String get dashAgenda => '接下来';

  @override
  String get dashAgendaEmpty => '今天还空着。添加最重要的事吧。';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 项重点');
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => '即将到来';

  @override
  String get dashOverdue => '已逾期';

  @override
  String get dashOverdueMove => '全部移到今天';

  @override
  String get dashOverdueMoved => '已移到今天';

  @override
  String get dashHabits => '习惯';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done / $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '昨天错过了 $count 个习惯');
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => '从一个小习惯开始。';

  @override
  String get dashGoals => '目标';

  @override
  String get dashGoalsEmpty => '你想达成什么？';

  @override
  String get dashFocus => '今日专注';

  @override
  String get dashFocusStart => '开始';

  @override
  String get dashMoney => '本月财务';

  @override
  String dashMoneySpent(String month) {
    return '$month支出';
  }

  @override
  String dashMoneyEmpty(String month) {
    return '记下$month的第一笔支出。';
  }

  @override
  String get dashMood => '你好吗？';

  @override
  String get dashReviewReady => '每周回顾已准备好';

  @override
  String get dashReviewReadyMessage => '看看这一周过得如何，并为下一周做好准备。';

  @override
  String get dashIntentions => '本周打算';

  @override
  String get dashIntentionsEmpty => '选出本周重要的事。';

  @override
  String get dashSpark => '今日一思';

  @override
  String get dashMemories => '往日今天';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个月前',
      one: '1 个月前',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 年前',
      one: '1 年前',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => '自定义“今天”';

  @override
  String get dashCustomizeMessage => '拖动可排序。关闭你不需要的内容。';

  @override
  String get dashQuickTask => '任务';

  @override
  String get dashQuickHabit => '习惯';

  @override
  String get dashQuickGoal => '目标';

  @override
  String get dashQuickNote => '笔记';

  @override
  String get dashQuickExpense => '支出';

  @override
  String get dashQuickIncome => '收入';

  @override
  String get dashQuickEvent => '日程';

  @override
  String get dashQuickFocus => '专注';

  @override
  String get dashQuickJournal => '日记';

  @override
  String get dashCreateTitle => '你在想什么？';

  @override
  String get shareTitle => '要把它变成什么？';

  @override
  String get shareUnknown => 'Vaelo 无法打开此文件。';

  @override
  String get spark1 => '做完一件事，胜过开始五件事。';

  @override
  String get spark2 => '每天一小步，终会走出很远。';

  @override
  String get spark3 => '在觉得准备好之前就开始。';

  @override
  String get spark4 => '休息是工作的一部分，而不是逃离工作。';

  @override
  String get spark5 => '趁一天还年轻，先做难的事。';

  @override
  String get spark6 => '你重复什么，就会成为什么。';

  @override
  String get spark7 => '给一天留点空间，让好运进来。';

  @override
  String get spark8 => '进步喜欢有伴。把新习惯和你已经在做的事连在一起。';

  @override
  String get spark9 => '清晰的计划是一种平静。';

  @override
  String get spark10 => '你不必做完所有事，只需做下一件。';

  @override
  String get spark11 => '专注是最稀有的礼物，把它给一件事。';

  @override
  String get spark12 => '昨天是一堂课，不是一纸判决。';

  @override
  String get spark13 => '让它容易开始，难以跳过。';

  @override
  String get spark14 => '说一次不，就是对更好的事说好。';

  @override
  String get spark15 => '慢则稳，稳则达。';

  @override
  String get spark16 => '为平凡的日子喝彩，是它们撑起了其他日子。';

  @override
  String get spark17 => '如果只要两分钟，那就现在花这两分钟。';

  @override
  String get spark18 => '太阳静静升起，好的工作也是如此。';

  @override
  String get spark19 => '结束这一天，然后放下它。';

  @override
  String get spark20 => '好奇心会比压力带你走得更远。';

  @override
  String get spark21 => '写下来，心里就能放下。';

  @override
  String get hubTitle => '空间';

  @override
  String get hubPlan => '计划';

  @override
  String get hubReflect => '反思';

  @override
  String get hubGrow => '成长';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '今天 $count 个日程',
      zero: '今天没有日程',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个进行中的目标',
      zero: '没有进行中的目标',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条笔记',
      zero: '还没有笔记',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '本月已花 $amount';
  }

  @override
  String hubFocus(String time) {
    return '今天 $time';
  }

  @override
  String get hubFocusRunning => '正在计时';

  @override
  String get hubJournalToday => '今天已写';

  @override
  String get hubJournalOpen => '今天还没写';

  @override
  String hubReview(String day) {
    return '$day 那一周';
  }

  @override
  String hubAchievements(String level) {
    return '$level 级';
  }

  @override
  String hubTimelineSince(String date) {
    return '从 $date 起';
  }

  @override
  String get hubStatistics => '报告与成长';

  @override
  String get hubSettings => '外观、提醒、备份';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsName => '你的名字';

  @override
  String get settingsNameHint => 'Vaelo 这样称呼你';

  @override
  String get settingsNameNone => '未设置';

  @override
  String get settingsAppearance => '外观';

  @override
  String get settingsThemeSystem => '系统';

  @override
  String get settingsThemeLight => '浅色';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsPureBlack => '纯黑';

  @override
  String get settingsPureBlackDetail => '在 OLED 屏幕上更省电';

  @override
  String get settingsReducedEffects => '减少效果';

  @override
  String get settingsReducedEffectsDetail => '减少模糊和动效，在旧手机上更流畅';

  @override
  String get settingsCelebrations => '庆祝';

  @override
  String get settingsCelebrationsDetail => '每次获得新等级和徽章时显示消息';

  @override
  String get settingsRegion => '语言与地区';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsLanguageName => '简体中文';

  @override
  String get settingsLanguageSystem => '跟随设备';

  @override
  String get settingsCurrency => '货币';

  @override
  String get settingsCurrencyDetail => '只更改符号，金额保持不变';

  @override
  String get settingsOrganize => '整理';

  @override
  String get settingsNotifications => '通知';

  @override
  String get settingsNotificationsOn => '开';

  @override
  String get settingsNotificationsOff => '关';

  @override
  String get settingsData => '数据与备份';

  @override
  String get settingsAbout => '关于 Vaelo';

  @override
  String get settingsMore => '更多';

  @override
  String get settingsFirstWeekday => '每周开始于';

  @override
  String get settingsDayHours => '我的一天';

  @override
  String get settingsDayHoursDetail => '“今天”里的弧线从第一个时间走到第二个时间。';

  @override
  String get settingsSwipeRight => '向右滑动任务';

  @override
  String get settingsSwipeLeft => '向左滑动任务';

  @override
  String get settingsDayStart => '我的一天开始于';

  @override
  String get settingsDayEnd => '我的一天结束于';

  @override
  String get settingsLock => '应用锁';

  @override
  String get settingsLockDetail => '用指纹、面容或手机 PIN 码打开';

  @override
  String get settingsLockMissing => '请先为手机设置屏幕锁定。';

  @override
  String get settingsLockAfter => '锁定时间';

  @override
  String get settingsHideButtons => '提醒中不显示按钮';

  @override
  String get settingsHideButtonsDetail => '不打开应用，谁都无法完成或推迟任何事项。';

  @override
  String get settingsLockAtOnce => '立即';

  @override
  String get settingsHide => '在最近应用中隐藏';

  @override
  String get settingsHideDetail => '那里会显示一张空白卡片。在 Android 12 及更早版本上还会禁止截屏。';

  @override
  String get settingsHideTitles => '在提醒和小组件中隐藏标题';

  @override
  String get settingsHideTitlesDetail => '只说明有事要做，不显示具体内容。';

  @override
  String get settingsPromise => '你的数据如何受到保护';

  @override
  String get notifTitle => '通知';

  @override
  String get notifBlockedTitle => '通知已关闭';

  @override
  String get notifBlockedMessage => 'Android 目前不允许 Vaelo 通知你。';

  @override
  String get notifAllow => '允许';

  @override
  String get notifTopics => '提醒我';

  @override
  String get notifTopicTasks => '任务';

  @override
  String get notifTopicHabits => '习惯';

  @override
  String get notifTopicEvents => '日程';

  @override
  String get notifTopicSubscriptions => '订阅续订';

  @override
  String get notifTopicFocus => '专注与休息';

  @override
  String get notifTopicBudgets => '快用完的预算';

  @override
  String get notifTopicGoals => '目标和里程碑';

  @override
  String get notifSummary => '每日概览';

  @override
  String get notifSummaryDetail => '每天在此时间告诉你当天的安排';

  @override
  String get notifSnooze => '稍后提醒间隔';

  @override
  String get notifSnoozeDetail => '推迟提醒时使用';

  @override
  String get notifAllDay => '全天项目的提醒时间';

  @override
  String get notifAllDayDetail => '没有时间的任务和日程，以及续订';

  @override
  String get notifExact => '精确时间';

  @override
  String get notifExactOn => '提醒会准时到分钟';

  @override
  String get notifExactOff => 'Android 可能会将提醒延迟几分钟';

  @override
  String get notifLocal => '所有提醒都在这台设备上创建，不会通过互联网发送任何内容。';

  @override
  String get notifJournalDetail => '每天提醒，已写过则不提醒';

  @override
  String get notifReviewDetail => '每周的最后一天';

  @override
  String get notifBackupDetail => '上次备份 30 天后';

  @override
  String get dataTitle => '数据与备份';

  @override
  String get dataBackup => '备份';

  @override
  String get dataBackupCreate => '创建备份';

  @override
  String get dataBackupPlain => '没有密码，拿到文件的人都能读取。';

  @override
  String get dataBackupSaved => '备份已保存';

  @override
  String get dataRestore => '恢复备份';

  @override
  String get dataRestoreDetail => '替换这台设备上的内容';

  @override
  String get dataRestoreParts => '要恢复哪些内容？';

  @override
  String get dataRestoreTitle => '恢复这个备份？';

  @override
  String dataRestoreMessage(String date, String rows) {
    return '$date 的备份（$rows）。Vaelo 中现有的所有内容都会被替换。';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return '$date 的备份中这些部分的内容将取代现有内容：$parts。其他一切保持不变。';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 条记录');
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => '恢复';

  @override
  String get dataRestored => '备份已恢复';

  @override
  String get dataExport => '导出';

  @override
  String get dataExportDetail => '适用于电子表格的 CSV 文件';

  @override
  String get dataExportTasks => '任务';

  @override
  String get dataExportHabits => '习惯记录';

  @override
  String get dataExportMoney => '财务记录';

  @override
  String get dataExportFocus => '专注记录';

  @override
  String get dataExportSaved => '文件已保存';

  @override
  String get dataExportPages => 'PDF 或文本文件';

  @override
  String get dataExportNotesPhotos => '不含照片。单独保存一篇笔记时可以连同照片一起保存。';

  @override
  String get exportFormat => '保存为';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => '在纸上和任何屏幕上都好看';

  @override
  String get exportText => '文本文件';

  @override
  String get exportTextDetail => '只有文字，到处都能打开';

  @override
  String get exportNothing => '还没有可以保存的内容。';

  @override
  String get calendarFileExport => '导出日历';

  @override
  String get calendarFileExportDetail => '供其他日历应用使用的日程和未完成任务（.ics）';

  @override
  String get calendarFileImport => '导入日历';

  @override
  String get calendarFileImportDetail => '从 .ics 文件添加日程和任务';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '添加 $count 个条目？');
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Vaelo 中已有的内容保持不变。';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 个条目已存在，将被跳过。',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 个条目的重复方式 Vaelo 不支持，只会添加第一个日期。',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已添加 $count 个条目');
    return '$_temp0';
  }

  @override
  String get calendarFileNone => '此文件中没有新内容。';

  @override
  String get calendarFileError => '此文件不是日历。';

  @override
  String get dataReset => '重新开始';

  @override
  String get dataResetAction => '删除所有数据';

  @override
  String get dataResetDetail => '清除所有任务、笔记、记录和设置';

  @override
  String get dataResetTitle => '删除全部内容？';

  @override
  String get dataResetMessage => 'Vaelo 中的所有数据将从这台设备上永久删除。如果以后可能需要，请先创建备份。';

  @override
  String get dataResetAgainTitle => '确定吗？';

  @override
  String get dataResetAgainMessage => '这是最后一步，无法撤销。';

  @override
  String get dataResetConfirm => '全部删除';

  @override
  String get dataErrorNotJson => '这个文件不是 Vaelo 备份。';

  @override
  String get dataErrorNewer => '这个备份来自更新版本的 Vaelo。请先更新应用。';

  @override
  String get dataErrorCorrupted => '这个备份已损坏。你现有的数据没有改变。';

  @override
  String get dataErrorSave => '无法保存文件。';

  @override
  String get dataErrorRead => '无法读取文件。';

  @override
  String get dataErrorPassword => '这个密码无法打开此备份。';

  @override
  String get dataErrorTooLarge => '此文件对 Vaelo 来说太大了。';

  @override
  String get passwordField => '密码';

  @override
  String get passwordRepeat => '再次输入密码';

  @override
  String get passwordShow => '显示密码';

  @override
  String get passwordHide => '隐藏密码';

  @override
  String passwordShort(int count) {
    return '至少使用 $count 个字符';
  }

  @override
  String get passwordDiffers => '两次输入的密码不一致';

  @override
  String get dataBackupWithPassword => '加密码保存';

  @override
  String get dataBackupWithout => '不加密码保存';

  @override
  String get dataBackupPasswordNote => '备份只能用这个密码打开。没有人能找回它，请妥善保管。';

  @override
  String get dataBackupNone => '还没有备份';

  @override
  String dataBackupLast(String date) {
    return '上次备份：$date';
  }

  @override
  String get autoBackup => '自动备份';

  @override
  String get autoBackupOff => '每天在你选择的文件夹中保存一份副本';

  @override
  String autoBackupOn(String folder) {
    return '每天保存到“$folder”，保留最近几天、几周和几个月的备份。';
  }

  @override
  String get autoBackupFailed => '上一份副本未能保存';

  @override
  String get autoBackupNow => '立即保存一份副本';

  @override
  String get autoBackupChange => '更改文件夹或密码';

  @override
  String get autoBackupStop => '关闭';

  @override
  String get autoBackupStarted => '自动备份已开启';

  @override
  String get autoBackupFolderError => 'Vaelo 无法在此文件夹中保存内容。请选择其他文件夹。';

  @override
  String get autoBackupToast => '自动备份未能保存。请检查文件夹。';

  @override
  String get autoBackupLost => '自动备份已停止。请重新设置。';

  @override
  String get dataPasswordTitle => '此备份有密码';

  @override
  String get dataPasswordOpen => '打开';

  @override
  String dataRestoreUndoNote(int days) {
    return '$days 天内可以撤销。';
  }

  @override
  String get dataUndoRestore => '撤销上次恢复';

  @override
  String dataUndoRestoreDetail(String day) {
    return '恢复于：$day';
  }

  @override
  String get dataUndoRestoreMessage => '恢复之前 Vaelo 中的内容会回来，并替换现在的内容。';

  @override
  String get vaultAside => '未能打开的数据';

  @override
  String vaultAsideDetail(String day) {
    return '保留日期：$day。点按可重试。';
  }

  @override
  String get vaultAsideTitle => '要恢复这些数据吗？';

  @override
  String get vaultAsideMessage => '它会替换 Vaelo 中现有的所有内容。';

  @override
  String get vaultAsideFailed => '这些数据仍然无法打开。';

  @override
  String get dataSamples => '删除示例数据';

  @override
  String get dataSamplesDetail => '你自己添加或编辑过的内容会保留';

  @override
  String get dataSamplesTitle => '删除示例数据？';

  @override
  String get dataSamplesMessage => '所有未编辑过的示例都会永久删除，连同它们带来的 XP 和徽章。你自己的内容会保留。';

  @override
  String get dataSamplesDone => '示例数据已删除';

  @override
  String get searchHint => '搜索全部内容';

  @override
  String get searchIdleTitle => '你在找什么？';

  @override
  String get searchIdleMessage => '任务、习惯、目标、笔记、日程、财务和日记，一处搜索。';

  @override
  String get searchNothingMessage => '换一个词或更短的词试试。';

  @override
  String get searchRecent => '最近搜索';

  @override
  String get searchForget => '清除';

  @override
  String get widgetAllDone => '今天的事都完成了';

  @override
  String get widgetFree => '没有安排';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 件待办');
    return '$_temp0';
  }

  @override
  String get widgetStale => '打开 Vaelo 查看今天';

  @override
  String get lockTitle => 'Vaelo 已锁定';

  @override
  String get lockOpen => '解锁';

  @override
  String get lockReason => '解锁 Vaelo';

  @override
  String get lockGone => '这部手机已没有屏幕锁定，因此应用锁已关闭。';

  @override
  String get trashToast => '已删除';

  @override
  String get trashRestored => '已找回';

  @override
  String get trashTitle => '最近删除';

  @override
  String trashNote(int days) {
    return '$days 天内可以在“数据与备份”中找回。';
  }

  @override
  String get trashDayTaken => '这一天已经有日记了，请先删除那一篇。';

  @override
  String get trashEventGone => '这个日期所属的日程已经不在了。请先恢复那个日程。';

  @override
  String get trashEmptyAction => '清空';

  @override
  String get trashEmptyTitle => '这里什么都没有';

  @override
  String trashEmptyMessage(int days) {
    return '删除的内容会在这里保留 $days 天，然后永久消失。';
  }

  @override
  String trashDeletedOn(String day) {
    return '删除于：$day';
  }

  @override
  String get csvDate => '日期';

  @override
  String get csvTitle => '标题';

  @override
  String get csvDone => '完成';

  @override
  String get csvDue => '截止';

  @override
  String get csvPriority => '优先级';

  @override
  String get csvCategory => '类别';

  @override
  String get csvTags => '标签';

  @override
  String get csvHabit => '习惯';

  @override
  String get csvCount => '次数';

  @override
  String get csvTarget => '目标';

  @override
  String get csvProgress => '以百分比表示的进度';

  @override
  String get csvRating => '评分';

  @override
  String get csvText => '文本';

  @override
  String get csvType => '类型';

  @override
  String get csvAmount => '金额';

  @override
  String get csvCurrency => '货币';

  @override
  String get csvDescription => '描述';

  @override
  String get csvStart => '开始';

  @override
  String get csvEnd => '结束';

  @override
  String get csvMinutes => '分钟';

  @override
  String get csvTask => '任务';

  @override
  String get csvYes => '是';

  @override
  String get csvNo => '否';

  @override
  String get aboutTitle => '关于';

  @override
  String get aboutTagline => '你的一天，恰到好处的光。';

  @override
  String aboutVersion(String version, String build) {
    return '版本 $version ($build)';
  }

  @override
  String get aboutDescription => 'Vaelo 将任务、习惯、目标、笔记、财务和专注汇集在一个安静的地方。无需账号，也无需联网。';

  @override
  String get aboutPrivacy => '隐私';

  @override
  String get aboutLicenses => '开源许可';

  @override
  String get errorsTitle => '错误列表';

  @override
  String get errorsNote => '此列表只保存在你的手机上。它只记录应用中出错的位置，不包含你写的任何内容。反馈问题时，你可以保存并一起发送。';

  @override
  String get errorsEmptyTitle => '没有错误';

  @override
  String get errorsEmptyMessage => '如果出现问题，会记录在这里。';

  @override
  String get errorsClear => '清除列表';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 个许可');
    return '$_temp0';
  }

  @override
  String get aboutSource => '免费开源，采用 MIT 许可证';

  @override
  String get creditsTitle => '致谢';

  @override
  String get creditsRole => '开发者';

  @override
  String creditsText(String name) {
    return 'Vaelo 由 $name 设计和开发。';
  }

  @override
  String get creditsOpen => '打开 GitHub 主页';

  @override
  String get creditsFailed => '没有应用可以打开这个链接。';

  @override
  String get privacyTitle => '隐私';

  @override
  String get privacyIntro => 'Vaelo 的设计初衷，是让你的生活始终属于你。';

  @override
  String get privacyLocalTitle => '一切都留在这里';

  @override
  String get privacyLocal => '你的数据只保存在这台设备上。没有账号，没有服务器，也没有云端。';

  @override
  String get privacyEncryptedTitle => '加密存储';

  @override
  String get privacyEncrypted => '数据库使用随机密钥加密，该密钥由 Android Keystore 保护。';

  @override
  String get privacyOfflineTitle => '没有联网权限';

  @override
  String get privacyOffline => 'Vaelo 无法联网。没有分析，没有广告，没有跟踪。';

  @override
  String get privacyRemindersTitle => '本地提醒';

  @override
  String get privacyReminders =>
      '通知在你的设备上创建；如果你在 Android 中这样设置，锁屏上会隐藏通知内容。为了显示提醒和小组件，相关标题也会保存在加密数据库之外、其他应用无法读取的文件夹中。';

  @override
  String get privacyBackupTitle => '副本由你决定';

  @override
  String get privacyBackup =>
      '只有当你创建备份、为自动备份选择文件夹或将内容保存为文件时，数据才会离开 Vaelo。此应用已关闭 Android 的自动云备份。';

  @override
  String get welcomeTitle => '欢迎使用 Vaelo';

  @override
  String get welcomeMessage => '任务、习惯、目标、笔记、财务和专注。一个安静的地方，完全在你的手机上。';

  @override
  String get welcomeStart => '开始使用';

  @override
  String get welcomePointOffline => '无需联网，无需账号';

  @override
  String get welcomePointPrivate => '已加密，只在这台设备上';

  @override
  String get welcomePointTogether => '一切相连，一目了然';

  @override
  String get setupTitle => '变成你的样子';

  @override
  String get setupName => 'Vaelo 该怎么称呼你？';

  @override
  String get setupNameHint => '你的名字（可选）';

  @override
  String get setupTheme => '你喜欢哪种光线？';

  @override
  String get setupCurrency => '你的货币';

  @override
  String get setupContinue => '继续';

  @override
  String get readyTitle => '准备好就开始';

  @override
  String get readyMessage => '从空白页开始，或先用示例数据逛一逛。';

  @override
  String get readyFresh => '从头开始';

  @override
  String get readySample => '用示例数据体验';

  @override
  String get readySampleNote => '你可以随时在“设置”的“数据与备份”中删除示例数据。';

  @override
  String get readyRestore => '我有备份';

  @override
  String get readyLoading => '正在准备你的一天…';

  @override
  String get sampleHabitWalk => '晨间散步';

  @override
  String get sampleHabitRead => '读 20 页书';

  @override
  String get sampleHabitWater => '喝水';

  @override
  String get sampleHabitStrength => '力量训练';

  @override
  String get sampleHabitMeditate => '冥想';

  @override
  String get sampleHabitPlan => '计划明天';

  @override
  String get sampleGoalRun => '跑 10 公里';

  @override
  String get sampleGoalRunInfo => '循序渐进：每周两次轻松跑，一次长跑。';

  @override
  String get sampleGoalRunUnit => '公里';

  @override
  String get sampleGoalPortfolio => '发布我的作品集';

  @override
  String get sampleGoalPortfolioInfo => '一个小网站，放上让我自豪的五个项目。';

  @override
  String get sampleGoalPortfolioStep1 => '选出五个项目';

  @override
  String get sampleGoalPortfolioStep2 => '写案例介绍';

  @override
  String get sampleGoalPortfolioStep3 => '设计首页';

  @override
  String get sampleGoalPortfolioStep4 => '制作并在手机上测试';

  @override
  String get sampleGoalPortfolioStep5 => '发布并分享';

  @override
  String get sampleGoalTrip => '为日本之行存钱';

  @override
  String get sampleGoalTripInfo => '春天的两周：东京、京都和海边。';

  @override
  String get sampleGoalPhoto => '完成摄影课程';

  @override
  String get sampleGoalPhotoStep1 => '光线与构图';

  @override
  String get sampleGoalPhotoStep2 => '街头摄影';

  @override
  String get sampleGoalPhotoStep3 => '结业作品';

  @override
  String get sampleTaskSlides => '完成季度演示文稿';

  @override
  String get sampleTaskSlidesInfo => '控制在十页以内，从客户故事讲起。';

  @override
  String get sampleTaskSlidesStep1 => '更新数字';

  @override
  String get sampleTaskSlidesStep2 => '简化图表';

  @override
  String get sampleTaskSlidesStep3 => '出声排练一遍';

  @override
  String get sampleTaskInbox => '回复三封重要邮件';

  @override
  String get sampleTaskStandup => '团队碰头会';

  @override
  String get sampleTaskCase => '写第二个案例介绍';

  @override
  String get sampleTaskGroceries => '采购一周的食品';

  @override
  String get sampleTaskPlants => '给植物浇水';

  @override
  String get sampleTaskCall => '给奶奶打电话';

  @override
  String get sampleTaskDentist => '预约汽车年检';

  @override
  String get sampleTaskBill => '寄出发票';

  @override
  String get sampleTaskHero => '画作品集首页草图';

  @override
  String get sampleTaskShoes => '买新跑鞋';

  @override
  String get sampleTaskHotel => '比较京都的酒店';

  @override
  String get sampleTaskReport => '审阅团队报告';

  @override
  String get sampleTaskPassport => '更换护照';

  @override
  String get samplePast1 => '准备会议议程';

  @override
  String get samplePast2 => '整理电脑桌面';

  @override
  String get samplePast3 => '交电费';

  @override
  String get samplePast4 => '列出博客文章提纲';

  @override
  String get samplePast5 => '修厨房的灯';

  @override
  String get samplePast6 => '备份照片';

  @override
  String get samplePast7 => '给设计团队反馈';

  @override
  String get samplePast8 => '取包裹';

  @override
  String get samplePast9 => '计划周末出行';

  @override
  String get samplePast10 => '更新项目时间表';

  @override
  String get samplePast11 => '收拾工作区';

  @override
  String get samplePast12 => '学十个新单词';

  @override
  String get samplePast13 => '准备明天的午餐';

  @override
  String get samplePast14 => '写版本说明';

  @override
  String get samplePast15 => '还图书馆的书';

  @override
  String get samplePast16 => '拉伸十分钟';

  @override
  String get sampleTagDeep => '深度工作';

  @override
  String get sampleTagQuick => '很快';

  @override
  String get sampleTagTravel => '旅行';

  @override
  String get sampleTagKitchen => '厨房';

  @override
  String get sampleNoteKyotoTitle => '京都四日';

  @override
  String get sampleNoteKyoto => '早点出发\n• 八点前到伏见稻荷\n• 第二天去宇治喝茶\n• 留一个下午不做计划\n寺庙后面安静的小街才是最美的。';

  @override
  String get sampleNoteIdeasTitle => '作品集想法';

  @override
  String get sampleNoteIdeas => '展示过程，而不只是结果。\n每个项目一页，用一句话说明它为什么重要。';

  @override
  String get sampleNoteMarketTitle => '周末市集';

  @override
  String get sampleNoteMarket1 => '番茄';

  @override
  String get sampleNoteMarket2 => '新鲜罗勒';

  @override
  String get sampleNoteMarket3 => '酸面包';

  @override
  String get sampleNoteMarket4 => '橄榄';

  @override
  String get sampleNotePastaTitle => '柠檬意面';

  @override
  String get sampleNotePasta => '先放柠檬皮，最后放汁。留一杯煮面水，全部在锅里收尾。';

  @override
  String get sampleNoteBooksTitle => '想读的书';

  @override
  String get sampleNoteBooks1 => '一本海边的小说';

  @override
  String get sampleNoteBooks2 => '关于建筑的书';

  @override
  String get sampleNoteBooks3 => '火车上读的散文';

  @override
  String get sampleNoteMeetingTitle => '团队工作坊';

  @override
  String get sampleNoteMeeting => '决定\n• 先上线新的引导页\n• 月底前找五个人测试';

  @override
  String get sampleNoteQuoteTitle => '值得记住';

  @override
  String get sampleNoteQuote => '清晰来自行动，而不是来自思考行动。';

  @override
  String get sampleMoneySalary => '工资';

  @override
  String get sampleMoneyFreelance => '标志设计';

  @override
  String get sampleMoneyRent => '房租';

  @override
  String get sampleMoneyMarket => '农贸市场';

  @override
  String get sampleMoneySupermarket => '超市';

  @override
  String get sampleMoneyTrain => '火车票';

  @override
  String get sampleMoneyFuel => '加油';

  @override
  String get sampleMoneyCoffee => '和朋友喝咖啡';

  @override
  String get sampleMoneyDinner => '外出晚餐';

  @override
  String get sampleMoneyLunch => '街角小店午餐';

  @override
  String get sampleMoneyCinema => '电影院';

  @override
  String get sampleMoneyBooks => '书店';

  @override
  String get sampleMoneyPharmacy => '药店';

  @override
  String get sampleMoneyShoes => '冬季外套';

  @override
  String get sampleSubMusic => '音乐流媒体';

  @override
  String get sampleSubCloud => '云存储';

  @override
  String get sampleSubGym => '攀岩馆';

  @override
  String get sampleSubMagazine => '设计杂志';

  @override
  String get sampleAccountBank => '活期账户';

  @override
  String get sampleAccountCash => '现金';

  @override
  String get sampleAccountSavings => '储蓄';

  @override
  String get sampleEventDinner => '和 Maya 吃晚餐';

  @override
  String get sampleEventDinnerPlace => '小花园';

  @override
  String get sampleEventWorkshop => '团队工作坊';

  @override
  String get sampleEventWorkshopPlace => '4 号会议室';

  @override
  String get sampleEventDentist => '牙医';

  @override
  String get sampleEventTrip => '山中周末';

  @override
  String get sampleEventConcert => '露天音乐会';

  @override
  String get sampleDay1 => '在大家醒来之前，晒着太阳喝咖啡。';

  @override
  String get sampleDay2 => '演示比预想的还要顺利。';

  @override
  String get sampleDay3 => '和老朋友打了很久的电话。';

  @override
  String get sampleDay4 => '找到了困扰我们一周的那个错误。';

  @override
  String get sampleDay5 => '做了一道新菜，成功了。';

  @override
  String get sampleDay6 => '跑得比以往任何时候都远。';

  @override
  String get sampleDay7 => '一个没有屏幕的夜晚。';

  @override
  String get sampleDay8 => '有人为一件我已经忘记的小事感谢了我。';

  @override
  String get sampleDay9 => '一本好书的第一页。';

  @override
  String get sampleDay10 => '窗上的雨，哪里也不用去。';

  @override
  String get sampleReflection1 => '平静的一天。我发现手机放在另一个房间时，工作效率更高。';

  @override
  String get sampleReflection2 => '会议太多，但走路回家让一切回到了原位。';

  @override
  String get sampleReflection3 => '我想让早晨慢下来，它决定了接下来的一天。';

  @override
  String get sampleAnswer1 => '今天有足够的时间。';

  @override
  String get sampleAnswer2 => '开始就是大半的工作。';

  @override
  String get sampleWin1 => '坚持了散步，也完成了演示文稿。';

  @override
  String get sampleWin2 => '三个晚上真正专注于作品集。';

  @override
  String get sampleLesson1 => '星期一少安排一些事。';

  @override
  String get sampleLesson2 => '上午专注，下午开会。';

  @override
  String get sampleIntention1 => '完成第二个案例介绍';

  @override
  String get sampleIntention2 => '两次跑步和一次长散步';

  @override
  String get sampleIntention3 => '一个离线的夜晚';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => '關閉';

  @override
  String get commonBack => '返回';

  @override
  String get commonCancel => '取消';

  @override
  String get commonSave => '儲存';

  @override
  String get commonDone => '完成';

  @override
  String get commonDelete => '刪除';

  @override
  String get commonEdit => '編輯';

  @override
  String get commonClear => '清除';

  @override
  String get commonUndo => '復原';

  @override
  String get commonRedo => '重做';

  @override
  String get commonAdd => '新增';

  @override
  String get tasksDuplicate => '建立副本';

  @override
  String get commonNone => '無';

  @override
  String get commonAll => '全部';

  @override
  String get commonMore => '更多選項';

  @override
  String get commonSearch => '搜尋';

  @override
  String get commonFilter => '篩選';

  @override
  String get commonLoading => '載入中';

  @override
  String get commonSeeAll => '查看全部';

  @override
  String get commonOff => '關';

  @override
  String get commonOn => '開';

  @override
  String get commonDecrease => '減少';

  @override
  String get commonIncrease => '增加';

  @override
  String get commonRequired => '此欄位為必填';

  @override
  String get commonDiscardTitle => '捨棄變更？';

  @override
  String get commonDiscardMessage => '在這裡做的變更不會儲存。';

  @override
  String get commonDiscard => '捨棄';

  @override
  String get commonNoResults => '找不到結果';

  @override
  String get commonNoResultsMessage => '換個詞試試，或減少篩選條件。';

  @override
  String get errorTitle => '出了點問題';

  @override
  String get errorMessage => '你的資料安全地保存在這部裝置上。請再試一次。';

  @override
  String get errorRetry => '重試';

  @override
  String get vaultTitle => 'Vaelo 無法開啟你的資料';

  @override
  String get vaultMessage => '無法讀取保護資料的金鑰。沒有任何內容被刪除。重新啟動手機通常就能解決。';

  @override
  String get vaultMessageKeyGone => '保護資料的金鑰已不存在，因此再也沒有人能開啟這些資料。只有備份才能找回。';

  @override
  String get vaultMessageFull => '手機沒有剩餘空間了。沒有任何內容被刪除。請騰出一些空間，然後重試。';

  @override
  String get vaultMessageUpgrade => '無法為此版本的 Vaelo 準備你的資料。資料仍在原處，沒有變動。請重新啟動手機，然後重試。';

  @override
  String get vaultMessageOther => '開啟資料時發生問題。沒有任何內容被刪除。重新啟動手機通常就能解決。';

  @override
  String get vaultRetry => '重試';

  @override
  String get saveFailed => '無法儲存，請再試一次。';

  @override
  String get saveRetrying => '尚未儲存，Vaelo 會繼續嘗試。';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 段未儲存的文字已存為筆記。',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return '無法開啟的資料將被刪除，並以 $date 的備份（$rows）取代。';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return '無法開啟的資料將另外保留 $days 天，並以 $date 的備份（$rows）取代。';
  }

  @override
  String get vaultResetMessage => '無法開啟的資料將永久刪除，Vaelo 會從空白開始。';

  @override
  String vaultResetAside(int days) {
    return '無法開啟的資料將另外保留 $days 天，Vaelo 會從空白開始。你可以在「設定 → 資料與備份」中再次嘗試開啟。';
  }

  @override
  String get dayToday => '今天';

  @override
  String get dayTomorrow => '明天';

  @override
  String get dayYesterday => '昨天';

  @override
  String get dayNextWeek => '下週';

  @override
  String get timeAllDay => '整天';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes 分鐘');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds 秒');
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours 小時');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours 小時');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes 分');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => '選擇日期';

  @override
  String get pickerTime => '選擇時間';

  @override
  String get pickerHour => '時';

  @override
  String get pickerMinute => '分';

  @override
  String pickerUseTime(String time) {
    return '使用 $time';
  }

  @override
  String get pickerPreviousMonth => '上個月';

  @override
  String get pickerNextMonth => '下個月';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return '圖示 $_temp0';
  }

  @override
  String get hueDawn => '晨曦橙';

  @override
  String get hueTide => '潮汐綠';

  @override
  String get hueGold => '金色';

  @override
  String get hueSky => '天空藍';

  @override
  String get hueLeaf => '葉子綠';

  @override
  String get hueRose => '玫瑰色';

  @override
  String get hueIris => '鳶尾紫';

  @override
  String get hueClay => '陶土色';

  @override
  String get navToday => '今天';

  @override
  String get navTasks => '任務';

  @override
  String get navHabits => '習慣';

  @override
  String get navSpaces => '空間';

  @override
  String get navCreate => '新增項目';

  @override
  String get moduleCalendar => '行事曆';

  @override
  String get moduleGoals => '目標';

  @override
  String get moduleNotes => '筆記';

  @override
  String get moduleFinance => '財務';

  @override
  String get moduleFocus => '專注';

  @override
  String get moduleJournal => '日記';

  @override
  String get moduleReview => '每週回顧';

  @override
  String get moduleAchievements => '成就';

  @override
  String get moduleTimeline => '人生時間軸';

  @override
  String get moduleStatistics => '統計';

  @override
  String get moduleSettings => '設定';

  @override
  String get categoryPersonal => '個人';

  @override
  String get categoryWork => '工作';

  @override
  String get categoryHome => '家庭';

  @override
  String get categoryErrands => '雜事';

  @override
  String get categoryStudy => '學習';

  @override
  String get categoryHealth => '健康';

  @override
  String get categoryMind => '心靈';

  @override
  String get categoryMovement => '運動';

  @override
  String get categoryGrowth => '成長';

  @override
  String get categoryCareer => '職涯';

  @override
  String get categoryWellbeing => '身心';

  @override
  String get categoryLearning => '知識';

  @override
  String get categoryFinances => '理財';

  @override
  String get categoryRelationships => '人際關係';

  @override
  String get categoryIdeas => '靈感';

  @override
  String get categoryReference => '參考資料';

  @override
  String get categoryGroceries => '食品雜貨';

  @override
  String get categoryHousing => '居住';

  @override
  String get categoryTransport => '交通';

  @override
  String get categoryDining => '外食';

  @override
  String get categoryLeisure => '休閒';

  @override
  String get categoryShopping => '購物';

  @override
  String get categorySubscriptions => '訂閱';

  @override
  String get categorySalary => '薪水';

  @override
  String get categoryFreelance => '接案';

  @override
  String get categoryGifts => '禮物';

  @override
  String get categoryOtherIncome => '其他收入';

  @override
  String get categoryNone => '無類別';

  @override
  String get categoryField => '類別';

  @override
  String get categoryNew => '新增類別';

  @override
  String get categoryEdit => '編輯類別';

  @override
  String get categoryName => '名稱';

  @override
  String get categoryNameHint => '例如：花園';

  @override
  String get categoryColor => '顏色';

  @override
  String get categoryIcon => '圖示';

  @override
  String get categoryDeleteTitle => '刪除這個類別？';

  @override
  String get categoryDeleteMessage => '其中的內容會保留，只是不再有類別。它的預算會被移除。';

  @override
  String get categoriesTitle => '類別';

  @override
  String get categoriesTasks => '任務';

  @override
  String get categoriesHabits => '習慣';

  @override
  String get categoriesGoals => '目標';

  @override
  String get categoriesNotes => '筆記';

  @override
  String get reminderField => '提醒';

  @override
  String get reminderAdd => '加上時間';

  @override
  String get reminderNone => '不提醒';

  @override
  String get reminderAtTime => '準時';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes 分鐘前');
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours 小時前');
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days 天前');
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => '允許通知？';

  @override
  String get reminderPermissionMessage => 'Vaelo 需要你的許可才能提醒你。提醒只會在這部裝置上建立。';

  @override
  String get reminderPermissionAllow => '允許';

  @override
  String get reminderBlocked => 'Vaelo 的通知已在 Android 設定中被封鎖。';

  @override
  String get reminderOpenSettings => '開啟設定';

  @override
  String get tagsField => '標籤';

  @override
  String get tagsHint => '新增標籤';

  @override
  String tagsRemove(String name) {
    return '移除標籤「$name」';
  }

  @override
  String get tagsEmptyTitle => '還沒有標籤';

  @override
  String get tagsEmptyMessage => '你為任務和筆記加上的標籤都會集中在這裡。';

  @override
  String get tagsPageDetail => '重新命名、合併或移除';

  @override
  String get tagsEdit => '編輯標籤';

  @override
  String tagsMerge(String name) {
    return '合併到 #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return '所有帶有 #$tag 的內容都會改為 #$name。';
  }

  @override
  String tagsRemoveTitle(String name) {
    return '要從所有地方移除 #$name 嗎？';
  }

  @override
  String get tagsRemoveMessage => '任務和筆記本身會保留。';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 個任務');
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => '這項內容已不存在';

  @override
  String get commonMissingMessage => '它可能已被刪除。返回即可查看其他內容。';

  @override
  String dayAtTime(String day, String time) {
    return '$day $time';
  }

  @override
  String notifyTaskBody(String when) {
    return '期限：$when';
  }

  @override
  String get notifyHabitBody => '一小步也算數。準備好就開始吧。';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '你已堅持 $days 天，就等今天了。',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name 即將續訂';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount，$day';
  }

  @override
  String get notifyBudgetTitle => '預算已用完';

  @override
  String get notifyBudgetCloseTitle => '預算快用完了';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name：本月已花 $spent，預算 $budget。';
  }

  @override
  String get notifyFocusDoneTitle => '專注完成';

  @override
  String get notifyFocusDoneBody => '做得好。該休息一下了。';

  @override
  String get notifyBreakDoneTitle => '休息結束';

  @override
  String get notifyBreakDoneBody => '準備好下一輪了嗎？';

  @override
  String get notifyFocusRunning => '專注中';

  @override
  String get notifyBreakRunning => '休息中';

  @override
  String get notifyFocusLiveBody => '點一下即可返回 Vaelo。';

  @override
  String get channelTasks => '任務提醒';

  @override
  String get channelHabits => '習慣提醒';

  @override
  String get channelEvents => '行程提醒';

  @override
  String get channelSubscriptions => '訂閱續訂';

  @override
  String get channelFocus => '專注與休息';

  @override
  String get channelFocusLive => '計時進行中';

  @override
  String get channelBudgets => '預算提醒';

  @override
  String get channelJournal => '日記提醒';

  @override
  String get channelReview => '每週回顧提醒';

  @override
  String get channelBackup => '備份提醒';

  @override
  String get channelGoals => '目標提醒';

  @override
  String get channelSummary => '每日概覽';

  @override
  String get notifyActionDone => '完成';

  @override
  String notifyActionSnooze(String time) {
    return '$time後';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name 即將入帳';
  }

  @override
  String get notifyJournalTitle => '今天過得如何？';

  @override
  String get notifyJournalBody => '在日記裡寫幾句就夠了。';

  @override
  String get notifyReviewTitle => '該回顧一下了';

  @override
  String get notifyReviewBody => '這一週可以回顧了。';

  @override
  String get notifyBackupTitle => '該備份了';

  @override
  String get notifyBackupNever => '你還沒有備份。';

  @override
  String notifyBackupLast(String date) {
    return '你上次備份是在 $date。';
  }

  @override
  String get notifySummaryTitle => '你的一天';

  @override
  String get notifyHidden => '開啟 Vaelo 查看。';

  @override
  String get tasksTitle => '任務';

  @override
  String get tasksViewToday => '今天';

  @override
  String get tasksViewUpcoming => '即將到來';

  @override
  String get tasksViewOverdue => '已逾期';

  @override
  String get tasksViewAll => '未完成';

  @override
  String get tasksViewDone => '已完成';

  @override
  String get tasksSearchHint => '搜尋任務、標籤和步驟';

  @override
  String get tasksQuickAdd => '為今天新增任務';

  @override
  String get tasksQuickAddAny => '新增任務';

  @override
  String tasksQuickHelp(String time) {
    return '可以輸入「明天」這樣的日期、「每週一」這樣的重複、$time 這樣的時間，用 #詞語 加上標籤，用 !、!! 和 !!! 設定優先順序，中間用空格隔開';
  }

  @override
  String get tasksQuickDays =>
      '每, 上, 下, 每個, 上個, 下個 |  | 今天 | 明天 | 後天 | 星期一, 週一, 禮拜一 | 星期二, 週二, 禮拜二 | 星期三, 週三, 禮拜三 | 星期四, 週四, 禮拜四 | 星期五, 週五, 禮拜五 | 星期六, 週六, 禮拜六 | 星期日, 星期天, 週日, 禮拜天';

  @override
  String get tasksQuickRepeats =>
      '每天, 每日 | 每週, 每星期 | 每月, 每個月 | 每年 | 每個工作日, 工作日 | 每週一, 每星期一 | 每週二, 每星期二 | 每週三, 每星期三 | 每週四, 每星期四 | 每週五, 每星期五 | 每週六, 每星期六 | 每週日, 每星期日, 每星期天, 每週天 | 每#天, 每 # 天 | 每#週, 每 # 週, 每#個星期 | 每#個月, 每 # 個月';

  @override
  String tasksQuickAdded(String day) {
    return '已加入任務：$day';
  }

  @override
  String get tasksNew => '新任務';

  @override
  String get tasksEdit => '編輯任務';

  @override
  String get tasksFieldTitle => '標題';

  @override
  String get tasksFieldTitleHint => '需要做什麼？';

  @override
  String get tasksFieldDescription => '說明';

  @override
  String get tasksFieldDescriptionHint => '細節、連結、背景';

  @override
  String get tasksFieldPriority => '優先順序';

  @override
  String get tasksFieldDue => '截止日期';

  @override
  String get tasksFieldTime => '時間';

  @override
  String get tasksFieldRepeat => '重複';

  @override
  String get tasksFieldGoal => '目標';

  @override
  String get tasksFieldSteps => '步驟';

  @override
  String get tasksNoGoal => '未連結目標';

  @override
  String get tasksNoDate => '無日期';

  @override
  String get tasksNoTime => '任何時間';

  @override
  String get tasksStepHint => '新增步驟';

  @override
  String get tasksStepRemove => '移除步驟';

  @override
  String get tasksPriorityNone => '無';

  @override
  String get tasksPriorityLow => '低';

  @override
  String get tasksPriorityMedium => '中';

  @override
  String get tasksPriorityHigh => '高';

  @override
  String tasksPriorityLabel(String level) {
    return '優先順序：$level';
  }

  @override
  String get tasksRepeatNever => '不重複';

  @override
  String get tasksRepeatDaily => '每天';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '每 $count 天');
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => '每週';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '每 $count 週');
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => '每月';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '每 $count 個月');
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => '每年';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '每 $count 年');
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule：$days';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(nth, {
      'first': '第一個$name',
      'second': '第二個$name',
      'third': '第三個$name',
      'fourth': '第四個$name',
      'other': '最後一個$name',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return '$day 日';
  }

  @override
  String get tasksRepeatFromDone => '從完成時算起';

  @override
  String get tasksRepeatUnitDay => '天';

  @override
  String get tasksRepeatUnitWeek => '週';

  @override
  String get tasksRepeatUnitMonth => '月';

  @override
  String get tasksRepeatUnitYear => '年';

  @override
  String get tasksRepeatEvery => '間隔';

  @override
  String get tasksRepeatWeekdays => '在這些日子';

  @override
  String get tasksRepeatWhichDay => '哪一天';

  @override
  String get tasksRepeatAfterDone => '從完成時算起';

  @override
  String get tasksRepeatAfterDoneDetail => '下一個日期按你完成的那天計算，而不是按計畫的日期。';

  @override
  String get tasksRepeatEndDate => '到某個日期';

  @override
  String get tasksRepeatEndTimes => '指定次數';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
      one: '一次',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => '不再重複';

  @override
  String get tasksComplete => '標記為完成';

  @override
  String get tasksReopen => '重新開啟';

  @override
  String get tasksCompletedToast => '完成了，做得好。';

  @override
  String tasksCompletedNext(String day) {
    return '完成了。下一次：$day';
  }

  @override
  String get tasksPostponedToast => '已移到明天';

  @override
  String get tasksDeleteTitle => '刪除這個任務？';

  @override
  String tasksSkippedToast(String day) {
    return '已跳過。下一次：$day';
  }

  @override
  String get tasksEmptyTodayTitle => '今天沒有剩下的事了';

  @override
  String get tasksEmptyTodayMessage => '享受這份空閒，或計畫一件小事。';

  @override
  String get tasksEmptyUpcomingTitle => '前路暢通';

  @override
  String get tasksEmptyUpcomingMessage => '日期較晚的任務會在這裡等你。';

  @override
  String get tasksEmptyOverdueTitle => '一切準時';

  @override
  String get tasksEmptyOverdueMessage => '沒有逾期的任務。';

  @override
  String get tasksEmptyUndatedTitle => '每個任務都有日期';

  @override
  String get tasksEmptyUndatedMessage => '想法和以後再做的任務可以不帶日期放在這裡。';

  @override
  String get tasksEmptyAllTitle => '從一個任務開始';

  @override
  String get tasksEmptyAllMessage => '寫下你心裡掛念的事。細節可以之後再補。';

  @override
  String get tasksEmptyDoneTitle => '還沒有完成的任務';

  @override
  String get tasksEmptyDoneMessage => '完成的任務會集中在這裡。';

  @override
  String tasksStepsProgress(String done, String total) {
    return '步驟 $done / $total';
  }

  @override
  String get tasksDetail => '任務';

  @override
  String tasksCompletedOn(String day) {
    return '完成於 $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return '建立於 $day';
  }

  @override
  String get tasksStartFocus => '專注做這件事';

  @override
  String get tasksFilterTitle => '排序與篩選';

  @override
  String get tasksFilterReset => '重設篩選';

  @override
  String filterRemove(String name) {
    return '移除篩選：$name';
  }

  @override
  String get tasksSavedFilters => '已儲存的篩選';

  @override
  String get tasksFilterName => '將此篩選另存為…';

  @override
  String get tasksChange => '變更';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已變更 $count 個任務');
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => '預計時間';

  @override
  String get tasksNoPlanned => '無預計';

  @override
  String get tasksSwipePostpone => '延後';

  @override
  String get tasksSwipeMove => '選擇其他日期';

  @override
  String get tasksSort => '排序方式';

  @override
  String get tasksSortOwn => '我的順序';

  @override
  String get tasksSortDue => '截止日期';

  @override
  String get tasksSortPriority => '優先順序';

  @override
  String get tasksSortTitle => '標題';

  @override
  String get tasksSortNewest => '最新的在前';

  @override
  String get tasksSelect => '選擇任務';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已選擇 $count 項');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => '全選';

  @override
  String get tasksMove => '移動';

  @override
  String tasksMovedTo(String day) {
    return '新日期：$day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已完成 $count 個任務');
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '要刪除 $count 個任務嗎？');
    return '$_temp0';
  }

  @override
  String get tasksOverdue => '已逾期';

  @override
  String get habitsTitle => '習慣';

  @override
  String get habitsNew => '新習慣';

  @override
  String get habitsEdit => '編輯習慣';

  @override
  String get habitsDetail => '習慣';

  @override
  String habitsProgressToday(String done, String total) {
    return '已完成 $done / $total';
  }

  @override
  String get habitsAllDone => '所有習慣都完成了，真棒。';

  @override
  String get habitsKeepGoing => '一次邁出一小步。';

  @override
  String get habitsNoneDue => '這一天沒有安排。';

  @override
  String get habitsEmptyTitle => '培養你的第一個習慣';

  @override
  String get habitsEmptyMessage => '選一件夠小的事，小到最糟的一天也能做到。';

  @override
  String get habitsFieldName => '名稱';

  @override
  String get habitsFieldNameHint => '例如：讀 10 頁書';

  @override
  String get habitsFieldDescription => '為什麼重要';

  @override
  String get habitsFieldDescriptionHint => '一個讓你回來的理由';

  @override
  String get habitsFieldSchedule => '頻率';

  @override
  String get habitsFieldTarget => '每天次數';

  @override
  String get habitsFieldUnit => '單位';

  @override
  String get habitsFieldUnitHint => '杯、分鐘、頁…';

  @override
  String get habitsReachTarget => '直接補滿目標';

  @override
  String get habitsFocusMinutes => '專注以分鐘計入';

  @override
  String get habitsFocusMinutesDetail => '每次專注會加上對應的分鐘數，否則只計一次。';

  @override
  String get habitsFieldStart => '開始日期';

  @override
  String get habitsFieldReminder => '每日提醒';

  @override
  String get habitsFieldColor => '顏色';

  @override
  String get habitsFieldIcon => '圖示';

  @override
  String get habitsScheduleDaily => '每天';

  @override
  String get habitsScheduleWeekdays => '星期';

  @override
  String get habitsSchedulePerWeek => '每週';

  @override
  String get habitsScheduleInterval => '自訂';

  @override
  String get habitsScheduleTimesPerWeek => '每週次數';

  @override
  String get habitsScheduleEveryDays => '間隔天數';

  @override
  String get habitsLabelDaily => '每天';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '每週 $count 次');
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '每 $count 天');
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => '週末';

  @override
  String get habitsLabelWorkdays => '平日';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
      zero: '還沒有連續紀錄',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 週',
      zero: '還沒有連續紀錄',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => '目前連續';

  @override
  String get habitsStatBest => '最長連續';

  @override
  String get habitsStatMonth => '最近 30 天';

  @override
  String get habitsStatWeek => '本週';

  @override
  String get habitsStatTotal => '累計次數';

  @override
  String get habitsHistoryHint => '點一下過去的日期即可修改。';

  @override
  String get habitsWeeklyChart => '每週達成情況';

  @override
  String get habitsWeeklyChartLabel => '最近幾週每週的達成率';

  @override
  String habitsMark(String name) {
    return '將「$name」標記為完成';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name：今天 $done / $total。再加一次';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name：今天 $done/$total。變更次數';
  }

  @override
  String habitsUnmark(String name) {
    return '清除這一天的「$name」';
  }

  @override
  String get habitsArchive => '封存';

  @override
  String get habitsRestore => '還原';

  @override
  String get habitsArchived => '已封存的習慣';

  @override
  String get habitsArchivedToast => '習慣已封存';

  @override
  String get habitsRestoredToast => '習慣已還原';

  @override
  String get habitsArchivedEmpty => '沒有已封存的習慣';

  @override
  String get habitsArchivedEmptyMessage => '封存的習慣會連同歷史紀錄一起留在這裡。';

  @override
  String get habitsDeleteTitle => '刪除這個習慣？';

  @override
  String get habitsDeleteMessage => '它的全部歷史也會被刪除。如果想保留紀錄，請改為封存。';

  @override
  String get habitsDone => '已完成';

  @override
  String get habitsNotDone => '未完成';

  @override
  String habitsWeekOf(String day) {
    return '$day 那一週';
  }

  @override
  String get habitsReorder => '調整順序';

  @override
  String habitsPausedUntil(String day) {
    return '暫停至 $day';
  }

  @override
  String get habitsPauseTitle => '想暫停多久？';

  @override
  String get habitsPauseOpen => '直到我恢復';

  @override
  String get habitsPauseDetail => '連續紀錄保持不變';

  @override
  String get goalsTitle => '目標';

  @override
  String get goalsNew => '新目標';

  @override
  String get goalsEdit => '編輯目標';

  @override
  String get goalsDetail => '目標';

  @override
  String get goalsActive => '進行中';

  @override
  String get goalsCompleted => '已達成';

  @override
  String get goalsShortTerm => '短期';

  @override
  String get goalsLongTerm => '長期';

  @override
  String get goalsEmptyTitle => '為你的下一座山峰命名';

  @override
  String get goalsEmptyMessage => '設定目標，分成幾個里程碑，看著它向前推進。';

  @override
  String get goalsEmptyCompletedTitle => '你的典藏正等著你';

  @override
  String get goalsEmptyCompletedMessage => '達成的目標會保存在這裡。';

  @override
  String get goalsFieldTitle => '標題';

  @override
  String get goalsFieldTitleHint => '例如：跑一次半程馬拉松';

  @override
  String get goalsFieldDescription => '說明';

  @override
  String get goalsFieldDescriptionHint => '抵達那一刻，會有什麼不同？';

  @override
  String get goalsFieldHorizon => '期程';

  @override
  String get goalsFieldStart => '開始';

  @override
  String get goalsFieldEnd => '目標日期';

  @override
  String get goalsFieldNoEnd => '無截止日期';

  @override
  String get goalsFieldTracking => '進度衡量方式';

  @override
  String get goalsFieldTarget => '目標值';

  @override
  String get goalsFieldUnit => '單位';

  @override
  String get goalsFieldUnitHint => '公里、頁、…';

  @override
  String get goalsFieldMilestones => '里程碑';

  @override
  String get goalsTrackMilestones => '里程碑';

  @override
  String get goalsTrackTasks => '任務';

  @override
  String get goalsTrackValue => '數值';

  @override
  String get goalsMilestoneHint => '新增里程碑';

  @override
  String get goalsMilestoneRemove => '移除里程碑';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '里程碑 $done / $total';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '任務 $done / $total';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value / $target';
  }

  @override
  String get goalsTargetInvalid => '請輸入大於零的數字';

  @override
  String get goalsEndBeforeStart => '目標日期早於開始日期';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '還剩 $days 天',
      zero: '今天到期',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '已超過 $days 天');
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => '更新數值';

  @override
  String get goalsCurrentValue => '目前數值';

  @override
  String get goalsComplete => '達成目標';

  @override
  String get goalsReopen => '重新開啟目標';

  @override
  String goalsCompletedOn(String day) {
    return '達成於 $day';
  }

  @override
  String get goalsReadyTitle => '你做到了';

  @override
  String get goalsReadyMessage => '一切都完成了。將目標標記為達成，把它留在典藏裡。';

  @override
  String get goalsLinkedTasks => '連結的任務';

  @override
  String get goalsAddTask => '新增任務';

  @override
  String get goalsNoTasks => '還沒有任務。新增下一步吧。';

  @override
  String get goalsNoMilestones => '還沒有里程碑。編輯目標來新增。';

  @override
  String get goalsChart => '進度變化';

  @override
  String get goalsDeleteTitle => '刪除這個目標？';

  @override
  String get goalsDeleteMessage => '它的里程碑會被刪除，連結的任務會保留。';

  @override
  String get goalsCelebrate => '目標達成，這需要毅力。';

  @override
  String get goalsLinkedHabits => '連結的習慣';

  @override
  String get goalsNoHabits => '在編輯習慣時連結，每個完成的日子都會計入這裡。';

  @override
  String get goalsTargetSame => '起始值和目標值不能相同';

  @override
  String get goalsFieldTimes => '要達到的完成天數';

  @override
  String get goalsHabitsHint => '每完成一天連結的習慣就計為一。';

  @override
  String get goalsFieldStartValue => '起始值';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done / $total 天';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value，降至 $target';
  }

  @override
  String get notesTitle => '筆記';

  @override
  String get notesNew => '新筆記';

  @override
  String get notesNewChecklist => '新清單';

  @override
  String get notesActive => '筆記';

  @override
  String get notesFavorites => '我的最愛';

  @override
  String get notesArchived => '封存';

  @override
  String get notesSearchHint => '搜尋筆記和標籤';

  @override
  String get notesPinned => '已釘選';

  @override
  String get notesOthers => '其他';

  @override
  String get notesSortEdited => '最近編輯';

  @override
  String get notesEmptyTitle => '安靜的一頁';

  @override
  String get notesEmptyMessage => '靈感、清單和值得留下的東西。Vaelo 會邊寫邊儲存。';

  @override
  String get notesEmptyFavorites => '還沒有最愛的筆記';

  @override
  String get notesEmptyFavoritesMessage => '點一下筆記中的星號，讓它隨手可得。';

  @override
  String get notesEmptyArchive => '封存是空的';

  @override
  String get notesEmptyArchiveMessage => '收起來的筆記仍可在這裡搜尋到。';

  @override
  String get notesTitleHint => '標題';

  @override
  String get notesBodyHint => '開始書寫…';

  @override
  String get notesItemHint => '新增一項';

  @override
  String get notesItemRemove => '移除此項';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '移除 $count 個已完成的項目',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已移除 $count 個項目');
    return '$_temp0';
  }

  @override
  String get notesDoneLast => '將已完成的項目移到下方';

  @override
  String get notesToChecklist => '轉為清單';

  @override
  String get notesToText => '轉為文字';

  @override
  String get notesNowChecklist => '筆記現在是清單';

  @override
  String get notesNowText => '清單現在是文字';

  @override
  String get notesMakeTask => '變成任務';

  @override
  String get notesMakeTasks => '將項目變成任務';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已加入 $count 個任務');
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => '沒有未完成的項目';

  @override
  String get notesUntitled => '未命名';

  @override
  String notesEditedAt(String when) {
    return '編輯於 $when';
  }

  @override
  String get notesSaving => '正在儲存…';

  @override
  String get notesPin => '釘選';

  @override
  String get notesUnpin => '取消釘選';

  @override
  String get notesFavorite => '加入最愛';

  @override
  String get notesUnfavorite => '從最愛移除';

  @override
  String get notesArchive => '封存';

  @override
  String get notesUnarchive => '移出封存';

  @override
  String get notesArchivedToast => '筆記已封存';

  @override
  String get notesRestoredToast => '筆記已還原';

  @override
  String get notesDetails => '詳細資料';

  @override
  String get notesColor => '顏色';

  @override
  String get notesNoColor => '無顏色';

  @override
  String get notesDeleteTitle => '刪除這則筆記？';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get notesFormatBold => '粗體';

  @override
  String get notesFormatItalic => '斜體';

  @override
  String get notesFormatUnderline => '底線';

  @override
  String get notesFormatStrike => '刪除線';

  @override
  String get notesFormatHighlight => '螢光標示';

  @override
  String get notesFormatHeading => '標題';

  @override
  String get notesFormatBullets => '項目符號清單';

  @override
  String get notesSaveAs => '儲存為檔案';

  @override
  String get notesPhotosAdd => '加入照片';

  @override
  String notesPhotoOf(String number, String count) {
    return '第 $number 張，共 $count 張';
  }

  @override
  String get notesPhotoRemoved => '照片已刪除';

  @override
  String photosFull(String count) {
    return '這裡最多放 $count 張照片';
  }

  @override
  String get notesPhotosFailed => '無法加入照片';

  @override
  String get notesFormatQuote => '引用';

  @override
  String get financeTitle => '財務';

  @override
  String get financeAdd => '新增紀錄';

  @override
  String get financeEdit => '編輯紀錄';

  @override
  String get financeNet => '本月剩餘';

  @override
  String get financeNetPast => '結餘';

  @override
  String get financeIncome => '收入';

  @override
  String get financeExpense => '支出';

  @override
  String get financeExpenses => '支出';

  @override
  String get financeIncomes => '收入';

  @override
  String get financeOverallBudget => '整個月';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '已花 $spent，預算 $budget';
  }

  @override
  String financeBudgetLeft(String amount) {
    return '還剩 $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return '包含上月剩餘的 $amount';
  }

  @override
  String financeBudgetSaved(String amount) {
    return '包含前幾個月剩餘的 $amount';
  }

  @override
  String financeBudgetOver(String amount) {
    return '超出預算 $amount';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name 已超出每月預算 $amount。';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name 的預算快用完了，還剩 $amount。';
  }

  @override
  String get financeBudgets => '預算';

  @override
  String get financeBudgetsEdit => '編輯';

  @override
  String get financeBudgetsEmpty => '設定每月上限，快用完時 Vaelo 會告訴你。';

  @override
  String get financeBudgetsSet => '設定預算';

  @override
  String get financeBudgetsIntro => '上限每個月都適用。留空表示不設上限。';

  @override
  String get financeMonthStart => '每月開始於';

  @override
  String get financeMonthStartDetail => '例如發薪日。當月的所有金額都按這一天計算。';

  @override
  String get financeCarryOver => '結轉剩餘';

  @override
  String get financeCarryOverDetail => '上個月預算剩下的部分會加到這個月。';

  @override
  String get financeCarryLast => '僅上個月的剩餘';

  @override
  String get financeCarryAll => '逐月累積';

  @override
  String financeBudgetField(String name) {
    return '$name 的每月上限';
  }

  @override
  String get financeBudgetRemove => '移除上限';

  @override
  String get financeNoLimit => '無上限';

  @override
  String get financeCategories => '錢花在哪裡';

  @override
  String get financeOther => '其他';

  @override
  String get financeTrend => '每月支出';

  @override
  String get financeRecent => '最近紀錄';

  @override
  String get financeHistory => '歷史';

  @override
  String get financeHistorySearch => '搜尋說明';

  @override
  String get financeEmptyTitle => '清爽的開始';

  @override
  String get financeEmptyMessage => '記下收入和支出，每月合計會自動算好。';

  @override
  String get financeFieldAmount => '金額';

  @override
  String get financeAmountInvalid => '請輸入大於零的金額';

  @override
  String get financeFieldDescription => '說明';

  @override
  String get financeFieldDescriptionHint => '花在什麼上？';

  @override
  String get financeFieldDay => '日期';

  @override
  String get financeFieldStarred => '重要';

  @override
  String get financeFieldStarredDetail => '也會顯示在人生時間軸上';

  @override
  String get financeFromSubscription => '由訂閱自動記錄';

  @override
  String get financeDeleteTitle => '刪除這筆紀錄？';

  @override
  String get financeDeleteMessage => '它會從所有合計中消失。';

  @override
  String financeUpcomingRenewals(String amount) {
    return '本月還有待續訂：$amount';
  }

  @override
  String get entryPartAdd => '拆出一部分';

  @override
  String get entryPartAddDetail => '例如買菜時一起買的肥皂';

  @override
  String get entryPartsTooMuch => '各部分的總和超過了總額';

  @override
  String get entryReceipt => '收據';

  @override
  String get rulesTitle => '分類規則';

  @override
  String get rulesIntro => '銀行付款中含有這些詞時，會自動歸入對應分類。';

  @override
  String get rulesNew => '新規則';

  @override
  String get rulesWords => '付款中的詞';

  @override
  String get rulesWordsHint => '例如商店名稱';

  @override
  String get rangeAny => '任何時間';

  @override
  String get rangeOwn => '選擇日期範圍';

  @override
  String get rangeFirst => '第一天';

  @override
  String get rangeLast => '最後一天';

  @override
  String get accountsTitle => '帳戶';

  @override
  String get accountsField => '帳戶';

  @override
  String get accountsNone => '無帳戶';

  @override
  String get accountsNew => '新增帳戶';

  @override
  String get accountsEdit => '編輯帳戶';

  @override
  String get accountsTotal => '所有帳戶合計';

  @override
  String get accountsBalance => '餘額';

  @override
  String get accountsEmptyTitle => '你的錢都在哪裡';

  @override
  String get accountsEmptyMessage => '加入銀行帳戶、卡片和現金，隨時查看裡面有多少。';

  @override
  String get accountsNameHint => '例如：活期帳戶';

  @override
  String get accountsOpening => '最初的金額';

  @override
  String get accountsOpeningDetail => '在 Vaelo 中加入第一筆紀錄之前的金額。';

  @override
  String get accountsHas => '存款';

  @override
  String get accountsOwes => '欠款';

  @override
  String get accountsGone => '已刪除的帳戶';

  @override
  String get accountsNoMoves => '從此帳戶支出或存入的款項會顯示在這裡。';

  @override
  String get accountsDeleteTitle => '刪除這個帳戶？';

  @override
  String get accountsDeleteMessage => '它的紀錄會保留，但不再屬於任何帳戶。';

  @override
  String get transfersTitle => '轉帳';

  @override
  String get transferNew => '轉帳';

  @override
  String get transferEdit => '編輯轉帳';

  @override
  String get transferFrom => '轉出';

  @override
  String get transferTo => '轉入';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return '從 $name 轉出';
  }

  @override
  String transferToName(String name) {
    return '轉入 $name';
  }

  @override
  String get transferSame => '請選擇兩個不同的帳戶';

  @override
  String get transferNote => '轉帳既不算收入，也不算支出。';

  @override
  String get transferDeleteTitle => '刪除這筆轉帳？';

  @override
  String get statementTitle => '銀行對帳單';

  @override
  String get statementImport => '匯入銀行對帳單';

  @override
  String get statementImportDetail => '從銀行檔案加入付款：CSV、OFX、QIF、CAMT 或 MT940';

  @override
  String get statementEmpty => '找不到付款。請選擇銀行的 CSV、OFX、QIF、CAMT 或 MT940 檔案。';

  @override
  String get statementNothing => '依這些欄位找不到付款';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 筆新付款',
      zero: '沒有新的付款',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 筆付款已在 Vaelo 中，將會略過。',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已加入 $count 筆付款');
    return '$_temp0';
  }

  @override
  String get statementColumns => '檔案中的欄位';

  @override
  String statementColumn(String number) {
    return '第 $number 欄';
  }

  @override
  String get statementOrder => '日期順序';

  @override
  String get statementDayFirst => '先日後月';

  @override
  String get statementMonthFirst => '先月後日';

  @override
  String get statementIncome => '收入獨立一欄';

  @override
  String get statementPlus => '沒有負號的金額';

  @override
  String get subsTitle => '訂閱';

  @override
  String get subsNew => '新訂閱';

  @override
  String get subsEdit => '編輯訂閱';

  @override
  String get subsPerMonth => '每月';

  @override
  String get subsPerYear => '每年';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個使用中的訂閱',
      zero: '沒有使用中的訂閱',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return '下一個：$name，$day';
  }

  @override
  String get subsUpcoming => '即將續訂';

  @override
  String get subsPaused => '已暫停';

  @override
  String get subsOver => '已結束';

  @override
  String subsInstalment(String number, String total) {
    return '$number/$total';
  }

  @override
  String get subsEmptyTitle => '還沒有要續訂的內容';

  @override
  String get subsEmptyMessage => '新增你定期支付的項目。每次續訂都會在當天記為一筆支出。';

  @override
  String get subsFieldName => '名稱';

  @override
  String get subsFieldNameHint => '例如：音樂串流';

  @override
  String get subsFieldCycle => '付款週期';

  @override
  String get subsWeekly => '每週';

  @override
  String get subsMonthly => '每月';

  @override
  String get subsQuarterly => '每季';

  @override
  String get subsYearly => '每年';

  @override
  String get subsPerWeekShort => '/ 週';

  @override
  String get subsPerMonthShort => '/ 月';

  @override
  String get subsPerQuarterShort => '/ 季';

  @override
  String get subsPerYearShort => '/ 年';

  @override
  String get subsFieldStart => '首次付款';

  @override
  String get subsFieldStartDetail => '今天之前的續訂不會記錄';

  @override
  String get subsFieldNote => '備註';

  @override
  String get subsFieldNoteHint => '方案、帳號或取消方式';

  @override
  String get subsReminderDay => '當天';

  @override
  String get subsPause => '暫停';

  @override
  String get subsResume => '繼續';

  @override
  String get subsPausedToast => '已暫停。繼續之前不會續訂。';

  @override
  String get subsResumedToast => '已繼續';

  @override
  String get subsDeleteTitle => '刪除這個訂閱？';

  @override
  String get subsDeleteMessage => '已記錄的付款會保留在歷史中。';

  @override
  String subsRenews(String day) {
    return '續訂日：$day';
  }

  @override
  String get subsBookedOnce => '續訂會自動計入支出，而且只計一次。';

  @override
  String get subsIncome => '固定收入';

  @override
  String get subsIncomeNew => '新固定收入';

  @override
  String get subsIncomeEdit => '編輯固定收入';

  @override
  String subsIncomeNext(String day) {
    return '下次入帳：$day';
  }

  @override
  String get subsIncomeDeleteTitle => '刪除這項固定收入？';

  @override
  String get calendarTitle => '行事曆';

  @override
  String get calendarMonth => '月';

  @override
  String get calendarWeek => '週';

  @override
  String get calendarDay => '日';

  @override
  String get calendarPreviousDay => '前一天';

  @override
  String get calendarNextDay => '後一天';

  @override
  String get calendarNewEvent => '新行程';

  @override
  String get calendarEditEvent => '編輯行程';

  @override
  String get calendarToday => '回到今天';

  @override
  String get calendarEvents => '行程';

  @override
  String get calendarFilterTasks => '任務';

  @override
  String get calendarFilterHabits => '習慣';

  @override
  String get calendarFilterGoals => '目標';

  @override
  String get calendarFilterMoney => '續訂';

  @override
  String get calendarNothing => '沒有安排';

  @override
  String get calendarNothingMessage => '自由的一天。享受它，或填滿它。';

  @override
  String get calendarUpcoming => '即將到來的行程';

  @override
  String get calendarNoUpcoming => '未來 60 天沒有行程。';

  @override
  String get calendarFieldTitle => '標題';

  @override
  String get calendarFieldTitleHint => '有什麼安排？';

  @override
  String get calendarFieldAllDay => '整天';

  @override
  String get calendarFieldStarts => '開始';

  @override
  String get calendarFieldEnds => '結束';

  @override
  String get calendarFieldLocation => '地點';

  @override
  String get calendarFieldLocationHint => '在哪裡？';

  @override
  String get calendarFieldNotes => '備註';

  @override
  String get calendarFieldNotesHint => '需要記住的事';

  @override
  String get calendarEndInvalid => '結束早於開始';

  @override
  String get calendarDeleteTitle => '刪除這個行程？';

  @override
  String get calendarDeleteMessage => '行程及其提醒將被移除。';

  @override
  String get calendarGoalDue => '目標日期';

  @override
  String calendarMilestoneDue(String goal) {
    return '「$goal」的里程碑';
  }

  @override
  String get calendarHabitDone => '已完成';

  @override
  String get calendarRenewal => '訂閱續訂';

  @override
  String get calendarPreviousWeek => '上一週';

  @override
  String get calendarNextWeek => '下一週';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項',
      zero: '沒有安排',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return '至 $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return '僅 $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day 及以後';
  }

  @override
  String get calendarDeleteAll => '所有日期';

  @override
  String get calendarFieldUntil => '重複截止日期';

  @override
  String get calendarSaveTitle => '要變更什麼？';

  @override
  String get focusTitle => '專注';

  @override
  String get focusToday => '今日專注';

  @override
  String focusGoalOf(String goal) {
    return '目標 $goal';
  }

  @override
  String get focusStart => '開始專注';

  @override
  String get focusPhaseFocus => '專注';

  @override
  String get focusPhaseShortBreak => '短休息';

  @override
  String get focusPhaseLongBreak => '長休息';

  @override
  String focusRoundOf(String round, String rounds) {
    return '第 $round / $rounds 輪';
  }

  @override
  String get focusPause => '暫停';

  @override
  String get focusResume => '繼續';

  @override
  String get focusFinish => '立即結束';

  @override
  String get focusSkipBreak => '跳過休息';

  @override
  String get focusFinishTitle => '結束這次專注？';

  @override
  String focusFinishMessage(String minutes) {
    return '已專注的 $minutes會保留下來。';
  }

  @override
  String get focusFinishShortMessage => '還不到一分鐘，所以不會記錄。';

  @override
  String get focusPausedState => '已暫停';

  @override
  String get focusReturn => '開啟計時器';

  @override
  String focusEndsAt(String time) {
    return '$time 結束';
  }

  @override
  String focusSince(String time) {
    return '從 $time 起';
  }

  @override
  String get focusPlanTitle => '節奏';

  @override
  String get focusPlanEdit => '調整節奏';

  @override
  String get focusFieldLength => '專注';

  @override
  String get focusFieldShortBreak => '短休息';

  @override
  String get focusFieldLongBreak => '長休息';

  @override
  String get focusFieldRounds => '長休息前的輪數';

  @override
  String get focusFieldGoal => '每日目標';

  @override
  String get focusOpenEnded => '碼錶';

  @override
  String get focusOpenEndedDetail => '一直計時，直到你完成';

  @override
  String get focusPresets => '你的節奏';

  @override
  String get focusPresetName => '將此節奏另存為…';

  @override
  String get focusAutoStart => '自動繼續';

  @override
  String get focusAutoStartDetail => 'Vaelo 開啟時，休息和專注輪次會自動銜接，無需點按';

  @override
  String get focusKeepAwake => '保持螢幕開啟';

  @override
  String get focusKeepAwakeDetail => '當計時器顯示在螢幕上時';

  @override
  String get focusTask => '正在做';

  @override
  String get focusTaskNone => '不指定';

  @override
  String get focusTaskPick => '你要做什麼？';

  @override
  String get focusDoneTitle => '做得好';

  @override
  String focusDoneMessage(String time) {
    return '全神貫注 $time。';
  }

  @override
  String get focusBreakDoneTitle => '精神好些了嗎？';

  @override
  String get focusBreakDoneMessage => '休息結束。準備好就開始吧。';

  @override
  String get focusStartShortBreak => '開始短休息';

  @override
  String get focusStartLongBreak => '開始長休息';

  @override
  String get focusStartNext => '開始下一輪';

  @override
  String get focusLeave => '先到這裡';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => '本週';

  @override
  String get focusGoalLine => '目標';

  @override
  String get focusHistory => '專注歷史';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
      zero: '沒有紀錄',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => '新增紀錄';

  @override
  String get focusSessionEdit => '編輯紀錄';

  @override
  String get focusSessionLength => '專注時間';

  @override
  String get focusSessionAhead => '這筆紀錄的結束時間會在未來';

  @override
  String get focusAverage => '活躍日平均';

  @override
  String get focusBestDay => '最佳的一天';

  @override
  String get focusSessionFull => '完整完成';

  @override
  String get focusSessionPart => '提前結束';

  @override
  String get focusDeleteTitle => '刪除這筆紀錄？';

  @override
  String get focusDeleteMessage => '它的時間和 XP 會被移除。';

  @override
  String get focusEmptyTitle => '思考的空間';

  @override
  String get focusEmptyMessage => '選一件事，啟動計時，其他的先等等。';

  @override
  String get focusExactTitle => '讓計時器準時響起';

  @override
  String get focusExactMessage => '如果不允許設定精確鬧鐘，結束提示可能會延遲。';

  @override
  String get focusExactAllow => '允許';

  @override
  String get focusMinimize => '最小化';

  @override
  String get journalTitle => '日記';

  @override
  String get journalToday => '今天過得怎麼樣？';

  @override
  String get journalWrite => '寫今天的日記';

  @override
  String get journalContinue => '繼續寫今天的日記';

  @override
  String get journalSearch => '搜尋日記';

  @override
  String get journalMoodQuestion => '你感覺如何？';

  @override
  String get journalMoodRough => '難熬';

  @override
  String get journalMoodLow => '低落';

  @override
  String get journalMoodSteady => '平穩';

  @override
  String get journalMoodGood => '不錯';

  @override
  String get journalMoodRadiant => '極好';

  @override
  String get journalHighlight => '今天最美好的時刻';

  @override
  String get journalHighlightHint => '小事也算';

  @override
  String get journalRating => '整體來說，今天過得怎樣？';

  @override
  String journalRatingValue(String rating) {
    return '$rating / 10';
  }

  @override
  String get journalQuestions => '三個問題';

  @override
  String get journalOwnQuestions => '你自己的問題';

  @override
  String get journalOwnIntro => '日記每天都會問這些問題。';

  @override
  String get journalQuestionNew => '新問題';

  @override
  String get journalQuestionEdit => '編輯問題';

  @override
  String get journalQuestionHint => '例如：今天什麼讓我笑了？';

  @override
  String get journalQuestionDrop => '不再詢問';

  @override
  String get journalQuestionsAside => '不再詢問的問題';

  @override
  String get journalQuestionAgain => '重新詢問';

  @override
  String get journalVaeloQuestions => 'Vaelo 的問題';

  @override
  String get journalVaeloQuestionsDetail => '每天三個，總是不同';

  @override
  String get journalAnswerHint => '你的回答';

  @override
  String get journalReflection => '還有什麼想說的？';

  @override
  String get journalReflectionHint => '隨意寫。內容只留在你的裝置上。';

  @override
  String get journalPromptGrateful => '今天你感謝什麼？';

  @override
  String get journalPromptLearned => '今天你學到了什麼？';

  @override
  String get journalPromptProud => '今天你為什麼感到自豪？';

  @override
  String get journalPromptChallenge => '什麼事很難？你是怎麼面對的？';

  @override
  String get journalPromptEnergy => '什麼給了你能量，什麼消耗了它？';

  @override
  String get journalPromptKindness => '誰對你很好，或者你幫助了誰？';

  @override
  String get journalPromptDifferently => '如果重來，你會怎麼做？';

  @override
  String get journalPromptLookingForward => '你在期待什麼？';

  @override
  String get journalPromptLetGo => '今晚你可以放下什麼？';

  @override
  String get journalEmptyTitle => '你的故事從這裡開始';

  @override
  String get journalEmptyMessage => '每天幾行真誠的話。已加密，只保存在這部裝置上。';

  @override
  String get journalEntries => '日記';

  @override
  String get journalMonthEmpty => '這個月沒有日記。';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '連續 $days 天');
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => '刪除這篇日記？';

  @override
  String get journalNoWords => '只有心情';

  @override
  String get journalPrivate => '私密。永遠不會離開這部裝置。';

  @override
  String get journalFuture => '這一天還沒有到來。';

  @override
  String get reviewTitle => '每週回顧';

  @override
  String get reviewScore => '本週得分';

  @override
  String reviewScoreUp(String points) {
    return '比前一週高 $points 分';
  }

  @override
  String reviewScoreDown(String points) {
    return '比前一週低 $points 分';
  }

  @override
  String get reviewScoreSame => '與前一週相同';

  @override
  String get reviewScoreNone => '資料還不夠。開始計畫、記錄或專注後，得分就會出現。';

  @override
  String get reviewCompleted => '已完成';

  @override
  String get reviewPostponed => '已延後';

  @override
  String get reviewHabitRate => '堅持的習慣';

  @override
  String get reviewFocusTime => '專注時間';

  @override
  String get reviewCompletedTasks => '你完成的事';

  @override
  String get reviewPostponedTasks => '延後的事';

  @override
  String get reviewNoCompleted => '本週沒有完成的任務。';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '還有 $count 項');
    return '$_temp0';
  }

  @override
  String get reviewHabits => '習慣';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done / $expected';
  }

  @override
  String get reviewGoals => '有進展的目標';

  @override
  String reviewGoalChange(String before, String after) {
    return '$before → $after';
  }

  @override
  String get reviewNoGoals => '本週沒有目標有進展。';

  @override
  String get reviewMoney => '財務';

  @override
  String get reviewMoneyNet => '結餘';

  @override
  String get reviewMood => '平均心情';

  @override
  String get reviewNotes => '你的筆記';

  @override
  String get reviewWins => '哪些事進展順利？';

  @override
  String get reviewWinsHint => '大大小小的收穫';

  @override
  String get reviewLessons => '你帶走了什麼？';

  @override
  String get reviewLessonsHint => '值得保留、改變或停止的事';

  @override
  String get reviewIntentions => '本週打算';

  @override
  String get reviewNextIntentions => '為下週設定';

  @override
  String get reviewIntentionHint => '一件重要的事';

  @override
  String get reviewIntentionRemove => '移除這項打算';

  @override
  String get reviewIntention => '打算';

  @override
  String get reviewNoIntentions => '本週沒有設定。';

  @override
  String get achTitle => '成就';

  @override
  String achLevel(String level) {
    return '$level 級';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '距離 $level 級還差 $xp XP';
  }

  @override
  String get achBadges => '徽章';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked / $total';
  }

  @override
  String get achGroupTasks => '把事做完';

  @override
  String get achGroupHabits => '習慣';

  @override
  String get achGroupFocus => '專注';

  @override
  String get achGroupGoals => '目標';

  @override
  String get achGroupReflection => '反思';

  @override
  String get achGroupConsistency => '堅持';

  @override
  String achProgress(String value, String target) {
    return '$value / $target';
  }

  @override
  String achUnlockedOn(String day) {
    return '獲得於 $day';
  }

  @override
  String get achLocked => '尚未獲得';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => '色彩世界';

  @override
  String get achRewardsMessage => '升級可為整個應用程式解鎖新的顏色。';

  @override
  String achRewardLocked(String level) {
    return '$level 級解鎖';
  }

  @override
  String get achRewardApplied => '使用中';

  @override
  String get achHistory => 'XP 歷史';

  @override
  String get achHistoryEmpty => '只要完成一件事，XP 就會出現在這裡。';

  @override
  String get achXpWeek => '最近 7 天的 XP';

  @override
  String get achSourceTask => '完成任務';

  @override
  String get achSourceHabit => '堅持習慣';

  @override
  String get achSourceFocus => '專注';

  @override
  String get achSourceGoal => '達成目標';

  @override
  String get achSourceMilestone => '抵達里程碑';

  @override
  String get achSourceJournal => '日記';

  @override
  String get achSourceReview => '每週回顧';

  @override
  String get achSourceAchievement => '獲得徽章';

  @override
  String get achUnlockedTitle => '獲得徽章';

  @override
  String achLevelUpTitle(String level) {
    return '$level 級';
  }

  @override
  String get achLevelUpMessage => '你的堅持正在展現成果。';

  @override
  String achLevelUpReward(String name) {
    return '「$name」現已可在色彩世界中使用。';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '獲得 $count 枚徽章');
    return '$_temp0';
  }

  @override
  String get achManyMessage => '最近收穫滿滿。在「成就」裡可以看到全部。';

  @override
  String get achContinue => '繼續';

  @override
  String get achView => '查看全部';

  @override
  String get auraDawn => '晨曦';

  @override
  String get auraTide => '潮汐';

  @override
  String get auraPolar => '極光';

  @override
  String get auraRosewood => '玫瑰木';

  @override
  String get auraMeadow => '草地';

  @override
  String get auraTwilight => '暮光';

  @override
  String get auraSolar => '日光';

  @override
  String get badgeFirstStep => '第一步';

  @override
  String get badgeFirstStepInfo => '完成你的第一個任務';

  @override
  String get badgeSteadyHands => '穩穩的手';

  @override
  String get badgeSteadyHandsInfo => '完成 25 個任務';

  @override
  String get badgeCentury => '滿一百';

  @override
  String get badgeCenturyInfo => '完成 100 個任務';

  @override
  String get badgeUnstoppable => '勢不可擋';

  @override
  String get badgeUnstoppableInfo => '完成 500 個任務';

  @override
  String get badgeEyeOnTheBall => '盯緊目標';

  @override
  String get badgeEyeOnTheBallInfo => '完成 20 個高優先順序的任務';

  @override
  String get badgeThreeInARow => '連續三天';

  @override
  String get badgeThreeInARowInfo => '連續 3 天完成任務';

  @override
  String get badgeWeekOfWins => '勝利之週';

  @override
  String get badgeWeekOfWinsInfo => '連續 7 天完成任務';

  @override
  String get badgeMonthOfWins => '勝利之月';

  @override
  String get badgeMonthOfWinsInfo => '連續 30 天完成任務';

  @override
  String get badgeSeedPlanted => '播下種子';

  @override
  String get badgeSeedPlantedInfo => '第一次勾選一個習慣';

  @override
  String get badgeWeekStreak => '節奏';

  @override
  String get badgeWeekStreakInfo => '習慣連續達到 7';

  @override
  String get badgeTakingRoot => '扎下根來';

  @override
  String get badgeTakingRootInfo => '習慣連續達到 21';

  @override
  String get badgeSecondNature => '第二天性';

  @override
  String get badgeSecondNatureInfo => '習慣連續達到 66';

  @override
  String get badgeHundredCheckIns => '一百次';

  @override
  String get badgeHundredCheckInsInfo => '勾選習慣 100 次';

  @override
  String get badgeDeepBreath => '深呼吸';

  @override
  String get badgeDeepBreathInfo => '完成你的第一次專注';

  @override
  String get badgeInTheZone => '漸入佳境';

  @override
  String get badgeInTheZoneInfo => '一天內專注 2 小時';

  @override
  String get badgeTenHours => '深潛十小時';

  @override
  String get badgeTenHoursInfo => '累計專注 10 小時';

  @override
  String get badgeFiftyHours => '寧靜大師';

  @override
  String get badgeFiftyHoursInfo => '累計專注 50 小時';

  @override
  String get badgeFirstMilestone => '踏上地圖';

  @override
  String get badgeFirstMilestoneInfo => '抵達你的第一個里程碑';

  @override
  String get badgeSummit => '頂峰';

  @override
  String get badgeSummitInfo => '達成一個目標';

  @override
  String get badgeMountainRange => '群山';

  @override
  String get badgeMountainRangeInfo => '達成 5 個目標';

  @override
  String get badgeDearDiary => '親愛的日記';

  @override
  String get badgeDearDiaryInfo => '寫下第一篇日記';

  @override
  String get badgeHonestWeek => '真誠的一週';

  @override
  String get badgeHonestWeekInfo => '連續 7 天寫日記';

  @override
  String get badgePenInHand => '筆在手中';

  @override
  String get badgePenInHandInfo => '寫 25 則筆記';

  @override
  String get badgeLookingBack => '回頭看看';

  @override
  String get badgeLookingBackInfo => '寫下第一次每週回顧';

  @override
  String get badgeFourSundays => '四個星期天';

  @override
  String get badgeFourSundaysInfo => '寫 4 次每週回顧';

  @override
  String get badgeLevelFive => '冉冉升起';

  @override
  String get badgeLevelFiveInfo => '達到 5 級';

  @override
  String get badgeLevelTen => '正午時分';

  @override
  String get badgeLevelTenInfo => '達到 10 級';

  @override
  String get badgeSaveTheDate => '記下日子';

  @override
  String get badgeSaveTheDateInfo => '在行事曆中新增第一個行程';

  @override
  String get badgeWellPlanned => '井井有條';

  @override
  String get badgeWellPlannedInfo => '在行事曆中新增 25 個行程';

  @override
  String get badgeEveryCoin => '一分不差';

  @override
  String get badgeEveryCoinInfo => '記錄第一筆收入或支出';

  @override
  String get badgeClearView => '心中有數';

  @override
  String get badgeClearViewInfo => '在 30 個不同的日子記錄收支';

  @override
  String get badgeInThePlus => '有結餘';

  @override
  String get badgeInThePlusInfo => '完成一個收入大於支出的月份';

  @override
  String get timelineTitle => '人生時間軸';

  @override
  String get timelineTasks => '任務';

  @override
  String get timelineHabits => '習慣';

  @override
  String get timelineGoals => '目標';

  @override
  String get timelineFocus => '專注';

  @override
  String get timelineJournal => '日記';

  @override
  String get timelineNotes => '筆記';

  @override
  String get timelineMoney => '財務';

  @override
  String get timelineBadges => '徽章';

  @override
  String get timelineTaskDone => '完成了一個任務';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '連續紀錄達到 $days');
    return '$_temp0';
  }

  @override
  String get timelineMilestone => '抵達一個里程碑';

  @override
  String get timelineGoal => '達成了一個目標';

  @override
  String timelineFocused(String time) {
    return '專注了 $time';
  }

  @override
  String get timelineJournalWritten => '寫了日記';

  @override
  String get timelineNoteWritten => '寫了一則筆記';

  @override
  String get timelineEvent => '行程';

  @override
  String get timelineReview => '回顧了一週';

  @override
  String timelineMoneyIn(String amount) {
    return '收入 $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return '支出 $amount';
  }

  @override
  String get timelineBadge => '獲得了一枚徽章';

  @override
  String get timelineEmptyTitle => '你的時間軸從今天開始';

  @override
  String get timelineEmptyMessage => '完成的任務、連續紀錄、筆記和里程碑都會集中在這裡。';

  @override
  String get timelineAllTime => '所有時間';

  @override
  String get statsTitle => '統計';

  @override
  String get statsDay => '日';

  @override
  String get statsWeek => '週';

  @override
  String get statsMonth => '月';

  @override
  String get statsYear => '年';

  @override
  String statsYearTitle(String year) {
    return '你的 $year';
  }

  @override
  String get statsYearBest => '最佳月份';

  @override
  String get statsYearHabit => '堅持最多的習慣';

  @override
  String get statsScore => '生產力得分';

  @override
  String get statsScoreInfo => '得分如何計算';

  @override
  String get statsScoreExplain =>
      '得分由完成的任務（40）、堅持的習慣（30）、對照目標的專注（20）和寫日記的天數（10）組成。你不使用的部分不計入，因此不會拉低得分。';

  @override
  String get statsNoData => '這段時間沒有紀錄';

  @override
  String get statsNoDataMessage => '計畫一個任務、勾選一個習慣，或專注一會兒。';

  @override
  String get statsGrowth => '成長趨勢';

  @override
  String get statsTasks => '任務';

  @override
  String get statsTaskRate => '完成率';

  @override
  String get statsTasksDone => '每日完成數';

  @override
  String get statsTasksDoneMonth => '每月完成數';

  @override
  String statsDoneOf(String done, String total) {
    return '已完成 $done / $total';
  }

  @override
  String get statsHabits => '習慣';

  @override
  String get statsHabitRate => '達成率';

  @override
  String statsHabitDone(String done, String expected) {
    return '堅持 $done / $expected';
  }

  @override
  String get statsFocus => '專注';

  @override
  String get statsFocusPerDay => '每日專注';

  @override
  String get statsFocusPerMonth => '每月專注';

  @override
  String get statsGoals => '目標進度';

  @override
  String get statsMoney => '財務';

  @override
  String get statsMoneyPerDay => '每日支出';

  @override
  String get statsMood => '心情';

  @override
  String get statsPrevious => '上一時段';

  @override
  String get statsNext => '下一時段';

  @override
  String statsPoints(String points) {
    return '$points 分';
  }

  @override
  String statsVersusUp(String points) {
    return '比上一時段 +$points';
  }

  @override
  String statsVersusDown(String points) {
    return '比上一時段 −$points';
  }

  @override
  String get statsVersusSame => '與上一時段持平';

  @override
  String get dashMorning => '早安';

  @override
  String get dashAfternoon => '午安';

  @override
  String get dashEvening => '晚上好';

  @override
  String get dashNight => '夜深了';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$name，$greeting';
  }

  @override
  String get dashDone => '今日已完成';

  @override
  String get dashNothingPlanned => '還沒有安排';

  @override
  String get dashClear => '今天的事都完成了';

  @override
  String get dashArcLabel => '今日進度';

  @override
  String get dashAgenda => '接下來';

  @override
  String get dashAgendaEmpty => '今天還空著。新增最重要的事吧。';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 項重點');
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => '即將到來';

  @override
  String get dashOverdue => '已逾期';

  @override
  String get dashOverdueMove => '全部移到今天';

  @override
  String get dashOverdueMoved => '已移到今天';

  @override
  String get dashHabits => '習慣';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done / $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '昨天錯過了 $count 個習慣');
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => '從一個小習慣開始。';

  @override
  String get dashGoals => '目標';

  @override
  String get dashGoalsEmpty => '你想達成什麼？';

  @override
  String get dashFocus => '今日專注';

  @override
  String get dashFocusStart => '開始';

  @override
  String get dashMoney => '本月財務';

  @override
  String dashMoneySpent(String month) {
    return '$month支出';
  }

  @override
  String dashMoneyEmpty(String month) {
    return '記下$month的第一筆支出。';
  }

  @override
  String get dashMood => '你好嗎？';

  @override
  String get dashReviewReady => '每週回顧已準備好';

  @override
  String get dashReviewReadyMessage => '看看這一週過得如何，並為下一週做好準備。';

  @override
  String get dashIntentions => '本週打算';

  @override
  String get dashIntentionsEmpty => '選出本週重要的事。';

  @override
  String get dashSpark => '今日一思';

  @override
  String get dashMemories => '往日今天';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個月前',
      one: '1 個月前',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 年前',
      one: '1 年前',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => '自訂「今天」';

  @override
  String get dashCustomizeMessage => '拖曳可排序。關閉你不需要的內容。';

  @override
  String get dashQuickTask => '任務';

  @override
  String get dashQuickHabit => '習慣';

  @override
  String get dashQuickGoal => '目標';

  @override
  String get dashQuickNote => '筆記';

  @override
  String get dashQuickExpense => '支出';

  @override
  String get dashQuickIncome => '收入';

  @override
  String get dashQuickEvent => '行程';

  @override
  String get dashQuickFocus => '專注';

  @override
  String get dashQuickJournal => '日記';

  @override
  String get dashCreateTitle => '你在想什麼？';

  @override
  String get shareTitle => '要把它變成什麼？';

  @override
  String get shareUnknown => 'Vaelo 無法開啟此檔案。';

  @override
  String get spark1 => '做完一件事，勝過開始五件事。';

  @override
  String get spark2 => '每天一小步，終會走出很遠。';

  @override
  String get spark3 => '在覺得準備好之前就開始。';

  @override
  String get spark4 => '休息是工作的一部分，而不是逃離工作。';

  @override
  String get spark5 => '趁一天還年輕，先做難的事。';

  @override
  String get spark6 => '你重複什麼，就會成為什麼。';

  @override
  String get spark7 => '為一天留點空間，讓好運進來。';

  @override
  String get spark8 => '進步喜歡有伴。把新習慣和你已經在做的事連在一起。';

  @override
  String get spark9 => '清晰的計畫是一種平靜。';

  @override
  String get spark10 => '你不必做完所有事，只需做下一件。';

  @override
  String get spark11 => '專注是最稀有的禮物，把它給一件事。';

  @override
  String get spark12 => '昨天是一堂課，不是一紙判決。';

  @override
  String get spark13 => '讓它容易開始，難以跳過。';

  @override
  String get spark14 => '說一次不，就是對更好的事說好。';

  @override
  String get spark15 => '慢則穩，穩則達。';

  @override
  String get spark16 => '為平凡的日子喝采，是它們撐起了其他日子。';

  @override
  String get spark17 => '如果只要兩分鐘，那就現在花這兩分鐘。';

  @override
  String get spark18 => '太陽靜靜升起，好的工作也是如此。';

  @override
  String get spark19 => '結束這一天，然後放下它。';

  @override
  String get spark20 => '好奇心會比壓力帶你走得更遠。';

  @override
  String get spark21 => '寫下來，心裡就能放下。';

  @override
  String get hubTitle => '空間';

  @override
  String get hubPlan => '計畫';

  @override
  String get hubReflect => '反思';

  @override
  String get hubGrow => '成長';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '今天 $count 個行程',
      zero: '今天沒有行程',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個進行中的目標',
      zero: '沒有進行中的目標',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 則筆記',
      zero: '還沒有筆記',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '本月已花 $amount';
  }

  @override
  String hubFocus(String time) {
    return '今天 $time';
  }

  @override
  String get hubFocusRunning => '計時進行中';

  @override
  String get hubJournalToday => '今天已寫';

  @override
  String get hubJournalOpen => '今天還沒寫';

  @override
  String hubReview(String day) {
    return '$day 那一週';
  }

  @override
  String hubAchievements(String level) {
    return '$level 級';
  }

  @override
  String hubTimelineSince(String date) {
    return '從 $date 起';
  }

  @override
  String get hubStatistics => '報告與成長';

  @override
  String get hubSettings => '外觀、提醒、備份';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsName => '你的名字';

  @override
  String get settingsNameHint => 'Vaelo 這樣稱呼你';

  @override
  String get settingsNameNone => '未設定';

  @override
  String get settingsAppearance => '外觀';

  @override
  String get settingsThemeSystem => '系統';

  @override
  String get settingsThemeLight => '淺色';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsPureBlack => '純黑';

  @override
  String get settingsPureBlackDetail => '在 OLED 螢幕上更省電';

  @override
  String get settingsReducedEffects => '減少效果';

  @override
  String get settingsReducedEffectsDetail => '減少模糊和動態效果，在舊手機上更流暢';

  @override
  String get settingsCelebrations => '慶祝';

  @override
  String get settingsCelebrationsDetail => '每次獲得新等級和徽章時顯示訊息';

  @override
  String get settingsRegion => '語言與地區';

  @override
  String get settingsLanguage => '語言';

  @override
  String get settingsLanguageName => '繁體中文';

  @override
  String get settingsLanguageSystem => '跟隨裝置';

  @override
  String get settingsCurrency => '貨幣';

  @override
  String get settingsCurrencyDetail => '只變更符號，金額保持不變';

  @override
  String get settingsOrganize => '整理';

  @override
  String get settingsNotifications => '通知';

  @override
  String get settingsNotificationsOn => '開';

  @override
  String get settingsNotificationsOff => '關';

  @override
  String get settingsData => '資料與備份';

  @override
  String get settingsAbout => '關於 Vaelo';

  @override
  String get settingsMore => '更多';

  @override
  String get settingsFirstWeekday => '每週開始於';

  @override
  String get settingsDayHours => '我的一天';

  @override
  String get settingsDayHoursDetail => '「今天」裡的弧線從第一個時間走到第二個時間。';

  @override
  String get settingsSwipeRight => '向右滑動任務';

  @override
  String get settingsSwipeLeft => '向左滑動任務';

  @override
  String get settingsDayStart => '我的一天開始於';

  @override
  String get settingsDayEnd => '我的一天結束於';

  @override
  String get settingsLock => '應用程式鎖';

  @override
  String get settingsLockDetail => '用指紋、臉部或手機 PIN 碼開啟';

  @override
  String get settingsLockMissing => '請先為手機設定螢幕鎖定。';

  @override
  String get settingsLockAfter => '鎖定時間';

  @override
  String get settingsHideButtons => '提醒中不顯示按鈕';

  @override
  String get settingsHideButtonsDetail => '不開啟應用程式，誰都無法完成或延後任何事項。';

  @override
  String get settingsLockAtOnce => '立即';

  @override
  String get settingsHide => '在最近使用的應用程式中隱藏';

  @override
  String get settingsHideDetail => '那裡會顯示一張空白卡片。在 Android 12 以下版本也會禁止螢幕截圖。';

  @override
  String get settingsHideTitles => '在提醒和小工具中隱藏標題';

  @override
  String get settingsHideTitlesDetail => '只說明有事要做，不顯示具體內容。';

  @override
  String get settingsPromise => '你的資料如何受到保護';

  @override
  String get notifTitle => '通知';

  @override
  String get notifBlockedTitle => '通知已關閉';

  @override
  String get notifBlockedMessage => 'Android 目前不允許 Vaelo 通知你。';

  @override
  String get notifAllow => '允許';

  @override
  String get notifTopics => '提醒我';

  @override
  String get notifTopicTasks => '任務';

  @override
  String get notifTopicHabits => '習慣';

  @override
  String get notifTopicEvents => '行程';

  @override
  String get notifTopicSubscriptions => '訂閱續訂';

  @override
  String get notifTopicFocus => '專注與休息';

  @override
  String get notifTopicBudgets => '快用完的預算';

  @override
  String get notifTopicGoals => '目標與里程碑';

  @override
  String get notifSummary => '每日概覽';

  @override
  String get notifSummaryDetail => '每天在此時間告訴你當天的安排';

  @override
  String get notifSnooze => '稍後提醒間隔';

  @override
  String get notifSnoozeDetail => '延後提醒時使用';

  @override
  String get notifAllDay => '整天項目的提醒時間';

  @override
  String get notifAllDayDetail => '沒有時間的任務和行程，以及續訂';

  @override
  String get notifExact => '精確時間';

  @override
  String get notifExactOn => '提醒會準時到分鐘';

  @override
  String get notifExactOff => 'Android 可能會將提醒延遲幾分鐘';

  @override
  String get notifLocal => '所有提醒都在這部裝置上建立，不會透過網際網路傳送任何內容。';

  @override
  String get notifJournalDetail => '每天提醒，已寫過則不提醒';

  @override
  String get notifReviewDetail => '每週的最後一天';

  @override
  String get notifBackupDetail => '上次備份 30 天後';

  @override
  String get dataTitle => '資料與備份';

  @override
  String get dataBackup => '備份';

  @override
  String get dataBackupCreate => '建立備份';

  @override
  String get dataBackupPlain => '沒有密碼，拿到檔案的人都能讀取。';

  @override
  String get dataBackupSaved => '備份已儲存';

  @override
  String get dataRestore => '還原備份';

  @override
  String get dataRestoreDetail => '取代這部裝置上的內容';

  @override
  String get dataRestoreParts => '要還原哪些內容？';

  @override
  String get dataRestoreTitle => '還原這個備份？';

  @override
  String dataRestoreMessage(String date, String rows) {
    return '$date 的備份（$rows）。Vaelo 中現有的所有內容都會被取代。';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return '$date 的備份中這些部分的內容將取代現有內容：$parts。其他一切保持不變。';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 筆紀錄');
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => '還原';

  @override
  String get dataRestored => '備份已還原';

  @override
  String get dataExport => '匯出';

  @override
  String get dataExportDetail => '適用於試算表的 CSV 檔案';

  @override
  String get dataExportTasks => '任務';

  @override
  String get dataExportHabits => '習慣紀錄';

  @override
  String get dataExportMoney => '財務紀錄';

  @override
  String get dataExportFocus => '專注紀錄';

  @override
  String get dataExportSaved => '檔案已儲存';

  @override
  String get dataExportPages => 'PDF 或文字檔';

  @override
  String get dataExportNotesPhotos => '不含照片。單獨儲存一篇筆記時可以連同照片一起儲存。';

  @override
  String get exportFormat => '儲存為';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => '在紙上和任何螢幕上都好看';

  @override
  String get exportText => '文字檔';

  @override
  String get exportTextDetail => '只有文字，到處都能開啟';

  @override
  String get exportNothing => '還沒有可以儲存的內容。';

  @override
  String get calendarFileExport => '匯出日曆';

  @override
  String get calendarFileExportDetail => '供其他行事曆應用程式使用的行程和未完成任務（.ics）';

  @override
  String get calendarFileImport => '匯入日曆';

  @override
  String get calendarFileImportDetail => '從 .ics 檔案加入行程和任務';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '加入 $count 個項目？');
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Vaelo 中已有的內容保持不變。';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 個項目已存在，將會略過。',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 個項目的重複方式 Vaelo 不支援，只會加入第一個日期。',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '已加入 $count 個項目');
    return '$_temp0';
  }

  @override
  String get calendarFileNone => '此檔案中沒有新內容。';

  @override
  String get calendarFileError => '此檔案不是日曆。';

  @override
  String get dataReset => '重新開始';

  @override
  String get dataResetAction => '刪除所有資料';

  @override
  String get dataResetDetail => '清除所有任務、筆記、紀錄和設定';

  @override
  String get dataResetTitle => '刪除全部內容？';

  @override
  String get dataResetMessage => 'Vaelo 中的所有資料將從這部裝置永久刪除。如果之後可能需要，請先建立備份。';

  @override
  String get dataResetAgainTitle => '確定嗎？';

  @override
  String get dataResetAgainMessage => '這是最後一步，無法復原。';

  @override
  String get dataResetConfirm => '全部刪除';

  @override
  String get dataErrorNotJson => '這個檔案不是 Vaelo 備份。';

  @override
  String get dataErrorNewer => '這個備份來自較新版本的 Vaelo。請先更新應用程式。';

  @override
  String get dataErrorCorrupted => '這個備份已損毀。你現有的資料沒有改變。';

  @override
  String get dataErrorSave => '無法儲存檔案。';

  @override
  String get dataErrorRead => '無法讀取檔案。';

  @override
  String get dataErrorPassword => '這個密碼無法開啟此備份。';

  @override
  String get dataErrorTooLarge => '此檔案對 Vaelo 來說太大了。';

  @override
  String get passwordField => '密碼';

  @override
  String get passwordRepeat => '再次輸入密碼';

  @override
  String get passwordShow => '顯示密碼';

  @override
  String get passwordHide => '隱藏密碼';

  @override
  String passwordShort(int count) {
    return '至少使用 $count 個字元';
  }

  @override
  String get passwordDiffers => '兩次輸入的密碼不同';

  @override
  String get dataBackupWithPassword => '加上密碼儲存';

  @override
  String get dataBackupWithout => '不加密碼儲存';

  @override
  String get dataBackupPasswordNote => '備份只能用這個密碼開啟。沒有人能找回它，請妥善保管。';

  @override
  String get dataBackupNone => '還沒有備份';

  @override
  String dataBackupLast(String date) {
    return '上次備份：$date';
  }

  @override
  String get autoBackup => '自動備份';

  @override
  String get autoBackupOff => '每天在你選擇的資料夾中儲存一份副本';

  @override
  String autoBackupOn(String folder) {
    return '每天儲存到「$folder」，保留最近幾天、幾週和幾個月的備份。';
  }

  @override
  String get autoBackupFailed => '上一份副本未能儲存';

  @override
  String get autoBackupNow => '立即儲存一份副本';

  @override
  String get autoBackupChange => '變更資料夾或密碼';

  @override
  String get autoBackupStop => '關閉';

  @override
  String get autoBackupStarted => '自動備份已開啟';

  @override
  String get autoBackupFolderError => 'Vaelo 無法在此資料夾中儲存內容。請選擇其他資料夾。';

  @override
  String get autoBackupToast => '自動備份未能儲存。請檢查資料夾。';

  @override
  String get autoBackupLost => '自動備份已停止。請重新設定。';

  @override
  String get dataPasswordTitle => '此備份有密碼';

  @override
  String get dataPasswordOpen => '開啟';

  @override
  String dataRestoreUndoNote(int days) {
    return '$days 天內可以復原。';
  }

  @override
  String get dataUndoRestore => '復原上次還原';

  @override
  String dataUndoRestoreDetail(String day) {
    return '還原於：$day';
  }

  @override
  String get dataUndoRestoreMessage => '還原之前 Vaelo 中的內容會回來，並取代現在的內容。';

  @override
  String get vaultAside => '未能開啟的資料';

  @override
  String vaultAsideDetail(String day) {
    return '保留日期：$day。點按可重試。';
  }

  @override
  String get vaultAsideTitle => '要復原這些資料嗎？';

  @override
  String get vaultAsideMessage => '它會取代 Vaelo 中現有的所有內容。';

  @override
  String get vaultAsideFailed => '這些資料仍然無法開啟。';

  @override
  String get dataSamples => '刪除範例資料';

  @override
  String get dataSamplesDetail => '你自己新增或編輯過的內容會保留';

  @override
  String get dataSamplesTitle => '刪除範例資料？';

  @override
  String get dataSamplesMessage => '所有未編輯過的範例都會永久刪除，連同它們帶來的 XP 和徽章。你自己的內容會保留。';

  @override
  String get dataSamplesDone => '範例資料已刪除';

  @override
  String get searchHint => '搜尋全部內容';

  @override
  String get searchIdleTitle => '你在找什麼？';

  @override
  String get searchIdleMessage => '任務、習慣、目標、筆記、行程、財務和日記，一處搜尋。';

  @override
  String get searchNothingMessage => '換一個詞或更短的詞試試。';

  @override
  String get searchRecent => '最近搜尋';

  @override
  String get searchForget => '清除';

  @override
  String get widgetAllDone => '今天的事都完成了';

  @override
  String get widgetFree => '沒有安排';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 件待辦');
    return '$_temp0';
  }

  @override
  String get widgetStale => '開啟 Vaelo 查看今天';

  @override
  String get lockTitle => 'Vaelo 已鎖定';

  @override
  String get lockOpen => '解鎖';

  @override
  String get lockReason => '解鎖 Vaelo';

  @override
  String get lockGone => '這支手機已沒有螢幕鎖定，因此應用程式鎖已關閉。';

  @override
  String get trashToast => '已刪除';

  @override
  String get trashRestored => '已找回';

  @override
  String get trashTitle => '最近刪除';

  @override
  String trashNote(int days) {
    return '$days 天內可以在「資料與備份」中找回。';
  }

  @override
  String get trashDayTaken => '這一天已經有日記了，請先刪除那一篇。';

  @override
  String get trashEventGone => '這個日期所屬的行程已經不在了。請先還原那個行程。';

  @override
  String get trashEmptyAction => '清空';

  @override
  String get trashEmptyTitle => '這裡什麼都沒有';

  @override
  String trashEmptyMessage(int days) {
    return '刪除的內容會在這裡保留 $days 天，然後永久消失。';
  }

  @override
  String trashDeletedOn(String day) {
    return '刪除於：$day';
  }

  @override
  String get csvDate => '日期';

  @override
  String get csvTitle => '標題';

  @override
  String get csvDone => '完成';

  @override
  String get csvDue => '截止';

  @override
  String get csvPriority => '優先順序';

  @override
  String get csvCategory => '類別';

  @override
  String get csvTags => '標籤';

  @override
  String get csvHabit => '習慣';

  @override
  String get csvCount => '次數';

  @override
  String get csvTarget => '目標';

  @override
  String get csvProgress => '以百分比表示的進度';

  @override
  String get csvRating => '評分';

  @override
  String get csvText => '文字';

  @override
  String get csvType => '類型';

  @override
  String get csvAmount => '金額';

  @override
  String get csvCurrency => '貨幣';

  @override
  String get csvDescription => '說明';

  @override
  String get csvStart => '開始';

  @override
  String get csvEnd => '結束';

  @override
  String get csvMinutes => '分鐘';

  @override
  String get csvTask => '任務';

  @override
  String get csvYes => '是';

  @override
  String get csvNo => '否';

  @override
  String get aboutTitle => '關於';

  @override
  String get aboutTagline => '你的一天，恰到好處的光。';

  @override
  String aboutVersion(String version, String build) {
    return '版本 $version ($build)';
  }

  @override
  String get aboutDescription => 'Vaelo 將任務、習慣、目標、筆記、財務和專注匯集在一個安靜的地方。不需要帳號，也不需要網路。';

  @override
  String get aboutPrivacy => '隱私';

  @override
  String get aboutLicenses => '開放原始碼授權';

  @override
  String get errorsTitle => '錯誤清單';

  @override
  String get errorsNote => '此清單只保存在你的手機上。它只記錄應用程式中出錯的位置，不包含你寫的任何內容。回報問題時，你可以儲存並一起傳送。';

  @override
  String get errorsEmptyTitle => '沒有錯誤';

  @override
  String get errorsEmptyMessage => '如果出現問題，會記錄在這裡。';

  @override
  String get errorsClear => '清除清單';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 個授權');
    return '$_temp0';
  }

  @override
  String get aboutSource => '免費開放原始碼，採用 MIT 授權條款';

  @override
  String get creditsTitle => '致謝';

  @override
  String get creditsRole => '開發者';

  @override
  String creditsText(String name) {
    return 'Vaelo 由 $name 設計和開發。';
  }

  @override
  String get creditsOpen => '開啟 GitHub 個人檔案';

  @override
  String get creditsFailed => '沒有應用程式可以開啟這個連結。';

  @override
  String get privacyTitle => '隱私';

  @override
  String get privacyIntro => 'Vaelo 的設計初衷，是讓你的生活始終屬於你。';

  @override
  String get privacyLocalTitle => '一切都留在這裡';

  @override
  String get privacyLocal => '你的資料只保存在這部裝置上。沒有帳號，沒有伺服器，也沒有雲端。';

  @override
  String get privacyEncryptedTitle => '加密儲存';

  @override
  String get privacyEncrypted => '資料庫使用隨機金鑰加密，該金鑰由 Android Keystore 保護。';

  @override
  String get privacyOfflineTitle => '沒有網路權限';

  @override
  String get privacyOffline => 'Vaelo 無法連上網路。沒有分析，沒有廣告，沒有追蹤。';

  @override
  String get privacyRemindersTitle => '本機提醒';

  @override
  String get privacyReminders =>
      '通知在你的裝置上建立；如果你在 Android 中這樣設定，鎖定畫面會隱藏通知內容。為了顯示提醒和小工具，相關標題也會儲存在加密資料庫之外、其他應用程式無法讀取的資料夾中。';

  @override
  String get privacyBackupTitle => '副本由你決定';

  @override
  String get privacyBackup =>
      '只有當你建立備份、為自動備份選擇資料夾或將內容儲存為檔案時，資料才會離開 Vaelo。此應用程式已關閉 Android 的自動雲端備份。';

  @override
  String get welcomeTitle => '歡迎使用 Vaelo';

  @override
  String get welcomeMessage => '任務、習慣、目標、筆記、財務和專注。一個安靜的地方，完全在你的手機上。';

  @override
  String get welcomeStart => '開始使用';

  @override
  String get welcomePointOffline => '不需要網路，不需要帳號';

  @override
  String get welcomePointPrivate => '已加密，只在這部裝置上';

  @override
  String get welcomePointTogether => '一切相連，一目了然';

  @override
  String get setupTitle => '變成你的樣子';

  @override
  String get setupName => 'Vaelo 該怎麼稱呼你？';

  @override
  String get setupNameHint => '你的名字（選填）';

  @override
  String get setupTheme => '你喜歡哪種光線？';

  @override
  String get setupCurrency => '你的貨幣';

  @override
  String get setupContinue => '繼續';

  @override
  String get readyTitle => '準備好就開始';

  @override
  String get readyMessage => '從空白頁開始，或先用範例資料逛一逛。';

  @override
  String get readyFresh => '從頭開始';

  @override
  String get readySample => '用範例資料體驗';

  @override
  String get readySampleNote => '你可以隨時在「設定」的「資料與備份」中刪除範例資料。';

  @override
  String get readyRestore => '我有備份';

  @override
  String get readyLoading => '正在準備你的一天…';

  @override
  String get sampleHabitWalk => '晨間散步';

  @override
  String get sampleHabitRead => '讀 20 頁書';

  @override
  String get sampleHabitWater => '喝水';

  @override
  String get sampleHabitStrength => '重量訓練';

  @override
  String get sampleHabitMeditate => '冥想';

  @override
  String get sampleHabitPlan => '計畫明天';

  @override
  String get sampleGoalRun => '跑 10 公里';

  @override
  String get sampleGoalRunInfo => '循序漸進：每週兩次輕鬆跑，一次長跑。';

  @override
  String get sampleGoalRunUnit => '公里';

  @override
  String get sampleGoalPortfolio => '發表我的作品集';

  @override
  String get sampleGoalPortfolioInfo => '一個小網站，放上讓我自豪的五個專案。';

  @override
  String get sampleGoalPortfolioStep1 => '選出五個專案';

  @override
  String get sampleGoalPortfolioStep2 => '寫案例介紹';

  @override
  String get sampleGoalPortfolioStep3 => '設計首頁';

  @override
  String get sampleGoalPortfolioStep4 => '製作並在手機上測試';

  @override
  String get sampleGoalPortfolioStep5 => '發表並分享';

  @override
  String get sampleGoalTrip => '為日本之行存錢';

  @override
  String get sampleGoalTripInfo => '春天的兩週：東京、京都和海邊。';

  @override
  String get sampleGoalPhoto => '完成攝影課程';

  @override
  String get sampleGoalPhotoStep1 => '光線與構圖';

  @override
  String get sampleGoalPhotoStep2 => '街頭攝影';

  @override
  String get sampleGoalPhotoStep3 => '結業作品';

  @override
  String get sampleTaskSlides => '完成季度簡報';

  @override
  String get sampleTaskSlidesInfo => '控制在十頁以內，從客戶故事講起。';

  @override
  String get sampleTaskSlidesStep1 => '更新數字';

  @override
  String get sampleTaskSlidesStep2 => '簡化圖表';

  @override
  String get sampleTaskSlidesStep3 => '出聲排練一遍';

  @override
  String get sampleTaskInbox => '回覆三封重要郵件';

  @override
  String get sampleTaskStandup => '團隊碰頭會';

  @override
  String get sampleTaskCase => '寫第二個案例介紹';

  @override
  String get sampleTaskGroceries => '採買一週的食材';

  @override
  String get sampleTaskPlants => '幫植物澆水';

  @override
  String get sampleTaskCall => '打電話給奶奶';

  @override
  String get sampleTaskDentist => '預約汽車定檢';

  @override
  String get sampleTaskBill => '寄出發票';

  @override
  String get sampleTaskHero => '畫作品集首頁草圖';

  @override
  String get sampleTaskShoes => '買新跑鞋';

  @override
  String get sampleTaskHotel => '比較京都的飯店';

  @override
  String get sampleTaskReport => '審閱團隊報告';

  @override
  String get sampleTaskPassport => '更換護照';

  @override
  String get samplePast1 => '準備會議議程';

  @override
  String get samplePast2 => '整理電腦桌面';

  @override
  String get samplePast3 => '繳電費';

  @override
  String get samplePast4 => '列出部落格文章大綱';

  @override
  String get samplePast5 => '修廚房的燈';

  @override
  String get samplePast6 => '備份照片';

  @override
  String get samplePast7 => '給設計團隊意見';

  @override
  String get samplePast8 => '領包裹';

  @override
  String get samplePast9 => '計畫週末出遊';

  @override
  String get samplePast10 => '更新專案時程';

  @override
  String get samplePast11 => '收拾工作區';

  @override
  String get samplePast12 => '學十個新單字';

  @override
  String get samplePast13 => '準備明天的午餐';

  @override
  String get samplePast14 => '寫版本說明';

  @override
  String get samplePast15 => '還圖書館的書';

  @override
  String get samplePast16 => '伸展十分鐘';

  @override
  String get sampleTagDeep => '深度工作';

  @override
  String get sampleTagQuick => '很快';

  @override
  String get sampleTagTravel => '旅行';

  @override
  String get sampleTagKitchen => '廚房';

  @override
  String get sampleNoteKyotoTitle => '京都四日';

  @override
  String get sampleNoteKyoto => '早點出發\n• 八點前到伏見稻荷\n• 第二天去宇治喝茶\n• 留一個下午不做計畫\n寺廟後面安靜的小街才是最美的。';

  @override
  String get sampleNoteIdeasTitle => '作品集想法';

  @override
  String get sampleNoteIdeas => '展示過程，而不只是結果。\n每個專案一頁，用一句話說明它為什麼重要。';

  @override
  String get sampleNoteMarketTitle => '週末市集';

  @override
  String get sampleNoteMarket1 => '番茄';

  @override
  String get sampleNoteMarket2 => '新鮮羅勒';

  @override
  String get sampleNoteMarket3 => '酸種麵包';

  @override
  String get sampleNoteMarket4 => '橄欖';

  @override
  String get sampleNotePastaTitle => '檸檬義大利麵';

  @override
  String get sampleNotePasta => '先放檸檬皮，最後放汁。留一杯煮麵水，全部在鍋裡收尾。';

  @override
  String get sampleNoteBooksTitle => '想讀的書';

  @override
  String get sampleNoteBooks1 => '一本海邊的小說';

  @override
  String get sampleNoteBooks2 => '關於建築的書';

  @override
  String get sampleNoteBooks3 => '火車上讀的散文';

  @override
  String get sampleNoteMeetingTitle => '團隊工作坊';

  @override
  String get sampleNoteMeeting => '決定\n• 先推出新的導覽頁\n• 月底前找五個人測試';

  @override
  String get sampleNoteQuoteTitle => '值得記住';

  @override
  String get sampleNoteQuote => '清晰來自行動，而不是來自思考行動。';

  @override
  String get sampleMoneySalary => '薪水';

  @override
  String get sampleMoneyFreelance => '標誌設計';

  @override
  String get sampleMoneyRent => '房租';

  @override
  String get sampleMoneyMarket => '農夫市集';

  @override
  String get sampleMoneySupermarket => '超市';

  @override
  String get sampleMoneyTrain => '火車票';

  @override
  String get sampleMoneyFuel => '加油';

  @override
  String get sampleMoneyCoffee => '和朋友喝咖啡';

  @override
  String get sampleMoneyDinner => '外出晚餐';

  @override
  String get sampleMoneyLunch => '街角小店午餐';

  @override
  String get sampleMoneyCinema => '電影院';

  @override
  String get sampleMoneyBooks => '書店';

  @override
  String get sampleMoneyPharmacy => '藥局';

  @override
  String get sampleMoneyShoes => '冬季外套';

  @override
  String get sampleSubMusic => '音樂串流';

  @override
  String get sampleSubCloud => '雲端儲存空間';

  @override
  String get sampleSubGym => '攀岩館';

  @override
  String get sampleSubMagazine => '設計雜誌';

  @override
  String get sampleAccountBank => '活期帳戶';

  @override
  String get sampleAccountCash => '現金';

  @override
  String get sampleAccountSavings => '儲蓄';

  @override
  String get sampleEventDinner => '和 Maya 吃晚餐';

  @override
  String get sampleEventDinnerPlace => '小花園';

  @override
  String get sampleEventWorkshop => '團隊工作坊';

  @override
  String get sampleEventWorkshopPlace => '4 號會議室';

  @override
  String get sampleEventDentist => '牙醫';

  @override
  String get sampleEventTrip => '山中週末';

  @override
  String get sampleEventConcert => '露天音樂會';

  @override
  String get sampleDay1 => '在大家醒來之前，曬著太陽喝咖啡。';

  @override
  String get sampleDay2 => '簡報比預期的還要順利。';

  @override
  String get sampleDay3 => '和老朋友講了很久的電話。';

  @override
  String get sampleDay4 => '找到了困擾我們一週的那個錯誤。';

  @override
  String get sampleDay5 => '做了一道新菜，成功了。';

  @override
  String get sampleDay6 => '跑得比以往任何時候都遠。';

  @override
  String get sampleDay7 => '一個沒有螢幕的夜晚。';

  @override
  String get sampleDay8 => '有人為一件我已經忘記的小事感謝了我。';

  @override
  String get sampleDay9 => '一本好書的第一頁。';

  @override
  String get sampleDay10 => '窗上的雨，哪裡也不用去。';

  @override
  String get sampleReflection1 => '平靜的一天。我發現手機放在另一個房間時，工作效率更高。';

  @override
  String get sampleReflection2 => '會議太多，但走路回家讓一切回到了原位。';

  @override
  String get sampleReflection3 => '我想讓早晨慢下來，它決定了接下來的一天。';

  @override
  String get sampleAnswer1 => '今天有足夠的時間。';

  @override
  String get sampleAnswer2 => '開始就是大半的工作。';

  @override
  String get sampleWin1 => '堅持了散步，也完成了簡報。';

  @override
  String get sampleWin2 => '三個晚上真正專注於作品集。';

  @override
  String get sampleLesson1 => '星期一少安排一些事。';

  @override
  String get sampleLesson2 => '上午專注，下午開會。';

  @override
  String get sampleIntention1 => '完成第二個案例介紹';

  @override
  String get sampleIntention2 => '兩次跑步和一次長散步';

  @override
  String get sampleIntention3 => '一個離線的夜晚';
}

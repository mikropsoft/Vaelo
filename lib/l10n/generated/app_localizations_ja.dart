// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => '閉じる';

  @override
  String get commonBack => '戻る';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonSave => '保存';

  @override
  String get commonDone => '完了';

  @override
  String get commonDelete => '削除';

  @override
  String get commonEdit => '編集';

  @override
  String get commonClear => 'クリア';

  @override
  String get commonUndo => '元に戻す';

  @override
  String get commonRedo => 'やり直す';

  @override
  String get commonAdd => '追加';

  @override
  String get tasksDuplicate => '複製';

  @override
  String get commonNone => 'なし';

  @override
  String get commonAll => 'すべて';

  @override
  String get commonMore => 'その他のオプション';

  @override
  String get commonSearch => '検索';

  @override
  String get commonFilter => '絞り込み';

  @override
  String get commonLoading => '読み込み中';

  @override
  String get commonSeeAll => 'すべて見る';

  @override
  String get commonOff => 'オフ';

  @override
  String get commonOn => 'オン';

  @override
  String get commonDecrease => '減らす';

  @override
  String get commonIncrease => '増やす';

  @override
  String get commonRequired => 'この項目は必須です';

  @override
  String get commonDiscardTitle => '変更を破棄しますか？';

  @override
  String get commonDiscardMessage => 'ここで変更した内容は保存されません。';

  @override
  String get commonDiscard => '破棄';

  @override
  String get commonNoResults => '見つかりませんでした';

  @override
  String get commonNoResultsMessage => '別の言葉で試すか、絞り込みを減らしてください。';

  @override
  String get errorTitle => 'うまくいきませんでした';

  @override
  String get errorMessage => 'データはこの端末に安全に保管されています。もう一度お試しください。';

  @override
  String get errorRetry => 'もう一度試す';

  @override
  String get vaultTitle => 'Vaeloがデータを開けません';

  @override
  String get vaultMessage => 'データを守る鍵を読み取れませんでした。何も削除されていません。スマートフォンを再起動すると直ることがよくあります。';

  @override
  String get vaultMessageKeyGone => 'データを守る鍵がなくなったため、このデータはもう誰にも開けません。元に戻せるのはバックアップだけです。';

  @override
  String get vaultMessageFull => 'このスマートフォンの空き容量がなくなりました。何も削除されていません。容量を少し空けてから、もう一度お試しください。';

  @override
  String get vaultMessageUpgrade =>
      'データをこのバージョンのVaeloに合わせて準備できませんでした。データは元のまま残っています。スマートフォンを再起動してから、もう一度お試しください。';

  @override
  String get vaultMessageOther => 'データを開くときに問題が起きました。何も削除されていません。スマートフォンを再起動すると直ることがよくあります。';

  @override
  String get vaultRetry => 'もう一度試す';

  @override
  String get saveFailed => '保存できませんでした。もう一度お試しください。';

  @override
  String get saveRetrying => 'まだ保存されていません。Vaeloが再試行を続けています。';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '保存されていなかった$count件の文章をメモにしました。',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return '開けないデータは削除され、$dateのバックアップ（$rows）に置き換えられます。';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return '開けないデータは$days日間別に保管され、$dateのバックアップ（$rows）に置き換えられます。';
  }

  @override
  String get vaultResetMessage => '開けないデータは完全に削除され、Vaeloは空の状態から始まります。';

  @override
  String vaultResetAside(int days) {
    return '開けないデータは$days日間別に保管され、Vaeloは空の状態から始まります。「設定」→「データとバックアップ」で、もう一度開いてみることができます。';
  }

  @override
  String get dayToday => '今日';

  @override
  String get dayTomorrow => '明日';

  @override
  String get dayYesterday => '昨日';

  @override
  String get dayNextWeek => '来週';

  @override
  String get timeAllDay => '終日';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes分');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds秒');
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours時間');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours時間');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes分');
    return '$_temp0$_temp1';
  }

  @override
  String get pickerDate => '日付を選ぶ';

  @override
  String get pickerTime => '時刻を選ぶ';

  @override
  String get pickerHour => '時';

  @override
  String get pickerMinute => '分';

  @override
  String pickerUseTime(String time) {
    return '$timeに設定';
  }

  @override
  String get pickerPreviousMonth => '前の月';

  @override
  String get pickerNextMonth => '次の月';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'アイコン$_temp0';
  }

  @override
  String get hueDawn => '夜明けのオレンジ';

  @override
  String get hueTide => '潮のグリーン';

  @override
  String get hueGold => 'ゴールド';

  @override
  String get hueSky => 'スカイブルー';

  @override
  String get hueLeaf => 'リーフグリーン';

  @override
  String get hueRose => 'ローズ';

  @override
  String get hueIris => 'アイリスバイオレット';

  @override
  String get hueClay => 'クレイ';

  @override
  String get navToday => '今日';

  @override
  String get navTasks => 'タスク';

  @override
  String get navHabits => '習慣';

  @override
  String get navSpaces => 'スペース';

  @override
  String get navCreate => '新しく作成';

  @override
  String get moduleCalendar => 'カレンダー';

  @override
  String get moduleGoals => '目標';

  @override
  String get moduleNotes => 'メモ';

  @override
  String get moduleFinance => 'お金';

  @override
  String get moduleFocus => '集中';

  @override
  String get moduleJournal => '日記';

  @override
  String get moduleReview => '週のふりかえり';

  @override
  String get moduleAchievements => '実績';

  @override
  String get moduleTimeline => 'ライフライン';

  @override
  String get moduleStatistics => '統計';

  @override
  String get moduleSettings => '設定';

  @override
  String get categoryPersonal => 'プライベート';

  @override
  String get categoryWork => '仕事';

  @override
  String get categoryHome => '家';

  @override
  String get categoryErrands => '用事';

  @override
  String get categoryStudy => '勉強';

  @override
  String get categoryHealth => '健康';

  @override
  String get categoryMind => 'こころ';

  @override
  String get categoryMovement => '運動';

  @override
  String get categoryGrowth => '成長';

  @override
  String get categoryCareer => 'キャリア';

  @override
  String get categoryWellbeing => 'ウェルビーイング';

  @override
  String get categoryLearning => '学び';

  @override
  String get categoryFinances => '家計';

  @override
  String get categoryRelationships => '人間関係';

  @override
  String get categoryIdeas => 'アイデア';

  @override
  String get categoryReference => '資料';

  @override
  String get categoryGroceries => '食料品';

  @override
  String get categoryHousing => '住まい';

  @override
  String get categoryTransport => '交通';

  @override
  String get categoryDining => '外食';

  @override
  String get categoryLeisure => '趣味・娯楽';

  @override
  String get categoryShopping => '買い物';

  @override
  String get categorySubscriptions => 'サブスク';

  @override
  String get categorySalary => '給料';

  @override
  String get categoryFreelance => '副業・フリーランス';

  @override
  String get categoryGifts => '贈り物';

  @override
  String get categoryOtherIncome => 'その他の収入';

  @override
  String get categoryNone => 'カテゴリなし';

  @override
  String get categoryField => 'カテゴリ';

  @override
  String get categoryNew => '新しいカテゴリ';

  @override
  String get categoryEdit => 'カテゴリを編集';

  @override
  String get categoryName => '名前';

  @override
  String get categoryNameHint => '例：庭';

  @override
  String get categoryColor => '色';

  @override
  String get categoryIcon => 'アイコン';

  @override
  String get categoryDeleteTitle => 'このカテゴリを削除しますか？';

  @override
  String get categoryDeleteMessage => '中の項目は残り、カテゴリだけが外れます。このカテゴリの予算は削除されます。';

  @override
  String get categoriesTitle => 'カテゴリ';

  @override
  String get categoriesTasks => 'タスク';

  @override
  String get categoriesHabits => '習慣';

  @override
  String get categoriesGoals => '目標';

  @override
  String get categoriesNotes => 'メモ';

  @override
  String get reminderField => 'リマインダー';

  @override
  String get reminderAdd => '時刻を追加';

  @override
  String get reminderNone => 'リマインダーなし';

  @override
  String get reminderAtTime => '時刻ちょうど';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes分前');
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours時間前');
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days日前');
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => '通知を許可しますか？';

  @override
  String get reminderPermissionMessage => 'お知らせするには許可が必要です。リマインダーはこの端末の中だけで作られます。';

  @override
  String get reminderPermissionAllow => '許可する';

  @override
  String get reminderBlocked => 'Androidの設定でVaeloの通知がブロックされています。';

  @override
  String get reminderOpenSettings => '設定を開く';

  @override
  String get tagsField => 'タグ';

  @override
  String get tagsHint => 'タグを追加';

  @override
  String tagsRemove(String name) {
    return 'タグ「$name」を外す';
  }

  @override
  String get tagsEmptyTitle => 'タグはまだありません';

  @override
  String get tagsEmptyMessage => 'タスクやメモに付けたタグがここに集まります。';

  @override
  String get tagsPageDetail => '名前の変更、統合、削除';

  @override
  String get tagsEdit => 'タグを編集';

  @override
  String tagsMerge(String name) {
    return '#$nameに統合';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return '#$tagが付いたものは、すべて代わりに#$nameになります。';
  }

  @override
  String tagsRemoveTitle(String name) {
    return '#$nameをすべての場所から外しますか？';
  }

  @override
  String get tagsRemoveMessage => 'タスクとメモはそのまま残ります。';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count件のタスク');
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'ここにはもうありません';

  @override
  String get commonMissingMessage => '削除された可能性があります。戻ってほかの項目をご覧ください。';

  @override
  String dayAtTime(String day, String time) {
    return '$day $time';
  }

  @override
  String notifyTaskBody(String when) {
    return '期限：$when';
  }

  @override
  String get notifyHabitBody => '小さな一歩でも大丈夫。いつでもどうぞ。';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days日続いた記録が、今日を待っています。',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$nameがまもなく更新されます';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount、$day';
  }

  @override
  String get notifyBudgetTitle => '予算に達しました';

  @override
  String get notifyBudgetCloseTitle => '予算がもうすぐなくなります';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name：今月は$budgetのうち$spentを使いました。';
  }

  @override
  String get notifyFocusDoneTitle => '集中タイム終了';

  @override
  String get notifyFocusDoneBody => 'おつかれさまでした。休憩しましょう。';

  @override
  String get notifyBreakDoneTitle => '休憩終了';

  @override
  String get notifyBreakDoneBody => '次のラウンドを始めますか？';

  @override
  String get notifyFocusRunning => '集中しています';

  @override
  String get notifyBreakRunning => '休憩中です';

  @override
  String get notifyFocusLiveBody => 'タップしてVaeloに戻ります。';

  @override
  String get channelTasks => 'タスクのリマインダー';

  @override
  String get channelHabits => '習慣のリマインダー';

  @override
  String get channelEvents => '予定のリマインダー';

  @override
  String get channelSubscriptions => 'サブスクの更新';

  @override
  String get channelFocus => '集中と休憩';

  @override
  String get channelFocusLive => '動作中のタイマー';

  @override
  String get channelBudgets => '予算のお知らせ';

  @override
  String get channelJournal => '日記のリマインダー';

  @override
  String get channelReview => '週のふりかえりのリマインダー';

  @override
  String get channelBackup => 'バックアップのリマインダー';

  @override
  String get channelGoals => '目標のリマインダー';

  @override
  String get channelSummary => '1日の概要';

  @override
  String get notifyActionDone => '完了';

  @override
  String notifyActionSnooze(String time) {
    return '$time後';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$nameがまもなく入金されます';
  }

  @override
  String get notifyJournalTitle => '今日はどんな一日でしたか？';

  @override
  String get notifyJournalBody => '日記にひとことだけでも十分です。';

  @override
  String get notifyReviewTitle => 'ふりかえりの時間です';

  @override
  String get notifyReviewBody => '今週のふりかえりの準備ができました。';

  @override
  String get notifyBackupTitle => 'バックアップの時期です';

  @override
  String get notifyBackupNever => 'まだバックアップがありません。';

  @override
  String notifyBackupLast(String date) {
    return '最後のバックアップは$dateです。';
  }

  @override
  String get notifySummaryTitle => '今日の予定';

  @override
  String get notifyHidden => 'Vaeloを開いて確認してください。';

  @override
  String get tasksTitle => 'タスク';

  @override
  String get tasksViewToday => '今日';

  @override
  String get tasksViewUpcoming => '今後';

  @override
  String get tasksViewOverdue => '期限切れ';

  @override
  String get tasksViewAll => '未完了';

  @override
  String get tasksViewDone => '完了';

  @override
  String get tasksSearchHint => 'タスク、タグ、ステップを検索';

  @override
  String get tasksQuickAdd => '今日のタスクを追加';

  @override
  String get tasksQuickAddAny => 'タスクを追加';

  @override
  String tasksQuickHelp(String time) {
    return '「明日」のような日、「毎週月曜日」のような繰り返し、$timeのような時刻、タグは#言葉、優先度は!、!!、!!!を空白で区切って入力できます';
  }

  @override
  String get tasksQuickDays =>
      '毎週, 先週, 来週, 毎週の, 先週の, 来週の |  | 今日, きょう | 明日, あした | 明後日, あさって | 月曜日, 月曜 | 火曜日, 火曜 | 水曜日, 水曜 | 木曜日, 木曜 | 金曜日, 金曜 | 土曜日, 土曜 | 日曜日, 日曜';

  @override
  String get tasksQuickRepeats =>
      '毎日 | 毎週 | 毎月 | 毎年 | 平日, 毎平日 | 毎週月曜日, 毎週月曜, 毎月曜日 | 毎週火曜日, 毎週火曜, 毎火曜日 | 毎週水曜日, 毎週水曜, 毎水曜日 | 毎週木曜日, 毎週木曜, 毎木曜日 | 毎週金曜日, 毎週金曜, 毎金曜日 | 毎週土曜日, 毎週土曜, 毎土曜日 | 毎週日曜日, 毎週日曜, 毎日曜日 | #日ごと, #日おき | #週間ごと, #週ごと | #か月ごと, #ヶ月ごと, #カ月ごと';

  @override
  String tasksQuickAdded(String day) {
    return 'タスクを追加：$day';
  }

  @override
  String get tasksNew => '新しいタスク';

  @override
  String get tasksEdit => 'タスクを編集';

  @override
  String get tasksFieldTitle => 'タイトル';

  @override
  String get tasksFieldTitleHint => '何をしますか？';

  @override
  String get tasksFieldDescription => '説明';

  @override
  String get tasksFieldDescriptionHint => '詳細、リンク、背景';

  @override
  String get tasksFieldPriority => '優先度';

  @override
  String get tasksFieldDue => '期限';

  @override
  String get tasksFieldTime => '時刻';

  @override
  String get tasksFieldRepeat => '繰り返し';

  @override
  String get tasksFieldGoal => '目標';

  @override
  String get tasksFieldSteps => 'ステップ';

  @override
  String get tasksNoGoal => '目標に紐づけない';

  @override
  String get tasksNoDate => '日付なし';

  @override
  String get tasksNoTime => 'いつでも';

  @override
  String get tasksStepHint => 'ステップを追加';

  @override
  String get tasksStepRemove => 'ステップを削除';

  @override
  String get tasksPriorityNone => 'なし';

  @override
  String get tasksPriorityLow => '低';

  @override
  String get tasksPriorityMedium => '中';

  @override
  String get tasksPriorityHigh => '高';

  @override
  String tasksPriorityLabel(String level) {
    return '優先度：$level';
  }

  @override
  String get tasksRepeatNever => '繰り返さない';

  @override
  String get tasksRepeatDaily => '毎日';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count日ごと');
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => '毎週';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count週間ごと');
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => '毎月';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$countか月ごと');
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => '毎年';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count年ごと');
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule（$days）';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(nth, {
      'first': '第1$name',
      'second': '第2$name',
      'third': '第3$name',
      'fourth': '第4$name',
      'other': '最終$name',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return '$day日';
  }

  @override
  String get tasksRepeatFromDone => '完了日から';

  @override
  String get tasksRepeatUnitDay => '日';

  @override
  String get tasksRepeatUnitWeek => '週';

  @override
  String get tasksRepeatUnitMonth => '月';

  @override
  String get tasksRepeatUnitYear => '年';

  @override
  String get tasksRepeatEvery => '間隔';

  @override
  String get tasksRepeatWeekdays => '曜日';

  @override
  String get tasksRepeatWhichDay => 'どの日';

  @override
  String get tasksRepeatAfterDone => '完了した日から数える';

  @override
  String get tasksRepeatAfterDoneDetail => '次の日付は、予定日ではなく完了した日をもとに決まります。';

  @override
  String get tasksRepeatEndDate => '日付まで';

  @override
  String get tasksRepeatEndTimes => '回数を指定';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回',
      one: '1回',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => '繰り返さない';

  @override
  String get tasksComplete => '完了にする';

  @override
  String get tasksReopen => '未完了に戻す';

  @override
  String get tasksCompletedToast => '完了しました。いい調子です。';

  @override
  String tasksCompletedNext(String day) {
    return '完了しました。次は$dayです';
  }

  @override
  String get tasksPostponedToast => '明日に移しました';

  @override
  String get tasksDeleteTitle => 'このタスクを削除しますか？';

  @override
  String tasksSkippedToast(String day) {
    return 'スキップしました。次回：$day';
  }

  @override
  String get tasksEmptyTodayTitle => '今日の分は終わりました';

  @override
  String get tasksEmptyTodayMessage => 'ゆとりを楽しむか、小さな予定を立てましょう。';

  @override
  String get tasksEmptyUpcomingTitle => 'この先の予定は空いています';

  @override
  String get tasksEmptyUpcomingMessage => '先の日付のタスクはここに並びます。';

  @override
  String get tasksEmptyOverdueTitle => '遅れはありません';

  @override
  String get tasksEmptyOverdueMessage => '期限を過ぎたタスクはありません。';

  @override
  String get tasksEmptyUndatedTitle => 'すべてのタスクに日付があります';

  @override
  String get tasksEmptyUndatedMessage => 'いつかやりたいことやアイデアは、日付なしでここに置いておけます。';

  @override
  String get tasksEmptyAllTitle => 'まずは一つのタスクから';

  @override
  String get tasksEmptyAllMessage => '気になっていることを書き出しましょう。詳細は後から足せます。';

  @override
  String get tasksEmptyDoneTitle => 'まだ完了したものはありません';

  @override
  String get tasksEmptyDoneMessage => '完了したタスクはここに集まります。';

  @override
  String tasksStepsProgress(String done, String total) {
    return 'ステップ $done / $total';
  }

  @override
  String get tasksDetail => 'タスク';

  @override
  String tasksCompletedOn(String day) {
    return '完了日：$day';
  }

  @override
  String tasksCreatedOn(String day) {
    return '作成日：$day';
  }

  @override
  String get tasksStartFocus => 'これに集中する';

  @override
  String get tasksFilterTitle => '並べ替えと絞り込み';

  @override
  String get tasksFilterReset => '絞り込みを解除';

  @override
  String filterRemove(String name) {
    return 'フィルターを解除: $name';
  }

  @override
  String get tasksSavedFilters => '保存したフィルター';

  @override
  String get tasksFilterName => 'このフィルターに名前を付けて保存…';

  @override
  String get tasksChange => '変更';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のタスクを変更しました',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => '見込み時間';

  @override
  String get tasksNoPlanned => '見込みなし';

  @override
  String get tasksSwipePostpone => '延期';

  @override
  String get tasksSwipeMove => '別の日を選ぶ';

  @override
  String get tasksSort => '並べ替え';

  @override
  String get tasksSortOwn => '自分の順番';

  @override
  String get tasksSortDue => '期限';

  @override
  String get tasksSortPriority => '優先度';

  @override
  String get tasksSortTitle => 'タイトル';

  @override
  String get tasksSortNewest => '新しい順';

  @override
  String get tasksSelect => 'タスクを選ぶ';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count件を選択中');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'すべて選択';

  @override
  String get tasksMove => '移動';

  @override
  String tasksMovedTo(String day) {
    return '新しい日付：$day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のタスクを完了しました',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のタスクを削除しますか？',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => '期限切れ';

  @override
  String get habitsTitle => '習慣';

  @override
  String get habitsNew => '新しい習慣';

  @override
  String get habitsEdit => '習慣を編集';

  @override
  String get habitsDetail => '習慣';

  @override
  String habitsProgressToday(String done, String total) {
    return '$total件中$done件完了';
  }

  @override
  String get habitsAllDone => 'すべての習慣を達成。すばらしいです。';

  @override
  String get habitsKeepGoing => '一度に一つ、小さな一歩を。';

  @override
  String get habitsNoneDue => 'この日の予定はありません。';

  @override
  String get habitsEmptyTitle => '最初の習慣を育てましょう';

  @override
  String get habitsEmptyMessage => 'いちばん調子の悪い日でもできるくらい、小さなことを選びましょう。';

  @override
  String get habitsFieldName => '名前';

  @override
  String get habitsFieldNameHint => '例：本を10ページ読む';

  @override
  String get habitsFieldDescription => '大切な理由';

  @override
  String get habitsFieldDescriptionHint => '立ち返る理由';

  @override
  String get habitsFieldSchedule => '頻度';

  @override
  String get habitsFieldTarget => '1日の回数';

  @override
  String get habitsFieldUnit => '単位';

  @override
  String get habitsFieldUnitHint => '杯、分、ページ…';

  @override
  String get habitsReachTarget => '目標までまとめて記録';

  @override
  String get habitsFocusMinutes => '集中を分で数える';

  @override
  String get habitsFocusMinutesDetail => '集中タイムの分数を加えます。オフのときは1回と数えます。';

  @override
  String get habitsFieldStart => '開始日';

  @override
  String get habitsFieldReminder => '毎日のリマインダー';

  @override
  String get habitsFieldColor => '色';

  @override
  String get habitsFieldIcon => 'アイコン';

  @override
  String get habitsScheduleDaily => '毎日';

  @override
  String get habitsScheduleWeekdays => '曜日';

  @override
  String get habitsSchedulePerWeek => '週';

  @override
  String get habitsScheduleInterval => '間隔';

  @override
  String get habitsScheduleTimesPerWeek => '週の回数';

  @override
  String get habitsScheduleEveryDays => '何日ごと';

  @override
  String get habitsLabelDaily => '毎日';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '週$count回');
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count日ごと');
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
      other: '$count日',
      zero: 'まだ記録なし',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count週',
      zero: 'まだ記録なし',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => '現在の連続記録';

  @override
  String get habitsStatBest => '最高の連続記録';

  @override
  String get habitsStatMonth => '過去30日';

  @override
  String get habitsStatWeek => '今週';

  @override
  String get habitsStatTotal => '合計回数';

  @override
  String get habitsHistoryHint => '過去の日をタップすると変更できます。';

  @override
  String get habitsWeeklyChart => '週ごとの達成率';

  @override
  String get habitsWeeklyChartLabel => '最近の各週の達成率';

  @override
  String habitsMark(String name) {
    return '「$name」を完了にする';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name：今日は$total回中$done回。1回追加';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name：今日は$totalのうち$done。回数を変更';
  }

  @override
  String habitsUnmark(String name) {
    return 'この日の「$name」を取り消す';
  }

  @override
  String get habitsArchive => 'アーカイブ';

  @override
  String get habitsRestore => '復元';

  @override
  String get habitsArchived => 'アーカイブした習慣';

  @override
  String get habitsArchivedToast => '習慣をアーカイブしました';

  @override
  String get habitsRestoredToast => '習慣を復元しました';

  @override
  String get habitsArchivedEmpty => 'アーカイブした習慣はありません';

  @override
  String get habitsArchivedEmptyMessage => 'アーカイブした習慣は、記録と一緒にここに残ります。';

  @override
  String get habitsDeleteTitle => 'この習慣を削除しますか？';

  @override
  String get habitsDeleteMessage => 'これまでの記録もすべて削除されます。記録を残すにはアーカイブしてください。';

  @override
  String get habitsDone => '達成';

  @override
  String get habitsNotDone => '未達成';

  @override
  String habitsWeekOf(String day) {
    return '$dayの週';
  }

  @override
  String get habitsReorder => '並べ替え';

  @override
  String habitsPausedUntil(String day) {
    return '$dayまで一時停止';
  }

  @override
  String get habitsPauseTitle => 'どのくらいお休みしますか？';

  @override
  String get habitsPauseOpen => '再開するまで';

  @override
  String get habitsPauseDetail => '連続記録はそのまま残ります';

  @override
  String get goalsTitle => '目標';

  @override
  String get goalsNew => '新しい目標';

  @override
  String get goalsEdit => '目標を編集';

  @override
  String get goalsDetail => '目標';

  @override
  String get goalsActive => '進行中';

  @override
  String get goalsCompleted => '達成済み';

  @override
  String get goalsShortTerm => '短期';

  @override
  String get goalsLongTerm => '長期';

  @override
  String get goalsEmptyTitle => '次の頂に名前をつけましょう';

  @override
  String get goalsEmptyMessage => '目標を決め、マイルストーンに分けて、進む様子を見守りましょう。';

  @override
  String get goalsEmptyCompletedTitle => 'アーカイブが待っています';

  @override
  String get goalsEmptyCompletedMessage => '達成した目標はここに残ります。';

  @override
  String get goalsFieldTitle => 'タイトル';

  @override
  String get goalsFieldTitleHint => '例：ハーフマラソンを走る';

  @override
  String get goalsFieldDescription => '説明';

  @override
  String get goalsFieldDescriptionHint => '達成したら、何が変わりますか？';

  @override
  String get goalsFieldHorizon => '期間';

  @override
  String get goalsFieldStart => '開始';

  @override
  String get goalsFieldEnd => '目標日';

  @override
  String get goalsFieldNoEnd => '期限なし';

  @override
  String get goalsFieldTracking => '進み具合の測り方';

  @override
  String get goalsFieldTarget => '目標値';

  @override
  String get goalsFieldUnit => '単位';

  @override
  String get goalsFieldUnitHint => 'km、ページ、…';

  @override
  String get goalsFieldMilestones => 'マイルストーン';

  @override
  String get goalsTrackMilestones => 'マイルストーン';

  @override
  String get goalsTrackTasks => 'タスク';

  @override
  String get goalsTrackValue => '数値';

  @override
  String get goalsMilestoneHint => 'マイルストーンを追加';

  @override
  String get goalsMilestoneRemove => 'マイルストーンを削除';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return 'マイルストーン $done / $total';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return 'タスク $done / $total';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value / $target';
  }

  @override
  String get goalsTargetInvalid => '0より大きい数を入力してください';

  @override
  String get goalsEndBeforeStart => '目標日が開始日より前になっています';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '残り$days日',
      zero: '今日が期限',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days日超過');
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => '値を更新';

  @override
  String get goalsCurrentValue => '現在の値';

  @override
  String get goalsComplete => '目標を達成にする';

  @override
  String get goalsReopen => '目標を再開';

  @override
  String goalsCompletedOn(String day) {
    return '達成日：$day';
  }

  @override
  String get goalsReadyTitle => 'やりとげました';

  @override
  String get goalsReadyMessage => 'すべて完了しました。目標を達成にして、アーカイブに残しましょう。';

  @override
  String get goalsLinkedTasks => '関連タスク';

  @override
  String get goalsAddTask => 'タスクを追加';

  @override
  String get goalsNoTasks => 'まだタスクがありません。次のステップを追加しましょう。';

  @override
  String get goalsNoMilestones => 'まだマイルストーンがありません。目標を編集して追加しましょう。';

  @override
  String get goalsChart => '進み具合の推移';

  @override
  String get goalsDeleteTitle => 'この目標を削除しますか？';

  @override
  String get goalsDeleteMessage => 'マイルストーンは削除されます。関連タスクは残ります。';

  @override
  String get goalsCelebrate => '目標達成。続けた力の成果です。';

  @override
  String get goalsLinkedHabits => 'リンクした習慣';

  @override
  String get goalsNoHabits => '習慣の編集画面でリンクすると、達成した日がここに数えられます。';

  @override
  String get goalsTargetSame => '開始値と目標値を同じにはできません';

  @override
  String get goalsFieldTimes => '達成したい日数';

  @override
  String get goalsHabitsHint => 'リンクした習慣を達成した日は、1日ごとに1と数えます。';

  @override
  String get goalsFieldStartValue => '開始値';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done / $total日';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value、$targetまで減らす';
  }

  @override
  String get notesTitle => 'メモ';

  @override
  String get notesNew => '新しいメモ';

  @override
  String get notesNewChecklist => '新しいチェックリスト';

  @override
  String get notesActive => 'メモ';

  @override
  String get notesFavorites => 'お気に入り';

  @override
  String get notesArchived => 'アーカイブ';

  @override
  String get notesSearchHint => 'メモとタグを検索';

  @override
  String get notesPinned => 'ピン留め';

  @override
  String get notesOthers => 'その他';

  @override
  String get notesSortEdited => '編集日順';

  @override
  String get notesEmptyTitle => '静かなページ';

  @override
  String get notesEmptyMessage => 'アイデア、リスト、残しておきたいこと。入力しながら自動で保存されます。';

  @override
  String get notesEmptyFavorites => 'お気に入りはまだありません';

  @override
  String get notesEmptyFavoritesMessage => 'メモの星をタップすると、いつも近くに置けます。';

  @override
  String get notesEmptyArchive => 'アーカイブは空です';

  @override
  String get notesEmptyArchiveMessage => 'しまったメモもここで検索できます。';

  @override
  String get notesTitleHint => 'タイトル';

  @override
  String get notesBodyHint => '書き始める…';

  @override
  String get notesItemHint => '項目を追加';

  @override
  String get notesItemRemove => '項目を削除';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '完了した$count件の項目を削除',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の項目を削除しました',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => '完了した項目を下へ移動';

  @override
  String get notesToChecklist => 'チェックリストに変える';

  @override
  String get notesToText => '文章に変える';

  @override
  String get notesNowChecklist => 'メモをチェックリストにしました';

  @override
  String get notesNowText => 'チェックリストを文章にしました';

  @override
  String get notesMakeTask => 'タスクにする';

  @override
  String get notesMakeTasks => '項目をタスクにする';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のタスクを追加しました',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => '未完了の項目はありません';

  @override
  String get notesUntitled => '無題';

  @override
  String notesEditedAt(String when) {
    return '編集：$when';
  }

  @override
  String get notesSaving => '保存中…';

  @override
  String get notesPin => 'ピン留め';

  @override
  String get notesUnpin => 'ピン留めを外す';

  @override
  String get notesFavorite => 'お気に入りに追加';

  @override
  String get notesUnfavorite => 'お気に入りから外す';

  @override
  String get notesArchive => 'アーカイブ';

  @override
  String get notesUnarchive => 'アーカイブから戻す';

  @override
  String get notesArchivedToast => 'メモをアーカイブしました';

  @override
  String get notesRestoredToast => 'メモを元に戻しました';

  @override
  String get notesDetails => '詳細';

  @override
  String get notesColor => '色';

  @override
  String get notesNoColor => '色なし';

  @override
  String get notesDeleteTitle => 'このメモを削除しますか？';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get notesFormatBold => '太字';

  @override
  String get notesFormatItalic => '斜体';

  @override
  String get notesFormatUnderline => '下線';

  @override
  String get notesFormatStrike => '取り消し線';

  @override
  String get notesFormatHighlight => 'マーカー';

  @override
  String get notesFormatHeading => '見出し';

  @override
  String get notesFormatBullets => '箇条書き';

  @override
  String get notesSaveAs => 'ファイルとして保存';

  @override
  String get notesPhotosAdd => '写真を追加';

  @override
  String notesPhotoOf(String number, String count) {
    return '写真 $number/$count';
  }

  @override
  String get notesPhotoRemoved => '写真を削除しました';

  @override
  String photosFull(String count) {
    return 'ここに入る写真は$count枚までです';
  }

  @override
  String get notesPhotosFailed => '写真を追加できませんでした';

  @override
  String get notesFormatQuote => '引用';

  @override
  String get financeTitle => 'お金';

  @override
  String get financeAdd => '新しい記録';

  @override
  String get financeEdit => '記録を編集';

  @override
  String get financeNet => '今月の残り';

  @override
  String get financeNetPast => '残り';

  @override
  String get financeIncome => '収入';

  @override
  String get financeExpense => '支出';

  @override
  String get financeExpenses => '支出';

  @override
  String get financeIncomes => '収入';

  @override
  String get financeOverallBudget => '月全体';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$budgetのうち$spentを使用';
  }

  @override
  String financeBudgetLeft(String amount) {
    return '残り$amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return '先月の残り$amountを含みます';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'これまでの月の残り$amountを含みます';
  }

  @override
  String financeBudgetOver(String amount) {
    return '予算を$amount超過';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$nameが月の予算を$amount超えています。';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$nameの予算がもうすぐなくなります。残り$amountです。';
  }

  @override
  String get financeBudgets => '予算';

  @override
  String get financeBudgetsEdit => '編集';

  @override
  String get financeBudgetsEmpty => '月の上限を決めると、近づいたときにお知らせします。';

  @override
  String get financeBudgetsSet => '予算を設定';

  @override
  String get financeBudgetsIntro => '上限は毎月適用されます。上限なしにするには空欄のままにしてください。';

  @override
  String get financeMonthStart => '月の開始日';

  @override
  String get financeMonthStartDetail => '給料日などを選べます。その月の金額はすべてこの日から数えます。';

  @override
  String get financeCarryOver => '残りを繰り越す';

  @override
  String get financeCarryOverDetail => '先月の予算の残りを今月に加えます。';

  @override
  String get financeCarryLast => '先月の分だけ';

  @override
  String get financeCarryAll => '毎月積み重ねる';

  @override
  String financeBudgetField(String name) {
    return '$nameの月の上限';
  }

  @override
  String get financeBudgetRemove => '上限を削除';

  @override
  String get financeNoLimit => '上限なし';

  @override
  String get financeCategories => '使いみち';

  @override
  String get financeOther => 'その他';

  @override
  String get financeTrend => '月ごとの支出';

  @override
  String get financeRecent => '最近の記録';

  @override
  String get financeHistory => '履歴';

  @override
  String get financeHistorySearch => '説明を検索';

  @override
  String get financeEmptyTitle => 'まっさらなスタート';

  @override
  String get financeEmptyMessage => '入ってくるお金と出ていくお金を記録しましょう。月の合計は自動で計算されます。';

  @override
  String get financeFieldAmount => '金額';

  @override
  String get financeAmountInvalid => '0より大きい金額を入力してください';

  @override
  String get financeFieldDescription => '説明';

  @override
  String get financeFieldDescriptionHint => '何に使いましたか？';

  @override
  String get financeFieldDay => '日付';

  @override
  String get financeFieldStarred => '重要';

  @override
  String get financeFieldStarredDetail => 'ライフラインにも表示されます';

  @override
  String get financeFromSubscription => 'サブスクから自動で記録されました';

  @override
  String get financeDeleteTitle => 'この記録を削除しますか？';

  @override
  String get financeDeleteMessage => 'すべての合計から消えます。';

  @override
  String financeUpcomingRenewals(String amount) {
    return '今月これからの更新：$amount';
  }

  @override
  String get entryPartAdd => '一部を分ける';

  @override
  String get entryPartAddDetail => '例: 食料品と一緒に買った石けん';

  @override
  String get entryPartsTooMuch => '内訳の合計が金額を超えています';

  @override
  String get entryReceipt => 'レシート';

  @override
  String get rulesTitle => 'カテゴリのルール';

  @override
  String get rulesIntro => 'この言葉を含む銀行の支払いには、自動でカテゴリが付きます。';

  @override
  String get rulesNew => '新しいルール';

  @override
  String get rulesWords => '支払いに含まれる言葉';

  @override
  String get rulesWordsHint => '例: お店の名前';

  @override
  String get rangeAny => '全期間';

  @override
  String get rangeOwn => '期間を選ぶ';

  @override
  String get rangeFirst => '最初の日';

  @override
  String get rangeLast => '最後の日';

  @override
  String get accountsTitle => '口座';

  @override
  String get accountsField => '口座';

  @override
  String get accountsNone => '口座なし';

  @override
  String get accountsNew => '新しい口座';

  @override
  String get accountsEdit => '口座を編集';

  @override
  String get accountsTotal => 'すべての口座の合計';

  @override
  String get accountsBalance => '残高';

  @override
  String get accountsEmptyTitle => 'お金のありかをひと目で';

  @override
  String get accountsEmptyMessage => '銀行口座やカード、現金を追加すると、いくらあるかがわかります。';

  @override
  String get accountsNameHint => '例：普通預金';

  @override
  String get accountsOpening => 'はじめの金額';

  @override
  String get accountsOpeningDetail => 'Vaeloに最初の記録を付ける前の金額です。';

  @override
  String get accountsHas => 'お金';

  @override
  String get accountsOwes => '借り入れ';

  @override
  String get accountsGone => '削除した口座';

  @override
  String get accountsNoMoves => 'この口座から出たお金と入ったお金がここに表示されます。';

  @override
  String get accountsDeleteTitle => 'この口座を削除しますか？';

  @override
  String get accountsDeleteMessage => '記録は残りますが、どの口座にも属さなくなります。';

  @override
  String get transfersTitle => '振替';

  @override
  String get transferNew => 'お金を移す';

  @override
  String get transferEdit => '振替を編集';

  @override
  String get transferFrom => '出金元';

  @override
  String get transferTo => '入金先';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return '$nameから';
  }

  @override
  String transferToName(String name) {
    return '$nameへ';
  }

  @override
  String get transferSame => '別々の口座を2つ選んでください';

  @override
  String get transferNote => '振替は収入にも支出にも数えません。';

  @override
  String get transferDeleteTitle => 'この振替を削除しますか？';

  @override
  String get statementTitle => '銀行の明細';

  @override
  String get statementImport => '銀行の明細を読み込む';

  @override
  String get statementImportDetail => '銀行のファイルから支払いを追加します: CSV、OFX、QIF、CAMT、MT940';

  @override
  String get statementEmpty => '支払いが見つかりません。銀行のCSV、OFX、QIF、CAMT、MT940ファイルを選んでください。';

  @override
  String get statementNothing => 'この列の組み合わせでは支払いがありません';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '新しい支払い$count件',
      zero: '新しい支払いはありません',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の支払いはすでにVaeloにあるため、追加されません。',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の支払いを追加しました',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'ファイルの列';

  @override
  String statementColumn(String number) {
    return '列$number';
  }

  @override
  String get statementOrder => '日付の並び';

  @override
  String get statementDayFirst => '日、月の順';

  @override
  String get statementMonthFirst => '月、日の順';

  @override
  String get statementIncome => '収入が別の列にある';

  @override
  String get statementPlus => 'マイナスのない金額';

  @override
  String get subsTitle => 'サブスク';

  @override
  String get subsNew => '新しいサブスク';

  @override
  String get subsEdit => 'サブスクを編集';

  @override
  String get subsPerMonth => '月あたり';

  @override
  String get subsPerYear => '年あたり';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '利用中のサブスク $count件',
      zero: '利用中のサブスクはありません',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return '次回：$name、$day';
  }

  @override
  String get subsUpcoming => 'まもなく';

  @override
  String get subsPaused => '一時停止中';

  @override
  String get subsOver => '終了';

  @override
  String subsInstalment(String number, String total) {
    return '$number/$total';
  }

  @override
  String get subsEmptyTitle => 'まだ更新の予定はありません';

  @override
  String get subsEmptyMessage => '定期的に払うものを追加しましょう。更新日ごとに、支出が一件ずつ記録されます。';

  @override
  String get subsFieldName => '名前';

  @override
  String get subsFieldNameHint => '例：音楽配信';

  @override
  String get subsFieldCycle => '支払い周期';

  @override
  String get subsWeekly => '毎週';

  @override
  String get subsMonthly => '毎月';

  @override
  String get subsQuarterly => '3か月ごと';

  @override
  String get subsYearly => '毎年';

  @override
  String get subsPerWeekShort => '/ 週';

  @override
  String get subsPerMonthShort => '/ 月';

  @override
  String get subsPerQuarterShort => '/ 3か月';

  @override
  String get subsPerYearShort => '/ 年';

  @override
  String get subsFieldStart => '初回の支払い';

  @override
  String get subsFieldStartDetail => '今日より前の更新は記録されません';

  @override
  String get subsFieldNote => 'メモ';

  @override
  String get subsFieldNoteHint => 'プラン、アカウント、解約方法など';

  @override
  String get subsReminderDay => '当日';

  @override
  String get subsPause => '一時停止';

  @override
  String get subsResume => '再開';

  @override
  String get subsPausedToast => '一時停止しました。再開するまで更新されません。';

  @override
  String get subsResumedToast => '再開しました';

  @override
  String get subsDeleteTitle => 'このサブスクを削除しますか？';

  @override
  String get subsDeleteMessage => '記録済みの支払いは履歴に残ります。';

  @override
  String subsRenews(String day) {
    return '更新日：$day';
  }

  @override
  String get subsBookedOnce => '更新は自動で支出に追加されます。重複はありません。';

  @override
  String get subsIncome => '定期収入';

  @override
  String get subsIncomeNew => '新しい定期収入';

  @override
  String get subsIncomeEdit => '定期収入を編集';

  @override
  String subsIncomeNext(String day) {
    return '次の入金：$day';
  }

  @override
  String get subsIncomeDeleteTitle => 'この定期収入を削除しますか？';

  @override
  String get calendarTitle => 'カレンダー';

  @override
  String get calendarMonth => '月';

  @override
  String get calendarWeek => '週';

  @override
  String get calendarDay => '日';

  @override
  String get calendarPreviousDay => '前の日';

  @override
  String get calendarNextDay => '次の日';

  @override
  String get calendarNewEvent => '新しい予定';

  @override
  String get calendarEditEvent => '予定を編集';

  @override
  String get calendarToday => '今日へ移動';

  @override
  String get calendarEvents => '予定';

  @override
  String get calendarFilterTasks => 'タスク';

  @override
  String get calendarFilterHabits => '習慣';

  @override
  String get calendarFilterGoals => '目標';

  @override
  String get calendarFilterMoney => '更新';

  @override
  String get calendarNothing => '予定なし';

  @override
  String get calendarNothingMessage => '自由な一日です。楽しむのも、予定を入れるのも自由です。';

  @override
  String get calendarUpcoming => '今後の予定';

  @override
  String get calendarNoUpcoming => '今後60日間の予定はありません。';

  @override
  String get calendarFieldTitle => 'タイトル';

  @override
  String get calendarFieldTitleHint => '何がありますか？';

  @override
  String get calendarFieldAllDay => '終日';

  @override
  String get calendarFieldStarts => '開始';

  @override
  String get calendarFieldEnds => '終了';

  @override
  String get calendarFieldLocation => '場所';

  @override
  String get calendarFieldLocationHint => 'どこで？';

  @override
  String get calendarFieldNotes => 'メモ';

  @override
  String get calendarFieldNotesHint => '覚えておきたいこと';

  @override
  String get calendarEndInvalid => '終了が開始より前になっています';

  @override
  String get calendarDeleteTitle => 'この予定を削除しますか？';

  @override
  String get calendarDeleteMessage => '予定とリマインダーが削除されます。';

  @override
  String get calendarGoalDue => '目標日';

  @override
  String calendarMilestoneDue(String goal) {
    return '「$goal」のマイルストーン';
  }

  @override
  String get calendarHabitDone => '達成';

  @override
  String get calendarRenewal => 'サブスクの更新';

  @override
  String get calendarPreviousWeek => '前の週';

  @override
  String get calendarNextWeek => '次の週';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件',
      zero: '予定なし',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return '$dayまで';
  }

  @override
  String calendarDeleteOne(String day) {
    return '$dayのみ';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day以降';
  }

  @override
  String get calendarDeleteAll => 'すべての日';

  @override
  String get calendarFieldUntil => '繰り返しの終了日';

  @override
  String get calendarSaveTitle => '何を変更しますか？';

  @override
  String get focusTitle => '集中';

  @override
  String get focusToday => '今日の集中時間';

  @override
  String focusGoalOf(String goal) {
    return '目標 $goal';
  }

  @override
  String get focusStart => '集中を始める';

  @override
  String get focusPhaseFocus => '集中';

  @override
  String get focusPhaseShortBreak => '短い休憩';

  @override
  String get focusPhaseLongBreak => '長い休憩';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'ラウンド $round / $rounds';
  }

  @override
  String get focusPause => '一時停止';

  @override
  String get focusResume => '再開';

  @override
  String get focusFinish => '今すぐ終了';

  @override
  String get focusSkipBreak => '休憩をスキップ';

  @override
  String get focusFinishTitle => 'この集中タイムを終了しますか？';

  @override
  String focusFinishMessage(String minutes) {
    return 'これまでの$minutesは記録に残ります。';
  }

  @override
  String get focusFinishShortMessage => '1分たっていないため、記録は残りません。';

  @override
  String get focusPausedState => '一時停止中';

  @override
  String get focusReturn => 'タイマーを開く';

  @override
  String focusEndsAt(String time) {
    return '$timeに終了';
  }

  @override
  String focusSince(String time) {
    return '$timeから';
  }

  @override
  String get focusPlanTitle => 'リズム';

  @override
  String get focusPlanEdit => 'リズムを調整';

  @override
  String get focusFieldLength => '集中';

  @override
  String get focusFieldShortBreak => '短い休憩';

  @override
  String get focusFieldLongBreak => '長い休憩';

  @override
  String get focusFieldRounds => '長い休憩までのラウンド数';

  @override
  String get focusFieldGoal => '1日の目標';

  @override
  String get focusOpenEnded => 'ストップウォッチ';

  @override
  String get focusOpenEndedDetail => '終えるまで時間を数えます';

  @override
  String get focusPresets => '自分のリズム';

  @override
  String get focusPresetName => 'このリズムに名前を付けて保存…';

  @override
  String get focusAutoStart => '自動で次へ進む';

  @override
  String get focusAutoStartDetail => 'Vaeloを開いている間、休憩とラウンドがタップなしで続きます';

  @override
  String get focusKeepAwake => '画面をつけたままにする';

  @override
  String get focusKeepAwakeDetail => 'タイマーを画面に表示している間';

  @override
  String get focusTask => '取り組むこと';

  @override
  String get focusTaskNone => '指定なし';

  @override
  String get focusTaskPick => '何に取り組みますか？';

  @override
  String get focusDoneTitle => 'おつかれさまでした';

  @override
  String focusDoneMessage(String time) {
    return '$time、しっかり集中できました。';
  }

  @override
  String get focusBreakDoneTitle => 'リフレッシュできましたか？';

  @override
  String get focusBreakDoneMessage => '休憩は終わりです。いつでも始められます。';

  @override
  String get focusStartShortBreak => '短い休憩を始める';

  @override
  String get focusStartLongBreak => '長い休憩を始める';

  @override
  String get focusStartNext => '次のラウンドを始める';

  @override
  String get focusLeave => '今はここまで';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => '今週';

  @override
  String get focusGoalLine => '目標';

  @override
  String get focusHistory => '集中の履歴';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回',
      zero: '記録なし',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => '記録を追加';

  @override
  String get focusSessionEdit => '記録を編集';

  @override
  String get focusSessionLength => '集中した時間';

  @override
  String get focusSessionAhead => 'この記録の終わりが未来になってしまいます';

  @override
  String get focusAverage => '活動した日の平均';

  @override
  String get focusBestDay => '最高の日';

  @override
  String get focusSessionFull => '最後まで完了';

  @override
  String get focusSessionPart => '途中で終了';

  @override
  String get focusDeleteTitle => 'この記録を削除しますか？';

  @override
  String get focusDeleteMessage => 'この時間とXPが取り消されます。';

  @override
  String get focusEmptyTitle => '考えるための余白';

  @override
  String get focusEmptyMessage => '一つだけ選んでタイマーを始め、ほかは後回しにしましょう。';

  @override
  String get focusExactTitle => '時間ぴったりに鳴らす';

  @override
  String get focusExactMessage => '正確なアラームを許可しないと、終了の合図が遅れることがあります。';

  @override
  String get focusExactAllow => '許可する';

  @override
  String get focusMinimize => '最小化';

  @override
  String get journalTitle => '日記';

  @override
  String get journalToday => '今日はどんな日でしたか？';

  @override
  String get journalWrite => '今日の日記を書く';

  @override
  String get journalContinue => '今日の日記の続きを書く';

  @override
  String get journalSearch => '日記を検索';

  @override
  String get journalMoodQuestion => '気分はどうですか？';

  @override
  String get journalMoodRough => 'つらい';

  @override
  String get journalMoodLow => '低め';

  @override
  String get journalMoodSteady => 'ふつう';

  @override
  String get journalMoodGood => 'いい';

  @override
  String get journalMoodRadiant => '最高';

  @override
  String get journalHighlight => '今日いちばんの瞬間';

  @override
  String get journalHighlightHint => '小さなことでもかまいません';

  @override
  String get journalRating => '全体として、どんな一日でしたか？';

  @override
  String journalRatingValue(String rating) {
    return '$rating / 10';
  }

  @override
  String get journalQuestions => '三つの質問';

  @override
  String get journalOwnQuestions => '自分の質問';

  @override
  String get journalOwnIntro => '日記が毎日たずねます。';

  @override
  String get journalQuestionNew => '新しい質問';

  @override
  String get journalQuestionEdit => '質問を編集';

  @override
  String get journalQuestionHint => '例: 今日笑ったことは？';

  @override
  String get journalQuestionDrop => 'たずねるのをやめる';

  @override
  String get journalQuestionsAside => 'もうたずねない質問';

  @override
  String get journalQuestionAgain => 'またたずねる';

  @override
  String get journalVaeloQuestions => 'Vaeloからの質問';

  @override
  String get journalVaeloQuestionsDetail => '毎日3つ、いつも違う質問です';

  @override
  String get journalAnswerHint => 'あなたの答え';

  @override
  String get journalReflection => 'ほかに気になることは？';

  @override
  String get journalReflectionHint => '自由に書いてください。この端末の外には出ません。';

  @override
  String get journalPromptGrateful => '今日、感謝していることは？';

  @override
  String get journalPromptLearned => '今日、何を学びましたか？';

  @override
  String get journalPromptProud => '今日、誇りに思うことは？';

  @override
  String get journalPromptChallenge => '難しかったことは？どう乗り越えましたか？';

  @override
  String get journalPromptEnergy => '何が力をくれて、何が力を奪いましたか？';

  @override
  String get journalPromptKindness => '誰が親切にしてくれましたか？誰を助けましたか？';

  @override
  String get journalPromptDifferently => '次は何を変えてみますか？';

  @override
  String get journalPromptLookingForward => '楽しみにしていることは？';

  @override
  String get journalPromptLetGo => '今夜、手放せることは？';

  @override
  String get journalEmptyTitle => 'あなたの物語はここから';

  @override
  String get journalEmptyMessage => '一日に数行、正直な言葉を。暗号化され、この端末だけに残ります。';

  @override
  String get journalEntries => '記録';

  @override
  String get journalMonthEmpty => 'この月の日記はありません。';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days日連続');
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'この日記を削除しますか？';

  @override
  String get journalNoWords => '気分のみ';

  @override
  String get journalPrivate => '非公開。この端末の外には決して出ません。';

  @override
  String get journalFuture => 'この日はまだ来ていません。';

  @override
  String get reviewTitle => '週のふりかえり';

  @override
  String get reviewScore => '週のスコア';

  @override
  String reviewScoreUp(String points) {
    return '前の週より$pointsポイント上昇';
  }

  @override
  String reviewScoreDown(String points) {
    return '前の週より$pointsポイント低下';
  }

  @override
  String get reviewScoreSame => '前の週と同じ';

  @override
  String get reviewScoreNone => 'まだデータが足りません。計画や記録、集中を始めるとスコアが表示されます。';

  @override
  String get reviewCompleted => '完了';

  @override
  String get reviewPostponed => '延期';

  @override
  String get reviewHabitRate => '続いた習慣';

  @override
  String get reviewFocusTime => '集中時間';

  @override
  String get reviewCompletedTasks => 'できたこと';

  @override
  String get reviewPostponedTasks => '先に延ばしたこと';

  @override
  String get reviewNoCompleted => '今週完了したタスクはありません。';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'ほか$count件');
    return '$_temp0';
  }

  @override
  String get reviewHabits => '習慣';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done / $expected';
  }

  @override
  String get reviewGoals => '動いた目標';

  @override
  String reviewGoalChange(String before, String after) {
    return '$before → $after';
  }

  @override
  String get reviewNoGoals => '今週動いた目標はありません。';

  @override
  String get reviewMoney => 'お金';

  @override
  String get reviewMoneyNet => '残り';

  @override
  String get reviewMood => '平均の気分';

  @override
  String get reviewNotes => 'あなたのメモ';

  @override
  String get reviewWins => 'うまくいったことは？';

  @override
  String get reviewWinsHint => '大きな成果も、小さな成果も';

  @override
  String get reviewLessons => '次に生かしたいことは？';

  @override
  String get reviewLessonsHint => '続けること、変えること、やめること';

  @override
  String get reviewIntentions => '今週の心がけ';

  @override
  String get reviewNextIntentions => '来週に向けて決める';

  @override
  String get reviewIntentionHint => '大切なことを一つ';

  @override
  String get reviewIntentionRemove => '心がけを削除';

  @override
  String get reviewIntention => '心がけ';

  @override
  String get reviewNoIntentions => '今週は何も決めていません。';

  @override
  String get achTitle => '実績';

  @override
  String achLevel(String level) {
    return 'レベル$level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return 'レベル$levelまで$xp XP';
  }

  @override
  String get achBadges => 'バッジ';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked / $total';
  }

  @override
  String get achGroupTasks => 'やりとげる';

  @override
  String get achGroupHabits => '習慣';

  @override
  String get achGroupFocus => '集中';

  @override
  String get achGroupGoals => '目標';

  @override
  String get achGroupReflection => 'ふりかえり';

  @override
  String get achGroupConsistency => '継続';

  @override
  String achProgress(String value, String target) {
    return '$value / $target';
  }

  @override
  String achUnlockedOn(String day) {
    return '獲得日：$day';
  }

  @override
  String get achLocked => 'まだ獲得していません';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'カラーワールド';

  @override
  String get achRewardsMessage => 'レベルが上がると、アプリ全体の新しい色が使えるようになります。';

  @override
  String achRewardLocked(String level) {
    return 'レベル$levelで解放';
  }

  @override
  String get achRewardApplied => '使用中';

  @override
  String get achHistory => 'XPの履歴';

  @override
  String get achHistoryEmpty => '何かをやりとげると、ここにXPが表示されます。';

  @override
  String get achXpWeek => '過去7日間のXP';

  @override
  String get achSourceTask => 'タスク完了';

  @override
  String get achSourceHabit => '習慣達成';

  @override
  String get achSourceFocus => '集中タイム';

  @override
  String get achSourceGoal => '目標達成';

  @override
  String get achSourceMilestone => 'マイルストーン達成';

  @override
  String get achSourceJournal => '日記';

  @override
  String get achSourceReview => '週のふりかえり';

  @override
  String get achSourceAchievement => 'バッジ獲得';

  @override
  String get achUnlockedTitle => 'バッジ獲得';

  @override
  String achLevelUpTitle(String level) {
    return 'レベル$level';
  }

  @override
  String get achLevelUpMessage => 'こつこつ続けた成果です。';

  @override
  String achLevelUpReward(String name) {
    return 'カラーワールドで「$name」が使えるようになりました。';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'バッジを$count個獲得');
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'がんばりましたね。すべて「実績」で見られます。';

  @override
  String get achContinue => '続ける';

  @override
  String get achView => 'すべて見る';

  @override
  String get auraDawn => '夜明け';

  @override
  String get auraTide => '潮';

  @override
  String get auraPolar => '極光';

  @override
  String get auraRosewood => 'ローズウッド';

  @override
  String get auraMeadow => '草原';

  @override
  String get auraTwilight => '黄昏';

  @override
  String get auraSolar => '太陽';

  @override
  String get badgeFirstStep => 'はじめの一歩';

  @override
  String get badgeFirstStepInfo => '最初のタスクを完了する';

  @override
  String get badgeSteadyHands => 'たしかな手';

  @override
  String get badgeSteadyHandsInfo => 'タスクを25件完了する';

  @override
  String get badgeCentury => '百の達成';

  @override
  String get badgeCenturyInfo => 'タスクを100件完了する';

  @override
  String get badgeUnstoppable => '止まらない';

  @override
  String get badgeUnstoppableInfo => 'タスクを500件完了する';

  @override
  String get badgeEyeOnTheBall => '狙いを定めて';

  @override
  String get badgeEyeOnTheBallInfo => '優先度が高いタスクを20件完了する';

  @override
  String get badgeThreeInARow => '三日連続';

  @override
  String get badgeThreeInARowInfo => '3日連続でタスクを完了する';

  @override
  String get badgeWeekOfWins => '勝利の一週間';

  @override
  String get badgeWeekOfWinsInfo => '7日連続でタスクを完了する';

  @override
  String get badgeMonthOfWins => '勝利の一か月';

  @override
  String get badgeMonthOfWinsInfo => '30日連続でタスクを完了する';

  @override
  String get badgeSeedPlanted => '種まき';

  @override
  String get badgeSeedPlantedInfo => '初めて習慣にチェックを入れる';

  @override
  String get badgeWeekStreak => 'リズム';

  @override
  String get badgeWeekStreakInfo => '習慣の連続記録を7にする';

  @override
  String get badgeTakingRoot => '根を張る';

  @override
  String get badgeTakingRootInfo => '習慣の連続記録を21にする';

  @override
  String get badgeSecondNature => '第二の天性';

  @override
  String get badgeSecondNatureInfo => '習慣の連続記録を66にする';

  @override
  String get badgeHundredCheckIns => '百回の積み重ね';

  @override
  String get badgeHundredCheckInsInfo => '習慣に100回チェックを入れる';

  @override
  String get badgeDeepBreath => '深呼吸';

  @override
  String get badgeDeepBreathInfo => '最初の集中タイムを終える';

  @override
  String get badgeInTheZone => 'ゾーンに入る';

  @override
  String get badgeInTheZoneInfo => '1日に2時間集中する';

  @override
  String get badgeTenHours => '深い10時間';

  @override
  String get badgeTenHoursInfo => '合計10時間集中する';

  @override
  String get badgeFiftyHours => '静けさの達人';

  @override
  String get badgeFiftyHoursInfo => '合計50時間集中する';

  @override
  String get badgeFirstMilestone => '地図の上に';

  @override
  String get badgeFirstMilestoneInfo => '最初のマイルストーンに到達する';

  @override
  String get badgeSummit => '頂上';

  @override
  String get badgeSummitInfo => '目標を達成する';

  @override
  String get badgeMountainRange => '山脈';

  @override
  String get badgeMountainRangeInfo => '目標を5つ達成する';

  @override
  String get badgeDearDiary => '親愛なる日記へ';

  @override
  String get badgeDearDiaryInfo => '最初の日記を書く';

  @override
  String get badgeHonestWeek => '正直な一週間';

  @override
  String get badgeHonestWeekInfo => '7日連続で日記を書く';

  @override
  String get badgePenInHand => 'ペンを手に';

  @override
  String get badgePenInHandInfo => 'メモを25件書く';

  @override
  String get badgeLookingBack => 'ふりかえる';

  @override
  String get badgeLookingBackInfo => '最初の週のふりかえりを書く';

  @override
  String get badgeFourSundays => '四つの日曜日';

  @override
  String get badgeFourSundaysInfo => '週のふりかえりを4回書く';

  @override
  String get badgeLevelFive => '上昇中';

  @override
  String get badgeLevelFiveInfo => 'レベル5に到達する';

  @override
  String get badgeLevelTen => '真昼の太陽';

  @override
  String get badgeLevelTenInfo => 'レベル10に到達する';

  @override
  String get badgeSaveTheDate => '予定あり';

  @override
  String get badgeSaveTheDateInfo => 'カレンダーに最初の予定を追加する';

  @override
  String get badgeWellPlanned => '計画上手';

  @override
  String get badgeWellPlannedInfo => 'カレンダーに予定を25件追加する';

  @override
  String get badgeEveryCoin => '一円も大切に';

  @override
  String get badgeEveryCoinInfo => '最初の収入か支出を記録する';

  @override
  String get badgeClearView => 'お金の見える化';

  @override
  String get badgeClearViewInfo => '30日分の収入か支出を記録する';

  @override
  String get badgeInThePlus => '黒字';

  @override
  String get badgeInThePlusInfo => '収入が支出を上回る月を達成する';

  @override
  String get timelineTitle => 'ライフライン';

  @override
  String get timelineTasks => 'タスク';

  @override
  String get timelineHabits => '習慣';

  @override
  String get timelineGoals => '目標';

  @override
  String get timelineFocus => '集中';

  @override
  String get timelineJournal => '日記';

  @override
  String get timelineNotes => 'メモ';

  @override
  String get timelineMoney => 'お金';

  @override
  String get timelineBadges => 'バッジ';

  @override
  String get timelineTaskDone => 'タスクを完了';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '連続記録$daysに到達');
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'マイルストーンに到達';

  @override
  String get timelineGoal => '目標を達成';

  @override
  String timelineFocused(String time) {
    return '$time集中';
  }

  @override
  String get timelineJournalWritten => '日記を書いた';

  @override
  String get timelineNoteWritten => 'メモを書いた';

  @override
  String get timelineEvent => '予定';

  @override
  String get timelineReview => '1週間を振り返りました';

  @override
  String timelineMoneyIn(String amount) {
    return '$amountの収入';
  }

  @override
  String timelineMoneyOut(String amount) {
    return '$amountの支出';
  }

  @override
  String get timelineBadge => 'バッジを獲得';

  @override
  String get timelineEmptyTitle => 'あなたの線は今日から始まります';

  @override
  String get timelineEmptyMessage => '完了したタスク、連続記録、メモ、マイルストーンがここに集まります。';

  @override
  String get timelineAllTime => '全期間';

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
    return 'あなたの$year';
  }

  @override
  String get statsYearBest => 'いちばん良かった月';

  @override
  String get statsYearHabit => 'いちばん続いた習慣';

  @override
  String get statsScore => '生産性スコア';

  @override
  String get statsScoreInfo => 'スコアのしくみ';

  @override
  String get statsScoreExplain =>
      'スコアは、完了したタスク（40）、続いた習慣（30）、目標に対する集中（20）、日記を書いた日（10）から計算します。使っていない機能は除かれるので、スコアが下がることはありません。';

  @override
  String get statsNoData => 'この期間の記録はありません';

  @override
  String get statsNoDataMessage => 'タスクを計画したり、習慣にチェックを入れたり、少し集中してみましょう。';

  @override
  String get statsGrowth => '成長の推移';

  @override
  String get statsTasks => 'タスク';

  @override
  String get statsTaskRate => '完了率';

  @override
  String get statsTasksDone => '1日ごとの完了数';

  @override
  String get statsTasksDoneMonth => '月ごとの完了数';

  @override
  String statsDoneOf(String done, String total) {
    return '$total件中$done件完了';
  }

  @override
  String get statsHabits => '習慣';

  @override
  String get statsHabitRate => '達成率';

  @override
  String statsHabitDone(String done, String expected) {
    return '$expected回中$done回達成';
  }

  @override
  String get statsFocus => '集中';

  @override
  String get statsFocusPerDay => '1日ごとの集中時間';

  @override
  String get statsFocusPerMonth => '月ごとの集中時間';

  @override
  String get statsGoals => '目標の進み具合';

  @override
  String get statsMoney => 'お金';

  @override
  String get statsMoneyPerDay => '1日ごとの支出';

  @override
  String get statsMood => '気分';

  @override
  String get statsPrevious => '前の期間';

  @override
  String get statsNext => '次の期間';

  @override
  String statsPoints(String points) {
    return '$points点';
  }

  @override
  String statsVersusUp(String points) {
    return '前の期間より+$points';
  }

  @override
  String statsVersusDown(String points) {
    return '前の期間より−$points';
  }

  @override
  String get statsVersusSame => '前の期間から変化なし';

  @override
  String get dashMorning => 'おはようございます';

  @override
  String get dashAfternoon => 'こんにちは';

  @override
  String get dashEvening => 'こんばんは';

  @override
  String get dashNight => 'おやすみなさい';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting、$nameさん';
  }

  @override
  String get dashDone => '今日の達成';

  @override
  String get dashNothingPlanned => 'まだ予定はありません';

  @override
  String get dashClear => '今日の分は完了です';

  @override
  String get dashArcLabel => '今日の進み具合';

  @override
  String get dashAgenda => '次の予定';

  @override
  String get dashAgendaEmpty => '今日は空いています。いちばん大切なことを追加しましょう。';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '優先タスク$count件');
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'まもなく';

  @override
  String get dashOverdue => '期限切れ';

  @override
  String get dashOverdueMove => 'すべて今日に移す';

  @override
  String get dashOverdueMoved => '今日に移しました';

  @override
  String get dashHabits => '習慣';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done / $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '昨日できなかった習慣が$count件',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => '小さな習慣を一つ始めましょう。';

  @override
  String get dashGoals => '目標';

  @override
  String get dashGoalsEmpty => '何を実現したいですか？';

  @override
  String get dashFocus => '今日の集中';

  @override
  String get dashFocusStart => '開始';

  @override
  String get dashMoney => '今月のお金';

  @override
  String dashMoneySpent(String month) {
    return '$monthの支出';
  }

  @override
  String dashMoneyEmpty(String month) {
    return '$monthの最初の支出を記録しましょう。';
  }

  @override
  String get dashMood => '調子はどうですか？';

  @override
  String get dashReviewReady => '週のふりかえりができます';

  @override
  String get dashReviewReadyMessage => '一週間を見直して、次の週の準備をしましょう。';

  @override
  String get dashIntentions => '今週の心がけ';

  @override
  String get dashIntentionsEmpty => '今週大切にしたいことを選びましょう。';

  @override
  String get dashSpark => '今日のひとこと';

  @override
  String get dashMemories => 'あの日の今日';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか月前',
      one: '1か月前',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count年前',
      one: '1年前',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => '「今日」をカスタマイズ';

  @override
  String get dashCustomizeMessage => 'ドラッグで並べ替え。不要なものはオフにできます。';

  @override
  String get dashQuickTask => 'タスク';

  @override
  String get dashQuickHabit => '習慣';

  @override
  String get dashQuickGoal => '目標';

  @override
  String get dashQuickNote => 'メモ';

  @override
  String get dashQuickExpense => '支出';

  @override
  String get dashQuickIncome => '収入';

  @override
  String get dashQuickEvent => '予定';

  @override
  String get dashQuickFocus => '集中';

  @override
  String get dashQuickJournal => '日記';

  @override
  String get dashCreateTitle => '何を書きとめますか？';

  @override
  String get shareTitle => '何として保存しますか？';

  @override
  String get shareUnknown => 'Vaeloではこのファイルを開けません。';

  @override
  String get spark1 => '終えた一つは、始めた五つに勝ります。';

  @override
  String get spark2 => '毎日の小さな一歩が、やがて大きな距離になります。';

  @override
  String get spark3 => '準備ができたと感じる前に、始めましょう。';

  @override
  String get spark4 => '休むことも仕事のうち。仕事からの逃げではありません。';

  @override
  String get spark5 => '難しいことは、一日が若いうちに。';

  @override
  String get spark6 => '繰り返すことが、あなたをつくります。';

  @override
  String get spark7 => '一日の中に、幸運が入る余白を。';

  @override
  String get spark8 => '進歩は仲間が好き。新しい習慣は、もうしていることに結びつけて。';

  @override
  String get spark9 => 'はっきりした計画は、一種の安らぎです。';

  @override
  String get spark10 => '全部やらなくても大丈夫。次の一つだけでいいのです。';

  @override
  String get spark11 => '注意は最も貴重な贈り物。一つのことに贈りましょう。';

  @override
  String get spark12 => '昨日は教訓であって、判決ではありません。';

  @override
  String get spark13 => '始めやすく、休みにくくしておきましょう。';

  @override
  String get spark14 => '一度の「いいえ」が、もっと良いことへの「はい」になります。';

  @override
  String get spark15 => 'ゆっくりはなめらか。なめらかなら、たどり着けます。';

  @override
  String get spark16 => 'ふつうの日を祝いましょう。ほかの日を支えているのですから。';

  @override
  String get spark17 => '2分で終わるなら、今その2分を使いましょう。';

  @override
  String get spark18 => '太陽は静かに昇ります。良い仕事も同じです。';

  @override
  String get spark19 => '一日を終えたら、そっと手放しましょう。';

  @override
  String get spark20 => '好奇心は、プレッシャーより遠くへ連れていってくれます。';

  @override
  String get spark21 => '書きとめれば、心は手放せます。';

  @override
  String get hubTitle => 'スペース';

  @override
  String get hubPlan => '計画する';

  @override
  String get hubReflect => 'ふりかえる';

  @override
  String get hubGrow => '成長する';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '今日の予定$count件',
      zero: '今日の予定なし',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '進行中の目標$count件',
      zero: '進行中の目標なし',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'メモ$count件',
      zero: 'メモはまだありません',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '今月の支出$amount';
  }

  @override
  String hubFocus(String time) {
    return '今日$time';
  }

  @override
  String get hubFocusRunning => 'タイマー動作中';

  @override
  String get hubJournalToday => '今日は記入済み';

  @override
  String get hubJournalOpen => '今日はまだ未記入';

  @override
  String hubReview(String day) {
    return '$dayの週';
  }

  @override
  String hubAchievements(String level) {
    return 'レベル$level';
  }

  @override
  String hubTimelineSince(String date) {
    return '$dateから';
  }

  @override
  String get hubStatistics => 'レポートと成長';

  @override
  String get hubSettings => '外観、通知、バックアップ';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsName => 'お名前';

  @override
  String get settingsNameHint => 'Vaeloからの呼びかけに使います';

  @override
  String get settingsNameNone => '未設定';

  @override
  String get settingsAppearance => '外観';

  @override
  String get settingsThemeSystem => 'システム';

  @override
  String get settingsThemeLight => 'ライト';

  @override
  String get settingsThemeDark => 'ダーク';

  @override
  String get settingsPureBlack => '真っ黒';

  @override
  String get settingsPureBlackDetail => '有機ELの画面で電池を節約します';

  @override
  String get settingsReducedEffects => '効果を減らす';

  @override
  String get settingsReducedEffectsDetail => 'ぼかしと動きを減らし、古い端末でもなめらかに';

  @override
  String get settingsCelebrations => 'お祝い';

  @override
  String get settingsCelebrationsDetail => '新しいレベルやバッジのたびにメッセージを表示します';

  @override
  String get settingsRegion => '言語と地域';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsLanguageName => '日本語';

  @override
  String get settingsLanguageSystem => '端末と同じ';

  @override
  String get settingsCurrency => '通貨';

  @override
  String get settingsCurrencyDetail => '記号だけが変わり、金額はそのままです';

  @override
  String get settingsOrganize => '整理';

  @override
  String get settingsNotifications => '通知';

  @override
  String get settingsNotificationsOn => 'オン';

  @override
  String get settingsNotificationsOff => 'オフ';

  @override
  String get settingsData => 'データとバックアップ';

  @override
  String get settingsAbout => 'Vaeloについて';

  @override
  String get settingsMore => 'その他';

  @override
  String get settingsFirstWeekday => '週の始まり';

  @override
  String get settingsDayHours => '私の1日';

  @override
  String get settingsDayHoursDetail => '「今日」の弧は、始まりの時刻から終わりの時刻まで進みます。';

  @override
  String get settingsSwipeRight => 'タスクを右にスワイプ';

  @override
  String get settingsSwipeLeft => 'タスクを左にスワイプ';

  @override
  String get settingsDayStart => '1日の始まり';

  @override
  String get settingsDayEnd => '1日の終わり';

  @override
  String get settingsLock => 'アプリロック';

  @override
  String get settingsLockDetail => '指紋、顔、またはスマートフォンのPINで開きます';

  @override
  String get settingsLockMissing => '先にスマートフォンの画面ロックを設定してください。';

  @override
  String get settingsLockAfter => 'ロックまでの時間';

  @override
  String get settingsHideButtons => 'ボタンのないリマインダー';

  @override
  String get settingsHideButtonsDetail => 'アプリを開かなければ、完了も延期もできません。';

  @override
  String get settingsLockAtOnce => 'すぐに';

  @override
  String get settingsHide => '最近使ったアプリで隠す';

  @override
  String get settingsHideDetail => 'そこには空のカードが表示されます。Android 12以前ではスクリーンショットも撮れなくなります。';

  @override
  String get settingsHideTitles => 'リマインダーとウィジェットでタイトルを隠す';

  @override
  String get settingsHideTitlesDetail => '何かがあることだけを伝え、内容は表示しません。';

  @override
  String get settingsPromise => 'データを守るしくみ';

  @override
  String get notifTitle => '通知';

  @override
  String get notifBlockedTitle => '通知がオフです';

  @override
  String get notifBlockedMessage => '現在、AndroidがVaeloの通知を許可していません。';

  @override
  String get notifAllow => '許可する';

  @override
  String get notifTopics => 'お知らせする内容';

  @override
  String get notifTopicTasks => 'タスク';

  @override
  String get notifTopicHabits => '習慣';

  @override
  String get notifTopicEvents => '予定';

  @override
  String get notifTopicSubscriptions => 'サブスクの更新';

  @override
  String get notifTopicFocus => '集中タイムと休憩';

  @override
  String get notifTopicBudgets => '残り少ない予算';

  @override
  String get notifTopicGoals => '目標とマイルストーン';

  @override
  String get notifSummary => '1日の概要';

  @override
  String get notifSummaryDetail => '予定していることを、毎日この時刻に';

  @override
  String get notifSnooze => '後で知らせるまでの時間';

  @override
  String get notifSnoozeDetail => 'リマインダーを後回しにしたとき';

  @override
  String get notifAllDay => '終日項目の時刻';

  @override
  String get notifAllDayDetail => '時刻のないタスクや予定、サブスクの更新';

  @override
  String get notifExact => '正確な時刻';

  @override
  String get notifExactOn => 'リマインダーは分単位で正確に鳴ります';

  @override
  String get notifExactOff => 'リマインダーが数分遅れることがあります';

  @override
  String get notifLocal => 'リマインダーはすべてこの端末で作られます。インターネットには何も送られません。';

  @override
  String get notifJournalDetail => 'まだ書いていない日に毎日';

  @override
  String get notifReviewDetail => '週の最後の日';

  @override
  String get notifBackupDetail => '前回から30日後';

  @override
  String get dataTitle => 'データとバックアップ';

  @override
  String get dataBackup => 'バックアップ';

  @override
  String get dataBackupCreate => 'バックアップを作成';

  @override
  String get dataBackupPlain => 'パスワードがないと、ファイルを持っている人は誰でも読めます。';

  @override
  String get dataBackupSaved => 'バックアップを保存しました';

  @override
  String get dataRestore => 'バックアップを復元';

  @override
  String get dataRestoreDetail => 'この端末の内容を置き換えます';

  @override
  String get dataRestoreParts => '何を元に戻しますか？';

  @override
  String get dataRestoreTitle => 'このバックアップを復元しますか？';

  @override
  String dataRestoreMessage(String date, String rows) {
    return '$dateのバックアップ（$rows）です。現在Vaeloにある内容はすべて置き換えられます。';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return '$dateのバックアップにある次の部分が、今の内容と置き換わります: $parts。ほかはすべてそのままです。';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count件の記録');
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => '復元';

  @override
  String get dataRestored => 'バックアップを復元しました';

  @override
  String get dataExport => '書き出し';

  @override
  String get dataExportDetail => '表計算ソフト用のCSVファイル';

  @override
  String get dataExportTasks => 'タスク';

  @override
  String get dataExportHabits => '習慣の記録';

  @override
  String get dataExportMoney => 'お金の記録';

  @override
  String get dataExportFocus => '集中の記録';

  @override
  String get dataExportSaved => 'ファイルを保存しました';

  @override
  String get dataExportPages => 'PDFまたはテキストファイル';

  @override
  String get dataExportNotesPhotos => '写真は含まれません。メモを1つだけ保存する場合は写真も一緒に保存できます。';

  @override
  String get exportFormat => '保存形式';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => '紙でもどの画面でもきれいに見えます';

  @override
  String get exportText => 'テキストファイル';

  @override
  String get exportTextDetail => '文字だけなので、どこでも開けます';

  @override
  String get exportNothing => '保存するものはまだありません。';

  @override
  String get calendarFileExport => 'カレンダーを書き出す';

  @override
  String get calendarFileExportDetail => 'ほかのカレンダーアプリ用の予定と未完了のタスク（.ics）';

  @override
  String get calendarFileImport => 'カレンダーを読み込む';

  @override
  String get calendarFileImportDetail => '.icsファイルの予定とタスクを追加します';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count件を追加しますか？');
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'すでにVaeloにあるものはそのままです。';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件はすでにあるため、追加しません。',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件はVaeloが対応していない方法で繰り返されます。最初の日付だけを追加します。',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count件を追加しました');
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'このファイルに新しいものはありません。';

  @override
  String get calendarFileError => 'このファイルはカレンダーではありません。';

  @override
  String get dataReset => '最初からやり直す';

  @override
  String get dataResetAction => 'すべてのデータを削除';

  @override
  String get dataResetDetail => 'すべてのタスク、メモ、記録、設定を消去します';

  @override
  String get dataResetTitle => 'すべて削除しますか？';

  @override
  String get dataResetMessage => 'Vaeloのすべてのデータがこの端末から完全に削除されます。必要になりそうなら、先にバックアップを作成してください。';

  @override
  String get dataResetAgainTitle => '本当によろしいですか？';

  @override
  String get dataResetAgainMessage => 'これが最後の確認です。元に戻すことはできません。';

  @override
  String get dataResetConfirm => 'すべて削除';

  @override
  String get dataErrorNotJson => 'このファイルはVaeloのバックアップではありません。';

  @override
  String get dataErrorNewer => 'このバックアップは新しいバージョンのVaeloで作られています。先にアプリを更新してください。';

  @override
  String get dataErrorCorrupted => 'このバックアップは壊れています。現在のデータは変更されていません。';

  @override
  String get dataErrorSave => 'ファイルを保存できませんでした。';

  @override
  String get dataErrorRead => 'ファイルを読み取れませんでした。';

  @override
  String get dataErrorPassword => 'このパスワードではバックアップを開けません。';

  @override
  String get dataErrorTooLarge => 'このファイルはVaeloには大きすぎます。';

  @override
  String get passwordField => 'パスワード';

  @override
  String get passwordRepeat => 'パスワードをもう一度';

  @override
  String get passwordShow => 'パスワードを表示';

  @override
  String get passwordHide => 'パスワードを隠す';

  @override
  String passwordShort(int count) {
    return '$count文字以上にしてください';
  }

  @override
  String get passwordDiffers => '2つのパスワードが一致しません';

  @override
  String get dataBackupWithPassword => 'パスワードを付けて保存';

  @override
  String get dataBackupWithout => 'パスワードなしで保存';

  @override
  String get dataBackupPasswordNote => 'バックアップはこのパスワードでしか開けません。誰にも復元できないので、安全な場所に保管してください。';

  @override
  String get dataBackupNone => 'まだバックアップがありません';

  @override
  String dataBackupLast(String date) {
    return '前回のバックアップ：$date';
  }

  @override
  String get autoBackup => '自動バックアップ';

  @override
  String get autoBackupOff => '選んだフォルダーに毎日コピーを保存します';

  @override
  String autoBackupOn(String folder) {
    return '毎日「$folder」に保存。直近の日、週、月のコピーが残ります。';
  }

  @override
  String get autoBackupFailed => '前回のコピーを保存できませんでした';

  @override
  String get autoBackupNow => '今すぐコピーを保存';

  @override
  String get autoBackupChange => 'フォルダーまたはパスワードを変更';

  @override
  String get autoBackupStop => 'オフにする';

  @override
  String get autoBackupStarted => '自動バックアップをオンにしました';

  @override
  String get autoBackupFolderError => 'Vaeloはこのフォルダーに保存できません。別のフォルダーを選んでください。';

  @override
  String get autoBackupToast => '自動バックアップを保存できませんでした。フォルダーを確認してください。';

  @override
  String get autoBackupLost => '自動バックアップが止まりました。もう一度設定してください。';

  @override
  String get dataPasswordTitle => 'このバックアップにはパスワードがあります';

  @override
  String get dataPasswordOpen => '開く';

  @override
  String dataRestoreUndoNote(int days) {
    return '$days日間は元に戻せます。';
  }

  @override
  String get dataUndoRestore => '前回の復元を元に戻す';

  @override
  String dataUndoRestoreDetail(String day) {
    return '復元した日：$day';
  }

  @override
  String get dataUndoRestoreMessage => '復元する前のVaeloの内容が戻り、今の内容と置き換わります。';

  @override
  String get vaultAside => '開けなかったデータ';

  @override
  String vaultAsideDetail(String day) {
    return '保管日：$day。タップしてもう一度試します。';
  }

  @override
  String get vaultAsideTitle => 'このデータを元に戻しますか？';

  @override
  String get vaultAsideMessage => '今Vaeloにあるものはすべて置き換えられます。';

  @override
  String get vaultAsideFailed => 'このデータはまだ開けません。';

  @override
  String get dataSamples => 'サンプルデータを削除';

  @override
  String get dataSamplesDetail => '自分で追加や編集をしたものは残ります';

  @override
  String get dataSamplesTitle => 'サンプルデータを削除しますか？';

  @override
  String get dataSamplesMessage => '編集していないサンプルは、それで得たXPやバッジと一緒に完全に削除されます。自分のものは残ります。';

  @override
  String get dataSamplesDone => 'サンプルデータを削除しました';

  @override
  String get searchHint => 'すべてを検索';

  @override
  String get searchIdleTitle => '何をお探しですか？';

  @override
  String get searchIdleMessage => 'タスク、習慣、目標、メモ、予定、お金、日記をまとめて探せます。';

  @override
  String get searchNothingMessage => '別の言葉や短い言葉で試してください。';

  @override
  String get searchRecent => '最近の検索';

  @override
  String get searchForget => '消去';

  @override
  String get widgetAllDone => '今日の分はすべて完了';

  @override
  String get widgetFree => '予定なし';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'やることが$count件');
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Vaeloを開いて今日を確認';

  @override
  String get lockTitle => 'Vaeloはロックされています';

  @override
  String get lockOpen => 'ロックを解除';

  @override
  String get lockReason => 'Vaeloのロックを解除';

  @override
  String get lockGone => 'このスマートフォンに画面ロックがなくなったため、アプリロックをオフにしました。';

  @override
  String get trashToast => '削除しました';

  @override
  String get trashRestored => '元に戻しました';

  @override
  String get trashTitle => '最近削除した項目';

  @override
  String trashNote(int days) {
    return '「データとバックアップ」から$days日間は元に戻せます。';
  }

  @override
  String get trashDayTaken => 'この日の日記はすでにあります。先にそちらを削除してください。';

  @override
  String get trashEventGone => 'この日付が属する予定はもうありません。先にその予定を元に戻してください。';

  @override
  String get trashEmptyAction => '空にする';

  @override
  String get trashEmptyTitle => 'ここには何もありません';

  @override
  String trashEmptyMessage(int days) {
    return '削除したものは、完全に消えるまで$days日間ここに残ります。';
  }

  @override
  String trashDeletedOn(String day) {
    return '削除した日：$day';
  }

  @override
  String get csvDate => '日付';

  @override
  String get csvTitle => 'タイトル';

  @override
  String get csvDone => '完了';

  @override
  String get csvDue => '期限';

  @override
  String get csvPriority => '優先度';

  @override
  String get csvCategory => 'カテゴリ';

  @override
  String get csvTags => 'タグ';

  @override
  String get csvHabit => '習慣';

  @override
  String get csvCount => '回数';

  @override
  String get csvTarget => '目標';

  @override
  String get csvProgress => 'パーセントでの進み具合';

  @override
  String get csvRating => '評価';

  @override
  String get csvText => '文章';

  @override
  String get csvType => '種類';

  @override
  String get csvAmount => '金額';

  @override
  String get csvCurrency => '通貨';

  @override
  String get csvDescription => '説明';

  @override
  String get csvStart => '開始';

  @override
  String get csvEnd => '終了';

  @override
  String get csvMinutes => '分';

  @override
  String get csvTask => 'タスク';

  @override
  String get csvYes => 'はい';

  @override
  String get csvNo => 'いいえ';

  @override
  String get aboutTitle => 'このアプリについて';

  @override
  String get aboutTagline => 'あなたの一日を、ちょうどいい光で。';

  @override
  String aboutVersion(String version, String build) {
    return 'バージョン $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaeloは、タスク、習慣、目標、メモ、お金、集中を、一つの落ち着いた場所にまとめます。アカウントもインターネットも必要ありません。';

  @override
  String get aboutPrivacy => 'プライバシー';

  @override
  String get aboutLicenses => 'オープンソースライセンス';

  @override
  String get errorsTitle => 'エラーの一覧';

  @override
  String get errorsNote =>
      'この一覧はスマートフォンの中だけに残ります。問題が起きたアプリ内の場所だけを記録し、書いた内容は一切含みません。問題を報告するときに、保存して一緒に送れます。';

  @override
  String get errorsEmptyTitle => 'エラーはありません';

  @override
  String get errorsEmptyMessage => '問題が起きると、ここに記録されます。';

  @override
  String get errorsClear => '一覧を消去';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count件のライセンス');
    return '$_temp0';
  }

  @override
  String get aboutSource => 'MITライセンスの無料オープンソースソフトウェア';

  @override
  String get creditsTitle => 'クレジット';

  @override
  String get creditsRole => '開発';

  @override
  String creditsText(String name) {
    return 'Vaeloのデザインと開発：$name。';
  }

  @override
  String get creditsOpen => 'GitHubのプロフィールを開く';

  @override
  String get creditsFailed => 'リンクを開けるアプリがありませんでした。';

  @override
  String get privacyTitle => 'プライバシー';

  @override
  String get privacyIntro => 'Vaeloは、あなたの暮らしがあなたのものであり続けるように作られています。';

  @override
  String get privacyLocalTitle => 'すべてはここに';

  @override
  String get privacyLocal => 'データはこの端末だけに保存されます。アカウントも、サーバーも、クラウドもありません。';

  @override
  String get privacyEncryptedTitle => '暗号化して保存';

  @override
  String get privacyEncrypted => 'データベースは、Android Keystoreが守るランダムな鍵で暗号化されています。';

  @override
  String get privacyOfflineTitle => 'インターネット権限なし';

  @override
  String get privacyOffline => 'Vaeloはオンラインに接続できません。分析も、広告も、追跡もありません。';

  @override
  String get privacyRemindersTitle => '端末内のリマインダー';

  @override
  String get privacyReminders =>
      '通知は端末の中で作られます。Androidでそのように設定すると、ロック画面では内容が隠れます。リマインダーとウィジェットに表示する件名は、暗号化されたデータベースの外にある、ほかのアプリが読めないフォルダーにも保存されます。';

  @override
  String get privacyBackupTitle => 'コピーを決めるのはあなた';

  @override
  String get privacyBackup =>
      'データがVaeloの外に出るのは、バックアップを作ったとき、自動バックアップのフォルダーを選んだとき、何かをファイルとして保存したときだけです。このアプリでは、Androidの自動クラウドバックアップはオフになっています。';

  @override
  String get welcomeTitle => 'Vaeloへようこそ';

  @override
  String get welcomeMessage => 'タスク、習慣、目標、メモ、お金、集中。一つの落ち着いた場所が、すべてあなたのスマートフォンの中に。';

  @override
  String get welcomeStart => 'はじめる';

  @override
  String get welcomePointOffline => 'インターネットもアカウントも不要';

  @override
  String get welcomePointPrivate => '暗号化され、この端末だけに保存';

  @override
  String get welcomePointTogether => 'すべてがつながる一つの画面';

  @override
  String get setupTitle => '自分好みに';

  @override
  String get setupName => '何とお呼びしましょうか？';

  @override
  String get setupNameHint => 'お名前（任意）';

  @override
  String get setupTheme => 'どちらの明るさが好きですか？';

  @override
  String get setupCurrency => '使う通貨';

  @override
  String get setupContinue => '続ける';

  @override
  String get readyTitle => 'いつでも始められます';

  @override
  String get readyMessage => 'まっさらな状態で始めるか、まずはサンプルデータで見てまわりましょう。';

  @override
  String get readyFresh => 'まっさらな状態で始める';

  @override
  String get readySample => 'サンプルデータで試す';

  @override
  String get readySampleNote => 'サンプルデータは「設定」の「データとバックアップ」からいつでも削除できます。';

  @override
  String get readyRestore => 'バックアップがあります';

  @override
  String get readyLoading => '今日の準備をしています…';

  @override
  String get sampleHabitWalk => '朝の散歩';

  @override
  String get sampleHabitRead => '20ページ読む';

  @override
  String get sampleHabitWater => '水を飲む';

  @override
  String get sampleHabitStrength => '筋トレ';

  @override
  String get sampleHabitMeditate => '瞑想';

  @override
  String get sampleHabitPlan => '明日の計画を立てる';

  @override
  String get sampleGoalRun => '10キロ走る';

  @override
  String get sampleGoalRunInfo => '少しずつ距離を伸ばす。週に軽いランを2回、長いランを1回。';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'ポートフォリオを公開する';

  @override
  String get sampleGoalPortfolioInfo => '自信のあるプロジェクトを五つ載せた、小さなサイト。';

  @override
  String get sampleGoalPortfolioStep1 => 'プロジェクトを五つ選ぶ';

  @override
  String get sampleGoalPortfolioStep2 => '事例紹介を書く';

  @override
  String get sampleGoalPortfolioStep3 => 'トップページをデザインする';

  @override
  String get sampleGoalPortfolioStep4 => '作ってスマホで確認する';

  @override
  String get sampleGoalPortfolioStep5 => '公開してシェアする';

  @override
  String get sampleGoalTrip => '日本旅行の貯金';

  @override
  String get sampleGoalTripInfo => '春に2週間。東京、京都、そして海辺へ。';

  @override
  String get sampleGoalPhoto => '写真講座を修了する';

  @override
  String get sampleGoalPhotoStep1 => '光と構図';

  @override
  String get sampleGoalPhotoStep2 => 'ストリートフォト';

  @override
  String get sampleGoalPhotoStep3 => '最終課題';

  @override
  String get sampleTaskSlides => '四半期のプレゼン資料を仕上げる';

  @override
  String get sampleTaskSlidesInfo => 'スライドは10枚まで。お客様の話から始める。';

  @override
  String get sampleTaskSlidesStep1 => '数字を更新する';

  @override
  String get sampleTaskSlidesStep2 => 'グラフをシンプルにする';

  @override
  String get sampleTaskSlidesStep3 => '声に出して一度練習する';

  @override
  String get sampleTaskInbox => '大事なメール3通に返信する';

  @override
  String get sampleTaskStandup => 'チームの朝会';

  @override
  String get sampleTaskCase => '二つ目の事例紹介を書く';

  @override
  String get sampleTaskGroceries => '一週間分の食料品を買う';

  @override
  String get sampleTaskPlants => '植物に水をやる';

  @override
  String get sampleTaskCall => 'おばあちゃんに電話する';

  @override
  String get sampleTaskDentist => '車検を予約する';

  @override
  String get sampleTaskBill => '請求書を送る';

  @override
  String get sampleTaskHero => 'トップページの案を描く';

  @override
  String get sampleTaskShoes => '新しいランニングシューズを買う';

  @override
  String get sampleTaskHotel => '京都のホテルを比べる';

  @override
  String get sampleTaskReport => 'チームの報告書を確認する';

  @override
  String get sampleTaskPassport => 'パスポートを更新する';

  @override
  String get samplePast1 => '会議の議題を準備する';

  @override
  String get samplePast2 => 'デスクトップを整理する';

  @override
  String get samplePast3 => '電気代を払う';

  @override
  String get samplePast4 => 'ブログ記事の構成を考える';

  @override
  String get samplePast5 => '台所の照明を直す';

  @override
  String get samplePast6 => '写真をバックアップする';

  @override
  String get samplePast7 => 'デザインチームに感想を送る';

  @override
  String get samplePast8 => '荷物を受け取る';

  @override
  String get samplePast9 => '週末の旅行を計画する';

  @override
  String get samplePast10 => 'プロジェクトの日程を更新する';

  @override
  String get samplePast11 => '机のまわりを片づける';

  @override
  String get samplePast12 => '新しい単語を十個覚える';

  @override
  String get samplePast13 => '明日のお弁当を用意する';

  @override
  String get samplePast14 => 'リリースノートを書く';

  @override
  String get samplePast15 => '図書館の本を返す';

  @override
  String get samplePast16 => '10分間ストレッチする';

  @override
  String get sampleTagDeep => '深い作業';

  @override
  String get sampleTagQuick => 'すぐ終わる';

  @override
  String get sampleTagTravel => '旅行';

  @override
  String get sampleTagKitchen => 'キッチン';

  @override
  String get sampleNoteKyotoTitle => '京都で過ごす四日間';

  @override
  String get sampleNoteKyoto =>
      '朝早く出発\n• 8時前に伏見稲荷へ\n• 二日目は宇治でお茶\n• 午後を一日だけ予定なしに\nお寺の裏の静かな通りが、いちばんの魅力。';

  @override
  String get sampleNoteIdeasTitle => 'ポートフォリオのアイデア';

  @override
  String get sampleNoteIdeas => '結果だけでなく、過程も見せる。\n一つのプロジェクトに1ページ。なぜ大切だったかを一文で。';

  @override
  String get sampleNoteMarketTitle => '週末の市場';

  @override
  String get sampleNoteMarket1 => 'トマト';

  @override
  String get sampleNoteMarket2 => 'フレッシュバジル';

  @override
  String get sampleNoteMarket3 => 'サワードウブレッド';

  @override
  String get sampleNoteMarket4 => 'オリーブ';

  @override
  String get sampleNotePastaTitle => 'レモンパスタ';

  @override
  String get sampleNotePasta => '皮は最初、果汁は最後に。ゆで汁をカップ1杯取っておき、フライパンで仕上げる。';

  @override
  String get sampleNoteBooksTitle => '読みたい本';

  @override
  String get sampleNoteBooks1 => '海辺が舞台の小説';

  @override
  String get sampleNoteBooks2 => '建築についての本';

  @override
  String get sampleNoteBooks3 => '電車で読むエッセイ';

  @override
  String get sampleNoteMeetingTitle => 'チームのワークショップ';

  @override
  String get sampleNoteMeeting => '決まったこと\n• 新しい初回画面を先に公開する\n• 月末までに五人でテストする';

  @override
  String get sampleNoteQuoteTitle => '覚えておきたいこと';

  @override
  String get sampleNoteQuote => 'はっきり見えてくるのは、動いたとき。動くことを考えているときではない。';

  @override
  String get sampleMoneySalary => '給料';

  @override
  String get sampleMoneyFreelance => 'ロゴのデザイン';

  @override
  String get sampleMoneyRent => '家賃';

  @override
  String get sampleMoneyMarket => '朝市';

  @override
  String get sampleMoneySupermarket => 'スーパー';

  @override
  String get sampleMoneyTrain => '電車の切符';

  @override
  String get sampleMoneyFuel => 'ガソリン';

  @override
  String get sampleMoneyCoffee => '友だちとコーヒー';

  @override
  String get sampleMoneyDinner => '外で夕食';

  @override
  String get sampleMoneyLunch => '角の店でランチ';

  @override
  String get sampleMoneyCinema => '映画館';

  @override
  String get sampleMoneyBooks => '本屋';

  @override
  String get sampleMoneyPharmacy => '薬局';

  @override
  String get sampleMoneyShoes => '冬のジャケット';

  @override
  String get sampleSubMusic => '音楽配信';

  @override
  String get sampleSubCloud => 'クラウドストレージ';

  @override
  String get sampleSubGym => 'クライミングジム';

  @override
  String get sampleSubMagazine => 'デザイン雑誌';

  @override
  String get sampleAccountBank => '普通預金';

  @override
  String get sampleAccountCash => '現金';

  @override
  String get sampleAccountSavings => '貯金';

  @override
  String get sampleEventDinner => 'マヤと夕食';

  @override
  String get sampleEventDinnerPlace => '小さな庭';

  @override
  String get sampleEventWorkshop => 'チームのワークショップ';

  @override
  String get sampleEventWorkshopPlace => '会議室4';

  @override
  String get sampleEventDentist => '歯医者';

  @override
  String get sampleEventTrip => '山で過ごす週末';

  @override
  String get sampleEventConcert => '野外コンサート';

  @override
  String get sampleDay1 => 'みんなが起きる前に、日なたでコーヒー。';

  @override
  String get sampleDay2 => 'プレゼンが思ったよりうまくいった。';

  @override
  String get sampleDay3 => '古い友だちと長電話。';

  @override
  String get sampleDay4 => '一週間悩まされた不具合の原因が見つかった。';

  @override
  String get sampleDay5 => '新しい料理に挑戦して、うまくできた。';

  @override
  String get sampleDay6 => 'これまでで一番遠くまで走れた。';

  @override
  String get sampleDay7 => '画面を一切見ない夜。';

  @override
  String get sampleDay8 => '忘れていた小さなことに、お礼を言ってもらえた。';

  @override
  String get sampleDay9 => 'とてもいい本の、最初の1ページ。';

  @override
  String get sampleDay10 => '窓に雨。どこにも行かなくていい。';

  @override
  String get sampleReflection1 => '穏やかな一日。スマホを別の部屋に置くと、仕事がはかどると気づいた。';

  @override
  String get sampleReflection2 => '会議が多すぎた。でも、歩いて帰るうちに気持ちが整った。';

  @override
  String get sampleReflection3 => '朝はゆっくり過ごしたい。その後の一日が決まるから。';

  @override
  String get sampleAnswer1 => '今日は時間に余裕があったこと。';

  @override
  String get sampleAnswer2 => '始めてしまえば、仕事はほとんど終わったようなもの。';

  @override
  String get sampleWin1 => '散歩を続けられて、プレゼンも仕上がった。';

  @override
  String get sampleWin2 => '三晩、ポートフォリオにしっかり集中できた。';

  @override
  String get sampleLesson1 => '月曜日の予定は減らす。';

  @override
  String get sampleLesson2 => '午前は集中、午後は会議。';

  @override
  String get sampleIntention1 => '二つ目の事例紹介を仕上げる';

  @override
  String get sampleIntention2 => 'ランニング2回と長い散歩1回';

  @override
  String get sampleIntention3 => 'オフラインの夜を一日つくる';
}

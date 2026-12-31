// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => '닫기';

  @override
  String get commonBack => '뒤로';

  @override
  String get commonCancel => '취소';

  @override
  String get commonSave => '저장';

  @override
  String get commonDone => '완료';

  @override
  String get commonDelete => '삭제';

  @override
  String get commonEdit => '편집';

  @override
  String get commonClear => '지우기';

  @override
  String get commonUndo => '실행 취소';

  @override
  String get commonRedo => '다시 실행';

  @override
  String get commonAdd => '추가';

  @override
  String get tasksDuplicate => '복제';

  @override
  String get commonNone => '없음';

  @override
  String get commonAll => '전체';

  @override
  String get commonMore => '옵션 더보기';

  @override
  String get commonSearch => '검색';

  @override
  String get commonFilter => '필터';

  @override
  String get commonLoading => '불러오는 중';

  @override
  String get commonSeeAll => '모두 보기';

  @override
  String get commonOff => '끔';

  @override
  String get commonOn => '켬';

  @override
  String get commonDecrease => '줄이기';

  @override
  String get commonIncrease => '늘리기';

  @override
  String get commonRequired => '꼭 입력해야 해요';

  @override
  String get commonDiscardTitle => '변경 내용을 버릴까요?';

  @override
  String get commonDiscardMessage => '여기서 바꾼 내용은 저장되지 않아요.';

  @override
  String get commonDiscard => '버리기';

  @override
  String get commonNoResults => '찾은 결과가 없어요';

  @override
  String get commonNoResultsMessage => '다른 단어로 찾거나 필터를 줄여 보세요.';

  @override
  String get errorTitle => '잘되지 않았어요';

  @override
  String get errorMessage => '데이터는 이 기기에 안전하게 있어요. 다시 시도해 주세요.';

  @override
  String get errorRetry => '다시 시도';

  @override
  String get vaultTitle => 'Vaelo가 데이터를 열 수 없어요';

  @override
  String get vaultMessage => '데이터를 보호하는 키를 읽지 못했어요. 삭제된 것은 없어요. 휴대전화를 다시 시작하면 해결되는 경우가 많아요.';

  @override
  String get vaultMessageKeyGone => '데이터를 보호하는 키가 사라져서 이제 아무도 이 데이터를 열 수 없어요. 백업으로만 되돌릴 수 있어요.';

  @override
  String get vaultMessageFull => '휴대전화에 남은 공간이 없어요. 삭제된 것은 없어요. 공간을 조금 비운 뒤 다시 시도해 주세요.';

  @override
  String get vaultMessageUpgrade =>
      '이 버전의 Vaelo에 맞게 데이터를 준비하지 못했어요. 데이터는 그대로 남아 있어요. 휴대전화를 다시 시작한 뒤 다시 시도해 주세요.';

  @override
  String get vaultMessageOther =>
      '데이터를 여는 중에 문제가 생겼어요. 삭제된 것은 없어요. 휴대전화를 다시 시작하면 해결되는 경우가 많아요.';

  @override
  String get vaultRetry => '다시 시도';

  @override
  String get saveFailed => '저장하지 못했어요. 다시 시도해 주세요.';

  @override
  String get saveRetrying => '아직 저장되지 않았어요. Vaelo가 계속 시도하고 있어요.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '저장되지 않았던 글 $count개를 메모로 남겼어요.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return '열 수 없는 데이터는 삭제되고 $date에 만든 백업($rows)으로 바뀌어요.';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return '열 수 없는 데이터는 $days일 동안 따로 보관되고 $date에 만든 백업($rows)으로 바뀌어요.';
  }

  @override
  String get vaultResetMessage => '열 수 없는 데이터는 완전히 삭제되고 Vaelo가 빈 상태로 시작돼요.';

  @override
  String vaultResetAside(int days) {
    return '열 수 없는 데이터는 $days일 동안 따로 보관되고 Vaelo가 빈 상태로 시작돼요. 설정 → 데이터 및 백업에서 다시 열어 볼 수 있어요.';
  }

  @override
  String get dayToday => '오늘';

  @override
  String get dayTomorrow => '내일';

  @override
  String get dayYesterday => '어제';

  @override
  String get dayNextWeek => '다음 주';

  @override
  String get timeAllDay => '하루 종일';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes분');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds초');
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours시간');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours시간');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes분');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => '날짜 선택';

  @override
  String get pickerTime => '시간 선택';

  @override
  String get pickerHour => '시';

  @override
  String get pickerMinute => '분';

  @override
  String pickerUseTime(String time) {
    return '$time(으)로 설정';
  }

  @override
  String get pickerPreviousMonth => '이전 달';

  @override
  String get pickerNextMonth => '다음 달';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return '아이콘 $_temp0';
  }

  @override
  String get hueDawn => '새벽 주황';

  @override
  String get hueTide => '바다 초록';

  @override
  String get hueGold => '금색';

  @override
  String get hueSky => '하늘색';

  @override
  String get hueLeaf => '잎사귀 초록';

  @override
  String get hueRose => '장미색';

  @override
  String get hueIris => '붓꽃 보라';

  @override
  String get hueClay => '흙색';

  @override
  String get navToday => '오늘';

  @override
  String get navTasks => '할 일';

  @override
  String get navHabits => '습관';

  @override
  String get navSpaces => '공간';

  @override
  String get navCreate => '새로 만들기';

  @override
  String get moduleCalendar => '캘린더';

  @override
  String get moduleGoals => '목표';

  @override
  String get moduleNotes => '메모';

  @override
  String get moduleFinance => '돈';

  @override
  String get moduleFocus => '집중';

  @override
  String get moduleJournal => '일기';

  @override
  String get moduleReview => '주간 돌아보기';

  @override
  String get moduleAchievements => '업적';

  @override
  String get moduleTimeline => '인생 타임라인';

  @override
  String get moduleStatistics => '통계';

  @override
  String get moduleSettings => '설정';

  @override
  String get categoryPersonal => '개인';

  @override
  String get categoryWork => '일';

  @override
  String get categoryHome => '집';

  @override
  String get categoryErrands => '볼일';

  @override
  String get categoryStudy => '공부';

  @override
  String get categoryHealth => '건강';

  @override
  String get categoryMind => '마음';

  @override
  String get categoryMovement => '운동';

  @override
  String get categoryGrowth => '성장';

  @override
  String get categoryCareer => '커리어';

  @override
  String get categoryWellbeing => '웰빙';

  @override
  String get categoryLearning => '배움';

  @override
  String get categoryFinances => '재정';

  @override
  String get categoryRelationships => '인간관계';

  @override
  String get categoryIdeas => '아이디어';

  @override
  String get categoryReference => '참고 자료';

  @override
  String get categoryGroceries => '식료품';

  @override
  String get categoryHousing => '주거';

  @override
  String get categoryTransport => '교통';

  @override
  String get categoryDining => '외식';

  @override
  String get categoryLeisure => '여가';

  @override
  String get categoryShopping => '쇼핑';

  @override
  String get categorySubscriptions => '구독';

  @override
  String get categorySalary => '급여';

  @override
  String get categoryFreelance => '프리랜서';

  @override
  String get categoryGifts => '선물';

  @override
  String get categoryOtherIncome => '기타 수입';

  @override
  String get categoryNone => '카테고리 없음';

  @override
  String get categoryField => '카테고리';

  @override
  String get categoryNew => '새 카테고리';

  @override
  String get categoryEdit => '카테고리 편집';

  @override
  String get categoryName => '이름';

  @override
  String get categoryNameHint => '예: 정원';

  @override
  String get categoryColor => '색상';

  @override
  String get categoryIcon => '아이콘';

  @override
  String get categoryDeleteTitle => '이 카테고리를 삭제할까요?';

  @override
  String get categoryDeleteMessage => '안에 있는 항목은 남고 카테고리만 사라져요. 이 카테고리의 예산은 삭제돼요.';

  @override
  String get categoriesTitle => '카테고리';

  @override
  String get categoriesTasks => '할 일';

  @override
  String get categoriesHabits => '습관';

  @override
  String get categoriesGoals => '목표';

  @override
  String get categoriesNotes => '메모';

  @override
  String get reminderField => '알림';

  @override
  String get reminderAdd => '시간 추가';

  @override
  String get reminderNone => '알림 없음';

  @override
  String get reminderAtTime => '정각에';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes분 전');
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours시간 전');
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days일 전');
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => '알림을 허용할까요?';

  @override
  String get reminderPermissionMessage => '알려 드리려면 권한이 필요해요. 알림은 이 기기에서만 만들어져요.';

  @override
  String get reminderPermissionAllow => '허용';

  @override
  String get reminderBlocked => 'Android 설정에서 Vaelo 알림이 차단되어 있어요.';

  @override
  String get reminderOpenSettings => '설정 열기';

  @override
  String get tagsField => '태그';

  @override
  String get tagsHint => '태그 추가';

  @override
  String tagsRemove(String name) {
    return '$name 태그 제거';
  }

  @override
  String get tagsEmptyTitle => '아직 태그가 없어요';

  @override
  String get tagsEmptyMessage => '할 일과 메모에 붙인 태그가 여기에 모여요.';

  @override
  String get tagsPageDetail => '이름 변경, 합치기, 삭제';

  @override
  String get tagsEdit => '태그 편집';

  @override
  String tagsMerge(String name) {
    return '#$name에 합치기';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return '#$tag 태그가 붙은 모든 항목이 대신 #$name 태그를 받아요.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return '#$name 태그를 모든 곳에서 뗄까요?';
  }

  @override
  String get tagsRemoveMessage => '할 일과 메모는 그대로 남아요.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '할 일 $count개');
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => '여기에 더 이상 없어요';

  @override
  String get commonMissingMessage => '삭제되었을 수 있어요. 뒤로 가서 다른 항목을 확인하세요.';

  @override
  String dayAtTime(String day, String time) {
    return '$day $time';
  }

  @override
  String notifyTaskBody(String when) {
    return '마감: $when';
  }

  @override
  String get notifyHabitBody => '작은 한 걸음도 소중해요. 준비되면 시작하세요.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days일째 이어 온 기록이 오늘을 기다려요.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name 갱신이 다가와요';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => '예산에 도달했어요';

  @override
  String get notifyBudgetCloseTitle => '예산을 거의 다 썼어요';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: 이번 달 $budget 중 $spent 사용했어요.';
  }

  @override
  String get notifyFocusDoneTitle => '집중 완료';

  @override
  String get notifyFocusDoneBody => '잘했어요. 이제 쉴 시간이에요.';

  @override
  String get notifyBreakDoneTitle => '휴식 끝';

  @override
  String get notifyBreakDoneBody => '다음 라운드를 시작할까요?';

  @override
  String get notifyFocusRunning => '집중하는 중';

  @override
  String get notifyBreakRunning => '휴식하는 중';

  @override
  String get notifyFocusLiveBody => '탭하면 Vaelo로 돌아가요.';

  @override
  String get channelTasks => '할 일 알림';

  @override
  String get channelHabits => '습관 알림';

  @override
  String get channelEvents => '일정 알림';

  @override
  String get channelSubscriptions => '구독 갱신';

  @override
  String get channelFocus => '집중과 휴식';

  @override
  String get channelFocusLive => '진행 중인 타이머';

  @override
  String get channelBudgets => '예산 알림';

  @override
  String get channelJournal => '일기 알림';

  @override
  String get channelReview => '주간 돌아보기 알림';

  @override
  String get channelBackup => '백업 알림';

  @override
  String get channelGoals => '목표 알림';

  @override
  String get channelSummary => '하루 요약';

  @override
  String get notifyActionDone => '완료';

  @override
  String notifyActionSnooze(String time) {
    return '$time 뒤';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name 입금이 다가와요';
  }

  @override
  String get notifyJournalTitle => '오늘 하루 어땠나요?';

  @override
  String get notifyJournalBody => '일기에 몇 마디만 적어도 충분해요.';

  @override
  String get notifyReviewTitle => '돌아볼 시간이에요';

  @override
  String get notifyReviewBody => '한 주를 돌아볼 준비가 됐어요.';

  @override
  String get notifyBackupTitle => '백업할 시간이에요';

  @override
  String get notifyBackupNever => '아직 백업이 없어요.';

  @override
  String notifyBackupLast(String date) {
    return '마지막 백업은 $date에 만들었어요.';
  }

  @override
  String get notifySummaryTitle => '오늘 하루';

  @override
  String get notifyHidden => 'Vaelo를 열어 확인하세요.';

  @override
  String get tasksTitle => '할 일';

  @override
  String get tasksViewToday => '오늘';

  @override
  String get tasksViewUpcoming => '예정';

  @override
  String get tasksViewOverdue => '지남';

  @override
  String get tasksViewAll => '미완료';

  @override
  String get tasksViewDone => '완료';

  @override
  String get tasksSearchHint => '할 일, 태그, 단계 검색';

  @override
  String get tasksQuickAdd => '오늘 할 일 추가';

  @override
  String get tasksQuickAddAny => '할 일 추가';

  @override
  String tasksQuickHelp(String time) {
    return '‘내일’ 같은 날, ‘매주 월요일’ 같은 반복, $time 같은 시간, 태그는 #단어, 우선순위는 !, !!, !!!로 입력하세요';
  }

  @override
  String get tasksQuickDays =>
      '매주, 지난주, 다음주, 주, 다음, 지난, 매 |  | 오늘 | 내일 | 모레 | 월요일, 월요일에, 이번 월요일 | 화요일, 화요일에, 이번 화요일 | 수요일, 수요일에, 이번 수요일 | 목요일, 목요일에, 이번 목요일 | 금요일, 금요일에, 이번 금요일 | 토요일, 토요일에, 이번 토요일 | 일요일, 일요일에, 이번 일요일';

  @override
  String get tasksQuickRepeats =>
      '매일, 날마다 | 매주 | 매월, 매달 | 매년, 해마다 | 평일마다, 매 평일 | 매주 월요일, 월요일마다 | 매주 화요일, 화요일마다 | 매주 수요일, 수요일마다 | 매주 목요일, 목요일마다 | 매주 금요일, 금요일마다 | 매주 토요일, 토요일마다 | 매주 일요일, 일요일마다 | #일마다, # 일마다 | #주마다, # 주마다 | #개월마다, # 개월마다, #달마다';

  @override
  String tasksQuickAdded(String day) {
    return '할 일 추가됨: $day';
  }

  @override
  String get tasksNew => '새 할 일';

  @override
  String get tasksEdit => '할 일 편집';

  @override
  String get tasksFieldTitle => '제목';

  @override
  String get tasksFieldTitleHint => '무엇을 해야 하나요?';

  @override
  String get tasksFieldDescription => '설명';

  @override
  String get tasksFieldDescriptionHint => '세부 내용, 링크, 배경';

  @override
  String get tasksFieldPriority => '우선순위';

  @override
  String get tasksFieldDue => '마감일';

  @override
  String get tasksFieldTime => '시간';

  @override
  String get tasksFieldRepeat => '반복';

  @override
  String get tasksFieldGoal => '목표';

  @override
  String get tasksFieldSteps => '단계';

  @override
  String get tasksNoGoal => '목표와 연결 안 함';

  @override
  String get tasksNoDate => '날짜 없음';

  @override
  String get tasksNoTime => '언제든지';

  @override
  String get tasksStepHint => '단계 추가';

  @override
  String get tasksStepRemove => '단계 삭제';

  @override
  String get tasksPriorityNone => '없음';

  @override
  String get tasksPriorityLow => '낮음';

  @override
  String get tasksPriorityMedium => '보통';

  @override
  String get tasksPriorityHigh => '높음';

  @override
  String tasksPriorityLabel(String level) {
    return '우선순위: $level';
  }

  @override
  String get tasksRepeatNever => '반복 안 함';

  @override
  String get tasksRepeatDaily => '매일';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count일마다');
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => '매주';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count주마다');
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => '매월';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count개월마다');
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => '매년';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count년마다');
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule: $days';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(nth, {
      'first': '첫째 $name',
      'second': '둘째 $name',
      'third': '셋째 $name',
      'fourth': '넷째 $name',
      'other': '마지막 $name',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return '$day일';
  }

  @override
  String get tasksRepeatFromDone => '완료한 날부터';

  @override
  String get tasksRepeatUnitDay => '일';

  @override
  String get tasksRepeatUnitWeek => '주';

  @override
  String get tasksRepeatUnitMonth => '월';

  @override
  String get tasksRepeatUnitYear => '년';

  @override
  String get tasksRepeatEvery => '간격';

  @override
  String get tasksRepeatWeekdays => '반복 요일';

  @override
  String get tasksRepeatWhichDay => '어느 날';

  @override
  String get tasksRepeatAfterDone => '완료한 날부터 세기';

  @override
  String get tasksRepeatAfterDoneDetail => '다음 날짜는 예정일이 아니라 끝낸 날을 기준으로 정해져요.';

  @override
  String get tasksRepeatEndDate => '날짜까지';

  @override
  String get tasksRepeatEndTimes => '횟수 정하기';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번',
      one: '한 번',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => '반복 안 함';

  @override
  String get tasksComplete => '완료로 표시';

  @override
  String get tasksReopen => '미완료로 되돌리기';

  @override
  String get tasksCompletedToast => '완료했어요. 잘했어요.';

  @override
  String tasksCompletedNext(String day) {
    return '완료했어요. 다음은 $day';
  }

  @override
  String get tasksPostponedToast => '내일로 옮겼어요';

  @override
  String get tasksDeleteTitle => '이 할 일을 삭제할까요?';

  @override
  String tasksSkippedToast(String day) {
    return '건너뛰었어요. 다음: $day';
  }

  @override
  String get tasksEmptyTodayTitle => '오늘 할 일을 다 했어요';

  @override
  String get tasksEmptyTodayMessage => '여유를 즐기거나 작은 계획을 세워 보세요.';

  @override
  String get tasksEmptyUpcomingTitle => '앞으로의 길이 비어 있어요';

  @override
  String get tasksEmptyUpcomingMessage => '날짜가 나중인 할 일은 여기서 기다려요.';

  @override
  String get tasksEmptyOverdueTitle => '밀린 일이 없어요';

  @override
  String get tasksEmptyOverdueMessage => '기한이 지난 할 일이 없어요.';

  @override
  String get tasksEmptyUndatedTitle => '모든 할 일에 날짜가 있어요';

  @override
  String get tasksEmptyUndatedMessage => '언젠가 할 일과 아이디어를 날짜 없이 여기에 둘 수 있어요.';

  @override
  String get tasksEmptyAllTitle => '할 일 하나로 시작하세요';

  @override
  String get tasksEmptyAllMessage => '떠오르는 것을 적어 보세요. 자세한 내용은 나중에 더해도 돼요.';

  @override
  String get tasksEmptyDoneTitle => '아직 끝낸 일이 없어요';

  @override
  String get tasksEmptyDoneMessage => '완료한 할 일이 여기에 모여요.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '단계 $done / $total';
  }

  @override
  String get tasksDetail => '할 일';

  @override
  String tasksCompletedOn(String day) {
    return '완료: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return '만든 날: $day';
  }

  @override
  String get tasksStartFocus => '이 일에 집중하기';

  @override
  String get tasksFilterTitle => '정렬 및 필터';

  @override
  String get tasksFilterReset => '필터 초기화';

  @override
  String filterRemove(String name) {
    return '필터 해제: $name';
  }

  @override
  String get tasksSavedFilters => '저장한 필터';

  @override
  String get tasksFilterName => '이 필터를 다음 이름으로 저장…';

  @override
  String get tasksChange => '변경';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '할 일 $count개를 변경했어요',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => '예상 시간';

  @override
  String get tasksNoPlanned => '예상 없음';

  @override
  String get tasksSwipePostpone => '미루기';

  @override
  String get tasksSwipeMove => '다른 날 선택';

  @override
  String get tasksSort => '정렬 기준';

  @override
  String get tasksSortOwn => '내가 정한 순서';

  @override
  String get tasksSortDue => '마감일';

  @override
  String get tasksSortPriority => '우선순위';

  @override
  String get tasksSortTitle => '제목';

  @override
  String get tasksSortNewest => '최신순';

  @override
  String get tasksSelect => '할 일 선택';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count개 선택됨');
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => '모두 선택';

  @override
  String get tasksMove => '옮기기';

  @override
  String tasksMovedTo(String day) {
    return '새 날짜: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '할 일 $count개 완료');
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '할 일 $count개를 삭제할까요?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => '기한 지남';

  @override
  String get habitsTitle => '습관';

  @override
  String get habitsNew => '새 습관';

  @override
  String get habitsEdit => '습관 편집';

  @override
  String get habitsDetail => '습관';

  @override
  String habitsProgressToday(String done, String total) {
    return '$total개 중 $done개 완료';
  }

  @override
  String get habitsAllDone => '모든 습관을 지켰어요. 멋져요.';

  @override
  String get habitsKeepGoing => '한 번에 작은 한 걸음씩.';

  @override
  String get habitsNoneDue => '이날은 예정된 습관이 없어요.';

  @override
  String get habitsEmptyTitle => '첫 습관을 키워 보세요';

  @override
  String get habitsEmptyMessage => '가장 힘든 날에도 할 수 있을 만큼 작은 것을 고르세요.';

  @override
  String get habitsFieldName => '이름';

  @override
  String get habitsFieldNameHint => '예: 책 10쪽 읽기';

  @override
  String get habitsFieldDescription => '중요한 이유';

  @override
  String get habitsFieldDescriptionHint => '다시 돌아올 이유';

  @override
  String get habitsFieldSchedule => '얼마나 자주';

  @override
  String get habitsFieldTarget => '하루 횟수';

  @override
  String get habitsFieldUnit => '단위';

  @override
  String get habitsFieldUnitHint => '잔, 분, 쪽…';

  @override
  String get habitsReachTarget => '목표까지 채우기';

  @override
  String get habitsFocusMinutes => '집중을 분으로 세기';

  @override
  String get habitsFocusMinutesDetail => '집중한 시간만큼 분이 더해져요. 끄면 한 번으로 세요.';

  @override
  String get habitsFieldStart => '시작일';

  @override
  String get habitsFieldReminder => '매일 알림';

  @override
  String get habitsFieldColor => '색상';

  @override
  String get habitsFieldIcon => '아이콘';

  @override
  String get habitsScheduleDaily => '매일';

  @override
  String get habitsScheduleWeekdays => '요일';

  @override
  String get habitsSchedulePerWeek => '매주';

  @override
  String get habitsScheduleInterval => '간격';

  @override
  String get habitsScheduleTimesPerWeek => '주당 횟수';

  @override
  String get habitsScheduleEveryDays => '며칠마다';

  @override
  String get habitsLabelDaily => '매일';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '주 $count회');
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count일마다');
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => '주말';

  @override
  String get habitsLabelWorkdays => '평일';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
      zero: '아직 기록 없음',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count주',
      zero: '아직 기록 없음',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => '현재 연속 기록';

  @override
  String get habitsStatBest => '최고 연속 기록';

  @override
  String get habitsStatMonth => '최근 30일';

  @override
  String get habitsStatWeek => '이번 주';

  @override
  String get habitsStatTotal => '총 횟수';

  @override
  String get habitsHistoryHint => '지난 날짜를 탭하면 바꿀 수 있어요.';

  @override
  String get habitsWeeklyChart => '주별 달성률';

  @override
  String get habitsWeeklyChartLabel => '최근 몇 주의 주별 달성률';

  @override
  String habitsMark(String name) {
    return '$name 완료로 표시';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: 오늘 $total회 중 $done회. 1회 추가';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: 오늘 $total 중 $done. 횟수 바꾸기';
  }

  @override
  String habitsUnmark(String name) {
    return '이날의 $name 지우기';
  }

  @override
  String get habitsArchive => '보관';

  @override
  String get habitsRestore => '복원';

  @override
  String get habitsArchived => '보관한 습관';

  @override
  String get habitsArchivedToast => '습관을 보관했어요';

  @override
  String get habitsRestoredToast => '습관을 복원했어요';

  @override
  String get habitsArchivedEmpty => '보관한 습관이 없어요';

  @override
  String get habitsArchivedEmptyMessage => '보관한 습관은 기록과 함께 여기에 머물러요.';

  @override
  String get habitsDeleteTitle => '이 습관을 삭제할까요?';

  @override
  String get habitsDeleteMessage => '모든 기록도 함께 삭제돼요. 기록을 남기려면 대신 보관하세요.';

  @override
  String get habitsDone => '완료';

  @override
  String get habitsNotDone => '미완료';

  @override
  String habitsWeekOf(String day) {
    return '$day 주간';
  }

  @override
  String get habitsReorder => '순서 바꾸기';

  @override
  String habitsPausedUntil(String day) {
    return '$day까지 일시 중지';
  }

  @override
  String get habitsPauseTitle => '얼마 동안 쉬고 싶나요?';

  @override
  String get habitsPauseOpen => '다시 시작할 때까지';

  @override
  String get habitsPauseDetail => '연속 기록은 그대로 유지돼요';

  @override
  String get goalsTitle => '목표';

  @override
  String get goalsNew => '새 목표';

  @override
  String get goalsEdit => '목표 편집';

  @override
  String get goalsDetail => '목표';

  @override
  String get goalsActive => '진행 중';

  @override
  String get goalsCompleted => '달성';

  @override
  String get goalsShortTerm => '단기';

  @override
  String get goalsLongTerm => '장기';

  @override
  String get goalsEmptyTitle => '다음 정상에 이름을 붙이세요';

  @override
  String get goalsEmptyMessage => '목표를 세우고 이정표로 나눈 뒤 나아가는 모습을 지켜보세요.';

  @override
  String get goalsEmptyCompletedTitle => '보관함이 기다리고 있어요';

  @override
  String get goalsEmptyCompletedMessage => '달성한 목표는 여기에 남아요.';

  @override
  String get goalsFieldTitle => '제목';

  @override
  String get goalsFieldTitleHint => '예: 하프 마라톤 완주';

  @override
  String get goalsFieldDescription => '설명';

  @override
  String get goalsFieldDescriptionHint => '도착하면 무엇이 달라질까요?';

  @override
  String get goalsFieldHorizon => '기간';

  @override
  String get goalsFieldStart => '시작';

  @override
  String get goalsFieldEnd => '목표일';

  @override
  String get goalsFieldNoEnd => '기한 없음';

  @override
  String get goalsFieldTracking => '진행 측정 방식';

  @override
  String get goalsFieldTarget => '목표 값';

  @override
  String get goalsFieldUnit => '단위';

  @override
  String get goalsFieldUnitHint => 'km, 쪽, …';

  @override
  String get goalsFieldMilestones => '이정표';

  @override
  String get goalsTrackMilestones => '이정표';

  @override
  String get goalsTrackTasks => '할 일';

  @override
  String get goalsTrackValue => '숫자';

  @override
  String get goalsMilestoneHint => '이정표 추가';

  @override
  String get goalsMilestoneRemove => '이정표 삭제';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '이정표 $done / $total';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '할 일 $done / $total';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value / $target';
  }

  @override
  String get goalsTargetInvalid => '0보다 큰 숫자를 입력하세요';

  @override
  String get goalsEndBeforeStart => '목표일이 시작일보다 빨라요';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days일 남음',
      zero: '오늘까지',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days일 지남');
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => '값 업데이트';

  @override
  String get goalsCurrentValue => '현재 값';

  @override
  String get goalsComplete => '목표 달성하기';

  @override
  String get goalsReopen => '목표 다시 열기';

  @override
  String goalsCompletedOn(String day) {
    return '달성: $day';
  }

  @override
  String get goalsReadyTitle => '해냈어요';

  @override
  String get goalsReadyMessage => '모두 끝났어요. 목표를 달성으로 바꿔 보관함에 남겨 보세요.';

  @override
  String get goalsLinkedTasks => '연결된 할 일';

  @override
  String get goalsAddTask => '할 일 추가';

  @override
  String get goalsNoTasks => '아직 할 일이 없어요. 다음 단계를 추가하세요.';

  @override
  String get goalsNoMilestones => '아직 이정표가 없어요. 목표를 편집해서 추가하세요.';

  @override
  String get goalsChart => '진행 추이';

  @override
  String get goalsDeleteTitle => '이 목표를 삭제할까요?';

  @override
  String get goalsDeleteMessage => '이정표는 삭제되고 연결된 할 일은 남아요.';

  @override
  String get goalsCelebrate => '목표 달성. 끈기가 빛났어요.';

  @override
  String get goalsLinkedHabits => '연결된 습관';

  @override
  String get goalsNoHabits => '습관 편집 화면에서 연결하면 완료한 날이 여기에 더해져요.';

  @override
  String get goalsTargetSame => '시작과 목표는 같을 수 없어요';

  @override
  String get goalsFieldTimes => '달성할 완료 일수';

  @override
  String get goalsHabitsHint => '연결된 습관을 완료한 날마다 하나로 세요.';

  @override
  String get goalsFieldStartValue => '시작값';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$total일 중 $done일';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, $target까지 줄이기';
  }

  @override
  String get notesTitle => '메모';

  @override
  String get notesNew => '새 메모';

  @override
  String get notesNewChecklist => '새 체크리스트';

  @override
  String get notesActive => '메모';

  @override
  String get notesFavorites => '즐겨찾기';

  @override
  String get notesArchived => '보관함';

  @override
  String get notesSearchHint => '메모와 태그 검색';

  @override
  String get notesPinned => '고정됨';

  @override
  String get notesOthers => '나머지';

  @override
  String get notesSortEdited => '최근 수정순';

  @override
  String get notesEmptyTitle => '조용한 페이지';

  @override
  String get notesEmptyMessage => '아이디어, 목록, 간직하고 싶은 것들. 입력하는 동안 저장돼요.';

  @override
  String get notesEmptyFavorites => '아직 즐겨찾기가 없어요';

  @override
  String get notesEmptyFavoritesMessage => '메모의 별을 탭하면 가까이에 둘 수 있어요.';

  @override
  String get notesEmptyArchive => '보관함이 비어 있어요';

  @override
  String get notesEmptyArchiveMessage => '넣어 둔 메모도 여기서 검색할 수 있어요.';

  @override
  String get notesTitleHint => '제목';

  @override
  String get notesBodyHint => '쓰기 시작…';

  @override
  String get notesItemHint => '항목 추가';

  @override
  String get notesItemRemove => '항목 삭제';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '완료한 항목 $count개 삭제',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 삭제했어요',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => '완료한 항목을 아래로 이동';

  @override
  String get notesToChecklist => '체크리스트로 바꾸기';

  @override
  String get notesToText => '글로 바꾸기';

  @override
  String get notesNowChecklist => '메모가 체크리스트로 바뀌었어요';

  @override
  String get notesNowText => '체크리스트가 글로 바뀌었어요';

  @override
  String get notesMakeTask => '할 일로 만들기';

  @override
  String get notesMakeTasks => '항목을 할 일로 만들기';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '할 일 $count개를 추가했어요',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => '남은 항목이 없어요';

  @override
  String get notesUntitled => '제목 없음';

  @override
  String notesEditedAt(String when) {
    return '수정: $when';
  }

  @override
  String get notesSaving => '저장 중…';

  @override
  String get notesPin => '고정';

  @override
  String get notesUnpin => '고정 해제';

  @override
  String get notesFavorite => '즐겨찾기에 추가';

  @override
  String get notesUnfavorite => '즐겨찾기에서 제거';

  @override
  String get notesArchive => '보관';

  @override
  String get notesUnarchive => '보관함에서 꺼내기';

  @override
  String get notesArchivedToast => '메모를 보관했어요';

  @override
  String get notesRestoredToast => '메모를 복원했어요';

  @override
  String get notesDetails => '세부 정보';

  @override
  String get notesColor => '색상';

  @override
  String get notesNoColor => '색상 없음';

  @override
  String get notesDeleteTitle => '이 메모를 삭제할까요?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get notesFormatBold => '굵게';

  @override
  String get notesFormatItalic => '기울임꼴';

  @override
  String get notesFormatUnderline => '밑줄';

  @override
  String get notesFormatStrike => '취소선';

  @override
  String get notesFormatHighlight => '형광펜';

  @override
  String get notesFormatHeading => '제목';

  @override
  String get notesFormatBullets => '글머리 기호';

  @override
  String get notesSaveAs => '파일로 저장';

  @override
  String get notesPhotosAdd => '사진 추가';

  @override
  String notesPhotoOf(String number, String count) {
    return '사진 $number/$count';
  }

  @override
  String get notesPhotoRemoved => '사진을 삭제했어요';

  @override
  String photosFull(String count) {
    return '여기에는 사진을 $count장까지만 넣을 수 있어요';
  }

  @override
  String get notesPhotosFailed => '사진을 추가하지 못했어요';

  @override
  String get notesFormatQuote => '인용';

  @override
  String get financeTitle => '돈';

  @override
  String get financeAdd => '새 기록';

  @override
  String get financeEdit => '기록 편집';

  @override
  String get financeNet => '이번 달 남은 돈';

  @override
  String get financeNetPast => '남은 돈';

  @override
  String get financeIncome => '수입';

  @override
  String get financeExpense => '지출';

  @override
  String get financeExpenses => '지출';

  @override
  String get financeIncomes => '수입';

  @override
  String get financeOverallBudget => '한 달 전체';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$budget 중 $spent 사용';
  }

  @override
  String financeBudgetLeft(String amount) {
    return '$amount 남음';
  }

  @override
  String financeBudgetCarried(String amount) {
    return '지난달에 남은 $amount 포함';
  }

  @override
  String financeBudgetSaved(String amount) {
    return '이전 달에 남은 $amount 포함';
  }

  @override
  String financeBudgetOver(String amount) {
    return '예산 $amount 초과';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name: 월 예산을 $amount 넘었어요.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name: 예산을 거의 다 썼어요. $amount 남았어요.';
  }

  @override
  String get financeBudgets => '예산';

  @override
  String get financeBudgetsEdit => '편집';

  @override
  String get financeBudgetsEmpty => '월 한도를 정하면 빠듯해질 때 알려 드려요.';

  @override
  String get financeBudgetsSet => '예산 정하기';

  @override
  String get financeBudgetsIntro => '한도는 매달 적용돼요. 한도가 필요 없으면 비워 두세요.';

  @override
  String get financeMonthStart => '한 달의 시작일';

  @override
  String get financeMonthStartDetail => '예를 들어 월급날이에요. 그달의 모든 금액이 이날을 기준으로 계산돼요.';

  @override
  String get financeCarryOver => '남은 금액 이월';

  @override
  String get financeCarryOverDetail => '지난달 예산에서 남은 금액을 이번 달에 더해요.';

  @override
  String get financeCarryLast => '지난달 금액만';

  @override
  String get financeCarryAll => '매달 쌓기';

  @override
  String financeBudgetField(String name) {
    return '$name 월 한도';
  }

  @override
  String get financeBudgetRemove => '한도 삭제';

  @override
  String get financeNoLimit => '한도 없음';

  @override
  String get financeCategories => '어디에 썼나';

  @override
  String get financeOther => '기타';

  @override
  String get financeTrend => '월별 지출';

  @override
  String get financeRecent => '최근 기록';

  @override
  String get financeHistory => '내역';

  @override
  String get financeHistorySearch => '설명 검색';

  @override
  String get financeEmptyTitle => '깨끗한 시작';

  @override
  String get financeEmptyMessage => '들어오고 나가는 돈을 기록하세요. 한 달 합계는 저절로 계산돼요.';

  @override
  String get financeFieldAmount => '금액';

  @override
  String get financeAmountInvalid => '0보다 큰 금액을 입력하세요';

  @override
  String get financeFieldDescription => '설명';

  @override
  String get financeFieldDescriptionHint => '어디에 썼나요?';

  @override
  String get financeFieldDay => '날짜';

  @override
  String get financeFieldStarred => '중요';

  @override
  String get financeFieldStarredDetail => '인생 타임라인에도 표시돼요';

  @override
  String get financeFromSubscription => '구독에서 자동으로 기록됨';

  @override
  String get financeDeleteTitle => '이 기록을 삭제할까요?';

  @override
  String get financeDeleteMessage => '모든 합계에서 사라져요.';

  @override
  String financeUpcomingRenewals(String amount) {
    return '이번 달 남은 갱신: $amount';
  }

  @override
  String get entryPartAdd => '일부 나누기';

  @override
  String get entryPartAddDetail => '예: 식료품과 함께 산 비누';

  @override
  String get entryPartsTooMuch => '나눈 금액이 전체 금액보다 많아요';

  @override
  String get entryReceipt => '영수증';

  @override
  String get rulesTitle => '카테고리 규칙';

  @override
  String get rulesIntro => '이 단어가 들어 있는 은행 결제는 카테고리가 자동으로 정해져요.';

  @override
  String get rulesNew => '새 규칙';

  @override
  String get rulesWords => '결제에 들어 있는 단어';

  @override
  String get rulesWordsHint => '예: 가게 이름';

  @override
  String get rangeAny => '전체 기간';

  @override
  String get rangeOwn => '기간 선택';

  @override
  String get rangeFirst => '첫날';

  @override
  String get rangeLast => '마지막 날';

  @override
  String get accountsTitle => '계좌';

  @override
  String get accountsField => '계좌';

  @override
  String get accountsNone => '계좌 없음';

  @override
  String get accountsNew => '새 계좌';

  @override
  String get accountsEdit => '계좌 편집';

  @override
  String get accountsTotal => '모든 계좌 합계';

  @override
  String get accountsBalance => '잔액';

  @override
  String get accountsEmptyTitle => '내 돈이 있는 곳';

  @override
  String get accountsEmptyMessage => '은행 계좌, 카드, 현금을 추가하면 얼마가 있는지 볼 수 있어요.';

  @override
  String get accountsNameHint => '예: 입출금 통장';

  @override
  String get accountsOpening => '처음에 있던 금액';

  @override
  String get accountsOpeningDetail => 'Vaelo에 첫 기록을 추가하기 전의 금액이에요.';

  @override
  String get accountsHas => '돈';

  @override
  String get accountsOwes => '빚';

  @override
  String get accountsGone => '삭제된 계좌';

  @override
  String get accountsNoMoves => '이 계좌에서 나가거나 들어온 돈이 여기에 보여요.';

  @override
  String get accountsDeleteTitle => '이 계좌를 삭제할까요?';

  @override
  String get accountsDeleteMessage => '기록은 남지만 더는 어떤 계좌에도 속하지 않아요.';

  @override
  String get transfersTitle => '이체';

  @override
  String get transferNew => '돈 옮기기';

  @override
  String get transferEdit => '이체 편집';

  @override
  String get transferFrom => '보내는 계좌';

  @override
  String get transferTo => '받는 계좌';

  @override
  String transferWay(String from, String to) {
    return '$from → $to';
  }

  @override
  String transferFromName(String name) {
    return '$name에서';
  }

  @override
  String transferToName(String name) {
    return '$name(으)로';
  }

  @override
  String get transferSame => '서로 다른 계좌 두 개를 고르세요';

  @override
  String get transferNote => '이체는 수입이나 지출로 세지 않아요.';

  @override
  String get transferDeleteTitle => '이 이체를 삭제할까요?';

  @override
  String get statementTitle => '은행 거래 내역';

  @override
  String get statementImport => '은행 거래 내역 가져오기';

  @override
  String get statementImportDetail => '은행 파일의 결제를 추가해요: CSV, OFX, QIF, CAMT, MT940';

  @override
  String get statementEmpty => '결제를 찾지 못했어요. 은행의 CSV, OFX, QIF, CAMT, MT940 파일을 선택하세요.';

  @override
  String get statementNothing => '이 열로는 결제를 찾지 못했어요';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 결제 $count건',
      zero: '새 결제가 없어요',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '결제 $count건은 이미 Vaelo에 있어서 건너뛰어요.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '결제 $count건을 추가했어요',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => '파일의 열';

  @override
  String statementColumn(String number) {
    return '$number번째 열';
  }

  @override
  String get statementOrder => '날짜 순서';

  @override
  String get statementDayFirst => '일, 월 순서';

  @override
  String get statementMonthFirst => '월, 일 순서';

  @override
  String get statementIncome => '수입이 따로 있는 열';

  @override
  String get statementPlus => '빼기 기호가 없는 금액';

  @override
  String get subsTitle => '구독';

  @override
  String get subsNew => '새 구독';

  @override
  String get subsEdit => '구독 편집';

  @override
  String get subsPerMonth => '월 합계';

  @override
  String get subsPerYear => '연 합계';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이용 중인 구독 $count개',
      zero: '이용 중인 구독 없음',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return '다음: $name, $day';
  }

  @override
  String get subsUpcoming => '곧 다가올 갱신';

  @override
  String get subsPaused => '일시 중지됨';

  @override
  String get subsOver => '종료됨';

  @override
  String subsInstalment(String number, String total) {
    return '$number/$total';
  }

  @override
  String get subsEmptyTitle => '아직 갱신될 구독이 없어요';

  @override
  String get subsEmptyMessage => '정기적으로 내는 것을 추가하세요. 갱신일마다 지출이 한 건씩 기록돼요.';

  @override
  String get subsFieldName => '이름';

  @override
  String get subsFieldNameHint => '예: 음악 스트리밍';

  @override
  String get subsFieldCycle => '결제 주기';

  @override
  String get subsWeekly => '매주';

  @override
  String get subsMonthly => '매월';

  @override
  String get subsQuarterly => '분기마다';

  @override
  String get subsYearly => '매년';

  @override
  String get subsPerWeekShort => '/ 주';

  @override
  String get subsPerMonthShort => '/ 월';

  @override
  String get subsPerQuarterShort => '/ 분기';

  @override
  String get subsPerYearShort => '/ 년';

  @override
  String get subsFieldStart => '첫 결제일';

  @override
  String get subsFieldStartDetail => '오늘 이전의 갱신은 기록되지 않아요';

  @override
  String get subsFieldNote => '메모';

  @override
  String get subsFieldNoteHint => '요금제, 계정, 해지 방법 등';

  @override
  String get subsReminderDay => '당일';

  @override
  String get subsPause => '일시 중지';

  @override
  String get subsResume => '다시 시작';

  @override
  String get subsPausedToast => '일시 중지했어요. 다시 시작할 때까지 갱신되지 않아요.';

  @override
  String get subsResumedToast => '다시 시작했어요';

  @override
  String get subsDeleteTitle => '이 구독을 삭제할까요?';

  @override
  String get subsDeleteMessage => '이미 기록된 결제는 내역에 남아요.';

  @override
  String subsRenews(String day) {
    return '갱신: $day';
  }

  @override
  String get subsBookedOnce => '갱신은 지출에 자동으로, 정확히 한 번만 추가돼요.';

  @override
  String get subsIncome => '정기 수입';

  @override
  String get subsIncomeNew => '새 정기 수입';

  @override
  String get subsIncomeEdit => '정기 수입 편집';

  @override
  String subsIncomeNext(String day) {
    return '다음 입금: $day';
  }

  @override
  String get subsIncomeDeleteTitle => '이 정기 수입을 삭제할까요?';

  @override
  String get calendarTitle => '캘린더';

  @override
  String get calendarMonth => '월';

  @override
  String get calendarWeek => '주';

  @override
  String get calendarDay => '일';

  @override
  String get calendarPreviousDay => '이전 날';

  @override
  String get calendarNextDay => '다음 날';

  @override
  String get calendarNewEvent => '새 일정';

  @override
  String get calendarEditEvent => '일정 편집';

  @override
  String get calendarToday => '오늘로 이동';

  @override
  String get calendarEvents => '일정';

  @override
  String get calendarFilterTasks => '할 일';

  @override
  String get calendarFilterHabits => '습관';

  @override
  String get calendarFilterGoals => '목표';

  @override
  String get calendarFilterMoney => '갱신';

  @override
  String get calendarNothing => '계획 없음';

  @override
  String get calendarNothingMessage => '자유로운 하루예요. 즐기거나 채워 보세요.';

  @override
  String get calendarUpcoming => '다가오는 일정';

  @override
  String get calendarNoUpcoming => '앞으로 60일 동안 일정이 없어요.';

  @override
  String get calendarFieldTitle => '제목';

  @override
  String get calendarFieldTitleHint => '무슨 일이 있나요?';

  @override
  String get calendarFieldAllDay => '하루 종일';

  @override
  String get calendarFieldStarts => '시작';

  @override
  String get calendarFieldEnds => '종료';

  @override
  String get calendarFieldLocation => '장소';

  @override
  String get calendarFieldLocationHint => '어디서?';

  @override
  String get calendarFieldNotes => '메모';

  @override
  String get calendarFieldNotesHint => '기억할 내용';

  @override
  String get calendarEndInvalid => '종료가 시작보다 빨라요';

  @override
  String get calendarDeleteTitle => '이 일정을 삭제할까요?';

  @override
  String get calendarDeleteMessage => '일정과 알림이 삭제돼요.';

  @override
  String get calendarGoalDue => '목표일';

  @override
  String calendarMilestoneDue(String goal) {
    return '$goal의 이정표';
  }

  @override
  String get calendarHabitDone => '완료';

  @override
  String get calendarRenewal => '구독 갱신';

  @override
  String get calendarPreviousWeek => '이전 주';

  @override
  String get calendarNextWeek => '다음 주';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개',
      zero: '계획 없음',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return '$day까지';
  }

  @override
  String calendarDeleteOne(String day) {
    return '$day만';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day 이후 모두';
  }

  @override
  String get calendarDeleteAll => '모든 날짜';

  @override
  String get calendarFieldUntil => '반복 종료일';

  @override
  String get calendarSaveTitle => '무엇을 바꿀까요?';

  @override
  String get focusTitle => '집중';

  @override
  String get focusToday => '오늘 집중한 시간';

  @override
  String focusGoalOf(String goal) {
    return '목표 $goal';
  }

  @override
  String get focusStart => '집중 시작';

  @override
  String get focusPhaseFocus => '집중';

  @override
  String get focusPhaseShortBreak => '짧은 휴식';

  @override
  String get focusPhaseLongBreak => '긴 휴식';

  @override
  String focusRoundOf(String round, String rounds) {
    return '라운드 $round / $rounds';
  }

  @override
  String get focusPause => '일시 정지';

  @override
  String get focusResume => '계속';

  @override
  String get focusFinish => '지금 끝내기';

  @override
  String get focusSkipBreak => '휴식 건너뛰기';

  @override
  String get focusFinishTitle => '이번 집중을 끝낼까요?';

  @override
  String focusFinishMessage(String minutes) {
    return '지금까지 집중한 $minutes은 기록에 남아요.';
  }

  @override
  String get focusFinishShortMessage => '1분이 지나지 않아 기록되지 않아요.';

  @override
  String get focusPausedState => '일시 정지됨';

  @override
  String get focusReturn => '타이머 열기';

  @override
  String focusEndsAt(String time) {
    return '$time에 종료';
  }

  @override
  String focusSince(String time) {
    return '$time부터';
  }

  @override
  String get focusPlanTitle => '리듬';

  @override
  String get focusPlanEdit => '리듬 조절';

  @override
  String get focusFieldLength => '집중';

  @override
  String get focusFieldShortBreak => '짧은 휴식';

  @override
  String get focusFieldLongBreak => '긴 휴식';

  @override
  String get focusFieldRounds => '긴 휴식까지 라운드 수';

  @override
  String get focusFieldGoal => '하루 목표';

  @override
  String get focusOpenEnded => '스톱워치';

  @override
  String get focusOpenEndedDetail => '끝낼 때까지 시간을 재요';

  @override
  String get focusPresets => '나만의 리듬';

  @override
  String get focusPresetName => '이 리듬을 다음 이름으로 저장…';

  @override
  String get focusAutoStart => '자동으로 이어가기';

  @override
  String get focusAutoStartDetail => 'Vaelo가 열려 있는 동안 휴식과 라운드가 누르지 않아도 이어져요';

  @override
  String get focusKeepAwake => '화면 켜 두기';

  @override
  String get focusKeepAwakeDetail => '타이머가 화면에 보이는 동안';

  @override
  String get focusTask => '집중할 일';

  @override
  String get focusTaskNone => '특별히 없음';

  @override
  String get focusTaskPick => '무엇을 할까요?';

  @override
  String get focusDoneTitle => '잘했어요';

  @override
  String focusDoneMessage(String time) {
    return '$time 동안 온전히 집중했어요.';
  }

  @override
  String get focusBreakDoneTitle => '좀 쉬었나요?';

  @override
  String get focusBreakDoneMessage => '휴식이 끝났어요. 준비되면 시작하세요.';

  @override
  String get focusStartShortBreak => '짧은 휴식 시작';

  @override
  String get focusStartLongBreak => '긴 휴식 시작';

  @override
  String get focusStartNext => '다음 라운드 시작';

  @override
  String get focusLeave => '지금은 여기까지';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => '이번 주';

  @override
  String get focusGoalLine => '목표';

  @override
  String get focusHistory => '집중 기록';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회',
      zero: '기록 없음',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => '기록 추가';

  @override
  String get focusSessionEdit => '기록 편집';

  @override
  String get focusSessionLength => '집중한 시간';

  @override
  String get focusSessionAhead => '이 기록은 미래에 끝나게 돼요';

  @override
  String get focusAverage => '활동한 날 평균';

  @override
  String get focusBestDay => '최고의 날';

  @override
  String get focusSessionFull => '끝까지 완료';

  @override
  String get focusSessionPart => '일찍 종료';

  @override
  String get focusDeleteTitle => '이 기록을 삭제할까요?';

  @override
  String get focusDeleteMessage => '이 시간과 XP가 사라져요.';

  @override
  String get focusEmptyTitle => '생각할 여유';

  @override
  String get focusEmptyMessage => '하나만 골라 타이머를 켜고 나머지는 잠시 미뤄 두세요.';

  @override
  String get focusExactTitle => '타이머가 제시간에 울리게 하기';

  @override
  String get focusExactMessage => '정확한 알람을 허용하지 않으면 종료 신호가 늦어질 수 있어요.';

  @override
  String get focusExactAllow => '허용';

  @override
  String get focusMinimize => '최소화';

  @override
  String get journalTitle => '일기';

  @override
  String get journalToday => '오늘 하루 어땠나요?';

  @override
  String get journalWrite => '오늘 일기 쓰기';

  @override
  String get journalContinue => '오늘 일기 이어 쓰기';

  @override
  String get journalSearch => '일기 검색';

  @override
  String get journalMoodQuestion => '기분이 어때요?';

  @override
  String get journalMoodRough => '힘듦';

  @override
  String get journalMoodLow => '처짐';

  @override
  String get journalMoodSteady => '보통';

  @override
  String get journalMoodGood => '좋음';

  @override
  String get journalMoodRadiant => '최고';

  @override
  String get journalHighlight => '오늘 최고의 순간';

  @override
  String get journalHighlightHint => '작은 것도 좋아요';

  @override
  String get journalRating => '전체적으로 어떤 하루였나요?';

  @override
  String journalRatingValue(String rating) {
    return '$rating / 10';
  }

  @override
  String get journalQuestions => '세 가지 질문';

  @override
  String get journalOwnQuestions => '나만의 질문';

  @override
  String get journalOwnIntro => '일기가 매일 물어봐요.';

  @override
  String get journalQuestionNew => '새 질문';

  @override
  String get journalQuestionEdit => '질문 편집';

  @override
  String get journalQuestionHint => '예: 오늘 무엇 때문에 웃었나요?';

  @override
  String get journalQuestionDrop => '그만 묻기';

  @override
  String get journalQuestionsAside => '더 이상 묻지 않는 질문';

  @override
  String get journalQuestionAgain => '다시 묻기';

  @override
  String get journalVaeloQuestions => 'Vaelo의 질문';

  @override
  String get journalVaeloQuestionsDetail => '매일 세 가지, 항상 다른 질문';

  @override
  String get journalAnswerHint => '나의 답';

  @override
  String get journalReflection => '더 떠오르는 것이 있나요?';

  @override
  String get journalReflectionHint => '자유롭게 쓰세요. 이 기기에만 남아요.';

  @override
  String get journalPromptGrateful => '오늘 감사한 일은 무엇인가요?';

  @override
  String get journalPromptLearned => '오늘 무엇을 배웠나요?';

  @override
  String get journalPromptProud => '오늘 자랑스러운 일은 무엇인가요?';

  @override
  String get journalPromptChallenge => '무엇이 어려웠고, 어떻게 해냈나요?';

  @override
  String get journalPromptEnergy => '무엇이 힘을 주고, 무엇이 힘을 뺏었나요?';

  @override
  String get journalPromptKindness => '누가 친절했나요? 누구를 도왔나요?';

  @override
  String get journalPromptDifferently => '다르게 해 보고 싶은 것은 무엇인가요?';

  @override
  String get journalPromptLookingForward => '무엇이 기대되나요?';

  @override
  String get journalPromptLetGo => '오늘 밤 내려놓을 수 있는 것은 무엇인가요?';

  @override
  String get journalEmptyTitle => '당신의 이야기가 여기서 시작돼요';

  @override
  String get journalEmptyMessage => '하루에 몇 줄, 솔직하게. 암호화되어 이 기기에만 저장돼요.';

  @override
  String get journalEntries => '기록';

  @override
  String get journalMonthEmpty => '이번 달에는 일기가 없어요.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days일 연속');
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => '이 일기를 삭제할까요?';

  @override
  String get journalNoWords => '기분만 기록';

  @override
  String get journalPrivate => '비공개. 이 기기를 절대 떠나지 않아요.';

  @override
  String get journalFuture => '아직 오지 않은 날이에요.';

  @override
  String get reviewTitle => '주간 돌아보기';

  @override
  String get reviewScore => '주간 점수';

  @override
  String reviewScoreUp(String points) {
    return '지난주보다 $points점 올랐어요';
  }

  @override
  String reviewScoreDown(String points) {
    return '지난주보다 $points점 내렸어요';
  }

  @override
  String get reviewScoreSame => '지난주와 같아요';

  @override
  String get reviewScoreNone => '아직 데이터가 부족해요. 계획하고 기록하고 집중하면 점수가 나타나요.';

  @override
  String get reviewCompleted => '완료';

  @override
  String get reviewPostponed => '미룸';

  @override
  String get reviewHabitRate => '지킨 습관';

  @override
  String get reviewFocusTime => '집중 시간';

  @override
  String get reviewCompletedTasks => '해낸 일';

  @override
  String get reviewPostponedTasks => '미뤄진 일';

  @override
  String get reviewNoCompleted => '이번 주에 끝낸 할 일이 없어요.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '외 $count개');
    return '$_temp0';
  }

  @override
  String get reviewHabits => '습관';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done / $expected';
  }

  @override
  String get reviewGoals => '움직인 목표';

  @override
  String reviewGoalChange(String before, String after) {
    return '$before → $after';
  }

  @override
  String get reviewNoGoals => '이번 주에 움직인 목표가 없어요.';

  @override
  String get reviewMoney => '돈';

  @override
  String get reviewMoneyNet => '남은 돈';

  @override
  String get reviewMood => '평균 기분';

  @override
  String get reviewNotes => '나의 메모';

  @override
  String get reviewWins => '무엇이 잘됐나요?';

  @override
  String get reviewWinsHint => '크고 작은 성취';

  @override
  String get reviewLessons => '무엇을 가져갈까요?';

  @override
  String get reviewLessonsHint => '이어 갈 것, 바꿀 것, 그만둘 것';

  @override
  String get reviewIntentions => '이번 주 다짐';

  @override
  String get reviewNextIntentions => '다음 주를 위해 정하기';

  @override
  String get reviewIntentionHint => '중요한 것 하나';

  @override
  String get reviewIntentionRemove => '다짐 삭제';

  @override
  String get reviewIntention => '다짐';

  @override
  String get reviewNoIntentions => '이번 주에 정한 것이 없어요.';

  @override
  String get achTitle => '업적';

  @override
  String achLevel(String level) {
    return '레벨 $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '레벨 $level까지 $xp XP';
  }

  @override
  String get achBadges => '배지';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked / $total';
  }

  @override
  String get achGroupTasks => '해낸 일';

  @override
  String get achGroupHabits => '습관';

  @override
  String get achGroupFocus => '집중';

  @override
  String get achGroupGoals => '목표';

  @override
  String get achGroupReflection => '돌아보기';

  @override
  String get achGroupConsistency => '꾸준함';

  @override
  String achProgress(String value, String target) {
    return '$value / $target';
  }

  @override
  String achUnlockedOn(String day) {
    return '획득: $day';
  }

  @override
  String get achLocked => '아직 얻지 못했어요';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => '색의 세계';

  @override
  String get achRewardsMessage => '레벨이 오르면 앱 전체에 쓸 새로운 색이 열려요.';

  @override
  String achRewardLocked(String level) {
    return '레벨 $level에 열림';
  }

  @override
  String get achRewardApplied => '사용 중';

  @override
  String get achHistory => 'XP 내역';

  @override
  String get achHistoryEmpty => '무언가를 끝내면 여기에 XP가 나타나요.';

  @override
  String get achXpWeek => '최근 7일간 XP';

  @override
  String get achSourceTask => '할 일 완료';

  @override
  String get achSourceHabit => '습관 지킴';

  @override
  String get achSourceFocus => '집중 완료';

  @override
  String get achSourceGoal => '목표 달성';

  @override
  String get achSourceMilestone => '이정표 도달';

  @override
  String get achSourceJournal => '일기';

  @override
  String get achSourceReview => '주간 돌아보기';

  @override
  String get achSourceAchievement => '배지 획득';

  @override
  String get achUnlockedTitle => '배지 획득';

  @override
  String achLevelUpTitle(String level) {
    return '레벨 $level';
  }

  @override
  String get achLevelUpMessage => '꾸준한 노력이 드러나고 있어요.';

  @override
  String achLevelUpReward(String name) {
    return '색의 세계에서 $name 테마를 쓸 수 있어요.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '배지 $count개 획득');
    return '$_temp0';
  }

  @override
  String get achManyMessage => '정말 바쁘게 보냈네요. 업적에서 모두 볼 수 있어요.';

  @override
  String get achContinue => '계속';

  @override
  String get achView => '모두 보기';

  @override
  String get auraDawn => '새벽';

  @override
  String get auraTide => '밀물';

  @override
  String get auraPolar => '극광';

  @override
  String get auraRosewood => '로즈우드';

  @override
  String get auraMeadow => '초원';

  @override
  String get auraTwilight => '황혼';

  @override
  String get auraSolar => '태양';

  @override
  String get badgeFirstStep => '첫걸음';

  @override
  String get badgeFirstStepInfo => '첫 할 일을 완료하기';

  @override
  String get badgeSteadyHands => '든든한 손';

  @override
  String get badgeSteadyHandsInfo => '할 일 25개 완료하기';

  @override
  String get badgeCentury => '백 번의 완료';

  @override
  String get badgeCenturyInfo => '할 일 100개 완료하기';

  @override
  String get badgeUnstoppable => '멈출 수 없어';

  @override
  String get badgeUnstoppableInfo => '할 일 500개 완료하기';

  @override
  String get badgeEyeOnTheBall => '목표에 집중';

  @override
  String get badgeEyeOnTheBallInfo => '우선순위 높은 할 일 20개 완료하기';

  @override
  String get badgeThreeInARow => '사흘 연속';

  @override
  String get badgeThreeInARowInfo => '3일 연속으로 할 일 완료하기';

  @override
  String get badgeWeekOfWins => '성취의 한 주';

  @override
  String get badgeWeekOfWinsInfo => '7일 연속으로 할 일 완료하기';

  @override
  String get badgeMonthOfWins => '성취의 한 달';

  @override
  String get badgeMonthOfWinsInfo => '30일 연속으로 할 일 완료하기';

  @override
  String get badgeSeedPlanted => '씨앗 심기';

  @override
  String get badgeSeedPlantedInfo => '처음으로 습관 체크하기';

  @override
  String get badgeWeekStreak => '리듬';

  @override
  String get badgeWeekStreakInfo => '습관 연속 기록 7 달성하기';

  @override
  String get badgeTakingRoot => '뿌리 내리기';

  @override
  String get badgeTakingRootInfo => '습관 연속 기록 21 달성하기';

  @override
  String get badgeSecondNature => '제2의 천성';

  @override
  String get badgeSecondNatureInfo => '습관 연속 기록 66 달성하기';

  @override
  String get badgeHundredCheckIns => '백 번';

  @override
  String get badgeHundredCheckInsInfo => '습관을 100번 체크하기';

  @override
  String get badgeDeepBreath => '깊은 호흡';

  @override
  String get badgeDeepBreathInfo => '첫 집중 끝내기';

  @override
  String get badgeInTheZone => '몰입';

  @override
  String get badgeInTheZoneInfo => '하루에 2시간 집중하기';

  @override
  String get badgeTenHours => '깊은 열 시간';

  @override
  String get badgeTenHoursInfo => '총 10시간 집중하기';

  @override
  String get badgeFiftyHours => '고요의 달인';

  @override
  String get badgeFiftyHoursInfo => '총 50시간 집중하기';

  @override
  String get badgeFirstMilestone => '지도 위에';

  @override
  String get badgeFirstMilestoneInfo => '첫 이정표에 도달하기';

  @override
  String get badgeSummit => '정상';

  @override
  String get badgeSummitInfo => '목표 하나 달성하기';

  @override
  String get badgeMountainRange => '산맥';

  @override
  String get badgeMountainRangeInfo => '목표 5개 달성하기';

  @override
  String get badgeDearDiary => '나의 일기장에게';

  @override
  String get badgeDearDiaryInfo => '첫 일기 쓰기';

  @override
  String get badgeHonestWeek => '솔직한 한 주';

  @override
  String get badgeHonestWeekInfo => '7일 연속으로 일기 쓰기';

  @override
  String get badgePenInHand => '펜을 들고';

  @override
  String get badgePenInHandInfo => '메모 25개 쓰기';

  @override
  String get badgeLookingBack => '뒤돌아보기';

  @override
  String get badgeLookingBackInfo => '첫 주간 돌아보기 쓰기';

  @override
  String get badgeFourSundays => '네 번의 일요일';

  @override
  String get badgeFourSundaysInfo => '주간 돌아보기 4번 쓰기';

  @override
  String get badgeLevelFive => '떠오르는 중';

  @override
  String get badgeLevelFiveInfo => '레벨 5에 도달하기';

  @override
  String get badgeLevelTen => '한낮의 태양';

  @override
  String get badgeLevelTenInfo => '레벨 10에 도달하기';

  @override
  String get badgeSaveTheDate => '날짜 찜';

  @override
  String get badgeSaveTheDateInfo => '캘린더에 첫 일정 추가하기';

  @override
  String get badgeWellPlanned => '계획의 달인';

  @override
  String get badgeWellPlannedInfo => '캘린더에 일정 25개 추가하기';

  @override
  String get badgeEveryCoin => '한 푼도 소중히';

  @override
  String get badgeEveryCoinInfo => '첫 수입이나 지출 기록하기';

  @override
  String get badgeClearView => '한눈에 보이는 돈';

  @override
  String get badgeClearViewInfo => '서로 다른 30일 동안 수입이나 지출 기록하기';

  @override
  String get badgeInThePlus => '흑자';

  @override
  String get badgeInThePlusInfo => '수입이 지출보다 많은 달 만들기';

  @override
  String get timelineTitle => '인생 타임라인';

  @override
  String get timelineTasks => '할 일';

  @override
  String get timelineHabits => '습관';

  @override
  String get timelineGoals => '목표';

  @override
  String get timelineFocus => '집중';

  @override
  String get timelineJournal => '일기';

  @override
  String get timelineNotes => '메모';

  @override
  String get timelineMoney => '돈';

  @override
  String get timelineBadges => '배지';

  @override
  String get timelineTaskDone => '할 일 완료';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '연속 기록 $days 달성');
    return '$_temp0';
  }

  @override
  String get timelineMilestone => '이정표 도달';

  @override
  String get timelineGoal => '목표 달성';

  @override
  String timelineFocused(String time) {
    return '$time 집중';
  }

  @override
  String get timelineJournalWritten => '일기 작성';

  @override
  String get timelineNoteWritten => '메모 작성';

  @override
  String get timelineEvent => '일정';

  @override
  String get timelineReview => '한 주를 돌아봤어요';

  @override
  String timelineMoneyIn(String amount) {
    return '$amount 받음';
  }

  @override
  String timelineMoneyOut(String amount) {
    return '$amount 사용';
  }

  @override
  String get timelineBadge => '배지 획득';

  @override
  String get timelineEmptyTitle => '당신의 선은 오늘 시작돼요';

  @override
  String get timelineEmptyMessage => '끝낸 할 일, 연속 기록, 메모, 이정표가 여기에 모여요.';

  @override
  String get timelineAllTime => '전체 기간';

  @override
  String get statsTitle => '통계';

  @override
  String get statsDay => '일';

  @override
  String get statsWeek => '주';

  @override
  String get statsMonth => '월';

  @override
  String get statsYear => '년';

  @override
  String statsYearTitle(String year) {
    return '나의 $year';
  }

  @override
  String get statsYearBest => '가장 좋았던 달';

  @override
  String get statsYearHabit => '가장 잘 지킨 습관';

  @override
  String get statsScore => '생산성 점수';

  @override
  String get statsScoreInfo => '점수 계산 방법';

  @override
  String get statsScoreExplain =>
      '완료한 할 일(40), 지킨 습관(30), 목표 대비 집중(20), 일기를 쓴 날(10)로 점수를 계산해요. 쓰지 않는 영역은 빼고 계산하니 점수가 낮아지지 않아요.';

  @override
  String get statsNoData => '이 기간에는 기록이 없어요';

  @override
  String get statsNoDataMessage => '할 일을 계획하거나 습관을 체크하거나 잠시 집중해 보세요.';

  @override
  String get statsGrowth => '성장 추이';

  @override
  String get statsTasks => '할 일';

  @override
  String get statsTaskRate => '완료율';

  @override
  String get statsTasksDone => '하루 완료 수';

  @override
  String get statsTasksDoneMonth => '한 달 완료 수';

  @override
  String statsDoneOf(String done, String total) {
    return '$total개 중 $done개 완료';
  }

  @override
  String get statsHabits => '습관';

  @override
  String get statsHabitRate => '달성률';

  @override
  String statsHabitDone(String done, String expected) {
    return '$expected회 중 $done회 지킴';
  }

  @override
  String get statsFocus => '집중';

  @override
  String get statsFocusPerDay => '하루 집중 시간';

  @override
  String get statsFocusPerMonth => '한 달 집중 시간';

  @override
  String get statsGoals => '목표 진행';

  @override
  String get statsMoney => '돈';

  @override
  String get statsMoneyPerDay => '하루 지출';

  @override
  String get statsMood => '기분';

  @override
  String get statsPrevious => '이전 기간';

  @override
  String get statsNext => '다음 기간';

  @override
  String statsPoints(String points) {
    return '$points점';
  }

  @override
  String statsVersusUp(String points) {
    return '이전 기간보다 +$points';
  }

  @override
  String statsVersusDown(String points) {
    return '이전 기간보다 −$points';
  }

  @override
  String get statsVersusSame => '이전 기간과 변화 없음';

  @override
  String get dashMorning => '좋은 아침이에요';

  @override
  String get dashAfternoon => '좋은 오후예요';

  @override
  String get dashEvening => '좋은 저녁이에요';

  @override
  String get dashNight => '편안한 밤이에요';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$name 님, $greeting';
  }

  @override
  String get dashDone => '오늘 완료';

  @override
  String get dashNothingPlanned => '아직 계획이 없어요';

  @override
  String get dashClear => '오늘은 모두 끝났어요';

  @override
  String get dashArcLabel => '오늘의 진행';

  @override
  String get dashAgenda => '다음 일정';

  @override
  String get dashAgendaEmpty => '하루가 비어 있어요. 가장 중요한 것을 추가하세요.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '중요한 일 $count개');
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => '곧 다가올 일정';

  @override
  String get dashOverdue => '기한 지남';

  @override
  String get dashOverdueMove => '모두 오늘로 옮기기';

  @override
  String get dashOverdueMoved => '오늘로 옮겼어요';

  @override
  String get dashHabits => '습관';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done / $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '어제 놓친 습관 $count개');
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => '작은 습관 하나로 시작하세요.';

  @override
  String get dashGoals => '목표';

  @override
  String get dashGoalsEmpty => '무엇을 이루고 싶나요?';

  @override
  String get dashFocus => '오늘의 집중';

  @override
  String get dashFocusStart => '시작';

  @override
  String get dashMoney => '이번 달 돈';

  @override
  String dashMoneySpent(String month) {
    return '$month 지출';
  }

  @override
  String dashMoneyEmpty(String month) {
    return '$month의 첫 지출을 기록해 보세요.';
  }

  @override
  String get dashMood => '기분이 어때요?';

  @override
  String get dashReviewReady => '주간 돌아보기가 준비됐어요';

  @override
  String get dashReviewReadyMessage => '한 주를 살펴보고 다음 주를 준비하세요.';

  @override
  String get dashIntentions => '이번 주 다짐';

  @override
  String get dashIntentionsEmpty => '이번 주에 중요한 것을 고르세요.';

  @override
  String get dashSpark => '오늘의 한마디';

  @override
  String get dashMemories => '지난날의 오늘';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개월 전',
      one: '1개월 전',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count년 전',
      one: '1년 전',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => '오늘 화면 꾸미기';

  @override
  String get dashCustomizeMessage => '끌어서 순서를 바꾸고, 필요 없는 것은 끄세요.';

  @override
  String get dashQuickTask => '할 일';

  @override
  String get dashQuickHabit => '습관';

  @override
  String get dashQuickGoal => '목표';

  @override
  String get dashQuickNote => '메모';

  @override
  String get dashQuickExpense => '지출';

  @override
  String get dashQuickIncome => '수입';

  @override
  String get dashQuickEvent => '일정';

  @override
  String get dashQuickFocus => '집중';

  @override
  String get dashQuickJournal => '일기';

  @override
  String get dashCreateTitle => '무엇이 떠오르나요?';

  @override
  String get shareTitle => '무엇으로 만들까요?';

  @override
  String get shareUnknown => 'Vaelo에서 이 파일을 열 수 없어요.';

  @override
  String get spark1 => '끝낸 일 하나가 시작한 일 다섯보다 나아요.';

  @override
  String get spark2 => '매일 내딛는 작은 걸음이 먼 거리가 돼요.';

  @override
  String get spark3 => '준비됐다고 느끼기 전에 시작하세요.';

  @override
  String get spark4 => '휴식은 일에서 벗어나는 것이 아니라 일의 일부예요.';

  @override
  String get spark5 => '어려운 일은 하루가 젊을 때 하세요.';

  @override
  String get spark6 => '반복하는 것이 곧 당신이 돼요.';

  @override
  String get spark7 => '하루에 행운이 들어올 자리를 조금 남겨 두세요.';

  @override
  String get spark8 => '발전은 친구를 좋아해요. 새 습관을 이미 하는 일과 짝지어 보세요.';

  @override
  String get spark9 => '분명한 계획은 평온함의 한 종류예요.';

  @override
  String get spark10 => '다 하지 않아도 돼요. 다음 한 가지만 하면 돼요.';

  @override
  String get spark11 => '관심은 가장 귀한 선물이에요. 한 가지에만 주세요.';

  @override
  String get spark12 => '어제는 교훈이지 판결이 아니에요.';

  @override
  String get spark13 => '시작하기는 쉽게, 건너뛰기는 어렵게 만드세요.';

  @override
  String get spark14 => '한 번 거절하면 더 좋은 것을 받아들일 수 있어요.';

  @override
  String get spark15 => '느린 것은 매끄럽고, 매끄러우면 도착해요.';

  @override
  String get spark16 => '평범한 날을 축하하세요. 나머지 날을 떠받치니까요.';

  @override
  String get spark17 => '2분이면 되는 일은 지금 2분 만에 끝내세요.';

  @override
  String get spark18 => '해는 조용히 떠올라요. 좋은 일도 그래요.';

  @override
  String get spark19 => '하루를 마쳤으면 그대로 보내 주세요.';

  @override
  String get spark20 => '호기심은 압박보다 당신을 더 멀리 데려가요.';

  @override
  String get spark21 => '적어 두면 마음이 놓아줄 수 있어요.';

  @override
  String get hubTitle => '공간';

  @override
  String get hubPlan => '계획하기';

  @override
  String get hubReflect => '돌아보기';

  @override
  String get hubGrow => '성장하기';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '오늘 일정 $count개',
      zero: '오늘 일정 없음',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '진행 중인 목표 $count개',
      zero: '진행 중인 목표 없음',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '메모 $count개',
      zero: '아직 메모 없음',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '이번 달 $amount 사용';
  }

  @override
  String hubFocus(String time) {
    return '오늘 $time';
  }

  @override
  String get hubFocusRunning => '타이머 진행 중';

  @override
  String get hubJournalToday => '오늘 작성함';

  @override
  String get hubJournalOpen => '오늘은 아직 비어 있음';

  @override
  String hubReview(String day) {
    return '$day 주간';
  }

  @override
  String hubAchievements(String level) {
    return '레벨 $level';
  }

  @override
  String hubTimelineSince(String date) {
    return '$date부터';
  }

  @override
  String get hubStatistics => '보고서와 성장';

  @override
  String get hubSettings => '화면, 알림, 백업';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsName => '이름';

  @override
  String get settingsNameHint => 'Vaelo가 부를 이름이에요';

  @override
  String get settingsNameNone => '설정 안 됨';

  @override
  String get settingsAppearance => '화면';

  @override
  String get settingsThemeSystem => '시스템';

  @override
  String get settingsThemeLight => '라이트';

  @override
  String get settingsThemeDark => '다크';

  @override
  String get settingsPureBlack => '완전한 검정';

  @override
  String get settingsPureBlackDetail => 'OLED 화면에서 배터리를 아껴요';

  @override
  String get settingsReducedEffects => '효과 줄이기';

  @override
  String get settingsReducedEffectsDetail => '흐림과 움직임을 줄여 오래된 휴대전화에서도 부드럽게';

  @override
  String get settingsCelebrations => '축하 메시지';

  @override
  String get settingsCelebrationsDetail => '새 레벨과 배지를 얻을 때마다 메시지를 보여줘요';

  @override
  String get settingsRegion => '언어 및 지역';

  @override
  String get settingsLanguage => '언어';

  @override
  String get settingsLanguageName => '한국어';

  @override
  String get settingsLanguageSystem => '기기와 동일';

  @override
  String get settingsCurrency => '통화';

  @override
  String get settingsCurrencyDetail => '기호만 바뀌고 금액은 그대로예요';

  @override
  String get settingsOrganize => '정리';

  @override
  String get settingsNotifications => '알림';

  @override
  String get settingsNotificationsOn => '켬';

  @override
  String get settingsNotificationsOff => '끔';

  @override
  String get settingsData => '데이터 및 백업';

  @override
  String get settingsAbout => 'Vaelo 정보';

  @override
  String get settingsMore => '더보기';

  @override
  String get settingsFirstWeekday => '한 주의 시작';

  @override
  String get settingsDayHours => '나의 하루';

  @override
  String get settingsDayHoursDetail => '오늘 화면의 호는 첫 번째 시각부터 두 번째 시각까지 채워져요.';

  @override
  String get settingsSwipeRight => '할 일을 오른쪽으로 밀기';

  @override
  String get settingsSwipeLeft => '할 일을 왼쪽으로 밀기';

  @override
  String get settingsDayStart => '하루 시작 시각';

  @override
  String get settingsDayEnd => '하루 끝 시각';

  @override
  String get settingsLock => '앱 잠금';

  @override
  String get settingsLockDetail => '지문, 얼굴 또는 휴대폰 PIN으로 열어요';

  @override
  String get settingsLockMissing => '먼저 휴대폰에 화면 잠금을 설정해 주세요.';

  @override
  String get settingsLockAfter => '잠금까지 시간';

  @override
  String get settingsHideButtons => '버튼 없는 알림';

  @override
  String get settingsHideButtonsDetail => '앱을 열지 않으면 아무것도 완료하거나 미룰 수 없어요.';

  @override
  String get settingsLockAtOnce => '바로';

  @override
  String get settingsHide => '최근 앱에서 숨기기';

  @override
  String get settingsHideDetail => '그곳에 빈 카드가 보여요. Android 12 이하에서는 화면 캡처도 막혀요.';

  @override
  String get settingsHideTitles => '알림과 위젯에서 제목 숨기기';

  @override
  String get settingsHideTitlesDetail => '무언가 있다는 것만 알리고 내용은 보여 주지 않아요.';

  @override
  String get settingsPromise => '데이터를 보호하는 방법';

  @override
  String get notifTitle => '알림';

  @override
  String get notifBlockedTitle => '알림이 꺼져 있어요';

  @override
  String get notifBlockedMessage => '지금은 Android가 Vaelo의 알림을 허용하지 않아요.';

  @override
  String get notifAllow => '허용';

  @override
  String get notifTopics => '알림 받을 항목';

  @override
  String get notifTopicTasks => '할 일';

  @override
  String get notifTopicHabits => '습관';

  @override
  String get notifTopicEvents => '일정';

  @override
  String get notifTopicSubscriptions => '구독 갱신';

  @override
  String get notifTopicFocus => '집중과 휴식';

  @override
  String get notifTopicBudgets => '거의 다 쓴 예산';

  @override
  String get notifTopicGoals => '목표와 이정표';

  @override
  String get notifSummary => '하루 요약';

  @override
  String get notifSummaryDetail => '계획된 일을 매일 이 시간에';

  @override
  String get notifSnooze => '미루는 시간';

  @override
  String get notifSnoozeDetail => '알림을 미룰 때';

  @override
  String get notifAllDay => '종일 항목 알림 시간';

  @override
  String get notifAllDayDetail => '시간이 없는 할 일과 일정, 구독 갱신';

  @override
  String get notifExact => '정확한 시간';

  @override
  String get notifExactOn => '알림이 분 단위로 정확히 울려요';

  @override
  String get notifExactOff => 'Android가 알림을 몇 분 늦출 수 있어요';

  @override
  String get notifLocal => '모든 알림은 이 기기에서 만들어져요. 인터넷으로는 아무것도 보내지 않아요.';

  @override
  String get notifJournalDetail => '아직 쓰지 않았다면 매일';

  @override
  String get notifReviewDetail => '한 주의 마지막 날';

  @override
  String get notifBackupDetail => '마지막 백업 30일 뒤';

  @override
  String get dataTitle => '데이터 및 백업';

  @override
  String get dataBackup => '백업';

  @override
  String get dataBackupCreate => '백업 만들기';

  @override
  String get dataBackupPlain => '비밀번호가 없으면 파일을 가진 누구나 읽을 수 있어요.';

  @override
  String get dataBackupSaved => '백업을 저장했어요';

  @override
  String get dataRestore => '백업 복원';

  @override
  String get dataRestoreDetail => '이 기기의 내용을 바꿔요';

  @override
  String get dataRestoreParts => '무엇을 되돌릴까요?';

  @override
  String get dataRestoreTitle => '이 백업을 복원할까요?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return '$date에 만든 백업이에요($rows). 지금 Vaelo에 있는 모든 내용이 바뀌어요.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return '$date 백업에 있는 다음 부분이 지금 내용을 대신해요: $parts. 나머지는 모두 그대로예요.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '기록 $count개');
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => '복원';

  @override
  String get dataRestored => '백업을 복원했어요';

  @override
  String get dataExport => '내보내기';

  @override
  String get dataExportDetail => '스프레드시트용 CSV 파일';

  @override
  String get dataExportTasks => '할 일';

  @override
  String get dataExportHabits => '습관 기록';

  @override
  String get dataExportMoney => '돈 기록';

  @override
  String get dataExportFocus => '집중 기록';

  @override
  String get dataExportSaved => '파일을 저장했어요';

  @override
  String get dataExportPages => 'PDF 또는 텍스트 파일';

  @override
  String get dataExportNotesPhotos => '사진은 빠져요. 메모 하나만 저장하면 사진도 함께 저장할 수 있어요.';

  @override
  String get exportFormat => '저장 형식';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => '종이에서도 모든 화면에서도 보기 좋아요';

  @override
  String get exportText => '텍스트 파일';

  @override
  String get exportTextDetail => '글자만 담겨 어디서나 열려요';

  @override
  String get exportNothing => '아직 저장할 것이 없어요.';

  @override
  String get calendarFileExport => '캘린더 내보내기';

  @override
  String get calendarFileExportDetail => '다른 캘린더 앱을 위한 일정과 남은 할 일(.ics)';

  @override
  String get calendarFileImport => '캘린더 가져오기';

  @override
  String get calendarFileImportDetail => '.ics 파일의 일정과 할 일을 추가해요';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count개를 추가할까요?');
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => '이미 Vaelo에 있는 것은 그대로예요.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개는 이미 있어서 건너뛰어요.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개는 Vaelo가 지원하지 않는 방식으로 반복돼요. 첫 날짜만 추가돼요.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count개를 추가했어요');
    return '$_temp0';
  }

  @override
  String get calendarFileNone => '이 파일에는 새로운 것이 없어요.';

  @override
  String get calendarFileError => '이 파일은 캘린더가 아니에요.';

  @override
  String get dataReset => '새로 시작';

  @override
  String get dataResetAction => '모든 데이터 삭제';

  @override
  String get dataResetDetail => '모든 할 일, 메모, 기록, 설정을 지워요';

  @override
  String get dataResetTitle => '모두 삭제할까요?';

  @override
  String get dataResetMessage => 'Vaelo의 모든 데이터가 이 기기에서 완전히 삭제돼요. 필요할 수 있다면 먼저 백업을 만드세요.';

  @override
  String get dataResetAgainTitle => '정말 삭제할까요?';

  @override
  String get dataResetAgainMessage => '마지막 단계예요. 되돌릴 수 없어요.';

  @override
  String get dataResetConfirm => '모두 삭제';

  @override
  String get dataErrorNotJson => '이 파일은 Vaelo 백업이 아니에요.';

  @override
  String get dataErrorNewer => '더 새로운 버전의 Vaelo에서 만든 백업이에요. 먼저 앱을 업데이트해 주세요.';

  @override
  String get dataErrorCorrupted => '백업이 손상되었어요. 지금 데이터는 바뀌지 않았어요.';

  @override
  String get dataErrorSave => '파일을 저장하지 못했어요.';

  @override
  String get dataErrorRead => '파일을 읽지 못했어요.';

  @override
  String get dataErrorPassword => '이 비밀번호로는 백업이 열리지 않아요.';

  @override
  String get dataErrorTooLarge => '이 파일은 Vaelo에서 열기에 너무 커요.';

  @override
  String get passwordField => '비밀번호';

  @override
  String get passwordRepeat => '비밀번호 다시 입력';

  @override
  String get passwordShow => '비밀번호 보기';

  @override
  String get passwordHide => '비밀번호 숨기기';

  @override
  String passwordShort(int count) {
    return '$count자 이상 입력해 주세요';
  }

  @override
  String get passwordDiffers => '두 비밀번호가 서로 달라요';

  @override
  String get dataBackupWithPassword => '비밀번호로 저장';

  @override
  String get dataBackupWithout => '비밀번호 없이 저장';

  @override
  String get dataBackupPasswordNote => '백업은 이 비밀번호로만 열려요. 누구도 되찾아 줄 수 없으니 안전한 곳에 보관하세요.';

  @override
  String get dataBackupNone => '아직 백업이 없어요';

  @override
  String dataBackupLast(String date) {
    return '마지막 백업: $date';
  }

  @override
  String get autoBackup => '자동 백업';

  @override
  String get autoBackupOff => '선택한 폴더에 매일 사본을 저장해요';

  @override
  String autoBackupOn(String folder) {
    return '매일 “$folder”에 저장하고 최근 며칠, 몇 주, 몇 달의 사본을 보관해요.';
  }

  @override
  String get autoBackupFailed => '마지막 사본을 저장하지 못했어요';

  @override
  String get autoBackupNow => '지금 사본 저장';

  @override
  String get autoBackupChange => '폴더 또는 비밀번호 바꾸기';

  @override
  String get autoBackupStop => '끄기';

  @override
  String get autoBackupStarted => '자동 백업이 켜졌어요';

  @override
  String get autoBackupFolderError => 'Vaelo가 이 폴더에 저장할 수 없어요. 다른 폴더를 선택해 주세요.';

  @override
  String get autoBackupToast => '자동 백업을 저장하지 못했어요. 폴더를 확인해 주세요.';

  @override
  String get autoBackupLost => '자동 백업이 멈췄어요. 다시 설정해 주세요.';

  @override
  String get dataPasswordTitle => '비밀번호가 있는 백업이에요';

  @override
  String get dataPasswordOpen => '열기';

  @override
  String dataRestoreUndoNote(int days) {
    return '$days일 동안 되돌릴 수 있어요.';
  }

  @override
  String get dataUndoRestore => '마지막 복원 되돌리기';

  @override
  String dataUndoRestoreDetail(String day) {
    return '복원한 날: $day';
  }

  @override
  String get dataUndoRestoreMessage => '복원하기 전 Vaelo에 있던 내용이 돌아와 지금 내용을 대신해요.';

  @override
  String get vaultAside => '열지 못한 데이터';

  @override
  String vaultAsideDetail(String day) {
    return '보관한 날: $day. 눌러서 다시 시도하세요.';
  }

  @override
  String get vaultAsideTitle => '이 데이터를 되돌릴까요?';

  @override
  String get vaultAsideMessage => '지금 Vaelo에 있는 모든 것이 바뀌어요.';

  @override
  String get vaultAsideFailed => '이 데이터는 아직 열 수 없어요.';

  @override
  String get dataSamples => '샘플 데이터 삭제';

  @override
  String get dataSamplesDetail => '직접 추가하거나 편집한 것은 남아요';

  @override
  String get dataSamplesTitle => '샘플 데이터를 삭제할까요?';

  @override
  String get dataSamplesMessage => '편집하지 않은 샘플은 그것으로 얻은 XP와 배지까지 모두 완전히 삭제돼요. 직접 만든 것은 남아요.';

  @override
  String get dataSamplesDone => '샘플 데이터를 삭제했어요';

  @override
  String get searchHint => '모두 검색';

  @override
  String get searchIdleTitle => '무엇을 찾고 있나요?';

  @override
  String get searchIdleMessage => '할 일, 습관, 목표, 메모, 일정, 돈, 일기를 한곳에서 찾아요.';

  @override
  String get searchNothingMessage => '다른 단어나 더 짧은 단어로 찾아보세요.';

  @override
  String get searchRecent => '최근 검색';

  @override
  String get searchForget => '지우기';

  @override
  String get widgetAllDone => '오늘 할 일을 모두 마쳤어요';

  @override
  String get widgetFree => '계획 없음';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '할 일 $count개');
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Vaelo를 열어 하루를 확인하세요';

  @override
  String get lockTitle => 'Vaelo가 잠겨 있어요';

  @override
  String get lockOpen => '잠금 해제';

  @override
  String get lockReason => 'Vaelo 잠금 해제';

  @override
  String get lockGone => '이 휴대폰에 화면 잠금이 없어서 앱 잠금을 껐어요.';

  @override
  String get trashToast => '삭제했어요';

  @override
  String get trashRestored => '되돌렸어요';

  @override
  String get trashTitle => '최근 삭제한 항목';

  @override
  String trashNote(int days) {
    return '데이터 및 백업에서 $days일 동안 되돌릴 수 있어요.';
  }

  @override
  String get trashDayTaken => '이 날짜에는 이미 기록이 있어요. 먼저 그 기록을 삭제하세요.';

  @override
  String get trashEventGone => '이 날짜가 속한 일정이 더 이상 없어요. 먼저 그 일정을 되돌리세요.';

  @override
  String get trashEmptyAction => '비우기';

  @override
  String get trashEmptyTitle => '아무것도 없어요';

  @override
  String trashEmptyMessage(int days) {
    return '삭제한 것은 완전히 사라지기 전까지 $days일 동안 여기에 있어요.';
  }

  @override
  String trashDeletedOn(String day) {
    return '삭제한 날: $day';
  }

  @override
  String get csvDate => '날짜';

  @override
  String get csvTitle => '제목';

  @override
  String get csvDone => '완료';

  @override
  String get csvDue => '마감일';

  @override
  String get csvPriority => '우선순위';

  @override
  String get csvCategory => '카테고리';

  @override
  String get csvTags => '태그';

  @override
  String get csvHabit => '습관';

  @override
  String get csvCount => '횟수';

  @override
  String get csvTarget => '목표';

  @override
  String get csvProgress => '퍼센트로 본 진행률';

  @override
  String get csvRating => '평가';

  @override
  String get csvText => '글';

  @override
  String get csvType => '종류';

  @override
  String get csvAmount => '금액';

  @override
  String get csvCurrency => '통화';

  @override
  String get csvDescription => '설명';

  @override
  String get csvStart => '시작';

  @override
  String get csvEnd => '종료';

  @override
  String get csvMinutes => '분';

  @override
  String get csvTask => '할 일';

  @override
  String get csvYes => '예';

  @override
  String get csvNo => '아니요';

  @override
  String get aboutTitle => '정보';

  @override
  String get aboutTagline => '당신의 하루를, 알맞은 빛으로.';

  @override
  String aboutVersion(String version, String build) {
    return '버전 $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo는 할 일, 습관, 목표, 메모, 돈, 집중을 하나의 차분한 공간에 모아요. 계정도 인터넷도 필요 없어요.';

  @override
  String get aboutPrivacy => '개인정보 보호';

  @override
  String get aboutLicenses => '오픈소스 라이선스';

  @override
  String get errorsTitle => '오류 목록';

  @override
  String get errorsNote =>
      '이 목록은 휴대폰에만 남아요. 앱에서 문제가 생긴 위치만 적고, 직접 쓴 내용은 담지 않아요. 문제를 알릴 때 저장해서 함께 보낼 수 있어요.';

  @override
  String get errorsEmptyTitle => '오류 없음';

  @override
  String get errorsEmptyMessage => '문제가 생기면 여기에 기록돼요.';

  @override
  String get errorsClear => '목록 지우기';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '라이선스 $count개');
    return '$_temp0';
  }

  @override
  String get aboutSource => 'MIT 라이선스로 제공되는 무료 오픈소스';

  @override
  String get creditsTitle => '만든 사람';

  @override
  String get creditsRole => '개발';

  @override
  String creditsText(String name) {
    return 'Vaelo 디자인 및 개발: $name.';
  }

  @override
  String get creditsOpen => 'GitHub 프로필 열기';

  @override
  String get creditsFailed => '링크를 열 수 있는 앱이 없어요.';

  @override
  String get privacyTitle => '개인정보 보호';

  @override
  String get privacyIntro => 'Vaelo는 당신의 삶이 당신의 것으로 남도록 만들었어요.';

  @override
  String get privacyLocalTitle => '모든 것은 여기에';

  @override
  String get privacyLocal => '데이터는 이 기기에만 저장돼요. 계정도, 서버도, 클라우드도 없어요.';

  @override
  String get privacyEncryptedTitle => '암호화된 저장';

  @override
  String get privacyEncrypted => '데이터베이스는 Android Keystore가 보호하는 무작위 키로 암호화돼요.';

  @override
  String get privacyOfflineTitle => '인터넷 권한 없음';

  @override
  String get privacyOffline => 'Vaelo는 온라인에 연결할 수 없어요. 분석도, 광고도, 추적도 없어요.';

  @override
  String get privacyRemindersTitle => '기기 안의 알림';

  @override
  String get privacyReminders =>
      '알림은 기기에서 만들어지고, Android에서 그렇게 설정하면 잠금 화면에서 내용이 가려져요. 알림과 위젯에 표시할 제목은 암호화된 데이터베이스 밖, 다른 앱이 읽을 수 없는 폴더에도 저장돼요.';

  @override
  String get privacyBackupTitle => '사본은 당신이 결정해요';

  @override
  String get privacyBackup =>
      '데이터는 백업을 만들거나, 자동 백업 폴더를 선택하거나, 무언가를 파일로 저장할 때만 Vaelo를 떠나요. 이 앱은 Android 자동 클라우드 백업이 꺼져 있어요.';

  @override
  String get welcomeTitle => 'Vaelo에 오신 것을 환영해요';

  @override
  String get welcomeMessage => '할 일, 습관, 목표, 메모, 돈, 집중. 오롯이 휴대전화 안에 있는 하나의 차분한 공간이에요.';

  @override
  String get welcomeStart => '시작하기';

  @override
  String get welcomePointOffline => '인터넷과 계정 없이 작동';

  @override
  String get welcomePointPrivate => '암호화되어 이 기기에만 저장';

  @override
  String get welcomePointTogether => '모든 것을 한눈에 연결';

  @override
  String get setupTitle => '나에게 맞게';

  @override
  String get setupName => '뭐라고 불러 드릴까요?';

  @override
  String get setupNameHint => '이름(선택)';

  @override
  String get setupTheme => '어떤 빛이 좋나요?';

  @override
  String get setupCurrency => '사용할 통화';

  @override
  String get setupContinue => '계속';

  @override
  String get readyTitle => '준비되면 시작하세요';

  @override
  String get readyMessage => '빈 페이지로 시작하거나 먼저 샘플 데이터로 둘러보세요.';

  @override
  String get readyFresh => '새로 시작';

  @override
  String get readySample => '샘플 데이터로 둘러보기';

  @override
  String get readySampleNote => '샘플 데이터는 설정의 데이터 및 백업에서 언제든지 삭제할 수 있어요.';

  @override
  String get readyRestore => '백업이 있어요';

  @override
  String get readyLoading => '하루를 준비하는 중…';

  @override
  String get sampleHabitWalk => '아침 산책';

  @override
  String get sampleHabitRead => '20쪽 읽기';

  @override
  String get sampleHabitWater => '물 마시기';

  @override
  String get sampleHabitStrength => '근력 운동';

  @override
  String get sampleHabitMeditate => '명상';

  @override
  String get sampleHabitPlan => '내일 계획하기';

  @override
  String get sampleGoalRun => '10킬로미터 달리기';

  @override
  String get sampleGoalRunInfo => '천천히 늘리기. 일주일에 가벼운 달리기 두 번, 긴 달리기 한 번.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => '포트폴리오 공개하기';

  @override
  String get sampleGoalPortfolioInfo => '자랑스러운 프로젝트 다섯 개를 담은 작은 사이트.';

  @override
  String get sampleGoalPortfolioStep1 => '프로젝트 다섯 개 고르기';

  @override
  String get sampleGoalPortfolioStep2 => '사례 소개 쓰기';

  @override
  String get sampleGoalPortfolioStep3 => '첫 페이지 디자인하기';

  @override
  String get sampleGoalPortfolioStep4 => '만들고 모바일에서 확인하기';

  @override
  String get sampleGoalPortfolioStep5 => '공개하고 공유하기';

  @override
  String get sampleGoalTrip => '일본 여행 저축';

  @override
  String get sampleGoalTripInfo => '봄에 2주. 도쿄, 교토, 그리고 바닷가.';

  @override
  String get sampleGoalPhoto => '사진 강좌 마치기';

  @override
  String get sampleGoalPhotoStep1 => '빛과 구도';

  @override
  String get sampleGoalPhotoStep2 => '거리 사진';

  @override
  String get sampleGoalPhotoStep3 => '최종 과제';

  @override
  String get sampleTaskSlides => '분기 발표 자료 마무리하기';

  @override
  String get sampleTaskSlidesInfo => '슬라이드는 열 장까지. 고객 이야기로 시작하기.';

  @override
  String get sampleTaskSlidesStep1 => '숫자 업데이트하기';

  @override
  String get sampleTaskSlidesStep2 => '차트 단순하게 만들기';

  @override
  String get sampleTaskSlidesStep3 => '소리 내어 한 번 연습하기';

  @override
  String get sampleTaskInbox => '중요한 이메일 세 통 답장하기';

  @override
  String get sampleTaskStandup => '팀 체크인';

  @override
  String get sampleTaskCase => '두 번째 사례 소개 쓰기';

  @override
  String get sampleTaskGroceries => '일주일 치 장보기';

  @override
  String get sampleTaskPlants => '화분에 물 주기';

  @override
  String get sampleTaskCall => '할머니께 전화드리기';

  @override
  String get sampleTaskDentist => '자동차 검사 예약하기';

  @override
  String get sampleTaskBill => '청구서 보내기';

  @override
  String get sampleTaskHero => '포트폴리오 첫 페이지 스케치하기';

  @override
  String get sampleTaskShoes => '새 러닝화 사기';

  @override
  String get sampleTaskHotel => '교토 호텔 비교하기';

  @override
  String get sampleTaskReport => '팀 보고서 검토하기';

  @override
  String get sampleTaskPassport => '여권 갱신하기';

  @override
  String get samplePast1 => '회의 안건 준비하기';

  @override
  String get samplePast2 => '바탕 화면 정리하기';

  @override
  String get samplePast3 => '전기 요금 내기';

  @override
  String get samplePast4 => '블로그 글 개요 짜기';

  @override
  String get samplePast5 => '부엌 조명 고치기';

  @override
  String get samplePast6 => '사진 백업하기';

  @override
  String get samplePast7 => '디자인 팀에 의견 보내기';

  @override
  String get samplePast8 => '택배 찾아오기';

  @override
  String get samplePast9 => '주말여행 계획하기';

  @override
  String get samplePast10 => '프로젝트 일정 업데이트하기';

  @override
  String get samplePast11 => '작업 공간 정리하기';

  @override
  String get samplePast12 => '새 단어 열 개 외우기';

  @override
  String get samplePast13 => '내일 점심 준비하기';

  @override
  String get samplePast14 => '릴리스 노트 쓰기';

  @override
  String get samplePast15 => '도서관 책 반납하기';

  @override
  String get samplePast16 => '10분 스트레칭하기';

  @override
  String get sampleTagDeep => '깊은 작업';

  @override
  String get sampleTagQuick => '금방';

  @override
  String get sampleTagTravel => '여행';

  @override
  String get sampleTagKitchen => '부엌';

  @override
  String get sampleNoteKyotoTitle => '교토에서 나흘';

  @override
  String get sampleNoteKyoto =>
      '일찍 출발하기\n• 여덟 시 전에 후시미 이나리\n• 둘째 날 우지에서 차 한잔\n• 오후 하루는 계획 없이 비워 두기\n사원 뒤편의 조용한 골목이 가장 좋다.';

  @override
  String get sampleNoteIdeasTitle => '포트폴리오 아이디어';

  @override
  String get sampleNoteIdeas => '결과만이 아니라 과정을 보여 주기.\n프로젝트마다 한 페이지, 왜 중요했는지 한 문장으로.';

  @override
  String get sampleNoteMarketTitle => '주말 시장';

  @override
  String get sampleNoteMarket1 => '토마토';

  @override
  String get sampleNoteMarket2 => '신선한 바질';

  @override
  String get sampleNoteMarket3 => '사워도우 빵';

  @override
  String get sampleNoteMarket4 => '올리브';

  @override
  String get sampleNotePastaTitle => '레몬 파스타';

  @override
  String get sampleNotePasta => '껍질은 먼저, 즙은 마지막에. 면수를 한 컵 남겨 두고 팬에서 마무리하기.';

  @override
  String get sampleNoteBooksTitle => '읽을 책';

  @override
  String get sampleNoteBooks1 => '바닷가가 배경인 소설';

  @override
  String get sampleNoteBooks2 => '건축에 관한 책';

  @override
  String get sampleNoteBooks3 => '기차에서 읽을 에세이';

  @override
  String get sampleNoteMeetingTitle => '팀 워크숍';

  @override
  String get sampleNoteMeeting => '결정한 것\n• 새 시작 화면을 먼저 출시하기\n• 월말 전에 다섯 명과 테스트하기';

  @override
  String get sampleNoteQuoteTitle => '기억할 만한 것';

  @override
  String get sampleNoteQuote => '명확함은 생각이 아니라 행동에서 온다.';

  @override
  String get sampleMoneySalary => '급여';

  @override
  String get sampleMoneyFreelance => '로고 디자인';

  @override
  String get sampleMoneyRent => '월세';

  @override
  String get sampleMoneyMarket => '직거래 장터';

  @override
  String get sampleMoneySupermarket => '슈퍼마켓';

  @override
  String get sampleMoneyTrain => '기차표';

  @override
  String get sampleMoneyFuel => '주유';

  @override
  String get sampleMoneyCoffee => '친구와 커피';

  @override
  String get sampleMoneyDinner => '저녁 외식';

  @override
  String get sampleMoneyLunch => '골목 식당 점심';

  @override
  String get sampleMoneyCinema => '영화관';

  @override
  String get sampleMoneyBooks => '서점';

  @override
  String get sampleMoneyPharmacy => '약국';

  @override
  String get sampleMoneyShoes => '겨울 재킷';

  @override
  String get sampleSubMusic => '음악 스트리밍';

  @override
  String get sampleSubCloud => '클라우드 저장 공간';

  @override
  String get sampleSubGym => '클라이밍장';

  @override
  String get sampleSubMagazine => '디자인 잡지';

  @override
  String get sampleAccountBank => '입출금 통장';

  @override
  String get sampleAccountCash => '현금';

  @override
  String get sampleAccountSavings => '저축';

  @override
  String get sampleEventDinner => '마야와 저녁 식사';

  @override
  String get sampleEventDinnerPlace => '작은 정원';

  @override
  String get sampleEventWorkshop => '팀 워크숍';

  @override
  String get sampleEventWorkshopPlace => '4번 방';

  @override
  String get sampleEventDentist => '치과';

  @override
  String get sampleEventTrip => '산에서 보내는 주말';

  @override
  String get sampleEventConcert => '야외 콘서트';

  @override
  String get sampleDay1 => '모두 깨기 전에 햇살 아래서 마신 커피.';

  @override
  String get sampleDay2 => '발표가 기대보다 잘됐다.';

  @override
  String get sampleDay3 => '오랜 친구와의 긴 통화.';

  @override
  String get sampleDay4 => '일주일 동안 괴롭히던 버그를 찾았다.';

  @override
  String get sampleDay5 => '새로운 요리를 했는데 성공했다.';

  @override
  String get sampleDay6 => '지금까지 중 가장 멀리 달렸다.';

  @override
  String get sampleDay7 => '화면 없이 보낸 저녁.';

  @override
  String get sampleDay8 => '잊고 있던 작은 일에 누군가 고맙다고 했다.';

  @override
  String get sampleDay9 => '아주 좋은 책의 첫 페이지.';

  @override
  String get sampleDay10 => '창문에 비, 그리고 갈 곳 없는 여유.';

  @override
  String get sampleReflection1 => '차분한 하루. 휴대전화를 다른 방에 두면 일이 더 잘된다는 걸 알았다.';

  @override
  String get sampleReflection2 => '회의가 너무 많았지만, 걸어서 집에 오는 길에 모두 제자리를 찾았다.';

  @override
  String get sampleReflection3 => '아침은 천천히 보내고 싶다. 나머지 하루를 결정하니까.';

  @override
  String get sampleAnswer1 => '오늘은 시간이 충분했다는 것.';

  @override
  String get sampleAnswer2 => '시작이 일의 대부분이다.';

  @override
  String get sampleWin1 => '산책을 꾸준히 이어 갔고 발표 자료도 끝냈다.';

  @override
  String get sampleWin2 => '사흘 저녁, 포트폴리오에 제대로 집중했다.';

  @override
  String get sampleLesson1 => '월요일에는 계획을 줄이기.';

  @override
  String get sampleLesson2 => '오전에는 집중, 오후에는 회의.';

  @override
  String get sampleIntention1 => '두 번째 사례 소개 마무리하기';

  @override
  String get sampleIntention2 => '달리기 두 번과 긴 산책 한 번';

  @override
  String get sampleIntention3 => '오프라인으로 보내는 저녁 하루';
}

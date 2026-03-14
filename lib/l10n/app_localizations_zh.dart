// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Alevi';

  @override
  String get home => '首页';

  @override
  String get planner => '计划器';

  @override
  String get coach => '教练';

  @override
  String get profile => '个人资料';

  @override
  String get login => '登录';

  @override
  String get welcomeBack => '欢迎回来';

  @override
  String get welcome => '欢迎！';

  @override
  String get createAccount => '创建账户';

  @override
  String get signUp => '注册';

  @override
  String get forgotPassword => '忘记密码？';

  @override
  String get email => '电子邮件';

  @override
  String get password => '密码';

  @override
  String get confirmPassword => '确认密码';

  @override
  String get fullName => '全名';

  @override
  String get dontHaveAccount => '没有账户？ ';

  @override
  String get alreadyHaveAccount => '已有账户？ ';

  @override
  String get rememberPassword => '记得密码？ ';

  @override
  String get backToLogin => '返回登录';

  @override
  String get sendResetLink => '发送重置链接';

  @override
  String get emailSent => '邮件已发送';

  @override
  String emailSentMessage(String email) {
    return '我们已向 $email 发送了密码重置链接';
  }

  @override
  String get enterEmailReset => '输入您的电子邮件地址，我们将向您发送密码重置链接。';

  @override
  String get passwordsDoNotMatch => '密码不匹配';

  @override
  String get loginToAccessProfile => '登录以访问您的个人资料并管理您的账户';

  @override
  String get createAccountAction => '创建账户';

  @override
  String get newTask => '新任务';

  @override
  String get taskTitle => '任务标题';

  @override
  String get taskTitleRequired => '任务标题 *';

  @override
  String get whatNeedsToBeDone => '需要做什么？';

  @override
  String get description => '描述';

  @override
  String get addDetails => '添加详细信息...';

  @override
  String get timeEstimate => '时间估算（分钟）';

  @override
  String get timeEstimateExample => '例如：30、60、120';

  @override
  String get priority => '优先级';

  @override
  String get quickOptions => '快速选项';

  @override
  String get setDueDate => '设置截止日期';

  @override
  String get today => '今天';

  @override
  String get setReminder => '设置提醒';

  @override
  String get none => '无';

  @override
  String get createTask => '创建任务';

  @override
  String get focusMode => '专注模式';

  @override
  String get smartPlan => '智能计划';

  @override
  String get quickActions => '快速操作';

  @override
  String get yourTasks => '进行中';

  @override
  String get completed => '已完成';

  @override
  String get totalTasks => '总任务数';

  @override
  String get tasksStory => '任务故事';

  @override
  String get viewCompletedTasks => '查看已完成的任务';

  @override
  String get settings => '设置';

  @override
  String get managePreferences => '管理偏好设置';

  @override
  String get settingsComingSoon => '设置即将推出！';

  @override
  String get languages => '语言';

  @override
  String get notifications => '通知';

  @override
  String get manageNotifications => '管理通知偏好设置';

  @override
  String get logout => '退出登录';

  @override
  String get signOut => '退出您的账户';

  @override
  String get logoutConfirm => '您确定要退出登录吗？';

  @override
  String get cancel => '取消';

  @override
  String get pleaseLoginToAccessCoach => '请登录以访问教练';

  @override
  String get loginToChatWithCoach => '登录以与您的AI教练聊天';

  @override
  String get loginToSendMessages => '登录以发送消息';

  @override
  String get pleaseLoginToAccessPlanner => '请登录以访问计划器';

  @override
  String get loginToViewSchedule => '登录以查看和优化您的日程安排';

  @override
  String get loginRequired => '需要登录';

  @override
  String get focusIntention => '专注意图';

  @override
  String get setIntention => '设置意图';

  @override
  String get whatDoYouWantToAchieve => '您想在这25分钟内实现什么？';

  @override
  String get examples => '示例';

  @override
  String get exampleIntention1 => '完成引言写作';

  @override
  String get exampleIntention2 => '复习3章';

  @override
  String get exampleIntention3 => '完成设计模型';

  @override
  String get startFocus => '开始专注';

  @override
  String get focusReflection => '专注反思';

  @override
  String get reflection => '反思';

  @override
  String get takeMomentToReflect => '花点时间反思您的专注会话';

  @override
  String get yourIntention => '您的意图';

  @override
  String get howDidItGo => '进行得如何？';

  @override
  String get reflectionQuestion => '您是否实现了您的意图，还是有阻碍？分享您的想法和反思。';

  @override
  String get shareYourThoughts => '分享您的想法...';

  @override
  String get skip => '跳过';

  @override
  String get complete => '完成';

  @override
  String get timeAboutToExpire => '⏰ 您的时间即将到期！还剩10秒...';

  @override
  String get focusFor25Minutes => '专注25分钟，然后休息5分钟';

  @override
  String focusFor(int minutes) {
    return '专注$minutes分钟';
  }

  @override
  String get welcomeToAlevi => '欢迎使用 Alevi';

  @override
  String get welcomeDescription => '您的个人生产力伙伴，帮助您保持专注、有条理并实现目标。';

  @override
  String get focusAchieve => '专注与成就';

  @override
  String get focusAchieveDescription => '使用我们的专注计时器消除干扰，以深度专注完成最重要的任务。';

  @override
  String get planYourSuccess => '规划您的成功';

  @override
  String get planYourSuccessDescription => '组织您的任务，安排您的一天，并获得AI驱动的见解以最大化您的生产力。';

  @override
  String get getStarted => '开始';

  @override
  String get next => '下一步';

  @override
  String get completeSomeTasks => '完成一些任务以在此处查看';

  @override
  String get stopGuessing => '停止猜测\n下一步该做什么';

  @override
  String get letAiPlanYourDay => '让AI在几秒钟内规划您的一天';

  @override
  String get whatYoullGet => '您将获得什么';

  @override
  String get aiPlanning => 'AI规划';

  @override
  String get aiPlanningDescription => '您的日程在几秒钟内规划完成';

  @override
  String get clearPriorities => '明确的优先级';

  @override
  String get clearPrioritiesDescription => '确切知道下一步该做什么';

  @override
  String get lessStress => '减少压力';

  @override
  String get lessStressDescription => '更多进步，更少倦怠';

  @override
  String get trackProgress => '跟踪进度';

  @override
  String get trackProgressDescription => '每周看到您的专注度提升';

  @override
  String get endWithClarity => '以清晰结束';

  @override
  String get endWithClarityDescription => '一天结束时不再有内疚感';

  @override
  String get seeItInAction => '查看实际效果';

  @override
  String get chooseYourPlan => '选择您的计划';

  @override
  String get monthly => '月度';

  @override
  String get annual => '年度';

  @override
  String get save50 => '节省50%';

  @override
  String get sevenDayFreeTrial => '7天免费试用';

  @override
  String get cancelAnytime => '随时取消 • 无承诺';

  @override
  String get user => '用户';

  @override
  String get focusTime => '专注时间';

  @override
  String get focusImprovement => '专注度提升';

  @override
  String get completeProjectProposal => '完成项目提案';

  @override
  String get basedOnSchedule => '根据您的日程安排，在接下来的25分钟内专注于\"完成项目提案\"。这是您最高优先级的任务。';

  @override
  String get noPlannedTasksYet => '还没有计划的任务。前往计划器来组织您的一天！';

  @override
  String get morning => '早晨';

  @override
  String get afternoon => '下午';

  @override
  String get evening => '晚上';

  @override
  String get dropTaskHere => '将任务拖放到此处';

  @override
  String get dragTasksHere => '将任务拖到此处';

  @override
  String get unplannedTasks => '未计划的任务';

  @override
  String get min => '分钟';

  @override
  String get aiInsight => 'AI洞察';

  @override
  String get aiInsightMessage => '您最高效的时间是下午1-3点。我已经在这个时间段为您安排了深度工作会话。';

  @override
  String get timeEstimateOptional => '可选 - 例如：30、60、120';

  @override
  String get pleaseLoginToAddTasks => '请登录以添加任务并访问所有功能。';

  @override
  String get signInToSeeYourTasks => '登录以查看您的任务和进度。';

  @override
  String get loginToCreateTask => '登录以创建任务';

  @override
  String get whatYouGetAfterLogin => '登录后您将获得：任务、计划器、进度跟踪等。';

  @override
  String get askMeAnything => '问我任何问题...';

  @override
  String get relaxFor5Minutes => '放松5分钟，然后继续工作';

  @override
  String get selectDuration => 'Select duration';

  @override
  String youHaveUnplannedTasks(int count, String plural) {
    return '您有$count个未计划的任务$plural';
  }

  @override
  String get aleviCanHelpPlan => 'Alevi可以帮助您规划您的一天 — 或者您可以手动完成。';

  @override
  String get aiPlanMyDay => 'AI规划我的一天';

  @override
  String get planManually => '手动规划';

  @override
  String plannedTasksSuccessfully(int count) {
    return '成功规划了$count个任务！';
  }

  @override
  String failedToPlanTasks(String error) {
    return '规划任务失败：$error';
  }

  @override
  String get dragTasksToTimeBlocks => '将任务拖到时间块以手动规划';

  @override
  String get aiSmartPlanner => 'AI智能规划器';

  @override
  String get yourDay => '您的一天';

  @override
  String get optimize => '优化';

  @override
  String get aiCoachGreeting => '你好！我是您的AI生产力教练。今天我可以如何帮助您实现目标？';

  @override
  String get feelingOverwhelmed => '我对我的任务感到不知所措';

  @override
  String get aiCoachResponse => '我理解。让我们一起分解问题。今天您需要完成的最重要的任务是什么？';

  @override
  String get aiCoachGenericResponse => '这是一个很好的问题！让我帮您解决...';

  @override
  String get stayFocused => '保持专注';

  @override
  String get takeABreak => '休息一下';

  @override
  String get priorityLow => '低';

  @override
  String get priorityMedium => '中';

  @override
  String get priorityHigh => '高';

  @override
  String get statusTodo => '待办';

  @override
  String get statusPlanned => '已计划';

  @override
  String get statusInProgress => '进行中';

  @override
  String get statusCompleted => '已完成';

  @override
  String get statusPartial => '部分';

  @override
  String get todaysProgress => '今日进度';

  @override
  String tasksCompleted(int completed, int total) {
    return '已完成 $completed/$total 个任务';
  }

  @override
  String get aiConversation => 'AI对话';

  @override
  String get whatShouldIDoNow => '我现在应该做什么？';

  @override
  String get afterBreakMessage => '之后，休息5分钟，然后处理\"查看邮件\" - 这很快，会给您动力。';

  @override
  String get intentionHint => '例如：完成引言写作，复习3章，完成设计模型...';

  @override
  String get exampleIntentionText => '完成引言写作\n复习3章\n完成设计模型';

  @override
  String get focus => '专注';

  @override
  String get breakMode => '休息';

  @override
  String get aiCoach => 'AI教练';

  @override
  String get online => '在线';

  @override
  String get forgotPasswordTitle => '忘记密码';

  @override
  String get noCompletedTasksYet => '还没有完成的任务';

  @override
  String get noDate => '无日期';

  @override
  String get yesterday => '昨天';

  @override
  String get weeklyReport => '周报';

  @override
  String get tasksDone => '已完成';

  @override
  String get progress => '进度';

  @override
  String get whatsNext => '接下来是什么？';

  @override
  String get next25Min => '接下来25分钟';

  @override
  String get afterBreak => '休息后';

  @override
  String get high => '高';

  @override
  String get medium => '中';

  @override
  String get low => '低';

  @override
  String get minimumEstimationRequired => '最小估算为10分钟';

  @override
  String get estimateRequired => '需要估算';

  @override
  String get estimateRequiredMessage => '在开始此任务之前，您需要估算它';

  @override
  String get selectEstimate => '选择估算';

  @override
  String get customEstimate => '自定义';

  @override
  String get minutes => '分钟';

  @override
  String get hours => '小时';

  @override
  String get setEstimate => '设置估算';

  @override
  String get dayRange => '日期范围';

  @override
  String get setYourDayRange => '设置您的日期范围';

  @override
  String get dayRangeDescription => '配置您的工作日开始和结束时间，以及您的每日估算';

  @override
  String get dayStartTime => '日开始时间';

  @override
  String get dayEndTime => '日结束时间';

  @override
  String get dailyEstimate => '每日估算';

  @override
  String get dailyEstimateDescription => '您估计每天工作多少分钟？';

  @override
  String get editDayRange => '编辑日期范围';

  @override
  String get saveDayRange => '保存日期范围';

  @override
  String get dayRangeSaved => '日期范围已成功保存';

  @override
  String dayRangeSavedWithTasksMoved(int count) {
    return '日期范围已保存。$count 个任务因超出新的活跃时间范围已移至次日。';
  }

  @override
  String get dayRangeNotSet => '未设置';

  @override
  String get activeHoursCardTitle => '想让Alevi更好地了解您的一天吗？';

  @override
  String get activeHoursCardMessage => '设置您的活跃时间（需要10秒）。';

  @override
  String get setActiveHours => '设置活跃时间';

  @override
  String get notNow => '稍后';

  @override
  String get pleaseSelectDateAndTime => '请同时选择日期和时间';

  @override
  String get reminderMustBeInFuture => '提醒必须设置为未来的日期和时间';

  @override
  String get tomorrow => '明天';

  @override
  String get reminderEnabled => '提醒已启用';

  @override
  String get noReminder => '无提醒';

  @override
  String get selectDate => '选择日期';

  @override
  String get selectTime => '选择时间';

  @override
  String get selectADateRange => '选择日期范围';

  @override
  String selected(String start, String end) {
    return '已选择: $start → $end';
  }

  @override
  String get planSelectedDays => '计划选定的日期';

  @override
  String get previewPlan => '预览计划';

  @override
  String get applyPlan => '应用计划';

  @override
  String get clearSelection => '清除选择';

  @override
  String overbookedBy(String time) {
    return '超额预定 $time';
  }

  @override
  String get moveLeftoversToNextDay => '将剩余任务移到第二天？';

  @override
  String days(int count) {
    return '$count 天';
  }

  @override
  String get appTagline => '您的AI生产力伴侣';

  @override
  String get signInToContinue => '登录以继续您的旅程';

  @override
  String get continueWithGoogle => '使用Google继续';

  @override
  String get secureAuthentication => '安全认证';

  @override
  String get termsAndPrivacy => '继续即表示您同意Alevi的服务条款和隐私政策。';

  @override
  String get unfinishedTasks => 'Unfinished Tasks';

  @override
  String get unfinishedTasksFromPreviousDays =>
      'You have tasks from previous days that weren\'t completed. Choose an action for each task.';

  @override
  String get done => 'Done';

  @override
  String get restart => 'Restart';

  @override
  String get addToTodaysPlan => 'Add to today\'s plan';

  @override
  String get markComplete => 'Mark complete';

  @override
  String failedToCreateNewPlan(String error) {
    return '创建新计划失败: $error';
  }

  @override
  String failedToCreatePlan(String error) {
    return '创建计划失败: $error';
  }

  @override
  String get noTasksToPlan => '没有要计划的任务';

  @override
  String get createTasksFirstMessage => '请先创建一些任务，然后AI可以帮助您计划您的一天';

  @override
  String get unscheduledTasks => '未安排的任务';

  @override
  String get tapToExpand => '点击展开';

  @override
  String get noEstimate => '无估算';

  @override
  String get schedule => '安排';

  @override
  String get addTask => '+ 添加任务';

  @override
  String get failedToSaveDayRange => '保存日期范围失败';

  @override
  String get editManually => '手动编辑';

  @override
  String get tryAnother => '尝试另一个';

  @override
  String get notPlanned => '未计划';

  @override
  String get unplanned => '未计划';

  @override
  String get youCanNowFocus => '现在您可以专注于重要的事情';

  @override
  String tasksAcrossDays(int count, int days, String plural) {
    return '$count 个任务，跨越 $days 天$plural';
  }
}

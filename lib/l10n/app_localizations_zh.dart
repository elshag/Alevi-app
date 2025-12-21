// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'MindPilot';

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
  String get whatNeedsToBeDone => '需要做什么？';

  @override
  String get description => '描述';

  @override
  String get addDetails => '添加详细信息...';

  @override
  String get timeEstimate => '时间估算（分钟） *';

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
  String get yourTasks => '您的任务';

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
  String get welcomeToMindPilot => '欢迎使用 MindPilot';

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
}

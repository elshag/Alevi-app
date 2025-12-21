// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'MindPilot';

  @override
  String get home => 'Home';

  @override
  String get planner => 'Planner';

  @override
  String get coach => 'Coach';

  @override
  String get profile => 'Profile';

  @override
  String get login => 'Login';

  @override
  String get welcomeBack => 'Welcome Back';

  @override
  String get welcome => 'Welcome!';

  @override
  String get createAccount => 'Create Account';

  @override
  String get signUp => 'Sign Up';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get fullName => 'Full Name';

  @override
  String get dontHaveAccount => 'Don\'t have an account? ';

  @override
  String get alreadyHaveAccount => 'Already have an account? ';

  @override
  String get rememberPassword => 'Remember your password? ';

  @override
  String get backToLogin => 'Back to Login';

  @override
  String get sendResetLink => 'Send Reset Link';

  @override
  String get emailSent => 'Email Sent';

  @override
  String emailSentMessage(String email) {
    return 'We\'ve sent a password reset link to $email';
  }

  @override
  String get enterEmailReset =>
      'Enter your email address and we\'ll send you a link to reset your password.';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get loginToAccessProfile =>
      'Login to access your profile and manage your account';

  @override
  String get createAccountAction => 'Create Account';

  @override
  String get newTask => 'New Task';

  @override
  String get taskTitle => 'Task Title';

  @override
  String get whatNeedsToBeDone => 'What needs to be done?';

  @override
  String get description => 'Description';

  @override
  String get addDetails => 'Add details...';

  @override
  String get timeEstimate => 'Time Estimate (minutes) *';

  @override
  String get timeEstimateExample => 'e.g. 30, 60, 120';

  @override
  String get priority => 'Priority';

  @override
  String get quickOptions => 'Quick Options';

  @override
  String get setDueDate => 'Set Due Date';

  @override
  String get today => 'Today';

  @override
  String get setReminder => 'Set Reminder';

  @override
  String get none => 'None';

  @override
  String get createTask => 'Create Task';

  @override
  String get focusMode => 'Focus Mode';

  @override
  String get smartPlan => 'Smart Plan';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get yourTasks => 'Your Tasks';

  @override
  String get completed => 'Completed';

  @override
  String get totalTasks => 'Total Tasks';

  @override
  String get tasksStory => 'Tasks Story';

  @override
  String get viewCompletedTasks => 'View your completed tasks';

  @override
  String get settings => 'Settings';

  @override
  String get managePreferences => 'Manage your preferences';

  @override
  String get settingsComingSoon => 'Settings coming soon!';

  @override
  String get logout => 'Logout';

  @override
  String get signOut => 'Sign out of your account';

  @override
  String get logoutConfirm => 'Are you sure you want to logout?';

  @override
  String get cancel => 'Cancel';

  @override
  String get pleaseLoginToAccessCoach => 'Please login to access Coach';

  @override
  String get loginToChatWithCoach => 'Login to chat with your AI coach';

  @override
  String get loginToSendMessages => 'Login to send messages';

  @override
  String get pleaseLoginToAccessPlanner => 'Please login to access Planner';

  @override
  String get loginToViewSchedule => 'Login to view and optimize your schedule';

  @override
  String get loginRequired => 'Login Required';

  @override
  String get focusIntention => 'Focus Intention';

  @override
  String get setIntention => 'Set Intention';

  @override
  String get whatDoYouWantToAchieve =>
      'What do you want to achieve in these 25 minutes?';

  @override
  String get examples => 'Examples';

  @override
  String get exampleIntention1 => 'Finish writing the introduction';

  @override
  String get exampleIntention2 => 'Review 3 chapters';

  @override
  String get exampleIntention3 => 'Complete the design mockup';

  @override
  String get startFocus => 'Start Focus';

  @override
  String get focusReflection => 'Focus Reflection';

  @override
  String get reflection => 'Reflection';

  @override
  String get takeMomentToReflect =>
      'Take a moment to reflect on your focus session';

  @override
  String get yourIntention => 'Your Intention';

  @override
  String get howDidItGo => 'How did it go?';

  @override
  String get reflectionQuestion =>
      'Did you achieve your intention, or was there something that got in the way? Share your thoughts and reflections.';

  @override
  String get shareYourThoughts => 'Share your thoughts...';

  @override
  String get skip => 'Skip';

  @override
  String get complete => 'Complete';

  @override
  String get timeAboutToExpire =>
      '⏰ Your time is about to expire! 10 seconds remaining...';

  @override
  String get focusFor25Minutes =>
      'Focus for 25 minutes, then take a 5-minute break';

  @override
  String get welcomeToMindPilot => 'Welcome to MindPilot';

  @override
  String get welcomeDescription =>
      'Your personal productivity companion that helps you stay focused, organized, and achieve your goals.';

  @override
  String get focusAchieve => 'Focus & Achieve';

  @override
  String get focusAchieveDescription =>
      'Use our focus timer to eliminate distractions and complete your most important tasks with deep concentration.';

  @override
  String get planYourSuccess => 'Plan Your Success';

  @override
  String get planYourSuccessDescription =>
      'Organize your tasks, schedule your day, and get AI-powered insights to maximize your productivity.';

  @override
  String get getStarted => 'Get Started';

  @override
  String get next => 'Next';

  @override
  String get completeSomeTasks => 'Complete some tasks to see them here';

  @override
  String get stopGuessing => 'Stop guessing\nwhat to do next';

  @override
  String get letAiPlanYourDay => 'Let AI plan your day in seconds';

  @override
  String get whatYoullGet => 'What you\'ll get';

  @override
  String get aiPlanning => 'AI Planning';

  @override
  String get aiPlanningDescription => 'Your day planned in seconds';

  @override
  String get clearPriorities => 'Clear Priorities';

  @override
  String get clearPrioritiesDescription => 'Know exactly what to do next';

  @override
  String get lessStress => 'Less Stress';

  @override
  String get lessStressDescription => 'More progress, less burnout';

  @override
  String get trackProgress => 'Track Progress';

  @override
  String get trackProgressDescription => 'See your focus improve weekly';

  @override
  String get endWithClarity => 'End with Clarity';

  @override
  String get endWithClarityDescription => 'No more guilt at day\'s end';

  @override
  String get seeItInAction => 'See it in action';

  @override
  String get chooseYourPlan => 'Choose your plan';

  @override
  String get monthly => 'Monthly';

  @override
  String get annual => 'Annual';

  @override
  String get save50 => 'Save 50%';

  @override
  String get sevenDayFreeTrial => '7-day free trial';

  @override
  String get cancelAnytime => 'Cancel anytime • No commitment';

  @override
  String get user => 'User';

  @override
  String get focusTime => 'Focus Time';

  @override
  String get focusImprovement => 'Focus improvement';

  @override
  String get completeProjectProposal => 'Complete project proposal';

  @override
  String get basedOnSchedule =>
      'Based on your schedule, focus on \"Complete project proposal\" for the next 25 minutes. It\'s your highest priority task.';
}

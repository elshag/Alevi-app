// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Alevi';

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
  String get taskTitleRequired => 'Task Title *';

  @override
  String get whatNeedsToBeDone => 'What needs to be done?';

  @override
  String get description => 'Description';

  @override
  String get addDetails => 'Add details...';

  @override
  String get timeEstimate => 'Time Estimate (minutes)';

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
  String get yourTasks => 'Ongoing';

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
  String get languages => 'Languages';

  @override
  String get notifications => 'Notifications';

  @override
  String get manageNotifications => 'Manage your notification preferences';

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
  String focusFor(int minutes) {
    return 'Focus for $minutes minutes';
  }

  @override
  String get welcomeToAlevi => 'Welcome to Alevi';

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

  @override
  String get noPlannedTasksYet =>
      'No planned tasks yet. Go to Planner to organize your day!';

  @override
  String get morning => 'Morning';

  @override
  String get afternoon => 'Afternoon';

  @override
  String get evening => 'Evening';

  @override
  String get dropTaskHere => 'Drop task here';

  @override
  String get dragTasksHere => 'Drag tasks here';

  @override
  String get unplannedTasks => 'Unplanned Tasks';

  @override
  String get min => 'min';

  @override
  String get aiInsight => 'AI Insight';

  @override
  String get aiInsightMessage =>
      'Your most productive hours are between 1-3 PM. I\'ve scheduled your deep work session during this time.';

  @override
  String get timeEstimateOptional => 'Optional - e.g. 30, 60, 120';

  @override
  String get pleaseLoginToAddTasks =>
      'Please login to add tasks and access all features.';

  @override
  String get signInToSeeYourTasks =>
      'Sign in to see your tasks and track your progress.';

  @override
  String get loginToCreateTask => 'Sign in to create tasks';

  @override
  String get whatYouGetAfterLogin =>
      'After signing in you\'ll get: your tasks, planner, progress tracking, and more.';

  @override
  String get askMeAnything => 'Ask me anything...';

  @override
  String get relaxFor5Minutes => 'Relax for 5 minutes, then get back to work';

  @override
  String get selectDuration => 'Select duration';

  @override
  String youHaveUnplannedTasks(int count, String plural) {
    return 'You have $count unplanned task$plural';
  }

  @override
  String get aleviCanHelpPlan =>
      'Alevi can help you plan your day — or you can do it manually.';

  @override
  String get aiPlanMyDay => 'AI Plan My Day';

  @override
  String get planManually => 'Plan Manually';

  @override
  String plannedTasksSuccessfully(int count) {
    return 'Planned $count task(s) successfully!';
  }

  @override
  String failedToPlanTasks(String error) {
    return 'Failed to plan tasks: $error';
  }

  @override
  String get dragTasksToTimeBlocks =>
      'Drag tasks to time blocks to plan manually';

  @override
  String get aiSmartPlanner => 'AI Smart Planner';

  @override
  String get yourDay => 'Your Day';

  @override
  String get optimize => 'Optimize';

  @override
  String get aiCoachGreeting =>
      'Hi! I\'m your AI productivity coach. How can I help you achieve your goals today?';

  @override
  String get feelingOverwhelmed => 'I\'m feeling overwhelmed with my tasks';

  @override
  String get aiCoachResponse =>
      'I understand. Let\'s break things down together. What\'s the most important task you need to complete today?';

  @override
  String get aiCoachGenericResponse =>
      'That\'s a great question! Let me help you with that...';

  @override
  String get stayFocused => 'Stay Focused';

  @override
  String get takeABreak => 'Take a Break';

  @override
  String get priorityLow => 'Low';

  @override
  String get priorityMedium => 'Medium';

  @override
  String get priorityHigh => 'High';

  @override
  String get statusTodo => 'To Do';

  @override
  String get statusPlanned => 'Planned';

  @override
  String get statusInProgress => 'In Progress';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusPartial => 'Partial';

  @override
  String get todaysProgress => 'Today\'s Progress';

  @override
  String tasksCompleted(int completed, int total) {
    return '$completed of $total tasks completed';
  }

  @override
  String get aiConversation => 'AI Conversation';

  @override
  String get whatShouldIDoNow => 'What should I do now?';

  @override
  String get afterBreakMessage =>
      'After that, take a 5-minute break, then tackle \"Review emails\" - it\'s quick and will give you momentum.';

  @override
  String get intentionHint =>
      'e.g., Finish writing the introduction, Review 3 chapters, Complete the design mockup...';

  @override
  String get exampleIntentionText =>
      'Finish writing the introduction\nReview 3 chapters\nComplete the design mockup';

  @override
  String get focus => 'Focus';

  @override
  String get breakMode => 'Break';

  @override
  String get aiCoach => 'AI Coach';

  @override
  String get online => 'Online';

  @override
  String get forgotPasswordTitle => 'Forgot Password';

  @override
  String get noCompletedTasksYet => 'No Completed Tasks Yet';

  @override
  String get noDate => 'No date';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get weeklyReport => 'Weekly Report';

  @override
  String get tasksDone => 'Finished';

  @override
  String get progress => 'Progress';

  @override
  String get whatsNext => 'What\'s Next?';

  @override
  String get next25Min => 'Next 25 min';

  @override
  String get afterBreak => 'After break';

  @override
  String get high => 'High';

  @override
  String get medium => 'Medium';

  @override
  String get low => 'Low';

  @override
  String get minimumEstimationRequired => 'Minimum estimation is 10 minutes';

  @override
  String get estimateRequired => 'Estimate Required';

  @override
  String get estimateRequiredMessage =>
      'You need to estimate this task before starting it';

  @override
  String get selectEstimate => 'Select Estimate';

  @override
  String get customEstimate => 'Custom';

  @override
  String get minutes => 'minutes';

  @override
  String get hours => 'hours';

  @override
  String get setEstimate => 'Set Estimate';

  @override
  String get dayRange => 'Day Range';

  @override
  String get setYourDayRange => 'Set Your Day Range';

  @override
  String get dayRangeDescription =>
      'Configure when your working day starts and ends, and your daily estimate';

  @override
  String get dayStartTime => 'Day Start Time';

  @override
  String get dayEndTime => 'Day End Time';

  @override
  String get dailyEstimate => 'Daily Estimate';

  @override
  String get dailyEstimateDescription =>
      'How many minutes do you estimate working per day?';

  @override
  String get editDayRange => 'Edit Day Range';

  @override
  String get saveDayRange => 'Save Day Range';

  @override
  String get dayRangeSaved => 'Day range saved successfully';

  @override
  String dayRangeSavedWithTasksMoved(int count) {
    return 'Day range saved. $count task(s) were moved to the next day because they were outside your new active hours.';
  }

  @override
  String get dayRangeNotSet => 'Not set';

  @override
  String get activeHoursCardTitle =>
      'Want Alevi to understand your day better?';

  @override
  String get activeHoursCardMessage =>
      'Set your active hours (takes 10 seconds).';

  @override
  String get setActiveHours => 'Set active hours';

  @override
  String get notNow => 'Not now';

  @override
  String get pleaseSelectDateAndTime => 'Please select both date and time';

  @override
  String get reminderMustBeInFuture =>
      'Reminder must be set for a future date and time';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String get reminderEnabled => 'Reminder Enabled';

  @override
  String get noReminder => 'No Reminder';

  @override
  String get selectDate => 'Select Date';

  @override
  String get selectTime => 'Select Time';

  @override
  String get selectADateRange => 'Select a date range';

  @override
  String selected(String start, String end) {
    return 'Selected: $start → $end';
  }

  @override
  String get planSelectedDays => 'Plan selected days';

  @override
  String get previewPlan => 'Preview plan';

  @override
  String get applyPlan => 'Apply plan';

  @override
  String get clearSelection => 'Clear selection';

  @override
  String overbookedBy(String time) {
    return 'Overbooked by $time';
  }

  @override
  String get moveLeftoversToNextDay => 'Move leftovers to next day?';

  @override
  String days(int count) {
    return '$count days';
  }

  @override
  String get appTagline => 'Your AI productivity companion';

  @override
  String get signInToContinue => 'Sign in to continue your journey';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get secureAuthentication => 'Secure authentication';

  @override
  String get termsAndPrivacy =>
      'By continuing, you agree to Alevi\'s Terms of Service and Privacy Policy.';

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
    return 'Failed to create new plan: $error';
  }

  @override
  String failedToCreatePlan(String error) {
    return 'Failed to create plan: $error';
  }

  @override
  String get noTasksToPlan => 'No tasks to plan';

  @override
  String get createTasksFirstMessage =>
      'Create some tasks first, then AI can help you plan your day';

  @override
  String get unscheduledTasks => 'Unscheduled Tasks';

  @override
  String get tapToExpand => 'Tap to expand';

  @override
  String get noEstimate => 'No estimate';

  @override
  String get schedule => 'Schedule';

  @override
  String get addTask => '+ Add task';

  @override
  String get failedToSaveDayRange => 'Failed to save day range';

  @override
  String get editManually => 'Edit manually';

  @override
  String get tryAnother => 'Try another';

  @override
  String get notPlanned => 'Not planned';

  @override
  String get unplanned => 'Unplanned';

  @override
  String get youCanNowFocus => 'You can now focus on what matters';

  @override
  String tasksAcrossDays(int count, int days, String plural) {
    return '$count tasks across $days day$plural';
  }
}

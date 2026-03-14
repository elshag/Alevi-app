import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_hy.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('hy'),
    Locale('ja'),
    Locale('ru'),
    Locale('zh'),
  ];

  /// Application title
  ///
  /// In en, this message translates to:
  /// **'Alevi'**
  String get appTitle;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @planner.
  ///
  /// In en, this message translates to:
  /// **'Planner'**
  String get planner;

  /// No description provided for @coach.
  ///
  /// In en, this message translates to:
  /// **'Coach'**
  String get coach;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome!'**
  String get welcome;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get dontHaveAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get alreadyHaveAccount;

  /// No description provided for @rememberPassword.
  ///
  /// In en, this message translates to:
  /// **'Remember your password? '**
  String get rememberPassword;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to Login'**
  String get backToLogin;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get sendResetLink;

  /// No description provided for @emailSent.
  ///
  /// In en, this message translates to:
  /// **'Email Sent'**
  String get emailSent;

  /// Message shown after password reset email is sent
  ///
  /// In en, this message translates to:
  /// **'We\'ve sent a password reset link to {email}'**
  String emailSentMessage(String email);

  /// No description provided for @enterEmailReset.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address and we\'ll send you a link to reset your password.'**
  String get enterEmailReset;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @loginToAccessProfile.
  ///
  /// In en, this message translates to:
  /// **'Login to access your profile and manage your account'**
  String get loginToAccessProfile;

  /// No description provided for @createAccountAction.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccountAction;

  /// No description provided for @newTask.
  ///
  /// In en, this message translates to:
  /// **'New Task'**
  String get newTask;

  /// No description provided for @taskTitle.
  ///
  /// In en, this message translates to:
  /// **'Task Title'**
  String get taskTitle;

  /// No description provided for @taskTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Task Title *'**
  String get taskTitleRequired;

  /// No description provided for @whatNeedsToBeDone.
  ///
  /// In en, this message translates to:
  /// **'What needs to be done?'**
  String get whatNeedsToBeDone;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @addDetails.
  ///
  /// In en, this message translates to:
  /// **'Add details...'**
  String get addDetails;

  /// No description provided for @timeEstimate.
  ///
  /// In en, this message translates to:
  /// **'Time Estimate (minutes)'**
  String get timeEstimate;

  /// No description provided for @timeEstimateExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. 30, 60, 120'**
  String get timeEstimateExample;

  /// No description provided for @priority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get priority;

  /// No description provided for @quickOptions.
  ///
  /// In en, this message translates to:
  /// **'Quick Options'**
  String get quickOptions;

  /// No description provided for @setDueDate.
  ///
  /// In en, this message translates to:
  /// **'Set Due Date'**
  String get setDueDate;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @setReminder.
  ///
  /// In en, this message translates to:
  /// **'Set Reminder'**
  String get setReminder;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @createTask.
  ///
  /// In en, this message translates to:
  /// **'Create Task'**
  String get createTask;

  /// No description provided for @focusMode.
  ///
  /// In en, this message translates to:
  /// **'Focus Mode'**
  String get focusMode;

  /// No description provided for @smartPlan.
  ///
  /// In en, this message translates to:
  /// **'Smart Plan'**
  String get smartPlan;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @yourTasks.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get yourTasks;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @totalTasks.
  ///
  /// In en, this message translates to:
  /// **'Total Tasks'**
  String get totalTasks;

  /// No description provided for @tasksStory.
  ///
  /// In en, this message translates to:
  /// **'Tasks Story'**
  String get tasksStory;

  /// No description provided for @viewCompletedTasks.
  ///
  /// In en, this message translates to:
  /// **'View your completed tasks'**
  String get viewCompletedTasks;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @managePreferences.
  ///
  /// In en, this message translates to:
  /// **'Manage your preferences'**
  String get managePreferences;

  /// No description provided for @settingsComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Settings coming soon!'**
  String get settingsComingSoon;

  /// No description provided for @languages.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get languages;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @manageNotifications.
  ///
  /// In en, this message translates to:
  /// **'Manage your notification preferences'**
  String get manageNotifications;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out of your account'**
  String get signOut;

  /// No description provided for @logoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutConfirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @pleaseLoginToAccessCoach.
  ///
  /// In en, this message translates to:
  /// **'Please login to access Coach'**
  String get pleaseLoginToAccessCoach;

  /// No description provided for @loginToChatWithCoach.
  ///
  /// In en, this message translates to:
  /// **'Login to chat with your AI coach'**
  String get loginToChatWithCoach;

  /// No description provided for @loginToSendMessages.
  ///
  /// In en, this message translates to:
  /// **'Login to send messages'**
  String get loginToSendMessages;

  /// No description provided for @pleaseLoginToAccessPlanner.
  ///
  /// In en, this message translates to:
  /// **'Please login to access Planner'**
  String get pleaseLoginToAccessPlanner;

  /// No description provided for @loginToViewSchedule.
  ///
  /// In en, this message translates to:
  /// **'Login to view and optimize your schedule'**
  String get loginToViewSchedule;

  /// No description provided for @loginRequired.
  ///
  /// In en, this message translates to:
  /// **'Login Required'**
  String get loginRequired;

  /// No description provided for @focusIntention.
  ///
  /// In en, this message translates to:
  /// **'Focus Intention'**
  String get focusIntention;

  /// No description provided for @setIntention.
  ///
  /// In en, this message translates to:
  /// **'Set Intention'**
  String get setIntention;

  /// No description provided for @whatDoYouWantToAchieve.
  ///
  /// In en, this message translates to:
  /// **'What do you want to achieve in these 25 minutes?'**
  String get whatDoYouWantToAchieve;

  /// No description provided for @examples.
  ///
  /// In en, this message translates to:
  /// **'Examples'**
  String get examples;

  /// No description provided for @exampleIntention1.
  ///
  /// In en, this message translates to:
  /// **'Finish writing the introduction'**
  String get exampleIntention1;

  /// No description provided for @exampleIntention2.
  ///
  /// In en, this message translates to:
  /// **'Review 3 chapters'**
  String get exampleIntention2;

  /// No description provided for @exampleIntention3.
  ///
  /// In en, this message translates to:
  /// **'Complete the design mockup'**
  String get exampleIntention3;

  /// No description provided for @startFocus.
  ///
  /// In en, this message translates to:
  /// **'Start Focus'**
  String get startFocus;

  /// No description provided for @focusReflection.
  ///
  /// In en, this message translates to:
  /// **'Focus Reflection'**
  String get focusReflection;

  /// No description provided for @reflection.
  ///
  /// In en, this message translates to:
  /// **'Reflection'**
  String get reflection;

  /// No description provided for @takeMomentToReflect.
  ///
  /// In en, this message translates to:
  /// **'Take a moment to reflect on your focus session'**
  String get takeMomentToReflect;

  /// No description provided for @yourIntention.
  ///
  /// In en, this message translates to:
  /// **'Your Intention'**
  String get yourIntention;

  /// No description provided for @howDidItGo.
  ///
  /// In en, this message translates to:
  /// **'How did it go?'**
  String get howDidItGo;

  /// No description provided for @reflectionQuestion.
  ///
  /// In en, this message translates to:
  /// **'Did you achieve your intention, or was there something that got in the way? Share your thoughts and reflections.'**
  String get reflectionQuestion;

  /// No description provided for @shareYourThoughts.
  ///
  /// In en, this message translates to:
  /// **'Share your thoughts...'**
  String get shareYourThoughts;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @complete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get complete;

  /// No description provided for @timeAboutToExpire.
  ///
  /// In en, this message translates to:
  /// **'⏰ Your time is about to expire! 10 seconds remaining...'**
  String get timeAboutToExpire;

  /// No description provided for @focusFor25Minutes.
  ///
  /// In en, this message translates to:
  /// **'Focus for 25 minutes, then take a 5-minute break'**
  String get focusFor25Minutes;

  /// Focus duration message with dynamic minutes
  ///
  /// In en, this message translates to:
  /// **'Focus for {minutes} minutes'**
  String focusFor(int minutes);

  /// No description provided for @welcomeToAlevi.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Alevi'**
  String get welcomeToAlevi;

  /// No description provided for @welcomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Your personal productivity companion that helps you stay focused, organized, and achieve your goals.'**
  String get welcomeDescription;

  /// No description provided for @focusAchieve.
  ///
  /// In en, this message translates to:
  /// **'Focus & Achieve'**
  String get focusAchieve;

  /// No description provided for @focusAchieveDescription.
  ///
  /// In en, this message translates to:
  /// **'Use our focus timer to eliminate distractions and complete your most important tasks with deep concentration.'**
  String get focusAchieveDescription;

  /// No description provided for @planYourSuccess.
  ///
  /// In en, this message translates to:
  /// **'Plan Your Success'**
  String get planYourSuccess;

  /// No description provided for @planYourSuccessDescription.
  ///
  /// In en, this message translates to:
  /// **'Organize your tasks, schedule your day, and get AI-powered insights to maximize your productivity.'**
  String get planYourSuccessDescription;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @completeSomeTasks.
  ///
  /// In en, this message translates to:
  /// **'Complete some tasks to see them here'**
  String get completeSomeTasks;

  /// No description provided for @stopGuessing.
  ///
  /// In en, this message translates to:
  /// **'Stop guessing\nwhat to do next'**
  String get stopGuessing;

  /// No description provided for @letAiPlanYourDay.
  ///
  /// In en, this message translates to:
  /// **'Let AI plan your day in seconds'**
  String get letAiPlanYourDay;

  /// No description provided for @whatYoullGet.
  ///
  /// In en, this message translates to:
  /// **'What you\'ll get'**
  String get whatYoullGet;

  /// No description provided for @aiPlanning.
  ///
  /// In en, this message translates to:
  /// **'AI Planning'**
  String get aiPlanning;

  /// No description provided for @aiPlanningDescription.
  ///
  /// In en, this message translates to:
  /// **'Your day planned in seconds'**
  String get aiPlanningDescription;

  /// No description provided for @clearPriorities.
  ///
  /// In en, this message translates to:
  /// **'Clear Priorities'**
  String get clearPriorities;

  /// No description provided for @clearPrioritiesDescription.
  ///
  /// In en, this message translates to:
  /// **'Know exactly what to do next'**
  String get clearPrioritiesDescription;

  /// No description provided for @lessStress.
  ///
  /// In en, this message translates to:
  /// **'Less Stress'**
  String get lessStress;

  /// No description provided for @lessStressDescription.
  ///
  /// In en, this message translates to:
  /// **'More progress, less burnout'**
  String get lessStressDescription;

  /// No description provided for @trackProgress.
  ///
  /// In en, this message translates to:
  /// **'Track Progress'**
  String get trackProgress;

  /// No description provided for @trackProgressDescription.
  ///
  /// In en, this message translates to:
  /// **'See your focus improve weekly'**
  String get trackProgressDescription;

  /// No description provided for @endWithClarity.
  ///
  /// In en, this message translates to:
  /// **'End with Clarity'**
  String get endWithClarity;

  /// No description provided for @endWithClarityDescription.
  ///
  /// In en, this message translates to:
  /// **'No more guilt at day\'s end'**
  String get endWithClarityDescription;

  /// No description provided for @seeItInAction.
  ///
  /// In en, this message translates to:
  /// **'See it in action'**
  String get seeItInAction;

  /// No description provided for @chooseYourPlan.
  ///
  /// In en, this message translates to:
  /// **'Choose your plan'**
  String get chooseYourPlan;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @annual.
  ///
  /// In en, this message translates to:
  /// **'Annual'**
  String get annual;

  /// No description provided for @save50.
  ///
  /// In en, this message translates to:
  /// **'Save 50%'**
  String get save50;

  /// No description provided for @sevenDayFreeTrial.
  ///
  /// In en, this message translates to:
  /// **'7-day free trial'**
  String get sevenDayFreeTrial;

  /// No description provided for @cancelAnytime.
  ///
  /// In en, this message translates to:
  /// **'Cancel anytime • No commitment'**
  String get cancelAnytime;

  /// No description provided for @user.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user;

  /// No description provided for @focusTime.
  ///
  /// In en, this message translates to:
  /// **'Focus Time'**
  String get focusTime;

  /// No description provided for @focusImprovement.
  ///
  /// In en, this message translates to:
  /// **'Focus improvement'**
  String get focusImprovement;

  /// No description provided for @completeProjectProposal.
  ///
  /// In en, this message translates to:
  /// **'Complete project proposal'**
  String get completeProjectProposal;

  /// No description provided for @basedOnSchedule.
  ///
  /// In en, this message translates to:
  /// **'Based on your schedule, focus on \"Complete project proposal\" for the next 25 minutes. It\'s your highest priority task.'**
  String get basedOnSchedule;

  /// No description provided for @noPlannedTasksYet.
  ///
  /// In en, this message translates to:
  /// **'No planned tasks yet. Go to Planner to organize your day!'**
  String get noPlannedTasksYet;

  /// No description provided for @morning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get morning;

  /// No description provided for @afternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get afternoon;

  /// No description provided for @evening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get evening;

  /// No description provided for @dropTaskHere.
  ///
  /// In en, this message translates to:
  /// **'Drop task here'**
  String get dropTaskHere;

  /// No description provided for @dragTasksHere.
  ///
  /// In en, this message translates to:
  /// **'Drag tasks here'**
  String get dragTasksHere;

  /// No description provided for @unplannedTasks.
  ///
  /// In en, this message translates to:
  /// **'Unplanned Tasks'**
  String get unplannedTasks;

  /// No description provided for @min.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get min;

  /// No description provided for @aiInsight.
  ///
  /// In en, this message translates to:
  /// **'AI Insight'**
  String get aiInsight;

  /// No description provided for @aiInsightMessage.
  ///
  /// In en, this message translates to:
  /// **'Your most productive hours are between 1-3 PM. I\'ve scheduled your deep work session during this time.'**
  String get aiInsightMessage;

  /// No description provided for @timeEstimateOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional - e.g. 30, 60, 120'**
  String get timeEstimateOptional;

  /// No description provided for @pleaseLoginToAddTasks.
  ///
  /// In en, this message translates to:
  /// **'Please login to add tasks and access all features.'**
  String get pleaseLoginToAddTasks;

  /// No description provided for @signInToSeeYourTasks.
  ///
  /// In en, this message translates to:
  /// **'Sign in to see your tasks and track your progress.'**
  String get signInToSeeYourTasks;

  /// No description provided for @loginToCreateTask.
  ///
  /// In en, this message translates to:
  /// **'Sign in to create tasks'**
  String get loginToCreateTask;

  /// No description provided for @whatYouGetAfterLogin.
  ///
  /// In en, this message translates to:
  /// **'After signing in you\'ll get: your tasks, planner, progress tracking, and more.'**
  String get whatYouGetAfterLogin;

  /// No description provided for @askMeAnything.
  ///
  /// In en, this message translates to:
  /// **'Ask me anything...'**
  String get askMeAnything;

  /// No description provided for @relaxFor5Minutes.
  ///
  /// In en, this message translates to:
  /// **'Relax for 5 minutes, then get back to work'**
  String get relaxFor5Minutes;

  /// No description provided for @selectDuration.
  ///
  /// In en, this message translates to:
  /// **'Select duration'**
  String get selectDuration;

  /// Message showing number of unplanned tasks
  ///
  /// In en, this message translates to:
  /// **'You have {count} unplanned task{plural}'**
  String youHaveUnplannedTasks(int count, String plural);

  /// No description provided for @aleviCanHelpPlan.
  ///
  /// In en, this message translates to:
  /// **'Alevi can help you plan your day — or you can do it manually.'**
  String get aleviCanHelpPlan;

  /// No description provided for @aiPlanMyDay.
  ///
  /// In en, this message translates to:
  /// **'AI Plan My Day'**
  String get aiPlanMyDay;

  /// No description provided for @planManually.
  ///
  /// In en, this message translates to:
  /// **'Plan Manually'**
  String get planManually;

  /// Success message after planning tasks
  ///
  /// In en, this message translates to:
  /// **'Planned {count} task(s) successfully!'**
  String plannedTasksSuccessfully(int count);

  /// Error message when planning tasks fails
  ///
  /// In en, this message translates to:
  /// **'Failed to plan tasks: {error}'**
  String failedToPlanTasks(String error);

  /// No description provided for @dragTasksToTimeBlocks.
  ///
  /// In en, this message translates to:
  /// **'Drag tasks to time blocks to plan manually'**
  String get dragTasksToTimeBlocks;

  /// No description provided for @aiSmartPlanner.
  ///
  /// In en, this message translates to:
  /// **'AI Smart Planner'**
  String get aiSmartPlanner;

  /// No description provided for @yourDay.
  ///
  /// In en, this message translates to:
  /// **'Your Day'**
  String get yourDay;

  /// No description provided for @optimize.
  ///
  /// In en, this message translates to:
  /// **'Optimize'**
  String get optimize;

  /// No description provided for @aiCoachGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hi! I\'m your AI productivity coach. How can I help you achieve your goals today?'**
  String get aiCoachGreeting;

  /// No description provided for @feelingOverwhelmed.
  ///
  /// In en, this message translates to:
  /// **'I\'m feeling overwhelmed with my tasks'**
  String get feelingOverwhelmed;

  /// No description provided for @aiCoachResponse.
  ///
  /// In en, this message translates to:
  /// **'I understand. Let\'s break things down together. What\'s the most important task you need to complete today?'**
  String get aiCoachResponse;

  /// No description provided for @aiCoachGenericResponse.
  ///
  /// In en, this message translates to:
  /// **'That\'s a great question! Let me help you with that...'**
  String get aiCoachGenericResponse;

  /// No description provided for @stayFocused.
  ///
  /// In en, this message translates to:
  /// **'Stay Focused'**
  String get stayFocused;

  /// No description provided for @takeABreak.
  ///
  /// In en, this message translates to:
  /// **'Take a Break'**
  String get takeABreak;

  /// No description provided for @priorityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get priorityLow;

  /// No description provided for @priorityMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get priorityMedium;

  /// No description provided for @priorityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get priorityHigh;

  /// No description provided for @statusTodo.
  ///
  /// In en, this message translates to:
  /// **'To Do'**
  String get statusTodo;

  /// No description provided for @statusPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get statusPlanned;

  /// No description provided for @statusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get statusInProgress;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusPartial.
  ///
  /// In en, this message translates to:
  /// **'Partial'**
  String get statusPartial;

  /// No description provided for @todaysProgress.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Progress'**
  String get todaysProgress;

  /// Progress message showing completed vs total tasks
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} tasks completed'**
  String tasksCompleted(int completed, int total);

  /// No description provided for @aiConversation.
  ///
  /// In en, this message translates to:
  /// **'AI Conversation'**
  String get aiConversation;

  /// No description provided for @whatShouldIDoNow.
  ///
  /// In en, this message translates to:
  /// **'What should I do now?'**
  String get whatShouldIDoNow;

  /// No description provided for @afterBreakMessage.
  ///
  /// In en, this message translates to:
  /// **'After that, take a 5-minute break, then tackle \"Review emails\" - it\'s quick and will give you momentum.'**
  String get afterBreakMessage;

  /// No description provided for @intentionHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Finish writing the introduction, Review 3 chapters, Complete the design mockup...'**
  String get intentionHint;

  /// No description provided for @exampleIntentionText.
  ///
  /// In en, this message translates to:
  /// **'Finish writing the introduction\nReview 3 chapters\nComplete the design mockup'**
  String get exampleIntentionText;

  /// No description provided for @focus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get focus;

  /// No description provided for @breakMode.
  ///
  /// In en, this message translates to:
  /// **'Break'**
  String get breakMode;

  /// No description provided for @aiCoach.
  ///
  /// In en, this message translates to:
  /// **'AI Coach'**
  String get aiCoach;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPasswordTitle;

  /// No description provided for @noCompletedTasksYet.
  ///
  /// In en, this message translates to:
  /// **'No Completed Tasks Yet'**
  String get noCompletedTasksYet;

  /// No description provided for @noDate.
  ///
  /// In en, this message translates to:
  /// **'No date'**
  String get noDate;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @weeklyReport.
  ///
  /// In en, this message translates to:
  /// **'Weekly Report'**
  String get weeklyReport;

  /// No description provided for @tasksDone.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get tasksDone;

  /// No description provided for @progress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progress;

  /// No description provided for @whatsNext.
  ///
  /// In en, this message translates to:
  /// **'What\'s Next?'**
  String get whatsNext;

  /// No description provided for @next25Min.
  ///
  /// In en, this message translates to:
  /// **'Next 25 min'**
  String get next25Min;

  /// No description provided for @afterBreak.
  ///
  /// In en, this message translates to:
  /// **'After break'**
  String get afterBreak;

  /// No description provided for @high.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get high;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get medium;

  /// No description provided for @low.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get low;

  /// No description provided for @minimumEstimationRequired.
  ///
  /// In en, this message translates to:
  /// **'Minimum estimation is 10 minutes'**
  String get minimumEstimationRequired;

  /// No description provided for @estimateRequired.
  ///
  /// In en, this message translates to:
  /// **'Estimate Required'**
  String get estimateRequired;

  /// No description provided for @estimateRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'You need to estimate this task before starting it'**
  String get estimateRequiredMessage;

  /// No description provided for @selectEstimate.
  ///
  /// In en, this message translates to:
  /// **'Select Estimate'**
  String get selectEstimate;

  /// No description provided for @customEstimate.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get customEstimate;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get minutes;

  /// No description provided for @hours.
  ///
  /// In en, this message translates to:
  /// **'hours'**
  String get hours;

  /// No description provided for @setEstimate.
  ///
  /// In en, this message translates to:
  /// **'Set Estimate'**
  String get setEstimate;

  /// No description provided for @dayRange.
  ///
  /// In en, this message translates to:
  /// **'Day Range'**
  String get dayRange;

  /// No description provided for @setYourDayRange.
  ///
  /// In en, this message translates to:
  /// **'Set Your Day Range'**
  String get setYourDayRange;

  /// No description provided for @dayRangeDescription.
  ///
  /// In en, this message translates to:
  /// **'Configure when your working day starts and ends, and your daily estimate'**
  String get dayRangeDescription;

  /// No description provided for @dayStartTime.
  ///
  /// In en, this message translates to:
  /// **'Day Start Time'**
  String get dayStartTime;

  /// No description provided for @dayEndTime.
  ///
  /// In en, this message translates to:
  /// **'Day End Time'**
  String get dayEndTime;

  /// No description provided for @dailyEstimate.
  ///
  /// In en, this message translates to:
  /// **'Daily Estimate'**
  String get dailyEstimate;

  /// No description provided for @dailyEstimateDescription.
  ///
  /// In en, this message translates to:
  /// **'How many minutes do you estimate working per day?'**
  String get dailyEstimateDescription;

  /// No description provided for @editDayRange.
  ///
  /// In en, this message translates to:
  /// **'Edit Day Range'**
  String get editDayRange;

  /// No description provided for @saveDayRange.
  ///
  /// In en, this message translates to:
  /// **'Save Day Range'**
  String get saveDayRange;

  /// No description provided for @dayRangeSaved.
  ///
  /// In en, this message translates to:
  /// **'Day range saved successfully'**
  String get dayRangeSaved;

  /// No description provided for @dayRangeSavedWithTasksMoved.
  ///
  /// In en, this message translates to:
  /// **'Day range saved. {count} task(s) were moved to the next day because they were outside your new active hours.'**
  String dayRangeSavedWithTasksMoved(int count);

  /// No description provided for @dayRangeNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get dayRangeNotSet;

  /// No description provided for @activeHoursCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Want Alevi to understand your day better?'**
  String get activeHoursCardTitle;

  /// No description provided for @activeHoursCardMessage.
  ///
  /// In en, this message translates to:
  /// **'Set your active hours (takes 10 seconds).'**
  String get activeHoursCardMessage;

  /// No description provided for @setActiveHours.
  ///
  /// In en, this message translates to:
  /// **'Set active hours'**
  String get setActiveHours;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @pleaseSelectDateAndTime.
  ///
  /// In en, this message translates to:
  /// **'Please select both date and time'**
  String get pleaseSelectDateAndTime;

  /// No description provided for @reminderMustBeInFuture.
  ///
  /// In en, this message translates to:
  /// **'Reminder must be set for a future date and time'**
  String get reminderMustBeInFuture;

  /// No description provided for @tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get tomorrow;

  /// No description provided for @reminderEnabled.
  ///
  /// In en, this message translates to:
  /// **'Reminder Enabled'**
  String get reminderEnabled;

  /// No description provided for @noReminder.
  ///
  /// In en, this message translates to:
  /// **'No Reminder'**
  String get noReminder;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get selectDate;

  /// No description provided for @selectTime.
  ///
  /// In en, this message translates to:
  /// **'Select Time'**
  String get selectTime;

  /// No description provided for @selectADateRange.
  ///
  /// In en, this message translates to:
  /// **'Select a date range'**
  String get selectADateRange;

  /// Selected date range label
  ///
  /// In en, this message translates to:
  /// **'Selected: {start} → {end}'**
  String selected(String start, String end);

  /// No description provided for @planSelectedDays.
  ///
  /// In en, this message translates to:
  /// **'Plan selected days'**
  String get planSelectedDays;

  /// No description provided for @previewPlan.
  ///
  /// In en, this message translates to:
  /// **'Preview plan'**
  String get previewPlan;

  /// No description provided for @applyPlan.
  ///
  /// In en, this message translates to:
  /// **'Apply plan'**
  String get applyPlan;

  /// No description provided for @clearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get clearSelection;

  /// Overbooked time warning
  ///
  /// In en, this message translates to:
  /// **'Overbooked by {time}'**
  String overbookedBy(String time);

  /// No description provided for @moveLeftoversToNextDay.
  ///
  /// In en, this message translates to:
  /// **'Move leftovers to next day?'**
  String get moveLeftoversToNextDay;

  /// Number of days in range
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String days(int count);

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Your AI productivity companion'**
  String get appTagline;

  /// No description provided for @signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue your journey'**
  String get signInToContinue;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @secureAuthentication.
  ///
  /// In en, this message translates to:
  /// **'Secure authentication'**
  String get secureAuthentication;

  /// No description provided for @termsAndPrivacy.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to Alevi\'s Terms of Service and Privacy Policy.'**
  String get termsAndPrivacy;

  /// No description provided for @unfinishedTasks.
  ///
  /// In en, this message translates to:
  /// **'Unfinished Tasks'**
  String get unfinishedTasks;

  /// No description provided for @unfinishedTasksFromPreviousDays.
  ///
  /// In en, this message translates to:
  /// **'You have tasks from previous days that weren\'t completed. Choose an action for each task.'**
  String get unfinishedTasksFromPreviousDays;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @restart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restart;

  /// No description provided for @addToTodaysPlan.
  ///
  /// In en, this message translates to:
  /// **'Add to today\'s plan'**
  String get addToTodaysPlan;

  /// No description provided for @markComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark complete'**
  String get markComplete;

  /// Error message when creating a new plan fails
  ///
  /// In en, this message translates to:
  /// **'Failed to create new plan: {error}'**
  String failedToCreateNewPlan(String error);

  /// Error message when creating a plan fails
  ///
  /// In en, this message translates to:
  /// **'Failed to create plan: {error}'**
  String failedToCreatePlan(String error);

  /// No description provided for @noTasksToPlan.
  ///
  /// In en, this message translates to:
  /// **'No tasks to plan'**
  String get noTasksToPlan;

  /// No description provided for @createTasksFirstMessage.
  ///
  /// In en, this message translates to:
  /// **'Create some tasks first, then AI can help you plan your day'**
  String get createTasksFirstMessage;

  /// No description provided for @unscheduledTasks.
  ///
  /// In en, this message translates to:
  /// **'Unscheduled Tasks'**
  String get unscheduledTasks;

  /// No description provided for @tapToExpand.
  ///
  /// In en, this message translates to:
  /// **'Tap to expand'**
  String get tapToExpand;

  /// No description provided for @noEstimate.
  ///
  /// In en, this message translates to:
  /// **'No estimate'**
  String get noEstimate;

  /// No description provided for @schedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get schedule;

  /// No description provided for @addTask.
  ///
  /// In en, this message translates to:
  /// **'+ Add task'**
  String get addTask;

  /// No description provided for @failedToSaveDayRange.
  ///
  /// In en, this message translates to:
  /// **'Failed to save day range'**
  String get failedToSaveDayRange;

  /// No description provided for @editManually.
  ///
  /// In en, this message translates to:
  /// **'Edit manually'**
  String get editManually;

  /// No description provided for @tryAnother.
  ///
  /// In en, this message translates to:
  /// **'Try another'**
  String get tryAnother;

  /// No description provided for @notPlanned.
  ///
  /// In en, this message translates to:
  /// **'Not planned'**
  String get notPlanned;

  /// No description provided for @unplanned.
  ///
  /// In en, this message translates to:
  /// **'Unplanned'**
  String get unplanned;

  /// No description provided for @youCanNowFocus.
  ///
  /// In en, this message translates to:
  /// **'You can now focus on what matters'**
  String get youCanNowFocus;

  /// Message showing tasks across multiple days
  ///
  /// In en, this message translates to:
  /// **'{count} tasks across {days} day{plural}'**
  String tasksAcrossDays(int count, int days, String plural);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'hy',
    'ja',
    'ru',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'hy':
      return AppLocalizationsHy();
    case 'ja':
      return AppLocalizationsJa();
    case 'ru':
      return AppLocalizationsRu();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

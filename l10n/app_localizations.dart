import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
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
    Locale('ar'),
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
  /// **'MindPilot'**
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
  /// **'Time Estimate (minutes) *'**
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
  /// **'Your Tasks'**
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

  /// No description provided for @welcomeToMindPilot.
  ///
  /// In en, this message translates to:
  /// **'Welcome to MindPilot'**
  String get welcomeToMindPilot;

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
    'ar',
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
    case 'ar':
      return AppLocalizationsAr();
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

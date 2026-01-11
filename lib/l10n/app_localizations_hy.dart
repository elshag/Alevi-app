// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Armenian (`hy`).
class AppLocalizationsHy extends AppLocalizations {
  AppLocalizationsHy([String locale = 'hy']) : super(locale);

  @override
  String get appTitle => 'Alevi';

  @override
  String get home => 'Գլխավոր';

  @override
  String get planner => 'Պլանավորող';

  @override
  String get coach => 'Դաստիարակ';

  @override
  String get profile => 'Պրոֆիլ';

  @override
  String get login => 'Մուտք';

  @override
  String get welcomeBack => 'Բարի վերադարձ';

  @override
  String get welcome => 'Բարի գալուստ!';

  @override
  String get createAccount => 'Ստեղծել հաշիվ';

  @override
  String get signUp => 'Գրանցվել';

  @override
  String get forgotPassword => 'Մոռացե՞լ եք գաղտնաբառը';

  @override
  String get email => 'Էլ. փոստ';

  @override
  String get password => 'Գաղտնաբառ';

  @override
  String get confirmPassword => 'Հաստատել գաղտնաբառը';

  @override
  String get fullName => 'Ամբողջական անուն';

  @override
  String get dontHaveAccount => 'Չունե՞ք հաշիվ: ';

  @override
  String get alreadyHaveAccount => 'Արդեն ունե՞ք հաշիվ: ';

  @override
  String get rememberPassword => 'Հիշո՞ւմ եք գաղտնաբառը: ';

  @override
  String get backToLogin => 'Վերադառնալ մուտքին';

  @override
  String get sendResetLink => 'Ուղարկել վերակայման հղում';

  @override
  String get emailSent => 'Էլ. նամակը ուղարկված է';

  @override
  String emailSentMessage(String email) {
    return 'Մենք ուղարկել ենք գաղտնաբառի վերակայման հղում $email';
  }

  @override
  String get enterEmailReset =>
      'Մուտքագրեք ձեր էլ. փոստի հասցեն, և մենք ձեզ կուղարկենք գաղտնաբառի վերակայման հղում:';

  @override
  String get passwordsDoNotMatch => 'Գաղտնաբառերը չեն համընկնում';

  @override
  String get loginToAccessProfile =>
      'Մուտք գործեք՝ ձեր պրոֆիլին մուտք ունենալու և հաշիվը կառավարելու համար';

  @override
  String get createAccountAction => 'Ստեղծել հաշիվ';

  @override
  String get newTask => 'Նոր առաջադրանք';

  @override
  String get taskTitle => 'Առաջադրանքի վերնագիր';

  @override
  String get whatNeedsToBeDone => 'Ի՞նչ է պետք անել:';

  @override
  String get description => 'Նկարագրություն';

  @override
  String get addDetails => 'Ավելացնել մանրամասներ...';

  @override
  String get timeEstimate => 'Ժամանակի գնահատական (րոպե) *';

  @override
  String get timeEstimateExample => 'օր. 30, 60, 120';

  @override
  String get priority => 'Առաջնահերթություն';

  @override
  String get quickOptions => 'Արագ ընտրանքներ';

  @override
  String get setDueDate => 'Սահմանել ժամկետ';

  @override
  String get today => 'Այսօր';

  @override
  String get setReminder => 'Սահմանել հիշեցում';

  @override
  String get none => 'Ոչինչ';

  @override
  String get createTask => 'Ստեղծել առաջադրանք';

  @override
  String get focusMode => 'Կենտրոնացման ռեժիմ';

  @override
  String get smartPlan => 'Խելացի պլան';

  @override
  String get quickActions => 'Արագ գործողություններ';

  @override
  String get yourTasks => 'Ընթացիկ';

  @override
  String get completed => 'Ավարտված';

  @override
  String get totalTasks => 'Ընդամենը առաջադրանքներ';

  @override
  String get tasksStory => 'Առաջադրանքների պատմություն';

  @override
  String get viewCompletedTasks => 'Դիտել ավարտված առաջադրանքները';

  @override
  String get settings => 'Կարգավորումներ';

  @override
  String get managePreferences => 'Կառավարել նախապատվությունները';

  @override
  String get settingsComingSoon => 'Կարգավորումները շուտով կհասանելի լինեն:';

  @override
  String get languages => 'Languages';

  @override
  String get notifications => 'Notifications';

  @override
  String get manageNotifications => 'Manage your notification preferences';

  @override
  String get logout => 'Ելք';

  @override
  String get signOut => 'Ելք ձեր հաշվից';

  @override
  String get logoutConfirm => 'Հաստատո՞ւմ եք ելքը:';

  @override
  String get cancel => 'Չեղարկել';

  @override
  String get pleaseLoginToAccessCoach =>
      'Խնդրում ենք մուտք գործել՝ Դաստիարակին մուտք ունենալու համար';

  @override
  String get loginToChatWithCoach =>
      'Մուտք գործեք՝ ձեր AI դաստիարակի հետ զրուցելու համար';

  @override
  String get loginToSendMessages =>
      'Մուտք գործեք՝ հաղորդագրություններ ուղարկելու համար';

  @override
  String get pleaseLoginToAccessPlanner =>
      'Խնդրում ենք մուտք գործել՝ Պլանավորողին մուտք ունենալու համար';

  @override
  String get loginToViewSchedule =>
      'Մուտք գործեք՝ ձեր ժամանակացույցը դիտելու և օպտիմալացնելու համար';

  @override
  String get loginRequired => 'Պահանջվում է մուտք';

  @override
  String get focusIntention => 'Կենտրոնացման նպատակ';

  @override
  String get setIntention => 'Սահմանել նպատակ';

  @override
  String get whatDoYouWantToAchieve => 'Ի՞նչ եք ուզում հասնել այս 25 րոպեում:';

  @override
  String get examples => 'Օրինակներ';

  @override
  String get exampleIntention1 => 'Ավարտել ներածության գրությունը';

  @override
  String get exampleIntention2 => 'Դիտարկել 3 գլուխ';

  @override
  String get exampleIntention3 => 'Ավարտել դիզայնի մակետը';

  @override
  String get startFocus => 'Սկսել կենտրոնացում';

  @override
  String get focusReflection => 'Կենտրոնացման արտացոլում';

  @override
  String get reflection => 'Արտացոլում';

  @override
  String get takeMomentToReflect =>
      'Վերցրեք մի պահ՝ արտացոլելու ձեր կենտրոնացման նիստը';

  @override
  String get yourIntention => 'Ձեր նպատակը';

  @override
  String get howDidItGo => 'Ինչպե՞ս անցավ:';

  @override
  String get reflectionQuestion =>
      'Հասա՞ք ձեր նպատակին, թե ինչ-որ բան խանգարեց: Կիսվեք ձեր մտքերով և արտացոլումներով:';

  @override
  String get shareYourThoughts => 'Կիսվեք ձեր մտքերով...';

  @override
  String get skip => 'Բաց թողնել';

  @override
  String get complete => 'Ավարտել';

  @override
  String get timeAboutToExpire =>
      '⏰ Ձեր ժամանակը շուտով կավարտվի: Մնացել է 10 վայրկյան...';

  @override
  String get focusFor25Minutes => 'Կենտրոնացեք 25 րոպե, ապա 5 րոպե հանգստացեք';

  @override
  String get welcomeToAlevi => 'Բարի գալուստ Alevi';

  @override
  String get welcomeDescription =>
      'Ձեր անձնական արտադրողականության ուղեկիցը, որը օգնում է մնալ կենտրոնացված, կազմակերպված և հասնել ձեր նպատակներին:';

  @override
  String get focusAchieve => 'Կենտրոնացում և նվաճում';

  @override
  String get focusAchieveDescription =>
      'Օգտագործեք մեր կենտրոնացման ժամանակաչափը՝ ցրվածությունը վերացնելու և ամենակարևոր առաջադրանքները խորը կենտրոնացմամբ ավարտելու համար:';

  @override
  String get planYourSuccess => 'Պլանավորեք ձեր հաջողությունը';

  @override
  String get planYourSuccessDescription =>
      'Կազմակերպեք ձեր առաջադրանքները, պլանավորեք ձեր օրը և ստացեք AI-ով գրգռված պատկերացումներ՝ ձեր արտադրողականությունը առավելագույնի հասցնելու համար:';

  @override
  String get getStarted => 'Սկսել';

  @override
  String get next => 'Հաջորդ';

  @override
  String get completeSomeTasks =>
      'Ավարտեք որոշ առաջադրանքներ՝ դրանք այստեղ տեսնելու համար';

  @override
  String get stopGuessing => 'Դադարեք գուշակել\nինչ անել հաջորդը';

  @override
  String get letAiPlanYourDay =>
      'Թույլ տվեք AI-ին պլանավորել ձեր օրը վայրկյանների ընթացքում';

  @override
  String get whatYoullGet => 'Ինչ կստանաք';

  @override
  String get aiPlanning => 'AI պլանավորում';

  @override
  String get aiPlanningDescription =>
      'Ձեր օրը պլանավորված է վայրկյանների ընթացքում';

  @override
  String get clearPriorities => 'Պարզ առաջնահերթություններ';

  @override
  String get clearPrioritiesDescription => 'Ճշգրիտ իմացեք, թե ինչ անել հաջորդը';

  @override
  String get lessStress => 'Պակաս սթրես';

  @override
  String get lessStressDescription =>
      'Ավելի շատ առաջընթաց, պակաս այրվածություն';

  @override
  String get trackProgress => 'Հետևել առաջընթացին';

  @override
  String get trackProgressDescription =>
      'Տեսեք ձեր կենտրոնացման բարելավումը շաբաթական';

  @override
  String get endWithClarity => 'Ավարտել պարզությամբ';

  @override
  String get endWithClarityDescription => 'Այլևս մեղքի զգացում օրվա վերջում';

  @override
  String get seeItInAction => 'Տեսեք գործողության մեջ';

  @override
  String get chooseYourPlan => 'Ընտրեք ձեր պլանը';

  @override
  String get monthly => 'Ամսական';

  @override
  String get annual => 'Տարեկան';

  @override
  String get save50 => 'Խնայեք 50%';

  @override
  String get sevenDayFreeTrial => '7-օրյա անվճար փորձաշրջան';

  @override
  String get cancelAnytime =>
      'Չեղարկել ցանկացած ժամանակ • Առանց պարտավորությունների';

  @override
  String get user => 'Օգտատեր';

  @override
  String get focusTime => 'Կենտրոնացման ժամանակ';

  @override
  String get focusImprovement => 'Կենտրոնացման բարելավում';

  @override
  String get completeProjectProposal => 'Ավարտել նախագծի առաջարկը';

  @override
  String get basedOnSchedule =>
      'Ձեր ժամանակացույցի համաձայն, կենտրոնացեք \"Ավարտել նախագծի առաջարկը\" հաջորդ 25 րոպեի ընթացքում: Սա ձեր ամենաբարձր առաջնահերթության առաջադրանքն է:';

  @override
  String get noPlannedTasksYet =>
      'Դեռևս նախատեսված առաջադրանքներ չկան: Գնացեք Պլանավորիչ՝ ձեր օրը կազմակերպելու համար:';

  @override
  String get morning => 'Առավոտ';

  @override
  String get afternoon => 'Կեսօր';

  @override
  String get evening => 'Երեկո';

  @override
  String get dropTaskHere => 'Թողեք առաջադրանքը այստեղ';

  @override
  String get dragTasksHere => 'Քաշեք առաջադրանքները այստեղ';

  @override
  String get unplannedTasks => 'Չնախատեսված առաջադրանքներ';

  @override
  String get min => 'ր';

  @override
  String get aiInsight => 'AI-ի պատկերացում';

  @override
  String get aiInsightMessage =>
      'Ձեր ամենաարդյունավետ ժամերը 13:00-15:00-ն են: Ես ձեր խորը աշխատանքի նիստը նախատեսել եմ այս ժամանակահատվածում:';

  @override
  String get timeEstimateOptional => 'Ընտրովի - օր. 30, 60, 120';

  @override
  String get pleaseLoginToAddTasks =>
      'Խնդրում ենք մուտք գործել առաջադրանքներ ավելացնելու և բոլոր գործառույթներին մուտք ունենալու համար:';

  @override
  String get askMeAnything => 'Հարցրեք ինձ ցանկացած բան...';

  @override
  String get relaxFor5Minutes => 'Հանգստացեք 5 րոպե, ապա վերադարձեք աշխատանքին';

  @override
  String youHaveUnplannedTasks(int count, String plural) {
    return 'Դուք ունեք $count չնախատեսված առաջադրանք$plural';
  }

  @override
  String get aleviCanHelpPlan =>
      'Alevi-ը կարող է օգնել ձեզ պլանավորել ձեր օրը — կամ դուք կարող եք դա անել ձեռքով:';

  @override
  String get aiPlanMyDay => 'AI-ն կպլանավորի իմ օրը';

  @override
  String get planManually => 'Պլանավորել ձեռքով';

  @override
  String plannedTasksSuccessfully(int count) {
    return 'Հաջողությամբ պլանավորվել է $count առաջադրանք:';
  }

  @override
  String failedToPlanTasks(String error) {
    return 'Առաջադրանքները պլանավորելը ձախողվեց: $error';
  }

  @override
  String get dragTasksToTimeBlocks =>
      'Քաշեք առաջադրանքները ժամանակային բլոկներ՝ ձեռքով պլանավորելու համար';

  @override
  String get aiSmartPlanner => 'AI Խելացի Պլանավորիչ';

  @override
  String get yourDay => 'Ձեր օրը';

  @override
  String get optimize => 'Օպտիմալացնել';

  @override
  String get aiCoachGreeting =>
      'Ողջույն: Ես ձեր AI արտադրողականության մարզիչն եմ: Ինչպե՞ս կարող եմ օգնել ձեզ հասնել ձեր նպատակներին այսօր:';

  @override
  String get feelingOverwhelmed =>
      'Ես զգում եմ, որ գերբեռնված եմ իմ առաջադրանքներով';

  @override
  String get aiCoachResponse =>
      'Հասկանում եմ: Եկեք միասին բաժանենք ամեն ինչ: Ո՞րն է ամենակարևոր առաջադրանքը, որը դուք պետք է ավարտեք այսօր:';

  @override
  String get aiCoachGenericResponse =>
      'Սա հիանալի հարց է: Թույլ տվեք օգնել ձեզ դրանում...';

  @override
  String get stayFocused => 'Մնացեք կենտրոնացված';

  @override
  String get takeABreak => 'Take a Break';

  @override
  String get priorityLow => 'Ցածր';

  @override
  String get priorityMedium => 'Միջին';

  @override
  String get priorityHigh => 'Բարձր';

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
  String get todaysProgress => 'Այսօրվա առաջընթաց';

  @override
  String tasksCompleted(int completed, int total) {
    return '$completed $total առաջադրանքներից ավարտված';
  }

  @override
  String get aiConversation => 'AI զրույց';

  @override
  String get whatShouldIDoNow => 'Ի՞նչ պետք է անեմ հիմա:';

  @override
  String get afterBreakMessage =>
      'Դրանից հետո 5 րոպե հանգստացեք, ապա զբաղվեք \"Էլ. նամակների ակնարկով\" - դա արագ է և ձեզ թափ կտա:';

  @override
  String get intentionHint =>
      'օր. Ավարտել ներածության գրությունը, Դիտարկել 3 գլուխ, Ավարտել դիզայնի մակետը...';

  @override
  String get exampleIntentionText =>
      'Ավարտել ներածության գրությունը\nԴիտարկել 3 գլուխ\nԱվարտել դիզայնի մակետը';

  @override
  String get focus => 'Կենտրոնացում';

  @override
  String get breakMode => 'Դադար';

  @override
  String get aiCoach => 'AI մարզիչ';

  @override
  String get online => 'Առցանց';

  @override
  String get forgotPasswordTitle => 'Մոռացե՞լ եք գաղտնաբառը';

  @override
  String get noCompletedTasksYet => 'Դեռևս ավարտված առաջադրանքներ չկան';

  @override
  String get noDate => 'Ամսաթիվ չկա';

  @override
  String get yesterday => 'Երեկ';

  @override
  String get weeklyReport => 'Շաբաթական հաշվետվություն';

  @override
  String get tasksDone => 'Ավարտված';

  @override
  String get progress => 'Առաջընթաց';

  @override
  String get whatsNext => 'Ի՞նչ է հաջորդը:';

  @override
  String get next25Min => 'Հաջորդ 25 ր';

  @override
  String get afterBreak => 'Դադարից հետո';

  @override
  String get high => 'Բարձր';

  @override
  String get medium => 'Միջին';

  @override
  String get low => 'Ցածր';

  @override
  String get minimumEstimationRequired => 'Նվազագույն գնահատականը 10 րոպե է';

  @override
  String get estimateRequired => 'Պահանջվում է գնահատական';

  @override
  String get estimateRequiredMessage =>
      'Դուք պետք է գնահատեք այս առաջադրանքը նախքան այն սկսելը';

  @override
  String get selectEstimate => 'Ընտրել գնահատական';

  @override
  String get customEstimate => 'Պատվերով';

  @override
  String get minutes => 'րոպե';

  @override
  String get hours => 'ժամ';

  @override
  String get setEstimate => 'Սահմանել գնահատական';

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
}

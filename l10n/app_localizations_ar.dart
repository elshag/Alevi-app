// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'MindPilot';

  @override
  String get home => 'الرئيسية';

  @override
  String get planner => 'المخطط';

  @override
  String get coach => 'المدرب';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get welcomeBack => 'مرحباً بعودتك';

  @override
  String get welcome => 'مرحباً!';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get signUp => 'التسجيل';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get dontHaveAccount => 'ليس لديك حساب؟ ';

  @override
  String get alreadyHaveAccount => 'لديك حساب بالفعل؟ ';

  @override
  String get rememberPassword => 'تتذكر كلمة المرور؟ ';

  @override
  String get backToLogin => 'العودة لتسجيل الدخول';

  @override
  String get sendResetLink => 'إرسال رابط إعادة التعيين';

  @override
  String get emailSent => 'تم إرسال البريد';

  @override
  String emailSentMessage(String email) {
    return 'لقد أرسلنا رابط إعادة تعيين كلمة المرور إلى $email';
  }

  @override
  String get enterEmailReset =>
      'أدخل عنوان بريدك الإلكتروني وسنرسل لك رابطاً لإعادة تعيين كلمة المرور.';

  @override
  String get passwordsDoNotMatch => 'كلمات المرور غير متطابقة';

  @override
  String get loginToAccessProfile =>
      'سجل الدخول للوصول إلى ملفك الشخصي وإدارة حسابك';

  @override
  String get createAccountAction => 'إنشاء حساب';

  @override
  String get newTask => 'مهمة جديدة';

  @override
  String get taskTitle => 'عنوان المهمة';

  @override
  String get whatNeedsToBeDone => 'ما الذي يجب إنجازه؟';

  @override
  String get description => 'الوصف';

  @override
  String get addDetails => 'أضف التفاصيل...';

  @override
  String get timeEstimate => 'تقدير الوقت (بالدقائق) *';

  @override
  String get timeEstimateExample => 'مثلاً: 30، 60، 120';

  @override
  String get priority => 'الأولوية';

  @override
  String get quickOptions => 'خيارات سريعة';

  @override
  String get setDueDate => 'تعيين الموعد النهائي';

  @override
  String get today => 'اليوم';

  @override
  String get setReminder => 'تعيين تذكير';

  @override
  String get none => 'لا شيء';

  @override
  String get createTask => 'إنشاء مهمة';

  @override
  String get focusMode => 'وضع التركيز';

  @override
  String get smartPlan => 'خطة ذكية';

  @override
  String get quickActions => 'إجراءات سريعة';

  @override
  String get yourTasks => 'مهامك';

  @override
  String get completed => 'مكتمل';

  @override
  String get totalTasks => 'إجمالي المهام';

  @override
  String get tasksStory => 'قصة المهام';

  @override
  String get viewCompletedTasks => 'عرض المهام المكتملة';

  @override
  String get settings => 'الإعدادات';

  @override
  String get managePreferences => 'إدارة التفضيلات';

  @override
  String get settingsComingSoon => 'الإعدادات قريباً!';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get signOut => 'تسجيل الخروج من حسابك';

  @override
  String get logoutConfirm => 'هل أنت متأكد أنك تريد تسجيل الخروج؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get pleaseLoginToAccessCoach => 'يرجى تسجيل الدخول للوصول إلى المدرب';

  @override
  String get loginToChatWithCoach =>
      'سجل الدخول للدردشة مع مدربك بالذكاء الاصطناعي';

  @override
  String get loginToSendMessages => 'سجل الدخول لإرسال الرسائل';

  @override
  String get pleaseLoginToAccessPlanner =>
      'يرجى تسجيل الدخول للوصول إلى المخطط';

  @override
  String get loginToViewSchedule => 'سجل الدخول لعرض وتحسين جدولك';

  @override
  String get loginRequired => 'تسجيل الدخول مطلوب';

  @override
  String get focusIntention => 'نية التركيز';

  @override
  String get setIntention => 'تعيين النية';

  @override
  String get whatDoYouWantToAchieve => 'ماذا تريد أن تحقق في هذه الـ 25 دقيقة؟';

  @override
  String get examples => 'أمثلة';

  @override
  String get exampleIntention1 => 'إنهاء كتابة المقدمة';

  @override
  String get exampleIntention2 => 'مراجعة 3 فصول';

  @override
  String get exampleIntention3 => 'إكمال نموذج التصميم';

  @override
  String get startFocus => 'بدء التركيز';

  @override
  String get focusReflection => 'تأمل التركيز';

  @override
  String get reflection => 'التأمل';

  @override
  String get takeMomentToReflect => 'خذ لحظة للتفكير في جلسة التركيز الخاصة بك';

  @override
  String get yourIntention => 'نيتك';

  @override
  String get howDidItGo => 'كيف سارت الأمور؟';

  @override
  String get reflectionQuestion =>
      'هل حققت نيتك، أم كان هناك شيء عرقل الطريق؟ شارك أفكارك وتأملاتك.';

  @override
  String get shareYourThoughts => 'شارك أفكارك...';

  @override
  String get skip => 'تخطي';

  @override
  String get complete => 'إكمال';

  @override
  String get timeAboutToExpire => '⏰ وقتك على وشك الانتهاء! متبقي 10 ثوانٍ...';

  @override
  String get focusFor25Minutes =>
      'ركز لمدة 25 دقيقة، ثم خذ استراحة لمدة 5 دقائق';

  @override
  String get welcomeToMindPilot => 'مرحباً بك في MindPilot';

  @override
  String get welcomeDescription =>
      'رفيقك الشخصي للإنتاجية الذي يساعدك على البقاء مركزاً ومنظماً وتحقيق أهدافك.';

  @override
  String get focusAchieve => 'التركيز والإنجاز';

  @override
  String get focusAchieveDescription =>
      'استخدم مؤقت التركيز لدينا للقضاء على المشتتات وإكمال مهامك الأكثر أهمية بتركيز عميق.';

  @override
  String get planYourSuccess => 'خطط لنجاحك';

  @override
  String get planYourSuccessDescription =>
      'نظم مهامك، حدد جدول يومك، واحصل على رؤى مدعومة بالذكاء الاصطناعي لتعظيم إنتاجيتك.';

  @override
  String get getStarted => 'ابدأ';

  @override
  String get next => 'التالي';

  @override
  String get completeSomeTasks => 'أكمل بعض المهام لرؤيتها هنا';

  @override
  String get stopGuessing => 'توقف عن التخمين\nماذا تفعل بعد ذلك';

  @override
  String get letAiPlanYourDay => 'دع الذكاء الاصطناعي يخطط ليومك في ثوانٍ';

  @override
  String get whatYoullGet => 'ما ستحصل عليه';

  @override
  String get aiPlanning => 'التخطيط بالذكاء الاصطناعي';

  @override
  String get aiPlanningDescription => 'يومك مخطط في ثوانٍ';

  @override
  String get clearPriorities => 'أولويات واضحة';

  @override
  String get clearPrioritiesDescription => 'اعرف بالضبط ماذا تفعل بعد ذلك';

  @override
  String get lessStress => 'إجهاد أقل';

  @override
  String get lessStressDescription => 'مزيد من التقدم، إرهاق أقل';

  @override
  String get trackProgress => 'تتبع التقدم';

  @override
  String get trackProgressDescription => 'شاهد تحسن تركيزك أسبوعياً';

  @override
  String get endWithClarity => 'انتهِ بوضوح';

  @override
  String get endWithClarityDescription =>
      'لا مزيد من الشعور بالذنب في نهاية اليوم';

  @override
  String get seeItInAction => 'شاهده في العمل';

  @override
  String get chooseYourPlan => 'اختر خطتك';

  @override
  String get monthly => 'شهري';

  @override
  String get annual => 'سنوي';

  @override
  String get save50 => 'وفر 50%';

  @override
  String get sevenDayFreeTrial => 'تجربة مجانية لمدة 7 أيام';

  @override
  String get cancelAnytime => 'إلغاء في أي وقت • بدون التزام';

  @override
  String get user => 'المستخدم';

  @override
  String get focusTime => 'وقت التركيز';

  @override
  String get focusImprovement => 'تحسين التركيز';

  @override
  String get completeProjectProposal => 'إكمال اقتراح المشروع';

  @override
  String get basedOnSchedule =>
      'بناءً على جدولك، ركز على \"إكمال اقتراح المشروع\" للـ 25 دقيقة القادمة. إنها مهمتك ذات الأولوية الأعلى.';
}

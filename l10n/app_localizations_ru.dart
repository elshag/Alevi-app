// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'MindPilot';

  @override
  String get home => 'Главная';

  @override
  String get planner => 'Планировщик';

  @override
  String get coach => 'Тренер';

  @override
  String get profile => 'Профиль';

  @override
  String get login => 'Войти';

  @override
  String get welcomeBack => 'С возвращением';

  @override
  String get welcome => 'Добро пожаловать!';

  @override
  String get createAccount => 'Создать аккаунт';

  @override
  String get signUp => 'Зарегистрироваться';

  @override
  String get forgotPassword => 'Забыли пароль?';

  @override
  String get email => 'Электронная почта';

  @override
  String get password => 'Пароль';

  @override
  String get confirmPassword => 'Подтвердите пароль';

  @override
  String get fullName => 'Полное имя';

  @override
  String get dontHaveAccount => 'Нет аккаунта? ';

  @override
  String get alreadyHaveAccount => 'Уже есть аккаунт? ';

  @override
  String get rememberPassword => 'Помните пароль? ';

  @override
  String get backToLogin => 'Вернуться к входу';

  @override
  String get sendResetLink => 'Отправить ссылку для сброса';

  @override
  String get emailSent => 'Письмо отправлено';

  @override
  String emailSentMessage(String email) {
    return 'Мы отправили ссылку для сброса пароля на $email';
  }

  @override
  String get enterEmailReset =>
      'Введите адрес электронной почты, и мы отправим вам ссылку для сброса пароля.';

  @override
  String get passwordsDoNotMatch => 'Пароли не совпадают';

  @override
  String get loginToAccessProfile =>
      'Войдите, чтобы получить доступ к профилю и управлять аккаунтом';

  @override
  String get createAccountAction => 'Создать аккаунт';

  @override
  String get newTask => 'Новая задача';

  @override
  String get taskTitle => 'Название задачи';

  @override
  String get whatNeedsToBeDone => 'Что нужно сделать?';

  @override
  String get description => 'Описание';

  @override
  String get addDetails => 'Добавить детали...';

  @override
  String get timeEstimate => 'Оценка времени (минуты) *';

  @override
  String get timeEstimateExample => 'например: 30, 60, 120';

  @override
  String get priority => 'Приоритет';

  @override
  String get quickOptions => 'Быстрые настройки';

  @override
  String get setDueDate => 'Установить срок';

  @override
  String get today => 'Сегодня';

  @override
  String get setReminder => 'Установить напоминание';

  @override
  String get none => 'Нет';

  @override
  String get createTask => 'Создать задачу';

  @override
  String get focusMode => 'Режим фокуса';

  @override
  String get smartPlan => 'Умный план';

  @override
  String get quickActions => 'Быстрые действия';

  @override
  String get yourTasks => 'Ваши задачи';

  @override
  String get completed => 'Выполнено';

  @override
  String get totalTasks => 'Всего задач';

  @override
  String get tasksStory => 'История задач';

  @override
  String get viewCompletedTasks => 'Просмотр выполненных задач';

  @override
  String get settings => 'Настройки';

  @override
  String get managePreferences => 'Управление настройками';

  @override
  String get settingsComingSoon => 'Настройки скоро появятся!';

  @override
  String get logout => 'Выйти';

  @override
  String get signOut => 'Выйти из аккаунта';

  @override
  String get logoutConfirm => 'Вы уверены, что хотите выйти?';

  @override
  String get cancel => 'Отмена';

  @override
  String get pleaseLoginToAccessCoach =>
      'Пожалуйста, войдите для доступа к Тренеру';

  @override
  String get loginToChatWithCoach =>
      'Войдите, чтобы общаться с вашим ИИ-тренером';

  @override
  String get loginToSendMessages => 'Войдите, чтобы отправлять сообщения';

  @override
  String get pleaseLoginToAccessPlanner =>
      'Пожалуйста, войдите для доступа к Планировщику';

  @override
  String get loginToViewSchedule =>
      'Войдите, чтобы просматривать и оптимизировать расписание';

  @override
  String get loginRequired => 'Требуется вход';

  @override
  String get focusIntention => 'Намерение фокуса';

  @override
  String get setIntention => 'Установить намерение';

  @override
  String get whatDoYouWantToAchieve => 'Что вы хотите достичь за эти 25 минут?';

  @override
  String get examples => 'Примеры';

  @override
  String get exampleIntention1 => 'Закончить написание введения';

  @override
  String get exampleIntention2 => 'Просмотреть 3 главы';

  @override
  String get exampleIntention3 => 'Завершить макет дизайна';

  @override
  String get startFocus => 'Начать фокус';

  @override
  String get focusReflection => 'Размышление о фокусе';

  @override
  String get reflection => 'Размышление';

  @override
  String get takeMomentToReflect =>
      'Сделайте паузу, чтобы поразмышлять о сессии фокуса';

  @override
  String get yourIntention => 'Ваше намерение';

  @override
  String get howDidItGo => 'Как прошло?';

  @override
  String get reflectionQuestion =>
      'Достигли ли вы своего намерения, или что-то помешало? Поделитесь своими мыслями и размышлениями.';

  @override
  String get shareYourThoughts => 'Поделитесь своими мыслями...';

  @override
  String get skip => 'Пропустить';

  @override
  String get complete => 'Завершить';

  @override
  String get timeAboutToExpire =>
      '⏰ Ваше время скоро истечет! Осталось 10 секунд...';

  @override
  String get focusFor25Minutes =>
      'Сфокусируйтесь на 25 минут, затем сделайте 5-минутный перерыв';

  @override
  String get welcomeToMindPilot => 'Добро пожаловать в MindPilot';

  @override
  String get welcomeDescription =>
      'Ваш личный помощник по продуктивности, который помогает оставаться сосредоточенным, организованным и достигать целей.';

  @override
  String get focusAchieve => 'Фокус и достижения';

  @override
  String get focusAchieveDescription =>
      'Используйте наш таймер фокуса, чтобы устранить отвлечения и выполнить самые важные задачи с глубокой концентрацией.';

  @override
  String get planYourSuccess => 'Спланируйте свой успех';

  @override
  String get planYourSuccessDescription =>
      'Организуйте задачи, распланируйте день и получайте ИИ-инсайты для максимизации продуктивности.';

  @override
  String get getStarted => 'Начать';

  @override
  String get next => 'Далее';

  @override
  String get completeSomeTasks =>
      'Выполните несколько задач, чтобы увидеть их здесь';

  @override
  String get stopGuessing => 'Перестаньте гадать\nчто делать дальше';

  @override
  String get letAiPlanYourDay =>
      'Позвольте ИИ спланировать ваш день за секунды';

  @override
  String get whatYoullGet => 'Что вы получите';

  @override
  String get aiPlanning => 'ИИ-планирование';

  @override
  String get aiPlanningDescription => 'Ваш день спланирован за секунды';

  @override
  String get clearPriorities => 'Четкие приоритеты';

  @override
  String get clearPrioritiesDescription => 'Точно знайте, что делать дальше';

  @override
  String get lessStress => 'Меньше стресса';

  @override
  String get lessStressDescription => 'Больше прогресса, меньше выгорания';

  @override
  String get trackProgress => 'Отслеживание прогресса';

  @override
  String get trackProgressDescription => 'Видите улучшение фокуса еженедельно';

  @override
  String get endWithClarity => 'Завершение с ясностью';

  @override
  String get endWithClarityDescription => 'Больше никакой вины в конце дня';

  @override
  String get seeItInAction => 'Посмотрите в действии';

  @override
  String get chooseYourPlan => 'Выберите план';

  @override
  String get monthly => 'Ежемесячно';

  @override
  String get annual => 'Ежегодно';

  @override
  String get save50 => 'Сэкономьте 50%';

  @override
  String get sevenDayFreeTrial => '7-дневная бесплатная пробная версия';

  @override
  String get cancelAnytime => 'Отмена в любое время • Без обязательств';

  @override
  String get user => 'Пользователь';

  @override
  String get focusTime => 'Время фокуса';

  @override
  String get focusImprovement => 'Улучшение фокуса';

  @override
  String get completeProjectProposal => 'Завершить предложение проекта';

  @override
  String get basedOnSchedule =>
      'Согласно вашему расписанию, сосредоточьтесь на \"Завершить предложение проекта\" в течение следующих 25 минут. Это ваша задача с наивысшим приоритетом.';
}

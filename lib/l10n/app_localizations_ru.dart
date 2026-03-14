// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Alevi';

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
  String get taskTitleRequired => 'Название задачи *';

  @override
  String get whatNeedsToBeDone => 'Что нужно сделать?';

  @override
  String get description => 'Описание';

  @override
  String get addDetails => 'Добавить детали...';

  @override
  String get timeEstimate => 'Оценка времени (минуты)';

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
  String get yourTasks => 'В процессе';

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
  String get languages => 'Языки';

  @override
  String get notifications => 'Уведомления';

  @override
  String get manageNotifications => 'Управление настройками уведомлений';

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
  String focusFor(int minutes) {
    return 'Сфокусируйтесь на $minutes минут';
  }

  @override
  String get welcomeToAlevi => 'Добро пожаловать в Alevi';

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

  @override
  String get noPlannedTasksYet =>
      'Планируемых задач пока нет. Перейдите в Планировщик, чтобы организовать свой день!';

  @override
  String get morning => 'Утро';

  @override
  String get afternoon => 'День';

  @override
  String get evening => 'Вечер';

  @override
  String get dropTaskHere => 'Перетащите задачу сюда';

  @override
  String get dragTasksHere => 'Перетащите задачи сюда';

  @override
  String get unplannedTasks => 'Незапланированные задачи';

  @override
  String get min => 'мин';

  @override
  String get aiInsight => 'ИИ-инсайт';

  @override
  String get aiInsightMessage =>
      'Ваши самые продуктивные часы - с 13:00 до 15:00. Я запланировал вашу глубокую работу на это время.';

  @override
  String get timeEstimateOptional => 'Необязательно - например: 30, 60, 120';

  @override
  String get pleaseLoginToAddTasks =>
      'Пожалуйста, войдите, чтобы добавлять задачи и получать доступ ко всем функциям.';

  @override
  String get signInToSeeYourTasks =>
      'Войдите, чтобы видеть свои задачи и прогресс.';

  @override
  String get loginToCreateTask => 'Войдите, чтобы создавать задачи';

  @override
  String get whatYouGetAfterLogin =>
      'После входа вы получите: задачи, планировщик, отслеживание прогресса и многое другое.';

  @override
  String get askMeAnything => 'Спросите меня что угодно...';

  @override
  String get relaxFor5Minutes =>
      'Расслабьтесь на 5 минут, затем вернитесь к работе';

  @override
  String get selectDuration => 'Select duration';

  @override
  String youHaveUnplannedTasks(int count, String plural) {
    return 'У вас $count незапланированная задача$plural';
  }

  @override
  String get aleviCanHelpPlan =>
      'Alevi может помочь вам спланировать день — или вы можете сделать это вручную.';

  @override
  String get aiPlanMyDay => 'ИИ спланирует мой день';

  @override
  String get planManually => 'Планировать вручную';

  @override
  String plannedTasksSuccessfully(int count) {
    return 'Успешно запланировано $count задач!';
  }

  @override
  String failedToPlanTasks(String error) {
    return 'Не удалось запланировать задачи: $error';
  }

  @override
  String get dragTasksToTimeBlocks =>
      'Перетащите задачи в временные блоки для ручного планирования';

  @override
  String get aiSmartPlanner => 'ИИ Умный Планировщик';

  @override
  String get yourDay => 'Ваш день';

  @override
  String get optimize => 'Оптимизировать';

  @override
  String get aiCoachGreeting =>
      'Привет! Я ваш ИИ-тренер по продуктивности. Как я могу помочь вам достичь ваших целей сегодня?';

  @override
  String get feelingOverwhelmed =>
      'Я чувствую себя перегруженным своими задачами';

  @override
  String get aiCoachResponse =>
      'Я понимаю. Давайте разберем все вместе. Какая самая важная задача, которую вам нужно выполнить сегодня?';

  @override
  String get aiCoachGenericResponse =>
      'Отличный вопрос! Позвольте мне помочь вам с этим...';

  @override
  String get stayFocused => 'Оставайтесь сосредоточенными';

  @override
  String get takeABreak => 'Сделать перерыв';

  @override
  String get priorityLow => 'Низкий';

  @override
  String get priorityMedium => 'Средний';

  @override
  String get priorityHigh => 'Высокий';

  @override
  String get statusTodo => 'К выполнению';

  @override
  String get statusPlanned => 'Запланировано';

  @override
  String get statusInProgress => 'В процессе';

  @override
  String get statusCompleted => 'Выполнено';

  @override
  String get statusPartial => 'Частично';

  @override
  String get todaysProgress => 'Прогресс за сегодня';

  @override
  String tasksCompleted(int completed, int total) {
    return '$completed из $total задач выполнено';
  }

  @override
  String get aiConversation => 'ИИ-разговор';

  @override
  String get whatShouldIDoNow => 'Что мне делать сейчас?';

  @override
  String get afterBreakMessage =>
      'После этого сделайте 5-минутный перерыв, затем займитесь \"Проверкой электронной почты\" - это быстро и даст вам импульс.';

  @override
  String get intentionHint =>
      'например: Закончить написание введения, Просмотреть 3 главы, Завершить макет дизайна...';

  @override
  String get exampleIntentionText =>
      'Закончить написание введения\nПросмотреть 3 главы\nЗавершить макет дизайна';

  @override
  String get focus => 'Фокус';

  @override
  String get breakMode => 'Перерыв';

  @override
  String get aiCoach => 'ИИ-тренер';

  @override
  String get online => 'В сети';

  @override
  String get forgotPasswordTitle => 'Забыли пароль';

  @override
  String get noCompletedTasksYet => 'Пока нет выполненных задач';

  @override
  String get noDate => 'Нет даты';

  @override
  String get yesterday => 'Вчера';

  @override
  String get weeklyReport => 'Еженедельный отчет';

  @override
  String get tasksDone => 'Завершено';

  @override
  String get progress => 'Прогресс';

  @override
  String get whatsNext => 'Что дальше?';

  @override
  String get next25Min => 'Следующие 25 мин';

  @override
  String get afterBreak => 'После перерыва';

  @override
  String get high => 'Высокий';

  @override
  String get medium => 'Средний';

  @override
  String get low => 'Низкий';

  @override
  String get minimumEstimationRequired =>
      'Минимальная оценка составляет 10 минут';

  @override
  String get estimateRequired => 'Требуется оценка';

  @override
  String get estimateRequiredMessage =>
      'Вам нужно оценить эту задачу перед её началом';

  @override
  String get selectEstimate => 'Выбрать оценку';

  @override
  String get customEstimate => 'Пользовательская';

  @override
  String get minutes => 'минуты';

  @override
  String get hours => 'часы';

  @override
  String get setEstimate => 'Установить оценку';

  @override
  String get dayRange => 'Диапазон дней';

  @override
  String get setYourDayRange => 'Установить диапазон дней';

  @override
  String get dayRangeDescription =>
      'Настройте, когда начинается и заканчивается ваш рабочий день, и вашу ежедневную оценку';

  @override
  String get dayStartTime => 'Время начала дня';

  @override
  String get dayEndTime => 'Время окончания дня';

  @override
  String get dailyEstimate => 'Ежедневная оценка';

  @override
  String get dailyEstimateDescription =>
      'Сколько минут вы планируете работать в день?';

  @override
  String get editDayRange => 'Редактировать диапазон дней';

  @override
  String get saveDayRange => 'Сохранить диапазон дней';

  @override
  String get dayRangeSaved => 'Диапазон дней успешно сохранен';

  @override
  String dayRangeSavedWithTasksMoved(int count) {
    return 'Диапазон дней сохранён. $count задание(й) перенесено на следующий день, так как они были вне ваших новых активных часов.';
  }

  @override
  String get dayRangeNotSet => 'Не установлено';

  @override
  String get activeHoursCardTitle =>
      'Хотите, чтобы Alevi лучше понимал ваш день?';

  @override
  String get activeHoursCardMessage =>
      'Установите свои активные часы (занимает 10 секунд).';

  @override
  String get setActiveHours => 'Установить активные часы';

  @override
  String get notNow => 'Не сейчас';

  @override
  String get pleaseSelectDateAndTime => 'Пожалуйста, выберите и дату, и время';

  @override
  String get reminderMustBeInFuture =>
      'Напоминание должно быть установлено на будущую дату и время';

  @override
  String get tomorrow => 'Завтра';

  @override
  String get reminderEnabled => 'Напоминание включено';

  @override
  String get noReminder => 'Без напоминания';

  @override
  String get selectDate => 'Выбрать дату';

  @override
  String get selectTime => 'Выбрать время';

  @override
  String get selectADateRange => 'Выбрать диапазон дат';

  @override
  String selected(String start, String end) {
    return 'Выбрано: $start → $end';
  }

  @override
  String get planSelectedDays => 'Запланировать выбранные дни';

  @override
  String get previewPlan => 'Предпросмотр плана';

  @override
  String get applyPlan => 'Применить план';

  @override
  String get clearSelection => 'Очистить выбор';

  @override
  String overbookedBy(String time) {
    return 'Перезагружено на $time';
  }

  @override
  String get moveLeftoversToNextDay => 'Переместить остатки на следующий день?';

  @override
  String days(int count) {
    return '$count дней';
  }

  @override
  String get appTagline => 'Ваш AI-компаньон для продуктивности';

  @override
  String get signInToContinue => 'Войдите, чтобы продолжить свой путь';

  @override
  String get continueWithGoogle => 'Продолжить с Google';

  @override
  String get secureAuthentication => 'Безопасная аутентификация';

  @override
  String get termsAndPrivacy =>
      'Продолжая, вы соглашаетесь с Условиями обслуживания и Политикой конфиденциальности Alevi.';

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
    return 'Не удалось создать новый план: $error';
  }

  @override
  String failedToCreatePlan(String error) {
    return 'Не удалось создать план: $error';
  }

  @override
  String get noTasksToPlan => 'Нет задач для планирования';

  @override
  String get createTasksFirstMessage =>
      'Сначала создайте несколько задач, затем ИИ поможет вам спланировать день';

  @override
  String get unscheduledTasks => 'Незапланированные задачи';

  @override
  String get tapToExpand => 'Нажмите, чтобы развернуть';

  @override
  String get noEstimate => 'Нет оценки';

  @override
  String get schedule => 'Запланировать';

  @override
  String get addTask => '+ Добавить задачу';

  @override
  String get failedToSaveDayRange => 'Не удалось сохранить диапазон дня';

  @override
  String get editManually => 'Редактировать вручную';

  @override
  String get tryAnother => 'Попробовать другой';

  @override
  String get notPlanned => 'Не запланировано';

  @override
  String get unplanned => 'Незапланированные';

  @override
  String get youCanNowFocus => 'Теперь вы можете сосредоточиться на важном';

  @override
  String tasksAcrossDays(int count, int days, String plural) {
    return '$count задач за $days день$plural';
  }
}

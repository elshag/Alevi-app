// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Alevi';

  @override
  String get home => 'Inicio';

  @override
  String get planner => 'Planificador';

  @override
  String get coach => 'Entrenador';

  @override
  String get profile => 'Perfil';

  @override
  String get login => 'Iniciar sesión';

  @override
  String get welcomeBack => 'Bienvenido de nuevo';

  @override
  String get welcome => '¡Bienvenido!';

  @override
  String get createAccount => 'Crear cuenta';

  @override
  String get signUp => 'Registrarse';

  @override
  String get forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get confirmPassword => 'Confirmar contraseña';

  @override
  String get fullName => 'Nombre completo';

  @override
  String get dontHaveAccount => '¿No tienes una cuenta? ';

  @override
  String get alreadyHaveAccount => '¿Ya tienes una cuenta? ';

  @override
  String get rememberPassword => '¿Recuerdas tu contraseña? ';

  @override
  String get backToLogin => 'Volver a iniciar sesión';

  @override
  String get sendResetLink => 'Enviar enlace de restablecimiento';

  @override
  String get emailSent => 'Correo enviado';

  @override
  String emailSentMessage(String email) {
    return 'Hemos enviado un enlace para restablecer tu contraseña a $email';
  }

  @override
  String get enterEmailReset =>
      'Ingresa tu dirección de correo electrónico y te enviaremos un enlace para restablecer tu contraseña.';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden';

  @override
  String get loginToAccessProfile =>
      'Inicia sesión para acceder a tu perfil y gestionar tu cuenta';

  @override
  String get createAccountAction => 'Crear cuenta';

  @override
  String get newTask => 'Nueva tarea';

  @override
  String get taskTitle => 'Título de la tarea';

  @override
  String get taskTitleRequired => 'Título de la tarea *';

  @override
  String get whatNeedsToBeDone => '¿Qué necesita hacerse?';

  @override
  String get description => 'Descripción';

  @override
  String get addDetails => 'Agregar detalles...';

  @override
  String get timeEstimate => 'Estimación de tiempo (minutos)';

  @override
  String get timeEstimateExample => 'ej: 30, 60, 120';

  @override
  String get priority => 'Prioridad';

  @override
  String get quickOptions => 'Opciones rápidas';

  @override
  String get setDueDate => 'Establecer fecha límite';

  @override
  String get today => 'Hoy';

  @override
  String get setReminder => 'Establecer recordatorio';

  @override
  String get none => 'Ninguno';

  @override
  String get createTask => 'Crear tarea';

  @override
  String get focusMode => 'Modo de concentración';

  @override
  String get smartPlan => 'Plan inteligente';

  @override
  String get quickActions => 'Acciones rápidas';

  @override
  String get yourTasks => 'En curso';

  @override
  String get completed => 'Completado';

  @override
  String get totalTasks => 'Total de tareas';

  @override
  String get tasksStory => 'Historial de tareas';

  @override
  String get viewCompletedTasks => 'Ver tus tareas completadas';

  @override
  String get settings => 'Configuración';

  @override
  String get managePreferences => 'Gestionar tus preferencias';

  @override
  String get settingsComingSoon =>
      '¡La configuración estará disponible pronto!';

  @override
  String get languages => 'Idiomas';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get manageNotifications =>
      'Gestionar tus preferencias de notificaciones';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get signOut => 'Cerrar sesión de tu cuenta';

  @override
  String get logoutConfirm => '¿Estás seguro de que quieres cerrar sesión?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get pleaseLoginToAccessCoach =>
      'Por favor, inicia sesión para acceder al Entrenador';

  @override
  String get loginToChatWithCoach =>
      'Inicia sesión para chatear con tu entrenador de IA';

  @override
  String get loginToSendMessages => 'Inicia sesión para enviar mensajes';

  @override
  String get pleaseLoginToAccessPlanner =>
      'Por favor, inicia sesión para acceder al Planificador';

  @override
  String get loginToViewSchedule =>
      'Inicia sesión para ver y optimizar tu horario';

  @override
  String get loginRequired => 'Inicio de sesión requerido';

  @override
  String get focusIntention => 'Intención de concentración';

  @override
  String get setIntention => 'Establecer intención';

  @override
  String get whatDoYouWantToAchieve =>
      '¿Qué quieres lograr en estos 25 minutos?';

  @override
  String get examples => 'Ejemplos';

  @override
  String get exampleIntention1 => 'Terminar de escribir la introducción';

  @override
  String get exampleIntention2 => 'Revisar 3 capítulos';

  @override
  String get exampleIntention3 => 'Completar el mockup del diseño';

  @override
  String get startFocus => 'Iniciar concentración';

  @override
  String get focusReflection => 'Reflexión de concentración';

  @override
  String get reflection => 'Reflexión';

  @override
  String get takeMomentToReflect =>
      'Tómate un momento para reflexionar sobre tu sesión de concentración';

  @override
  String get yourIntention => 'Tu intención';

  @override
  String get howDidItGo => '¿Cómo te fue?';

  @override
  String get reflectionQuestion =>
      '¿Lograste tu intención, o hubo algo que se interpuso? Comparte tus pensamientos y reflexiones.';

  @override
  String get shareYourThoughts => 'Comparte tus pensamientos...';

  @override
  String get skip => 'Omitir';

  @override
  String get complete => 'Completar';

  @override
  String get timeAboutToExpire =>
      '⏰ ¡Tu tiempo está a punto de expirar! Quedan 10 segundos...';

  @override
  String get focusFor25Minutes =>
      'Concéntrate durante 25 minutos, luego toma un descanso de 5 minutos';

  @override
  String focusFor(int minutes) {
    return 'Concéntrate durante $minutes minutos';
  }

  @override
  String get welcomeToAlevi => 'Bienvenido a Alevi';

  @override
  String get welcomeDescription =>
      'Tu compañero personal de productividad que te ayuda a mantenerte concentrado, organizado y alcanzar tus objetivos.';

  @override
  String get focusAchieve => 'Concentración y logros';

  @override
  String get focusAchieveDescription =>
      'Usa nuestro temporizador de concentración para eliminar distracciones y completar tus tareas más importantes con concentración profunda.';

  @override
  String get planYourSuccess => 'Planifica tu éxito';

  @override
  String get planYourSuccessDescription =>
      'Organiza tus tareas, programa tu día y obtén insights impulsados por IA para maximizar tu productividad.';

  @override
  String get getStarted => 'Comenzar';

  @override
  String get next => 'Siguiente';

  @override
  String get completeSomeTasks => 'Completa algunas tareas para verlas aquí';

  @override
  String get stopGuessing => 'Deja de adivinar\nqué hacer a continuación';

  @override
  String get letAiPlanYourDay => 'Deja que la IA planifique tu día en segundos';

  @override
  String get whatYoullGet => 'Lo que obtendrás';

  @override
  String get aiPlanning => 'Planificación con IA';

  @override
  String get aiPlanningDescription => 'Tu día planificado en segundos';

  @override
  String get clearPriorities => 'Prioridades claras';

  @override
  String get clearPrioritiesDescription =>
      'Sabe exactamente qué hacer a continuación';

  @override
  String get lessStress => 'Menos estrés';

  @override
  String get lessStressDescription => 'Más progreso, menos agotamiento';

  @override
  String get trackProgress => 'Rastrear progreso';

  @override
  String get trackProgressDescription =>
      'Ve cómo mejora tu concentración semanalmente';

  @override
  String get endWithClarity => 'Termina con claridad';

  @override
  String get endWithClarityDescription => 'No más culpa al final del día';

  @override
  String get seeItInAction => 'Véalo en acción';

  @override
  String get chooseYourPlan => 'Elige tu plan';

  @override
  String get monthly => 'Mensual';

  @override
  String get annual => 'Anual';

  @override
  String get save50 => 'Ahorra 50%';

  @override
  String get sevenDayFreeTrial => 'Prueba gratuita de 7 días';

  @override
  String get cancelAnytime => 'Cancela en cualquier momento • Sin compromiso';

  @override
  String get user => 'Usuario';

  @override
  String get focusTime => 'Tiempo de concentración';

  @override
  String get focusImprovement => 'Mejora de concentración';

  @override
  String get completeProjectProposal => 'Completar propuesta del proyecto';

  @override
  String get basedOnSchedule =>
      'Según tu horario, concéntrate en \"Completar propuesta del proyecto\" durante los próximos 25 minutos. Es tu tarea de mayor prioridad.';

  @override
  String get noPlannedTasksYet =>
      'Aún no hay tareas planificadas. ¡Ve al Planificador para organizar tu día!';

  @override
  String get morning => 'Mañana';

  @override
  String get afternoon => 'Tarde';

  @override
  String get evening => 'Noche';

  @override
  String get dropTaskHere => 'Suelta la tarea aquí';

  @override
  String get dragTasksHere => 'Arrastra las tareas aquí';

  @override
  String get unplannedTasks => 'Tareas no planificadas';

  @override
  String get min => 'min';

  @override
  String get aiInsight => 'Perspectiva de IA';

  @override
  String get aiInsightMessage =>
      'Tus horas más productivas son entre 1-3 PM. He programado tu sesión de trabajo profundo durante este tiempo.';

  @override
  String get timeEstimateOptional => 'Opcional - ej: 30, 60, 120';

  @override
  String get pleaseLoginToAddTasks =>
      'Por favor, inicia sesión para agregar tareas y acceder a todas las funciones.';

  @override
  String get signInToSeeYourTasks =>
      'Inicia sesión para ver tus tareas y tu progreso.';

  @override
  String get loginToCreateTask => 'Inicia sesión para crear tareas';

  @override
  String get whatYouGetAfterLogin =>
      'Después de iniciar sesión tendrás: tus tareas, planificador, seguimiento de progreso y más.';

  @override
  String get askMeAnything => 'Pregúntame cualquier cosa...';

  @override
  String get relaxFor5Minutes =>
      'Relájate durante 5 minutos, luego vuelve al trabajo';

  @override
  String get selectDuration => 'Select duration';

  @override
  String youHaveUnplannedTasks(int count, String plural) {
    return 'Tienes $count tarea no planificada$plural';
  }

  @override
  String get aleviCanHelpPlan =>
      'Alevi puede ayudarte a planificar tu día — o puedes hacerlo manualmente.';

  @override
  String get aiPlanMyDay => 'IA planifica mi día';

  @override
  String get planManually => 'Planificar manualmente';

  @override
  String plannedTasksSuccessfully(int count) {
    return '¡$count tarea(s) planificada(s) con éxito!';
  }

  @override
  String failedToPlanTasks(String error) {
    return 'Error al planificar tareas: $error';
  }

  @override
  String get dragTasksToTimeBlocks =>
      'Arrastra las tareas a los bloques de tiempo para planificar manualmente';

  @override
  String get aiSmartPlanner => 'Planificador Inteligente de IA';

  @override
  String get yourDay => 'Tu día';

  @override
  String get optimize => 'Optimizar';

  @override
  String get aiCoachGreeting =>
      '¡Hola! Soy tu entrenador de productividad con IA. ¿Cómo puedo ayudarte a lograr tus objetivos hoy?';

  @override
  String get feelingOverwhelmed => 'Me siento abrumado con mis tareas';

  @override
  String get aiCoachResponse =>
      'Entiendo. Analicemos las cosas juntos. ¿Cuál es la tarea más importante que necesitas completar hoy?';

  @override
  String get aiCoachGenericResponse =>
      '¡Esa es una gran pregunta! Déjame ayudarte con eso...';

  @override
  String get stayFocused => 'Mantén el enfoque';

  @override
  String get takeABreak => 'Tomar un descanso';

  @override
  String get priorityLow => 'Baja';

  @override
  String get priorityMedium => 'Media';

  @override
  String get priorityHigh => 'Alta';

  @override
  String get statusTodo => 'Por hacer';

  @override
  String get statusPlanned => 'Planificado';

  @override
  String get statusInProgress => 'En progreso';

  @override
  String get statusCompleted => 'Completado';

  @override
  String get statusPartial => 'Parcial';

  @override
  String get todaysProgress => 'Progreso de hoy';

  @override
  String tasksCompleted(int completed, int total) {
    return '$completed de $total tareas completadas';
  }

  @override
  String get aiConversation => 'Conversación con IA';

  @override
  String get whatShouldIDoNow => '¿Qué debo hacer ahora?';

  @override
  String get afterBreakMessage =>
      'Después de eso, toma un descanso de 5 minutos, luego aborda \"Revisar correos\" - es rápido y te dará impulso.';

  @override
  String get intentionHint =>
      'ej: Terminar de escribir la introducción, Revisar 3 capítulos, Completar el mockup del diseño...';

  @override
  String get exampleIntentionText =>
      'Terminar de escribir la introducción\nRevisar 3 capítulos\nCompletar el mockup del diseño';

  @override
  String get focus => 'Enfoque';

  @override
  String get breakMode => 'Descanso';

  @override
  String get aiCoach => 'Entrenador de IA';

  @override
  String get online => 'En línea';

  @override
  String get forgotPasswordTitle => 'Olvidaste tu contraseña';

  @override
  String get noCompletedTasksYet => 'Aún no hay tareas completadas';

  @override
  String get noDate => 'Sin fecha';

  @override
  String get yesterday => 'Ayer';

  @override
  String get weeklyReport => 'Informe semanal';

  @override
  String get tasksDone => 'Finalizado';

  @override
  String get progress => 'Progreso';

  @override
  String get whatsNext => '¿Qué sigue?';

  @override
  String get next25Min => 'Próximos 25 min';

  @override
  String get afterBreak => 'Después del descanso';

  @override
  String get high => 'Alta';

  @override
  String get medium => 'Media';

  @override
  String get low => 'Baja';

  @override
  String get minimumEstimationRequired =>
      'La estimación mínima es de 10 minutos';

  @override
  String get estimateRequired => 'Estimación requerida';

  @override
  String get estimateRequiredMessage =>
      'Necesitas estimar esta tarea antes de comenzarla';

  @override
  String get selectEstimate => 'Seleccionar estimación';

  @override
  String get customEstimate => 'Personalizado';

  @override
  String get minutes => 'minutos';

  @override
  String get hours => 'horas';

  @override
  String get setEstimate => 'Establecer estimación';

  @override
  String get dayRange => 'Rango de días';

  @override
  String get setYourDayRange => 'Establecer tu rango de días';

  @override
  String get dayRangeDescription =>
      'Configura cuándo comienza y termina tu día laboral, y tu estimación diaria';

  @override
  String get dayStartTime => 'Hora de inicio del día';

  @override
  String get dayEndTime => 'Hora de fin del día';

  @override
  String get dailyEstimate => 'Estimación diaria';

  @override
  String get dailyEstimateDescription =>
      '¿Cuántos minutos estimas trabajar por día?';

  @override
  String get editDayRange => 'Editar rango de días';

  @override
  String get saveDayRange => 'Guardar rango de días';

  @override
  String get dayRangeSaved => 'Rango de días guardado exitosamente';

  @override
  String dayRangeSavedWithTasksMoved(int count) {
    return 'Rango de días guardado. $count tarea(s) se movieron al día siguiente porque estaban fuera de tus nuevas horas activas.';
  }

  @override
  String get dayRangeNotSet => 'No establecido';

  @override
  String get activeHoursCardTitle =>
      '¿Quieres que Alevi entienda mejor tu día?';

  @override
  String get activeHoursCardMessage =>
      'Establece tus horas activas (toma 10 segundos).';

  @override
  String get setActiveHours => 'Establecer horas activas';

  @override
  String get notNow => 'Ahora no';

  @override
  String get pleaseSelectDateAndTime =>
      'Por favor selecciona tanto la fecha como la hora';

  @override
  String get reminderMustBeInFuture =>
      'El recordatorio debe establecerse para una fecha y hora futuras';

  @override
  String get tomorrow => 'Mañana';

  @override
  String get reminderEnabled => 'Recordatorio activado';

  @override
  String get noReminder => 'Sin recordatorio';

  @override
  String get selectDate => 'Seleccionar fecha';

  @override
  String get selectTime => 'Seleccionar hora';

  @override
  String get selectADateRange => 'Seleccionar un rango de fechas';

  @override
  String selected(String start, String end) {
    return 'Seleccionado: $start → $end';
  }

  @override
  String get planSelectedDays => 'Planificar días seleccionados';

  @override
  String get previewPlan => 'Vista previa del plan';

  @override
  String get applyPlan => 'Aplicar plan';

  @override
  String get clearSelection => 'Limpiar selección';

  @override
  String overbookedBy(String time) {
    return 'Sobrecargado por $time';
  }

  @override
  String get moveLeftoversToNextDay => '¿Mover restos al día siguiente?';

  @override
  String days(int count) {
    return '$count días';
  }

  @override
  String get appTagline => 'Tu compañero de productividad con IA';

  @override
  String get signInToContinue => 'Inicia sesión para continuar tu viaje';

  @override
  String get continueWithGoogle => 'Continuar con Google';

  @override
  String get secureAuthentication => 'Autenticación segura';

  @override
  String get termsAndPrivacy =>
      'Al continuar, aceptas los Términos de Servicio y la Política de Privacidad de Alevi.';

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
    return 'Error al crear nuevo plan: $error';
  }

  @override
  String failedToCreatePlan(String error) {
    return 'Error al crear plan: $error';
  }

  @override
  String get noTasksToPlan => 'No hay tareas para planificar';

  @override
  String get createTasksFirstMessage =>
      'Crea algunas tareas primero, luego la IA puede ayudarte a planificar tu día';

  @override
  String get unscheduledTasks => 'Tareas no programadas';

  @override
  String get tapToExpand => 'Toca para expandir';

  @override
  String get noEstimate => 'Sin estimación';

  @override
  String get schedule => 'Programar';

  @override
  String get addTask => '+ Agregar tarea';

  @override
  String get failedToSaveDayRange => 'Error al guardar el rango del día';

  @override
  String get editManually => 'Editar manualmente';

  @override
  String get tryAnother => 'Probar otro';

  @override
  String get notPlanned => 'No planificado';

  @override
  String get unplanned => 'Sin planificar';

  @override
  String get youCanNowFocus => 'Ahora puedes concentrarte en lo que importa';

  @override
  String tasksAcrossDays(int count, int days, String plural) {
    return '$count tareas en $days día$plural';
  }
}

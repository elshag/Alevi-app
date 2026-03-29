// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:alevi/core/modules/dio_module.dart' as _i275;
import 'package:alevi/core/services/active_hours_service.dart' as _i670;
import 'package:alevi/core/services/ai_chat_service.dart' as _i334;
import 'package:alevi/core/services/ai_config_service.dart' as _i206;
import 'package:alevi/core/services/ai_focus_service.dart' as _i37;
import 'package:alevi/core/services/ai_planning_service.dart' as _i593;
import 'package:alevi/core/services/ai_service.dart' as _i491;
import 'package:alevi/core/services/ai_statistics_service.dart' as _i646;
import 'package:alevi/core/services/ai_task_creation_service.dart' as _i915;
import 'package:alevi/core/services/analytics_service.dart' as _i869;
import 'package:alevi/core/services/app_date_service.dart' as _i847;
import 'package:alevi/core/services/app_navigator.dart' as _i906;
import 'package:alevi/core/services/coach_conversation_persistence_service.dart'
    as _i456;
import 'package:alevi/core/services/coaching_message_service.dart' as _i820;
import 'package:alevi/core/services/focus_statistics_service.dart' as _i146;
import 'package:alevi/core/services/focus_timer_persistence_service.dart'
    as _i757;
import 'package:alevi/core/services/language_service.dart' as _i764;
import 'package:alevi/core/services/onboarding_service.dart' as _i392;
import 'package:alevi/core/services/paywall_service.dart' as _i350;
import 'package:alevi/core/services/push_notification_service.dart' as _i284;
import 'package:alevi/core/services/reminder_service.dart' as _i773;
import 'package:alevi/core/services/task_timer_service.dart' as _i516;
import 'package:alevi/data/datasources/api_service.dart' as _i57;
import 'package:alevi/data/datasources/focus_firestore_service.dart' as _i53;
import 'package:alevi/data/datasources/task_firestore_service.dart' as _i303;
import 'package:alevi/domain/stores/add_task_store.dart' as _i398;
import 'package:alevi/domain/stores/auth_store.dart' as _i505;
import 'package:alevi/domain/stores/coach_store.dart' as _i258;
import 'package:alevi/domain/stores/day_range_store.dart' as _i982;
import 'package:alevi/domain/stores/focus_reflection_store.dart' as _i437;
import 'package:alevi/domain/stores/focus_store.dart' as _i84;
import 'package:alevi/domain/stores/language_store.dart' as _i238;
import 'package:alevi/domain/stores/planner_store.dart' as _i925;
import 'package:alevi/domain/stores/subscription_store.dart' as _i974;
import 'package:alevi/domain/stores/task_store.dart' as _i226;
import 'package:alevi/domain/stores/timeline_store.dart' as _i422;
import 'package:alevi/presentation/navigation/app_router.dart' as _i972;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    gh.singleton<_i757.FocusTimerPersistenceService>(
      () => _i757.FocusTimerPersistenceService(),
    );
    gh.singleton<_i206.AiConfigService>(() => _i206.AiConfigService());
    gh.singleton<_i869.AnalyticsService>(() => _i869.AnalyticsService());
    gh.singleton<_i773.ReminderService>(() => _i773.ReminderService());
    gh.singleton<_i456.CoachConversationPersistenceService>(
      () => _i456.CoachConversationPersistenceService(),
    );
    gh.singleton<_i847.AppDateService>(() => _i847.AppDateService());
    gh.singleton<_i820.CoachingMessageService>(
      () => _i820.CoachingMessageService(),
    );
    gh.singleton<_i764.LanguageService>(() => _i764.LanguageService());
    gh.singleton<_i670.ActiveHoursService>(() => _i670.ActiveHoursService());
    gh.singleton<_i392.OnboardingService>(() => _i392.OnboardingService());
    gh.singleton<_i303.TaskFirestoreService>(
      () => _i303.TaskFirestoreService(),
    );
    gh.singleton<_i53.FocusFirestoreService>(
      () => _i53.FocusFirestoreService(),
    );
    gh.singleton<_i974.SubscriptionStore>(() => _i974.SubscriptionStore());
    gh.singleton<_i972.AppRouter>(() => _i972.AppRouter());
    gh.lazySingleton<_i361.Dio>(() => dioModule.dio());
    gh.singleton<_i284.PushNotificationService>(
      () => _i284.PushNotificationService(gh<_i820.CoachingMessageService>()),
    );
    gh.singleton<_i505.AuthStore>(
      () => _i505.AuthStore(gh<_i974.SubscriptionStore>()),
    );
    gh.singleton<_i491.AiService>(
      () => _i491.AiService(gh<_i206.AiConfigService>(), gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i57.ApiService>(
      () => dioModule.apiService(gh<_i361.Dio>()),
    );
    gh.singleton<_i646.AiStatisticsService>(
      () => _i646.AiStatisticsService(gh<_i491.AiService>()),
    );
    gh.singleton<_i37.AiFocusService>(
      () => _i37.AiFocusService(gh<_i491.AiService>()),
    );
    gh.singleton<_i334.AiChatService>(
      () => _i334.AiChatService(gh<_i491.AiService>()),
    );
    gh.singleton<_i915.AiTaskCreationService>(
      () => _i915.AiTaskCreationService(gh<_i491.AiService>()),
    );
    gh.singleton<_i516.TaskTimerService>(
      () => _i516.TaskTimerService(gh<_i284.PushNotificationService>()),
    );
    gh.singleton<_i982.DayRangeStore>(
      () => _i982.DayRangeStore(gh<_i505.AuthStore>()),
    );
    gh.singleton<_i84.FocusStore>(
      () => _i84.FocusStore(
        gh<_i53.FocusFirestoreService>(),
        gh<_i505.AuthStore>(),
        gh<_i757.FocusTimerPersistenceService>(),
      ),
    );
    gh.singleton<_i258.CoachStore>(
      () => _i258.CoachStore(
        gh<_i334.AiChatService>(),
        gh<_i456.CoachConversationPersistenceService>(),
      ),
    );
    gh.singleton<_i238.LanguageStore>(
      () => _i238.LanguageStore(gh<_i764.LanguageService>()),
    );
    gh.singleton<_i906.AppNavigator>(
      () => _i906.AppNavigator(gh<_i972.AppRouter>()),
    );
    gh.singleton<_i593.AiPlanningService>(
      () => _i593.AiPlanningService(
        gh<_i974.SubscriptionStore>(),
        gh<_i491.AiService>(),
      ),
    );
    gh.singleton<_i146.FocusStatisticsService>(
      () => _i146.FocusStatisticsService(
        gh<_i53.FocusFirestoreService>(),
        gh<_i505.AuthStore>(),
      ),
    );
    gh.singleton<_i437.FocusReflectionStore>(
      () => _i437.FocusReflectionStore(
        gh<_i37.AiFocusService>(),
        gh<_i84.FocusStore>(),
      ),
    );
    gh.singleton<_i350.PaywallService>(
      () => _i350.PaywallService(
        gh<_i974.SubscriptionStore>(),
        gh<_i906.AppNavigator>(),
      ),
    );
    gh.singleton<_i226.TaskStore>(
      () => _i226.TaskStore(
        gh<_i303.TaskFirestoreService>(),
        gh<_i505.AuthStore>(),
        gh<_i516.TaskTimerService>(),
        gh<_i847.AppDateService>(),
        gh<_i773.ReminderService>(),
      ),
    );
    gh.singleton<_i925.PlannerStore>(
      () => _i925.PlannerStore(gh<_i226.TaskStore>()),
    );
    gh.singleton<_i398.AddTaskStore>(
      () => _i398.AddTaskStore(gh<_i226.TaskStore>()),
    );
    gh.singleton<_i422.TimelineStore>(
      () =>
          _i422.TimelineStore(gh<_i226.TaskStore>(), gh<_i982.DayRangeStore>()),
    );
    return this;
  }
}

class _$DioModule extends _i275.DioModule {}

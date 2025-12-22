// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mindpilot/core/modules/dio_module.dart' as _i168;
import 'package:mindpilot/core/services/ai_planning_service.dart' as _i1044;
import 'package:mindpilot/core/services/coaching_message_service.dart' as _i740;
import 'package:mindpilot/core/services/focus_statistics_service.dart' as _i212;
import 'package:mindpilot/core/services/language_service.dart' as _i457;
import 'package:mindpilot/core/services/navigation_service.dart' as _i796;
import 'package:mindpilot/core/services/onboarding_service.dart' as _i68;
import 'package:mindpilot/core/services/paywall_service.dart' as _i584;
import 'package:mindpilot/core/services/push_notification_service.dart'
    as _i683;
import 'package:mindpilot/core/services/task_timer_service.dart' as _i160;
import 'package:mindpilot/data/datasources/api_service.dart' as _i1039;
import 'package:mindpilot/data/datasources/focus_firestore_service.dart'
    as _i447;
import 'package:mindpilot/data/datasources/task_firestore_service.dart'
    as _i341;
import 'package:mindpilot/domain/stores/auth_store.dart' as _i877;
import 'package:mindpilot/domain/stores/coach_store.dart' as _i234;
import 'package:mindpilot/domain/stores/focus_store.dart' as _i802;
import 'package:mindpilot/domain/stores/language_store.dart' as _i919;
import 'package:mindpilot/domain/stores/planner_store.dart' as _i77;
import 'package:mindpilot/domain/stores/subscription_store.dart' as _i758;
import 'package:mindpilot/domain/stores/task_store.dart' as _i560;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    gh.singleton<_i796.NavigationService>(() => _i796.NavigationService());
    gh.singleton<_i740.CoachingMessageService>(
      () => _i740.CoachingMessageService(),
    );
    gh.singleton<_i457.LanguageService>(() => _i457.LanguageService());
    gh.singleton<_i68.OnboardingService>(() => _i68.OnboardingService());
    gh.singleton<_i341.TaskFirestoreService>(
      () => _i341.TaskFirestoreService(),
    );
    gh.singleton<_i447.FocusFirestoreService>(
      () => _i447.FocusFirestoreService(),
    );
    gh.singleton<_i234.CoachStore>(() => _i234.CoachStore());
    gh.singleton<_i877.AuthStore>(() => _i877.AuthStore());
    gh.singleton<_i758.SubscriptionStore>(() => _i758.SubscriptionStore());
    gh.lazySingleton<_i361.Dio>(() => dioModule.dio());
    gh.lazySingleton<_i1039.ApiService>(
      () => dioModule.apiService(gh<_i361.Dio>()),
    );
    gh.singleton<_i683.PushNotificationService>(
      () => _i683.PushNotificationService(gh<_i740.CoachingMessageService>()),
    );
    gh.singleton<_i1044.AiPlanningService>(
      () => _i1044.AiPlanningService(gh<_i758.SubscriptionStore>()),
    );
    gh.singleton<_i212.FocusStatisticsService>(
      () => _i212.FocusStatisticsService(
        gh<_i447.FocusFirestoreService>(),
        gh<_i877.AuthStore>(),
      ),
    );
    gh.singleton<_i802.FocusStore>(
      () => _i802.FocusStore(
        gh<_i447.FocusFirestoreService>(),
        gh<_i877.AuthStore>(),
      ),
    );
    gh.singleton<_i919.LanguageStore>(
      () => _i919.LanguageStore(gh<_i457.LanguageService>()),
    );
    gh.singleton<_i584.PaywallService>(
      () => _i584.PaywallService(
        gh<_i796.NavigationService>(),
        gh<_i758.SubscriptionStore>(),
      ),
    );
    gh.singleton<_i160.TaskTimerService>(
      () => _i160.TaskTimerService(gh<_i683.PushNotificationService>()),
    );
    gh.singleton<_i560.TaskStore>(
      () => _i560.TaskStore(
        gh<_i341.TaskFirestoreService>(),
        gh<_i877.AuthStore>(),
        gh<_i160.TaskTimerService>(),
      ),
    );
    gh.singleton<_i77.PlannerStore>(
      () => _i77.PlannerStore(gh<_i560.TaskStore>()),
    );
    return this;
  }
}

class _$DioModule extends _i168.DioModule {}

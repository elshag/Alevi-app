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
import 'package:mindpilot/core/services/navigation_service.dart' as _i796;
import 'package:mindpilot/core/services/onboarding_service.dart' as _i68;
import 'package:mindpilot/data/datasources/api_service.dart' as _i1039;
import 'package:mindpilot/data/datasources/task_firestore_service.dart'
    as _i341;
import 'package:mindpilot/domain/stores/auth_store.dart' as _i877;
import 'package:mindpilot/domain/stores/coach_store.dart' as _i234;
import 'package:mindpilot/domain/stores/focus_store.dart' as _i802;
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
    gh.singleton<_i341.TaskFirestoreService>(
      () => _i341.TaskFirestoreService(),
    );
    gh.singleton<_i234.CoachStore>(() => _i234.CoachStore());
    gh.singleton<_i77.PlannerStore>(() => _i77.PlannerStore());
    gh.singleton<_i802.FocusStore>(() => _i802.FocusStore());
    gh.singleton<_i877.AuthStore>(() => _i877.AuthStore());
    gh.singleton<_i68.OnboardingService>(() => _i68.OnboardingService());
    gh.singleton<_i758.SubscriptionStore>(() => _i758.SubscriptionStore());
    gh.lazySingleton<_i361.Dio>(() => dioModule.dio());
    gh.lazySingleton<_i1039.ApiService>(
      () => dioModule.apiService(gh<_i361.Dio>()),
    );
    gh.singleton<_i560.TaskStore>(
      () => _i560.TaskStore(
        gh<_i341.TaskFirestoreService>(),
        gh<_i877.AuthStore>(),
      ),
    );
    return this;
  }
}

class _$DioModule extends _i168.DioModule {}

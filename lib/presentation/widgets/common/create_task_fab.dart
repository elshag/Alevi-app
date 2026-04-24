import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../domain/stores/auth_store.dart';
import '../../../core/injection/injection.dart';
import '../../../core/services/analytics_events.dart';
import '../../../core/services/analytics_service.dart';
import '../../../core/services/app_navigator.dart';
import '../../../core/utils/tracked_bottom_sheet.dart';
import '../../navigation/app_router.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';
import '../auth/login_modal.dart';

class CreateTaskFAB extends StatelessWidget {
  const CreateTaskFAB({super.key});

  @override
  Widget build(BuildContext context) {
    final authStore = getIt<AuthStore>();
    final analyticsService = getIt<AnalyticsService>();
    final appNavigator = getIt<AppNavigator>();

    return Observer(
      builder: (_) {
        final isAuthenticated = authStore.isAuthenticated;
        return FloatingActionButton(
          heroTag: null,
          onPressed: () {
            analyticsService.logEvent(
              name: AnalyticsEvents.dashboardAddTaskClicked,
              parameters: {
                AnalyticsParams.authState: isAuthenticated
                    ? 'authenticated'
                    : 'guest',
              },
            );
            if (isAuthenticated) {
              appNavigator.push(AddTaskRoute());
            } else {
              showTrackedModalBottomSheet(
                context: context,
                modalName: 'login_modal_sheet',
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) => const LoginModal(),
              );
            }
          },
          backgroundColor: AppColors.primary,
          elevation: 8,
          child: Icon(
            CustomIcons.plus,
            color: Colors.white,
            size: Responsive.iconSize(context, 32),
          ),
        );
      },
    );
  }
}

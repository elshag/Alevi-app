import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../domain/stores/auth_store.dart';
import '../../../core/injection/injection.dart';
import '../../../core/services/navigation_service.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';
import '../auth/login_modal.dart';

class CreateTaskFAB extends StatelessWidget {
  const CreateTaskFAB({super.key});

  @override
  Widget build(BuildContext context) {
    final authStore = getIt<AuthStore>();
    final navigationService = getIt<NavigationService>();

    return Observer(
      builder: (_) {
        final isAuthenticated = authStore.isAuthenticated;
        return FloatingActionButton(
          onPressed: () {
            if (isAuthenticated) {
              navigationService.go(AppRoutes.addTask);
            } else {
              showModalBottomSheet(
                context: context,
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

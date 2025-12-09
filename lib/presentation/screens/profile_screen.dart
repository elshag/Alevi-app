import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../domain/stores/auth_store.dart';
import '../../core/injection/injection.dart';
import '../../core/services/navigation_service.dart';
import '../../core/utils/responsive.dart';
import '../../core/constants/app_routes.dart';
import '../theme/app_colors.dart';
import '../widgets/common/submit_button.dart';
import '../widgets/custom_icons.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authStore = getIt<AuthStore>();
    final navigationService = getIt<NavigationService>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: Responsive.maxContentWidth(context),
            ),
            child: Observer(
              builder: (_) {
                if (!authStore.isAuthenticated) {
                  return SingleChildScrollView(
                    padding: Responsive.horizontalPadding(context),
                    child: Column(
                      children: [
                        SizedBox(height: Responsive.spacing(context, 40)),
                        Text(
                          'Profile',
                          style: TextStyle(
                            fontSize: Responsive.fontSize(context, 24),
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: Responsive.spacing(context, 80)),
                        Icon(
                          CustomIcons.person,
                          size: Responsive.iconSize(context, 100),
                          color: AppColors.textSecondary,
                        ),
                        SizedBox(height: Responsive.spacing(context, 24)),
                        Text(
                          'Welcome!',
                          style: TextStyle(
                            fontSize: Responsive.fontSize(context, 24),
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: Responsive.spacing(context, 8)),
                        Text(
                          'Login to access your profile and manage your account',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: Responsive.fontSize(context, 16),
                            color: AppColors.textSecondary,
                          ),
                        ),
                        SizedBox(height: Responsive.spacing(context, 48)),
                        SubmitButton(
                          text: 'Login',
                          onPressed: () {
                            navigationService.push(AppRoutes.login);
                          },
                        ),
                        SizedBox(height: Responsive.spacing(context, 16)),
                        GestureDetector(
                          onTap: () {
                            navigationService.push(AppRoutes.register);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              vertical: Responsive.spacing(context, 18),
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.cardBackground,
                              borderRadius: BorderRadius.circular(
                                Responsive.borderRadius(context, 16),
                              ),
                              border: Border.all(
                                color: AppColors.border,
                                width: 2,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'Create Account',
                                style: TextStyle(
                                  fontSize: Responsive.fontSize(context, 16),
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: Responsive.spacing(context, 40)),
                      ],
                    ),
                  );
                }

                final user = authStore.auth?.user;
                return SingleChildScrollView(
                  padding: Responsive.horizontalPadding(context),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: Responsive.spacing(context, 40)),
                      Text(
                        'Profile',
                        style: TextStyle(
                          fontSize: Responsive.fontSize(context, 24),
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      SizedBox(height: Responsive.spacing(context, 40)),
                      Center(
                        child: Container(
                          width: Responsive.iconSize(context, 100),
                          height: Responsive.iconSize(context, 100),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            CustomIcons.person,
                            size: Responsive.iconSize(context, 60),
                            color: Colors.white,
                          ),
                        ),
                      ),
                      SizedBox(height: Responsive.spacing(context, 24)),
                      Center(
                        child: Text(
                          user?.name ?? 'User',
                          style: TextStyle(
                            fontSize: Responsive.fontSize(context, 24),
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      SizedBox(height: Responsive.spacing(context, 8)),
                      Center(
                        child: Text(
                          user?.email ?? '',
                          style: TextStyle(
                            fontSize: Responsive.fontSize(context, 16),
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                      SizedBox(height: Responsive.spacing(context, 48)),
                      Container(
                        padding: EdgeInsets.all(
                          Responsive.spacing(context, 20),
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.cardBackground,
                          borderRadius: BorderRadius.circular(
                            Responsive.borderRadius(context, 16),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Account Information',
                              style: TextStyle(
                                fontSize: Responsive.fontSize(context, 18),
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            SizedBox(height: Responsive.spacing(context, 16)),
                            _InfoRow(label: 'User ID', value: user?.id ?? ''),
                            SizedBox(height: Responsive.spacing(context, 12)),
                            _InfoRow(
                              label: 'Email',
                              value: user?.email ?? 'Not provided',
                            ),
                            SizedBox(height: Responsive.spacing(context, 12)),
                            _InfoRow(
                              label: 'Name',
                              value: user?.name ?? 'Not provided',
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: Responsive.spacing(context, 32)),
                      SubmitButton(
                        text: 'Logout',
                        onPressed: () async {
                          await authStore.signOut();
                          if (context.mounted) {
                            navigationService.go(AppRoutes.home);
                          }
                        },
                      ),
                      SizedBox(height: Responsive.spacing(context, 40)),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: Responsive.spacing(context, 100),
          child: Text(
            label,
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 14),
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 14),
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}

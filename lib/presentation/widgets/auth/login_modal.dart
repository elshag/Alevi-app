import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/localization_extension.dart';
import '../../../core/services/active_hours_service.dart';
import '../../../core/injection/injection.dart';
import '../../../domain/stores/auth_store.dart';
import '../../theme/app_colors.dart';

class LoginModal extends StatelessWidget {
  const LoginModal({super.key});

  @override
  Widget build(BuildContext context) {
    final authStore = getIt<AuthStore>();
    final activeHoursService = getIt<ActiveHoursService>();

    Future<void> handleGoogleSignIn() async {
      final success = await authStore.signInWithGoogle();

      if (success && context.mounted) {
        if (authStore.auth != null) {
          await activeHoursService.resetActiveHoursCardDismissalForUser(
            authStore.auth!.user.id,
          );
        }
        
        Navigator.of(context).pop();
      }
    }

    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 24)),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(Responsive.borderRadius(context, 24)),
          topRight: Radius.circular(Responsive.borderRadius(context, 24)),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: Responsive.spacing(context, 40),
            height: 4,
            margin: EdgeInsets.only(bottom: Responsive.spacing(context, 24)),
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Text(
            context.l10n.loginRequired,
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 24),
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: Responsive.spacing(context, 8)),
          Text(
            context.l10n.pleaseLoginToAddTasks,
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 16),
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: Responsive.spacing(context, 32)),
          Observer(
            builder: (_) => _buildGoogleSignInButton(context, authStore, handleGoogleSignIn),
          ),
          SizedBox(height: Responsive.spacing(context, 12)),
          Observer(
            builder: (_) {
              if (authStore.errorMessage != null) {
                return Container(
                  padding: EdgeInsets.all(
                    Responsive.spacing(context, 12),
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.priorityHigh.withValues(
                      alpha: 0.1,
                    ),
                    borderRadius: BorderRadius.circular(
                      Responsive.borderRadius(context, 12),
                    ),
                  ),
                  child: Text(
                    authStore.errorMessage!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 14),
                      color: AppColors.priorityHigh,
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          SizedBox(height: Responsive.spacing(context, 24)),
        ],
      ),
    );
  }

  Widget _buildGoogleSignInButton(
    BuildContext context,
    AuthStore authStore,
    VoidCallback onPressed,
  ) {
    return GestureDetector(
      onTap: authStore.isLoading ? null : onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: Responsive.spacing(context, 18),
          horizontal: Responsive.spacing(context, 24),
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
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (authStore.isLoading)
              SizedBox(
                width: Responsive.spacing(context, 20),
                height: Responsive.spacing(context, 20),
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                ),
              )
            else ...[
              Container(
                width: Responsive.spacing(context, 24),
                height: Responsive.spacing(context, 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Image.network(
                  'https://www.google.com/favicon.ico',
                  width: Responsive.spacing(context, 24),
                  height: Responsive.spacing(context, 24),
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.g_mobiledata,
                      size: Responsive.spacing(context, 24),
                      color: AppColors.primary,
                    );
                  },
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 12)),
              Text(
                context.l10n.continueWithGoogle,
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 16),
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

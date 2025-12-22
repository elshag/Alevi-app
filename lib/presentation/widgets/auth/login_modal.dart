import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/localization_extension.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/services/navigation_service.dart';
import '../../../core/injection/injection.dart';
import '../../theme/app_colors.dart';
import '../common/submit_button.dart';

class LoginModal extends StatelessWidget {
  const LoginModal({super.key});

  @override
  Widget build(BuildContext context) {
    final navigationService = getIt<NavigationService>();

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
          SubmitButton(
            text: context.l10n.login,
            onPressed: () {
              Navigator.of(context).pop();
              navigationService.push(AppRoutes.login);
            },
          ),
          SizedBox(height: Responsive.spacing(context, 12)),
          GestureDetector(
            onTap: () {
              Navigator.of(context).pop();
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
                border: Border.all(color: AppColors.border, width: 2),
              ),
              child: Center(
                child: Text(
                  context.l10n.createAccount,
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 16),
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: Responsive.spacing(context, 24)),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../domain/stores/auth_store.dart';
import '../../core/utils/localization_extension.dart';
import '../../core/injection/injection.dart';
import '../../core/services/navigation_service.dart';
import '../../core/services/active_hours_service.dart';
import '../../core/utils/responsive.dart';
import '../../core/constants/app_routes.dart';
import '../../core/services/onboarding_service.dart';
import '../theme/app_colors.dart';
import '../widgets/common/screen_header.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _authStore = getIt<AuthStore>();
  final _navigationService = getIt<NavigationService>();
  final _onboardingService = getIt<OnboardingService>();
  final _activeHoursService = getIt<ActiveHoursService>();

  Future<void> _handleGoogleSignIn() async {
    final success = await _authStore.signInWithGoogle();

    if (success && mounted) {
      if (_authStore.auth != null) {
        await _activeHoursService.resetActiveHoursCardDismissalForUser(
          _authStore.auth!.user.id,
        );
      }
      
      final isOnboardingCompleted = await _onboardingService.isOnboardingCompleted();
      if (!isOnboardingCompleted) {
        _navigationService.pop();
        _navigationService.push(AppRoutes.onboarding);
      } else {
        _navigationService.pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: Responsive.maxContentWidth(context),
            ),
            child: SingleChildScrollView(
              padding: Responsive.horizontalPadding(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: Responsive.spacing(context, 40)),
                  ScreenHeader(
                    title: context.l10n.welcomeBack,
                    onClose: () => _navigationService.pop(),
                  ),
                  SizedBox(height: Responsive.spacing(context, 60)),
                  Text(
                    context.l10n.loginToAccessProfile,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 16),
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: Responsive.spacing(context, 48)),
                  Observer(
                    builder: (_) => _buildGoogleSignInButton(),
                  ),
                  SizedBox(height: Responsive.spacing(context, 24)),
                  Observer(
                    builder: (_) {
                      if (_authStore.errorMessage != null) {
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
                            _authStore.errorMessage!,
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
                  SizedBox(height: Responsive.spacing(context, 40)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGoogleSignInButton() {
    return GestureDetector(
      onTap: _authStore.isLoading ? null : _handleGoogleSignIn,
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
            if (_authStore.isLoading)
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
                'Continue with Google',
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

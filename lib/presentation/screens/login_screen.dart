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
import '../widgets/common/app_text_field.dart';
import '../widgets/common/submit_button.dart';
import '../widgets/common/screen_header.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _authStore = getIt<AuthStore>();
  final _navigationService = getIt<NavigationService>();
  final _onboardingService = getIt<OnboardingService>();
  final _activeHoursService = getIt<ActiveHoursService>();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    final success = await _authStore.login(
      _emailController.text.trim(),
      _passwordController.text,
    );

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
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: Responsive.spacing(context, 40)),
                    ScreenHeader(
                      title: context.l10n.welcomeBack,
                      onClose: () => _navigationService.pop(),
                    ),
                    SizedBox(height: Responsive.spacing(context, 40)),
                    AppTextField(
                      controller: _emailController,
                      hintText: context.l10n.email,
                    ),
                    SizedBox(height: Responsive.spacing(context, 16)),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: Responsive.spacing(context, 16),
                        vertical: Responsive.spacing(context, 8),
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.cardBackground,
                        borderRadius: BorderRadius.circular(
                          Responsive.borderRadius(context, 16),
                        ),
                        border: Border.all(
                          color: _passwordController.text.isNotEmpty
                              ? AppColors.primary
                              : AppColors.border,
                          width: 2,
                        ),
                      ),
                      child: TextField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          hintText: context.l10n.password,
                          hintStyle: const TextStyle(
                            color: AppColors.textSecondary,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(
                            Responsive.spacing(context, 16),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: AppColors.textSecondary,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ),
                        style: TextStyle(
                          fontSize: Responsive.fontSize(context, 16),
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    SizedBox(height: Responsive.spacing(context, 12)),
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () =>
                            _navigationService.push(AppRoutes.forgotPassword),
                        child: Text(
                          context.l10n.forgotPassword,
                          style: TextStyle(
                            fontSize: Responsive.fontSize(context, 14),
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: Responsive.spacing(context, 32)),
                    Observer(
                      builder: (_) => SubmitButton(
                        text: context.l10n.login,
                        enabled: !_authStore.isLoading,
                        onPressed: _handleLogin,
                      ),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          context.l10n.dontHaveAccount,
                          style: TextStyle(
                            fontSize: Responsive.fontSize(context, 14),
                            color: AppColors.textSecondary,
                          ),
                        ),
                        GestureDetector(
                          onTap: () =>
                              _navigationService.push(AppRoutes.register),
                          child: Text(
                            context.l10n.signUp,
                            style: TextStyle(
                              fontSize: Responsive.fontSize(context, 14),
                              color: AppColors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: Responsive.spacing(context, 40)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

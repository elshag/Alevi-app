import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../domain/stores/auth_store.dart';
import '../../core/injection/injection.dart';
import '../../core/services/navigation_service.dart';
import '../../core/utils/responsive.dart';
import '../theme/app_colors.dart';
import '../widgets/common/app_text_field.dart';
import '../widgets/common/submit_button.dart';
import '../widgets/common/screen_header.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _authStore = getIt<AuthStore>();
  final _navigationService = getIt<NavigationService>();
  bool _emailSent = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handleForgotPassword() async {
    if (!_formKey.currentState!.validate()) return;

    final success = await _authStore.forgotPassword(
      _emailController.text.trim(),
    );

    if (success && mounted) {
      setState(() {
        _emailSent = true;
      });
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
                      title: 'Forgot Password',
                      onClose: () => _navigationService.pop(),
                    ),
                    SizedBox(height: Responsive.spacing(context, 40)),
                    if (_emailSent)
                      Container(
                        padding: EdgeInsets.all(
                          Responsive.spacing(context, 20),
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.priorityLow.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(
                            Responsive.borderRadius(context, 16),
                          ),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.check_circle_outline,
                              color: AppColors.priorityLow,
                              size: Responsive.iconSize(context, 64),
                            ),
                            SizedBox(height: Responsive.spacing(context, 16)),
                            Text(
                              'Email Sent',
                              style: TextStyle(
                                fontSize: Responsive.fontSize(context, 20),
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            SizedBox(height: Responsive.spacing(context, 8)),
                            Text(
                              'We\'ve sent a password reset link to ${_emailController.text.trim()}',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: Responsive.fontSize(context, 14),
                                color: AppColors.textSecondary,
                              ),
                            ),
                            SizedBox(height: Responsive.spacing(context, 24)),
                            SubmitButton(
                              text: 'Back to Login',
                              onPressed: () => _navigationService.pop(),
                            ),
                          ],
                        ),
                      )
                    else ...[
                      Text(
                        'Enter your email address and we\'ll send you a link to reset your password.',
                        style: TextStyle(
                          fontSize: Responsive.fontSize(context, 16),
                          color: AppColors.textSecondary,
                        ),
                      ),
                      SizedBox(height: Responsive.spacing(context, 32)),
                      AppTextField(
                        controller: _emailController,
                        hintText: 'Email',
                      ),
                      SizedBox(height: Responsive.spacing(context, 32)),
                      Observer(
                        builder: (_) => SubmitButton(
                          text: 'Send Reset Link',
                          enabled: !_authStore.isLoading,
                          onPressed: _handleForgotPassword,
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
                            'Remember your password? ',
                            style: TextStyle(
                              fontSize: Responsive.fontSize(context, 14),
                              color: AppColors.textSecondary,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => _navigationService.pop(),
                            child: Text(
                              'Login',
                              style: TextStyle(
                                fontSize: Responsive.fontSize(context, 14),
                                color: AppColors.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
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

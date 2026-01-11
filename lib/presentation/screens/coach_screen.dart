import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../domain/stores/coach_store.dart';
import '../../domain/stores/auth_store.dart';
import '../../domain/entities/user_type.dart';
import '../../core/injection/injection.dart';
import '../../core/services/navigation_service.dart';
import '../../core/constants/app_routes.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../widgets/coach/coach_header.dart';
import '../widgets/coach/message_bubble.dart';
import '../widgets/coach/message_input.dart';
import '../widgets/auth/login_modal.dart';

class CoachScreen extends StatefulWidget {
  final CoachStore coachStore;

  const CoachScreen({super.key, required this.coachStore});

  @override
  State<CoachScreen> createState() => _CoachScreenState();
}

class _CoachScreenState extends State<CoachScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final _authStore = getIt<AuthStore>();
  final _navigationService = getIt<NavigationService>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAuthentication();
      _initializeMessages();
    });
  }

  void _initializeMessages() {
    final l10n = AppLocalizations.of(context);
    if (l10n != null) {
      widget.coachStore.initializeMessages(l10n);
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _checkAuthentication() {
    if (!_authStore.isAuthenticated && mounted) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => const LoginModal(),
      );
    }
  }

  void _sendMessage() {
    if (!_authStore.isAuthenticated) {
      _checkAuthentication();
      return;
    }

    final userType = _authStore.auth?.user.userType ?? UserType.regular;
    if (userType != UserType.pro) {
      _navigationService.push(AppRoutes.paywall);
      return;
    }

    if (_messageController.text.trim().isEmpty) return;
    final l10n = AppLocalizations.of(context);
    if (l10n != null) {
      widget.coachStore.updateLocalization(l10n);
    }
    widget.coachStore.sendMessage(_messageController.text.trim());
    _messageController.clear();
    setState(() {});
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  bool get _isProUser {
    return _authStore.auth?.user.userType == UserType.pro;
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        if (!_authStore.isAuthenticated) {
          return Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: Column(
                children: [
                  const CoachHeader(),
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.lock_outline,
                            size: Responsive.iconSize(context, 64),
                            color: AppColors.textSecondary,
                          ),
                          SizedBox(height: Responsive.spacing(context, 16)),
                          Text(
                            context.l10n.pleaseLoginToAccessCoach,
                            style: TextStyle(
                              fontSize: Responsive.fontSize(context, 18),
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: Responsive.spacing(context, 8)),
                          Text(
                            context.l10n.loginToChatWithCoach,
                            style: TextStyle(
                              fontSize: Responsive.fontSize(context, 14),
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  MessageInput(
                    controller: _messageController,
                    onSend: _sendMessage,
                    enabled: false,
                  ),
                ],
              ),
            ),
          );
        }

        final isProUser = _isProUser;

        if (!isProUser) {
          return Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: Column(
                children: [
                  const CoachHeader(),
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(Responsive.spacing(context, 24)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.workspace_premium,
                              size: Responsive.iconSize(context, 64),
                              color: AppColors.primary,
                            ),
                            SizedBox(height: Responsive.spacing(context, 16)),
                            Text(
                              'Upgrade to Pro',
                              style: TextStyle(
                                fontSize: Responsive.fontSize(context, 24),
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: Responsive.spacing(context, 8)),
                            Text(
                              'AI Coach is available for Pro users only. Upgrade now to unlock unlimited AI coaching.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: Responsive.fontSize(context, 16),
                                color: AppColors.textSecondary,
                              ),
                            ),
                            SizedBox(height: Responsive.spacing(context, 24)),
                            ElevatedButton(
                              onPressed: () => _navigationService.push(AppRoutes.paywall),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(
                                  horizontal: Responsive.spacing(context, 32),
                                  vertical: Responsive.spacing(context, 16),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                'Upgrade to Pro',
                                style: TextStyle(
                                  fontSize: Responsive.fontSize(context, 16),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  MessageInput(
                    controller: _messageController,
                    onSend: _sendMessage,
                    enabled: false,
                  ),
                ],
              ),
            ),
          );
        }

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Column(
              children: [
                const CoachHeader(),
                Expanded(
                  child: Observer(
                    builder: (_) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (_scrollController.hasClients) {
                          _scrollController.animateTo(
                            _scrollController.position.maxScrollExtent,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeOut,
                          );
                        }
                      });
                      return ListView.builder(
                        controller: _scrollController,
                        padding: EdgeInsets.all(24),
                        itemCount: widget.coachStore.messages.length,
                        itemBuilder: (context, index) {
                          return MessageBubble(
                            message: widget.coachStore.messages[index],
                          );
                        },
                      );
                    },
                  ),
                ),
                MessageInput(
                  controller: _messageController,
                  onSend: _sendMessage,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

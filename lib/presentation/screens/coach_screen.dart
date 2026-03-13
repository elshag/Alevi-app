import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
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
import '../widgets/coach/typing_indicator.dart';

class CoachScreen extends HookWidget {
  const CoachScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final messageController = useTextEditingController();
    final scrollController = useScrollController();
    final coachStore = useMemoized(() => getIt<CoachStore>());
    final authStore = useMemoized(() => getIt<AuthStore>());
    final navigationService = useMemoized(() => getIt<NavigationService>());

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final l10n = AppLocalizations.of(context);
        if (l10n != null) {
          coachStore.initializeMessages(l10n);
        }
      });
      return null;
    }, []);

    void sendMessage() {
      if (!authStore.isAuthenticated) {
        return;
      }

      final userType = authStore.auth?.user.userType ?? UserType.regular;
      if (userType != UserType.pro) {
        navigationService.push(AppRoutes.paywall);
        return;
      }

      if (messageController.text.trim().isEmpty) return;
      final l10n = AppLocalizations.of(context);
      if (l10n != null) {
        coachStore.updateLocalization(l10n);
      }
      coachStore.sendMessage(messageController.text.trim());
      messageController.clear();
      Future.delayed(const Duration(milliseconds: 100), () {
        if (scrollController.hasClients) {
          scrollController.animateTo(
            scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });
    }

    bool isProUser() {
      return authStore.auth?.user.userType == UserType.pro;
    }

    return Observer(
      builder: (_) {
        if (!authStore.isAuthenticated) {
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
                    controller: messageController,
                    onSend: sendMessage,
                    enabled: false,
                  ),
                ],
              ),
            ),
          );
        }

        final proUser = isProUser();

        if (!proUser) {
          return Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: Column(
                children: [
                  const CoachHeader(),
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(
                          Responsive.spacing(context, 24),
                        ),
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
                              onPressed: () =>
                                  navigationService.push(AppRoutes.paywall),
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
                    controller: messageController,
                    onSend: sendMessage,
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
                      final itemCount =
                          coachStore.messages.length +
                          (coachStore.isLoading ? 1 : 0);
                      void scrollToLast() {
                        if (!scrollController.hasClients) return;
                        final max = scrollController.position.maxScrollExtent;
                        scrollController.animateTo(
                          max,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                        );
                      }

                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          scrollToLast();
                        });
                      });
                      return ListView.builder(
                        controller: scrollController,
                        padding: const EdgeInsets.all(24),
                        itemCount: itemCount,
                        itemBuilder: (context, index) {
                          if (coachStore.isLoading &&
                              index == coachStore.messages.length) {
                            return const TypingIndicator();
                          }
                          final message = coachStore.messages[index];
                          return MessageBubble(
                            message: message,
                            onTaskCreate: message.taskSuggestion != null
                                ? () => coachStore.createTaskFromSuggestion(
                                    message.taskSuggestion!,
                                  )
                                : null,
                          );
                        },
                      );
                    },
                  ),
                ),
                MessageInput(
                  controller: messageController,
                  onSend: sendMessage,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

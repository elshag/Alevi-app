import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/responsive_text_styles.dart';
import '../../core/utils/localization_extension.dart';
import '../../core/injection/injection.dart';
import '../../core/services/navigation_service.dart';
import '../../domain/stores/focus_reflection_store.dart';
import '../theme/app_colors.dart';
import '../widgets/common/screen_header.dart';
import '../widgets/focus_reflection/focus_reflection_header.dart';
import '../widgets/focus_reflection/focus_reflection_intention_card.dart';
import '../widgets/focus_reflection/focus_reflection_question.dart';
import '../widgets/focus_reflection/focus_reflection_text_field.dart';
import '../widgets/focus_reflection/focus_reflection_action_buttons.dart';
import '../widgets/focus_reflection/focus_reflection_ai_feedback_card.dart';
import '../widgets/focus_reflection/focus_reflection_loading_card.dart';
import '../widgets/focus_reflection/focus_reflection_close_button.dart';

class FocusReflectionScreen extends HookWidget {
  const FocusReflectionScreen({
    super.key,
    required this.intention,
    required this.onConfirm,
  });

  final String intention;
  final Function(String) onConfirm;

  @override
  Widget build(BuildContext context) {
    final textController = useTextEditingController();
    final focusNode = useFocusNode();
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 600),
    );
    final fadeAnimation = useMemoized(
      () => CurvedAnimation(parent: animationController, curve: Curves.easeOut),
      [animationController],
    );
    final slideAnimation = useMemoized(
      () =>
          Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(
            CurvedAnimation(
              parent: animationController,
              curve: Curves.easeOutCubic,
            ),
          ),
      [animationController],
    );
    final navigationService = getIt<NavigationService>();
    final reflectionStore = getIt<FocusReflectionStore>();

    useEffect(() {
      animationController.forward();
      Future.microtask(() => focusNode.requestFocus());
      reflectionStore.reset();
      return () => reflectionStore.reset();
    }, []);

    void handleComplete() {
      if (reflectionStore.hasReflectionText) {
        reflectionStore.completeReflection(intention).then((_) {
          onConfirm(reflectionStore.reflectionText.trim());
        });
      } else {
        onConfirm('');
        navigationService.pop();
      }
    }

    void handleSkip() {
      onConfirm('');
      navigationService.pop();
    }

    void handleCloseAfterAssessment() {
      navigationService.pop();
    }

    void onTextChanged(String value) {
      reflectionStore.setReflectionText(value);
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(title: context.l10n.reflection, onClose: handleSkip),
            Expanded(
              child: FadeTransition(
                opacity: fadeAnimation,
                child: SlideTransition(
                  position: slideAnimation,
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(Responsive.spacing(context, 24)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const FocusReflectionHeader(),
                        SizedBox(height: Responsive.spacing(context, 32)),
                        FocusReflectionIntentionCard(intention: intention),
                        SizedBox(height: Responsive.spacing(context, 32)),
                        Observer(
                          builder: (_) {
                            if (!reflectionStore.hasSubmittedReflection) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const FocusReflectionQuestion(),
                                  SizedBox(
                                    height: Responsive.spacing(context, 24),
                                  ),
                                  FocusReflectionTextField(
                                    controller: textController,
                                    focusNode: focusNode,
                                    onChanged: onTextChanged,
                                  ),
                                ],
                              );
                            }
                            if (reflectionStore.isLoadingFeedback) {
                              return const FocusReflectionLoadingCard();
                            }
                            if (reflectionStore.aiFeedback != null &&
                                reflectionStore.aiFeedback!.isNotEmpty) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  FocusReflectionAiFeedbackCard(
                                    feedback: reflectionStore.aiFeedback!,
                                  ),
                                  SizedBox(
                                    height: Responsive.spacing(context, 24),
                                  ),
                                  FocusReflectionCloseButton(
                                    onClose: handleCloseAfterAssessment,
                                  ),
                                ],
                              );
                            }
                            return Column(
                              children: [
                                const FocusReflectionLoadingCard(),
                                SizedBox(
                                  height: Responsive.spacing(context, 16),
                                ),
                                Text(
                                  'Waiting for assessment...',
                                  style: context.responsiveTextStyle(
                                    fontSize: 14,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Observer(
              builder: (_) {
                if (reflectionStore.hasSubmittedReflection) {
                  return const SizedBox.shrink();
                }
                return FocusReflectionActionButtons(
                  onComplete: handleComplete,
                  onSkip: handleSkip,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

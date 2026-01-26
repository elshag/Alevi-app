import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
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
import '../widgets/common/app_card.dart';
import '../widgets/custom_icons.dart';

class FocusReflectionScreen extends HookWidget {
  final String intention;
  final Function(String) onConfirm;

  const FocusReflectionScreen({
    super.key,
    required this.intention,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    final textController = useTextEditingController();
    final focusNode = useFocusNode();
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 600),
    );
    final fadeAnimation = useMemoized(
      () => CurvedAnimation(
        parent: animationController,
        curve: Curves.easeOut,
      ),
      [animationController],
    );
    final slideAnimation = useMemoized(
      () => Tween<Offset>(
        begin: const Offset(0, 0.1),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: animationController,
          curve: Curves.easeOutCubic,
        ),
      ),
      [animationController],
    );
    final navigationService = getIt<NavigationService>();
    final reflectionStore = getIt<FocusReflectionStore>();
    
    final hasTextNotifier = useValueNotifier(textController.text.trim().isNotEmpty);
    final hasFocusNotifier = useValueNotifier(false);

    useEffect(() {
      animationController.forward();
      Future.microtask(() => focusNode.requestFocus());
      
      // Reset store when screen is initialized
      reflectionStore.reset();

      void textListener() {
        hasTextNotifier.value = textController.text.trim().isNotEmpty;
      }

      void focusListener() {
        hasFocusNotifier.value = focusNode.hasFocus;
      }

      textController.addListener(textListener);
      focusNode.addListener(focusListener);
      return () {
        textController.removeListener(textListener);
        focusNode.removeListener(focusListener);
        // Clean up store state when screen is disposed
        reflectionStore.reset();
      };
    }, []);

    void handleComplete() {
      if (textController.text.trim().isNotEmpty) {
        final reflection = textController.text.trim();
        // Set submitted state to show loading/assessment UI
        reflectionStore.submitReflection();
        // Generate AI assessment when user completes reflection
        reflectionStore.generateAiAssessment(
          intention: intention,
          reflection: reflection,
        ).then((_) {
          onConfirm(reflection);
          // Don't pop immediately - let user see the AI assessment
        });
      } else {
        onConfirm("");
        navigationService.pop();
      }
    }

    void handleSkip() {
      onConfirm("");
      navigationService.pop();
    }

    void handleCloseAfterAssessment() {
      navigationService.pop();
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              title: context.l10n.reflection,
              onClose: handleSkip,
            ),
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
                        _buildHeader(context),
                        SizedBox(height: Responsive.spacing(context, 32)),
                        _buildIntentionCard(context),
                        SizedBox(height: Responsive.spacing(context, 32)),
                        Observer(
                          builder: (_) {
                            if (!reflectionStore.hasSubmittedReflection) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildQuestionSection(context),
                                  SizedBox(height: Responsive.spacing(context, 24)),
                                  ValueListenableBuilder<bool>(
                                    valueListenable: hasFocusNotifier,
                                    builder: (context, hasFocus, _) {
                                      return _buildTextField(context, textController, focusNode, hasFocus);
                                    },
                                  ),
                                ],
                              );
                            }
                            
                            // Show assessment UI
                            if (reflectionStore.isLoadingFeedback) {
                              return _buildLoadingCard(context);
                            }
                            
                            if (reflectionStore.aiFeedback != null && reflectionStore.aiFeedback!.isNotEmpty) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildAiFeedbackCard(context, reflectionStore.aiFeedback!),
                                  SizedBox(height: Responsive.spacing(context, 24)),
                                  _buildCloseButton(context, handleCloseAfterAssessment),
                                ],
                              );
                            }
                            
                            // Fallback if assessment failed
                            return Column(
                              children: [
                                _buildLoadingCard(context),
                                SizedBox(height: Responsive.spacing(context, 16)),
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
                  return SizedBox.shrink(); // Hide buttons when assessment is shown
                }
                return ValueListenableBuilder<bool>(
                  valueListenable: hasTextNotifier,
                  builder: (context, hasText, _) {
                    return _buildActionButtons(
                      context,
                      hasText,
                      handleComplete,
                      handleSkip,
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: Responsive.spacing(context, 56),
          height: Responsive.spacing(context, 56),
          decoration: BoxDecoration(
            color: AppColors.lightBlue,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.psychology_outlined,
            size: Responsive.iconSize(context, 32),
            color: AppColors.primary,
          ),
        ),
        SizedBox(height: Responsive.spacing(context, 24)),
        Text(
          context.l10n.focusReflection,
          style: context.responsiveTextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
            height: 1.2,
          ),
        ),
        SizedBox(height: Responsive.spacing(context, 12)),
        Text(
          context.l10n.takeMomentToReflect,
          style: context.responsiveTextStyle(
            fontSize: 16,
            color: AppColors.textSecondary,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildIntentionCard(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.all(Responsive.spacing(context, 20)),
      backgroundColor: AppColors.lightBlue,
      borderRadius: Responsive.borderRadius(context, 20),
      boxShadow: [
        BoxShadow(
          color: AppColors.primary.withOpacity(0.1),
          offset: const Offset(0, 4),
          blurRadius: 12,
        ),
      ],
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(Responsive.spacing(context, 10)),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 12)),
            ),
            child: Icon(
              Icons.flag_outlined,
              size: Responsive.iconSize(context, 24),
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: Responsive.spacing(context, 16)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.yourIntention,
                  style: context.responsiveTextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 8)),
                Text(
                  intention,
                  style: context.responsiveTextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.howDidItGo,
          style: context.responsiveTextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: Responsive.spacing(context, 12)),
        Text(
          context.l10n.reflectionQuestion,
          style: context.responsiveTextStyle(
            fontSize: 16,
            color: AppColors.textSecondary,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(
    BuildContext context,
    TextEditingController controller,
    FocusNode focusNode,
    bool hasFocus,
  ) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 20)),
        boxShadow: hasFocus
            ? [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.15),
                  offset: const Offset(0, 4),
                  blurRadius: 16,
                ),
              ]
            : null,
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        maxLines: 8,
        textInputAction: TextInputAction.newline,
        decoration: InputDecoration(
          hintText: context.l10n.shareYourThoughts,
          hintStyle: TextStyle(
            color: AppColors.textSecondary.withOpacity(0.6),
            fontSize: Responsive.fontSize(context, 16),
          ),
          filled: true,
          fillColor: AppColors.cardBackground,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 20)),
            borderSide: BorderSide(
              color: hasFocus ? AppColors.primary : AppColors.border,
              width: hasFocus ? 2 : 1,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 20)),
            borderSide: BorderSide(
              color: AppColors.border,
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 20)),
            borderSide: BorderSide(
              color: AppColors.primary,
              width: 2,
            ),
          ),
          contentPadding: EdgeInsets.all(Responsive.spacing(context, 20)),
        ),
        style: context.responsiveTextStyle(
          fontSize: 16,
          color: AppColors.textPrimary,
          height: 1.6,
        ),
      ),
    );
  }

  Widget _buildActionButtons(
    BuildContext context,
    bool hasText,
    VoidCallback onComplete,
    VoidCallback onSkip,
  ) {
    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 24)),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border(
          top: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: onSkip,
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    vertical: Responsive.spacing(context, 16),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 16)),
                  ),
                ),
                child: Text(
                  context.l10n.skip,
                  style: context.responsiveTextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ),
            SizedBox(width: Responsive.spacing(context, 16)),
            Expanded(
              flex: 2,
              child: GestureDetector(
                onTap: hasText ? onComplete : null,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: Responsive.spacing(context, 16),
                  ),
                  decoration: BoxDecoration(
                    color: hasText ? AppColors.primary : AppColors.border,
                    borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 16)),
                    boxShadow: hasText
                        ? [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.3),
                              offset: const Offset(0, 4),
                              blurRadius: 12,
                            ),
                          ]
                        : null,
                  ),
                  child: Center(
                    child: Text(
                      context.l10n.complete,
                      style: context.responsiveTextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: hasText ? Colors.white : AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAiFeedbackCard(BuildContext context, String feedback) {
    // Determine productivity level from feedback
    final isPositive = feedback.toLowerCase().contains('yes, you were productive') ||
        feedback.toLowerCase().startsWith('yes');
    final isPartial = feedback.toLowerCase().contains('partially');
    
    Color cardColor;
    Color iconBgColor;
    Color iconColor;
    IconData icon;
    
    if (isPositive) {
      cardColor = AppColors.priorityLow.withOpacity(0.1);
      iconBgColor = AppColors.priorityLow.withOpacity(0.2);
      iconColor = AppColors.priorityLow;
      icon = Icons.check_circle_rounded;
    } else if (isPartial) {
      cardColor = AppColors.priorityMedium.withOpacity(0.1);
      iconBgColor = AppColors.priorityMedium.withOpacity(0.2);
      iconColor = AppColors.priorityMedium;
      icon = Icons.trending_up_rounded;
    } else {
      cardColor = AppColors.priorityHigh.withOpacity(0.1);
      iconBgColor = AppColors.priorityHigh.withOpacity(0.2);
      iconColor = AppColors.priorityHigh;
      icon = Icons.lightbulb_outline_rounded;
    }

    return Container(
      margin: EdgeInsets.only(bottom: Responsive.spacing(context, 8)),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            cardColor,
            cardColor.withOpacity(0.5),
          ],
        ),
        borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 24)),
        border: Border.all(
          color: iconColor.withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: iconColor.withOpacity(0.15),
            offset: const Offset(0, 8),
            blurRadius: 24,
            spreadRadius: 0,
          ),
          BoxShadow(
            color: iconColor.withOpacity(0.05),
            offset: const Offset(0, 4),
            blurRadius: 12,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(Responsive.spacing(context, 24)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: Responsive.iconSize(context, 56),
                  height: Responsive.iconSize(context, 56),
                  decoration: BoxDecoration(
                    color: iconBgColor,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: iconColor.withOpacity(0.2),
                        offset: const Offset(0, 4),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: Icon(
                    icon,
                    size: Responsive.iconSize(context, 28),
                    color: iconColor,
                  ),
                ),
                SizedBox(width: Responsive.spacing(context, 16)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Productivity Assessment',
                        style: context.responsiveTextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: iconColor,
                        ),
                      ),
                      SizedBox(height: Responsive.spacing(context, 4)),
                      Text(
                        'AI Analysis',
                        style: context.responsiveTextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: Responsive.spacing(context, 12),
                    vertical: Responsive.spacing(context, 6),
                  ),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 20)),
                  ),
                  child: Icon(
                    CustomIcons.sparkles,
                    size: Responsive.iconSize(context, 16),
                    color: iconColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: Responsive.spacing(context, 20)),
            Container(
              padding: EdgeInsets.all(Responsive.spacing(context, 16)),
              decoration: BoxDecoration(
                color: AppColors.white.withOpacity(0.6),
                borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 16)),
              ),
              child: Text(
                feedback,
                style: context.responsiveTextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                  height: 1.6,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingCard(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: Responsive.spacing(context, 8)),
      padding: EdgeInsets.all(Responsive.spacing(context, 24)),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary.withOpacity(0.1),
            AppColors.primary.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 24)),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.1),
            offset: const Offset(0, 8),
            blurRadius: 24,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: Responsive.iconSize(context, 48),
            height: Responsive.iconSize(context, 48),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: SizedBox(
                width: Responsive.iconSize(context, 24),
                height: Responsive.iconSize(context, 24),
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                ),
              ),
            ),
          ),
          SizedBox(width: Responsive.spacing(context, 16)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Analyzing Your Productivity...',
                  style: context.responsiveTextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 4)),
                Text(
                  'Comparing your intention with what you accomplished',
                  style: context.responsiveTextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCloseButton(BuildContext context, VoidCallback onClose) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary,
            AppColors.gradientIndigo,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 16)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.4),
            offset: const Offset(0, 8),
            blurRadius: 16,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onClose,
          borderRadius: BorderRadius.circular(Responsive.borderRadius(context, 16)),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              vertical: Responsive.spacing(context, 18),
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    color: Colors.white,
                    size: Responsive.iconSize(context, 20),
                  ),
                  SizedBox(width: Responsive.spacing(context, 8)),
                  Text(
                    'Got it, thanks!',
                    style: context.responsiveTextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/responsive_text_styles.dart';
import '../../core/utils/localization_extension.dart';
import '../../core/injection/injection.dart';
import '../../core/services/navigation_service.dart';
import '../theme/app_colors.dart';
import '../widgets/common/screen_header.dart';
import '../widgets/common/app_card.dart';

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

    final hasTextNotifier = useValueNotifier(textController.text.trim().isNotEmpty);
    final hasFocusNotifier = useValueNotifier(false);

    useEffect(() {
      animationController.forward();
      Future.microtask(() => focusNode.requestFocus());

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
      };
    }, []);

    void handleComplete() {
      if (textController.text.trim().isNotEmpty) {
        onConfirm(textController.text.trim());
        navigationService.pop();
      }
    }

    void handleSkip() {
      onConfirm("");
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
                        _buildQuestionSection(context),
                        SizedBox(height: Responsive.spacing(context, 24)),
                        ValueListenableBuilder<bool>(
                          valueListenable: hasFocusNotifier,
                          builder: (context, hasFocus, _) {
                            return _buildTextField(context, textController, focusNode, hasFocus);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            ValueListenableBuilder<bool>(
              valueListenable: hasTextNotifier,
              builder: (context, hasText, _) {
                return _buildActionButtons(
                  context,
                  hasText,
                  handleComplete,
                  handleSkip,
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
}


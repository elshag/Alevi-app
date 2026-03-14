part of 'focus_intention_page.dart';

class _FocusIntentionTitleBar extends StatelessWidget {
  const _FocusIntentionTitleBar({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return ScreenHeader(title: title);
  }
}

class _FocusIntentionScrollContent extends StatelessWidget {
  const _FocusIntentionScrollContent({
    required this.fadeAnimation,
    required this.slideAnimation,
    required this.textController,
    required this.focusNode,
    required this.hasFocusNotifier,
  });

  final Animation<double> fadeAnimation;
  final Animation<Offset> slideAnimation;
  final TextEditingController textController;
  final FocusNode focusNode;
  final ValueNotifier<bool> hasFocusNotifier;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FadeTransition(
        opacity: fadeAnimation,
        child: SlideTransition(
          position: slideAnimation,
          child: SingleChildScrollView(
            padding: EdgeInsets.all(Responsive.spacing(context, 24)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _FocusIntentionHeader(),
                SizedBox(height: Responsive.spacing(context, 32)),
                const _FocusIntentionDescription(),
                SizedBox(height: Responsive.spacing(context, 24)),
                ValueListenableBuilder<bool>(
                  valueListenable: hasFocusNotifier,
                  builder: (context, hasFocus, _) {
                    return _FocusIntentionTextField(
                      controller: textController,
                      focusNode: focusNode,
                      hasFocus: hasFocus,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FocusIntentionHeader extends StatelessWidget {
  const _FocusIntentionHeader();

  @override
  Widget build(BuildContext context) {
    return Text(
      context.l10n.whatDoYouWantToAchieve,
      style: context.appTheme.title3.copyWith(
        color: context.appTheme.textSecondary,
        height: 1.5,
      ),
    );
  }
}

class _FocusIntentionDescription extends StatelessWidget {
  const _FocusIntentionDescription();

  @override
  Widget build(BuildContext context) {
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
              borderRadius: BorderRadius.circular(
                Responsive.borderRadius(context, 12),
              ),
            ),
            child: Icon(
              Icons.lightbulb_outline,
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
                  context.l10n.examples,
                  style: context.appTheme.subtitle3.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 8)),
                Text(
                  context.l10n.exampleIntentionText,
                  style: context.appTheme.body3.copyWith(height: 1.6),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FocusIntentionTextField extends StatelessWidget {
  const _FocusIntentionTextField({
    required this.controller,
    required this.focusNode,
    required this.hasFocus,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool hasFocus;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 20),
        ),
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
        maxLines: 6,
        onTapOutside: (_) => FocusScope.of(context).unfocus(),
        textInputAction: TextInputAction.newline,
        decoration: InputDecoration(
          hintText: context.l10n.intentionHint,
          hintStyle: context.appTheme.body2.copyWith(
            color: context.appTheme.textSecondary.withOpacity(0.6),
          ),
          filled: true,
          fillColor: AppColors.cardBackground,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              Responsive.borderRadius(context, 20),
            ),
            borderSide: BorderSide(
              color: hasFocus
                  ? AppColors.primary.withOpacity(0.2)
                  : AppColors.border,
              width: hasFocus ? 2 : 1,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              Responsive.borderRadius(context, 20),
            ),
            borderSide: BorderSide(color: AppColors.border, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              Responsive.borderRadius(context, 20),
            ),
            borderSide: BorderSide(
              color: AppColors.primary.withOpacity(0.2),
              width: 2,
            ),
          ),
          contentPadding: EdgeInsets.all(Responsive.spacing(context, 20)),
        ),
        style: context.appTheme.body2.copyWith(height: 1.6),
      ),
    );
  }
}

class _FocusIntentionActionButtons extends StatelessWidget {
  const _FocusIntentionActionButtons({
    required this.hasTextNotifier,
    required this.onConfirm,
    required this.onCancel,
  });

  final ValueNotifier<bool> hasTextNotifier;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: hasTextNotifier,
      builder: (context, hasText, _) {
        return _FocusIntentionActionButtonsContent(
          hasText: hasText,
          onConfirm: onConfirm,
          onCancel: onCancel,
        );
      },
    );
  }
}

class _FocusIntentionActionButtonsContent extends StatelessWidget {
  const _FocusIntentionActionButtonsContent({
    required this.hasText,
    required this.onConfirm,
    required this.onCancel,
  });

  final bool hasText;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 24)),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border(top: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: onCancel,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: Responsive.spacing(context, 16),
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(
                      Responsive.borderRadius(context, 16),
                    ),
                  ),
                  child: Text(
                    context.l10n.cancel,
                    style: context.appTheme.subtitle1.copyWith(
                      color: context.appTheme.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
            SizedBox(width: Responsive.spacing(context, 16)),
            Expanded(
              child: InkWell(
                onTap: hasText ? onConfirm : null,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: Responsive.spacing(context, 16),
                  ),
                  decoration: BoxDecoration(
                    color: hasText ? AppColors.primary : AppColors.border,
                    borderRadius: BorderRadius.circular(
                      Responsive.borderRadius(context, 16),
                    ),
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
                      context.l10n.startFocus,
                      style: context.appTheme.subtitle1.copyWith(
                        fontWeight: FontWeight.w700,
                        color: hasText
                            ? AppColors.white
                            : context.appTheme.textSecondary,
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

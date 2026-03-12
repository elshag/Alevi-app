import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../../core/injection/injection.dart';
import '../../../domain/stores/focus_reflection_store.dart';
import '../../theme/app_colors.dart';

class FocusReflectionActionButtons extends StatelessWidget {
  const FocusReflectionActionButtons({
    super.key,
    required this.onComplete,
    required this.onSkip,
  });

  final VoidCallback onComplete;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        final store = getIt<FocusReflectionStore>();
        final hasText = store.hasReflectionText;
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
                  child: TextButton(
                    onPressed: onSkip,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        vertical: Responsive.spacing(context, 16),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          Responsive.borderRadius(context, 16),
                        ),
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
                          context.l10n.complete,
                          style: context.responsiveTextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: hasText
                                ? Colors.white
                                : AppColors.textSecondary,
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
      },
    );
  }
}

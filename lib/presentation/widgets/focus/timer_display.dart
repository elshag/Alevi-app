import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../domain/stores/focus_store.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';

class TimerDisplay extends StatelessWidget {
  final FocusStore focusStore;
  final double pulseScale;

  const TimerDisplay({
    super.key,
    required this.focusStore,
    required this.pulseScale,
  });

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) => Transform.scale(
        scale: pulseScale,
        child: Container(
          width: Responsive.iconSize(context, 280),
          height: Responsive.iconSize(context, 280),
          decoration: BoxDecoration(
            color: AppColors.lightBlue,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Container(
              width: Responsive.iconSize(context, 240),
              height: Responsive.iconSize(context, 240),
              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.15),
                    offset: const Offset(0, 8),
                    blurRadius: 24,
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${focusStore.minutes.toString().padLeft(2, '0')}:${focusStore.seconds.toString().padLeft(2, '0')}',
                    style: context
                        .responsiveTextStyle(
                          fontSize: 64,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          height: 1.0,
                        )
                        .copyWith(
                          fontFeatures: [const FontFeature.tabularFigures()],
                        ),
                  ),
                  SizedBox(height: Responsive.spacing(context, 8)),
                  Text(
                    focusStore.mode == "focus"
                        ? context.l10n.stayFocused
                        : context.l10n.takeABreak,
                    style: context.responsiveTextStyle(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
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

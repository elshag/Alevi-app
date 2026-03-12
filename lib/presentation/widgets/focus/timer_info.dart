import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../domain/stores/focus_store.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../common/app_card.dart';

class TimerInfo extends StatelessWidget {
  final FocusStore focusStore;

  const TimerInfo({super.key, required this.focusStore});

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        final isFocus = focusStore.mode == "focus";
        final duration = isFocus
            ? focusStore.focusDurationMinutes
            : focusStore.breakDurationMinutes;
        return AppCard(
          padding: EdgeInsets.all(Responsive.spacing(context, 20)),
          borderRadius: Responsive.borderRadius(context, 20),
          backgroundColor: AppColors.cardBackground,
          boxShadow: null,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isFocus
                    ? context.l10n.focusFor25Minutes
                    : context.l10n.relaxFor5Minutes,
                style: context.responsiveTextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: Responsive.spacing(context, 4)),
              Text(
                '$duration min',
                style: context.responsiveTextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }
}

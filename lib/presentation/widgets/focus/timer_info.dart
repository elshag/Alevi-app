import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../domain/stores/focus_store.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../theme/app_colors.dart';
import '../common/app_card.dart';

class TimerInfo extends StatelessWidget {
  final FocusStore focusStore;

  const TimerInfo({super.key, required this.focusStore});

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) => AppCard(
        padding: EdgeInsets.all(Responsive.spacing(context, 20)),
        borderRadius: Responsive.borderRadius(context, 20),
        backgroundColor: AppColors.cardBackground,
        boxShadow: null,
        child: Text(
          focusStore.mode == "focus"
              ? "Focus for 25 minutes, then take a 5-minute break"
              : "Relax for 5 minutes, then get back to work",
          style: context.responsiveTextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
            height: 1.4,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

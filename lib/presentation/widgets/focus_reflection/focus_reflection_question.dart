import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';

class FocusReflectionQuestion extends StatelessWidget {
  const FocusReflectionQuestion({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.howDidItGo,
          style: context.appTheme.title2.copyWith(color: AppColors.textPrimary),
        ),
        SizedBox(height: Responsive.spacing(context, 12)),
        Text(
          context.l10n.reflectionQuestion,
          style: context.appTheme.body3.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

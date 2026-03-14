import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';

class FocusReflectionHeader extends StatelessWidget {
  const FocusReflectionHeader({super.key});

  @override
  Widget build(BuildContext context) {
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
          style: context.appTheme.title2.copyWith(color: AppColors.textPrimary),
        ),
        SizedBox(height: Responsive.spacing(context, 12)),
        Text(
          context.l10n.takeMomentToReflect,
          style: context.appTheme.body3.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';

class BenefitItem extends StatelessWidget {
  final String emoji;
  final String text;

  const BenefitItem({super.key, required this.emoji, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(emoji, style: context.appTheme.body3),
        SizedBox(width: Responsive.spacing(context, 16)),
        Expanded(
          child: Text(
            text,
            style: context.appTheme.body3.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}

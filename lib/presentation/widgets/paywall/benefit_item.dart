import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';

class BenefitItem extends StatelessWidget {
  final String emoji;
  final String text;

  const BenefitItem({
    super.key,
    required this.emoji,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          emoji,
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 24),
          ),
        ),
        SizedBox(width: Responsive.spacing(context, 16)),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 16),
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}


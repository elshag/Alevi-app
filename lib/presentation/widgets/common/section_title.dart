import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../theme/app_colors.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final double? fontSize;

  const SectionTitle({super.key, required this.title, this.fontSize});

  @override
  Widget build(BuildContext context) {
    final isTablet = Responsive.isTablet(context);
    return Text(
      title,
      style: context.responsiveTextStyle(
        fontSize: fontSize ?? (isTablet ? 20 : 18),
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
    );
  }
}

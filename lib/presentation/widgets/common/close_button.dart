import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class CloseButton extends StatelessWidget {
  final VoidCallback onTap;

  const CloseButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: Responsive.iconSize(context, 40),
        height: Responsive.iconSize(context, 40),
        decoration: BoxDecoration(
          color: AppColors.border,
          borderRadius: BorderRadius.circular(Responsive.iconSize(context, 20)),
        ),
        child: Icon(
          CustomIcons.x,
          color: AppColors.textPrimary,
          size: Responsive.iconSize(context, 20),
        ),
      ),
    );
  }
}

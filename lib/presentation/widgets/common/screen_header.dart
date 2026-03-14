import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import 'close_button.dart' as custom;

class ScreenHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onClose;

  const ScreenHeader({super.key, required this.title, this.onClose});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        Responsive.spacing(context, 24),
        Responsive.spacing(context, 16),
        Responsive.spacing(context, 24),
        Responsive.spacing(context, 20),
      ),
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: context.appTheme.title2),
          if (onClose != null) custom.CloseButton(onTap: onClose!),
        ],
      ),
    );
  }
}

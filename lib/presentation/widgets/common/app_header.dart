import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../theme/app_colors.dart';

class AppHeader extends StatelessWidget {
  final String date;
  final String title;
  final IconData? actionIcon;
  final VoidCallback? onActionTap;

  const AppHeader({
    super.key,
    required this.date,
    required this.title,
    this.actionIcon,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    final isTablet = Responsive.isTablet(context);
    return Padding(
      padding: Responsive.horizontalPadding(context).copyWith(
        top: Responsive.spacing(context, 20),
        bottom: Responsive.spacing(context, 20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  date,
                  style: context.responsiveTextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 4)),
                Text(
                  title,
                  style: context.responsiveTextStyle(
                    fontSize: isTablet ? 36 : 32,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          if (actionIcon != null && onActionTap != null) ...[
            SizedBox(width: Responsive.spacing(context, 12)),
            _HeaderActionButton(icon: actionIcon!, onTap: onActionTap!),
          ],
        ],
      ),
    );
  }
}

class _HeaderActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _HeaderActionButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: Responsive.iconSize(context, 48),
        height: Responsive.iconSize(context, 48),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(Responsive.iconSize(context, 24)),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.3),
              offset: const Offset(0, 4),
              blurRadius: 8,
            ),
          ],
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: Responsive.iconSize(context, 24),
        ),
      ),
    );
  }
}

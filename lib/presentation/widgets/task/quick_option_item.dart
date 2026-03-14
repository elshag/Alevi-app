import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';
import '../common/app_card.dart';

class QuickOptionItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;

  const QuickOptionItem({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AppCard(
        padding: EdgeInsets.all(Responsive.spacing(context, 16)),
        margin: EdgeInsets.only(bottom: Responsive.spacing(context, 12)),
        borderRadius: Responsive.borderRadius(context, 16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.04),
            offset: const Offset(0, 2),
            blurRadius: 8,
          ),
        ],
        child: Row(
          children: [
            Container(
              width: Responsive.iconSize(context, 40),
              height: Responsive.iconSize(context, 40),
              decoration: BoxDecoration(
                color: AppColors.lightBlue,
                borderRadius: BorderRadius.circular(
                  Responsive.iconSize(context, 20),
                ),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: Responsive.iconSize(context, 20),
              ),
            ),
            SizedBox(width: Responsive.spacing(context, 12)),
            Expanded(
              child: Text(
                title,
                style: context.appTheme.body3.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            if (subtitle != null)
              Text(
                subtitle!,
                style: context.appTheme.body3.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

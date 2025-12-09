import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../theme/app_colors.dart';
import '../common/app_card.dart';

class QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const QuickActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AppCard(
        padding: EdgeInsets.all(Responsive.spacing(context, 20)),
        borderRadius: Responsive.borderRadius(context, 20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.06),
            offset: const Offset(0, 2),
            blurRadius: 12,
          ),
        ],
        child: Column(
          children: [
            Container(
              width: Responsive.iconSize(context, 48),
              height: Responsive.iconSize(context, 48),
              decoration: BoxDecoration(
                color: AppColors.lightBlue,
                borderRadius: BorderRadius.circular(
                  Responsive.iconSize(context, 24),
                ),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: Responsive.iconSize(context, 24),
              ),
            ),
            SizedBox(height: Responsive.spacing(context, 12)),
            Text(
              title,
              style: context.responsiveTextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class FocusReflectionAiFeedbackCard extends StatelessWidget {
  const FocusReflectionAiFeedbackCard({super.key, required this.feedback});

  final String feedback;

  @override
  Widget build(BuildContext context) {
    final isPositive =
        feedback.toLowerCase().contains('yes, you were productive') ||
        feedback.toLowerCase().startsWith('yes');
    final isPartial = feedback.toLowerCase().contains('partially');

    Color cardColor;
    Color iconBgColor;
    Color iconColor;
    IconData icon;

    if (isPositive) {
      cardColor = AppColors.priorityLow.withOpacity(0.1);
      iconBgColor = AppColors.priorityLow.withOpacity(0.2);
      iconColor = AppColors.priorityLow;
      icon = Icons.check_circle_rounded;
    } else if (isPartial) {
      cardColor = AppColors.priorityMedium.withOpacity(0.1);
      iconBgColor = AppColors.priorityMedium.withOpacity(0.2);
      iconColor = AppColors.priorityMedium;
      icon = Icons.trending_up_rounded;
    } else {
      cardColor = AppColors.priorityHigh.withOpacity(0.1);
      iconBgColor = AppColors.priorityHigh.withOpacity(0.2);
      iconColor = AppColors.priorityHigh;
      icon = Icons.lightbulb_outline_rounded;
    }

    return Container(
      margin: EdgeInsets.only(bottom: Responsive.spacing(context, 8)),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [cardColor, cardColor.withOpacity(0.5)],
        ),
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 24),
        ),
        border: Border.all(color: iconColor.withOpacity(0.3), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: iconColor.withOpacity(0.15),
            offset: const Offset(0, 8),
            blurRadius: 24,
            spreadRadius: 0,
          ),
          BoxShadow(
            color: iconColor.withOpacity(0.05),
            offset: const Offset(0, 4),
            blurRadius: 12,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(Responsive.spacing(context, 24)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: Responsive.iconSize(context, 56),
                  height: Responsive.iconSize(context, 56),
                  decoration: BoxDecoration(
                    color: iconBgColor,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: iconColor.withOpacity(0.2),
                        offset: const Offset(0, 4),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: Icon(
                    icon,
                    size: Responsive.iconSize(context, 28),
                    color: iconColor,
                  ),
                ),
                SizedBox(width: Responsive.spacing(context, 16)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Productivity Assessment',
                        style: context.responsiveTextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: iconColor,
                        ),
                      ),
                      SizedBox(height: Responsive.spacing(context, 4)),
                      Text(
                        'AI Analysis',
                        style: context.responsiveTextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: Responsive.spacing(context, 12),
                    vertical: Responsive.spacing(context, 6),
                  ),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(
                      Responsive.borderRadius(context, 20),
                    ),
                  ),
                  child: Icon(
                    CustomIcons.sparkles,
                    size: Responsive.iconSize(context, 16),
                    color: iconColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: Responsive.spacing(context, 20)),
            Container(
              padding: EdgeInsets.all(Responsive.spacing(context, 16)),
              decoration: BoxDecoration(
                color: AppColors.white.withOpacity(0.6),
                borderRadius: BorderRadius.circular(
                  Responsive.borderRadius(context, 16),
                ),
              ),
              child: Text(
                feedback,
                style: context.responsiveTextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                  height: 1.6,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../common/app_card.dart';

class FocusReflectionIntentionCard extends StatelessWidget {
  const FocusReflectionIntentionCard({super.key, required this.intention});

  final String intention;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.all(Responsive.spacing(context, 20)),
      backgroundColor: AppColors.lightBlue,
      borderRadius: Responsive.borderRadius(context, 20),
      boxShadow: [
        BoxShadow(
          color: AppColors.primary.withOpacity(0.1),
          offset: const Offset(0, 4),
          blurRadius: 12,
        ),
      ],
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(Responsive.spacing(context, 10)),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(
                Responsive.borderRadius(context, 12),
              ),
            ),
            child: Icon(
              Icons.flag_outlined,
              size: Responsive.iconSize(context, 24),
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: Responsive.spacing(context, 16)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.yourIntention,
                  style: context.responsiveTextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 8)),
                Text(
                  intention,
                  style: context.responsiveTextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

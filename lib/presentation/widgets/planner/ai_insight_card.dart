import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class AiInsightCard extends StatelessWidget {
  const AiInsightCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 20)),
      margin: EdgeInsets.only(bottom: Responsive.spacing(context, 24)),
      decoration: BoxDecoration(
        color: AppColors.lightBlue,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 20),
        ),
        border: Border.all(color: AppColors.primary, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                CustomIcons.sparkles,
                color: AppColors.primary,
                size: Responsive.iconSize(context, 20),
              ),
              SizedBox(width: Responsive.spacing(context, 8)),
              Text(
                context.l10n.aiInsight,
                style: context.responsiveTextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.spacing(context, 8)),
          Text(
            context.l10n.aiInsightMessage,
            style: context.responsiveTextStyle(
              fontSize: 15,
              color: AppColors.textPrimary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

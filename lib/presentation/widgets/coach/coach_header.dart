import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class CoachHeader extends StatelessWidget {
  const CoachHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        Responsive.spacing(context, 24),
        Responsive.spacing(context, 20),
        Responsive.spacing(context, 24),
        Responsive.spacing(context, 20),
      ),
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: Row(
        children: [
          Container(
            width: Responsive.iconSize(context, 48),
            height: Responsive.iconSize(context, 48),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(
                Responsive.iconSize(context, 24),
              ),
            ),
            child: Icon(
              CustomIcons.sparkles,
              color: Colors.white,
              size: Responsive.iconSize(context, 24),
            ),
          ),
          SizedBox(width: Responsive.spacing(context, 12)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.aiCoach,
                style: context.responsiveTextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: Responsive.spacing(context, 2)),
              Row(
                children: [
                  Icon(
                    Icons.circle,
                    size: Responsive.iconSize(context, 8),
                    color: AppColors.priorityLow,
                  ),
                  SizedBox(width: Responsive.spacing(context, 6)),
                  Text(
                    context.l10n.online,
                    style: context.responsiveTextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

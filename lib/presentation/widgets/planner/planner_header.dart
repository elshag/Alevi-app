import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class PlannerHeader extends StatelessWidget {
  final VoidCallback? onAiPlanMyDay;

  const PlannerHeader({super.key, this.onAiPlanMyDay});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        Responsive.spacing(context, 24),
        Responsive.spacing(context, 20),
        Responsive.spacing(context, 24),
        Responsive.spacing(context, 20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.aiSmartPlanner,
                style: context.appTheme.body3.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: Responsive.spacing(context, 4)),
              Text(
                context.l10n.yourDay,
                style: context.appTheme.body3.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          if (onAiPlanMyDay != null)
            GestureDetector(
              onTap: onAiPlanMyDay,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.spacing(context, 16),
                  vertical: Responsive.spacing(context, 12),
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(
                    Responsive.borderRadius(context, 16),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.3),
                      offset: const Offset(0, 4),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(
                      CustomIcons.sparkles,
                      color: Colors.white,
                      size: Responsive.iconSize(context, 18),
                    ),
                    SizedBox(width: Responsive.spacing(context, 8)),
                    Text(
                      context.l10n.aiPlanMyDay,
                      style: context.appTheme.body3.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: Responsive.spacing(context, 16),
                vertical: Responsive.spacing(context, 12),
              ),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(
                  Responsive.borderRadius(context, 16),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.3),
                    offset: const Offset(0, 4),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(
                    CustomIcons.sparkles,
                    color: Colors.white,
                    size: Responsive.iconSize(context, 18),
                  ),
                  SizedBox(width: Responsive.spacing(context, 8)),
                  Text(
                    context.l10n.optimize,
                    style: context.appTheme.body3.copyWith(color: Colors.white),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

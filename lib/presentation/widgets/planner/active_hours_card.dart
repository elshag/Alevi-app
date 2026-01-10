import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../../core/services/navigation_service.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/injection/injection.dart';
import '../../theme/app_colors.dart';
import '../common/app_card.dart';

class ActiveHoursCard extends StatelessWidget {
  final VoidCallback onDismiss;

  const ActiveHoursCard({
    super.key,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final navigationService = getIt<NavigationService>();

    return AppCard(
      padding: EdgeInsets.all(Responsive.spacing(context, 20)),
      margin: EdgeInsets.only(bottom: Responsive.spacing(context, 24)),
      backgroundColor: AppColors.cardBackground,
      borderRadius: Responsive.borderRadius(context, 16),
      boxShadow: [
        BoxShadow(
          color: AppColors.primary.withOpacity(0.1),
          offset: const Offset(0, 2),
          blurRadius: 8,
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.activeHoursCardTitle,
                      style: context.responsiveTextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: Responsive.spacing(context, 8)),
                    Text(
                      context.l10n.activeHoursCardMessage,
                      style: context.responsiveTextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(
                  Icons.close,
                  size: Responsive.iconSize(context, 20),
                  color: AppColors.textSecondary,
                ),
                onPressed: onDismiss,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          SizedBox(height: Responsive.spacing(context, 16)),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    navigationService.push('${AppRoutes.dayRangeSetup}?initial=true');
                  },
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      vertical: Responsive.spacing(context, 12),
                    ),
                    side: BorderSide(
                      color: AppColors.primary,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        Responsive.borderRadius(context, 12),
                      ),
                    ),
                  ),
                  child: Text(
                    context.l10n.setActiveHours,
                    style: context.responsiveTextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 12)),
              Expanded(
                child: TextButton(
                  onPressed: onDismiss,
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      vertical: Responsive.spacing(context, 12),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        Responsive.borderRadius(context, 12),
                      ),
                    ),
                  ),
                  child: Text(
                    context.l10n.notNow,
                    style: context.responsiveTextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


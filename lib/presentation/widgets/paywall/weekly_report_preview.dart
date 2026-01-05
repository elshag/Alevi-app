import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class WeeklyReportPreview extends StatelessWidget {
  const WeeklyReportPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 16)),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 12),
        ),
        border: Border.all(
          color: AppColors.border,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                CustomIcons.trendingUp,
                color: AppColors.primary,
                size: Responsive.iconSize(context, 20),
              ),
              SizedBox(width: Responsive.spacing(context, 8)),
              Text(
                context.l10n.weeklyReport,
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 14),
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.spacing(context, 16)),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                child: _StatItem(
                  label: context.l10n.focusTime,
                  value: '12.5h',
                  icon: CustomIcons.timer,
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 4)),
              Expanded(
                child: _StatItem(
                  label: context.l10n.tasksDone,
                  value: '28',
                  icon: CustomIcons.checkCircle,
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 4)),
              Expanded(
                child: _StatItem(
                  label: context.l10n.progress,
                  value: '+23%',
                  icon: CustomIcons.trendingUp,
                  isPositive: true,
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.spacing(context, 16)),
          Container(
            padding: EdgeInsets.all(Responsive.spacing(context, 12)),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(
                Responsive.borderRadius(context, 8),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.focusImprovement,
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 12),
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 8)),
                ClipRRect(
                  borderRadius: BorderRadius.circular(
                    Responsive.borderRadius(context, 4),
                  ),
                  child: LinearProgressIndicator(
                    value: 0.73,
                    minHeight: 8,
                    backgroundColor: AppColors.border,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.primary,
                    ),
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 4)),
                Text(
                  '73% better than last week',
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 11),
                    color: AppColors.textSecondary,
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

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final bool isPositive;

  const _StatItem({
    required this.label,
    required this.value,
    required this.icon,
    this.isPositive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isPositive ? AppColors.priorityLow : AppColors.primary,
          size: Responsive.iconSize(context, 20),
        ),
        SizedBox(height: Responsive.spacing(context, 6)),
        Text(
          value,
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 16),
            fontWeight: FontWeight.w700,
            color: isPositive ? AppColors.priorityLow : AppColors.textPrimary,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: Responsive.spacing(context, 2)),
        Text(
          label,
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 10),
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
        ),
      ],
    );
  }
}


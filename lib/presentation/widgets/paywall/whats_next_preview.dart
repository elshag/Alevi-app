import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class WhatsNextPreview extends StatelessWidget {
  const WhatsNextPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 16)),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 12),
        ),
        border: Border.all(color: AppColors.border, width: 1),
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
                context.l10n.whatsNext,
                style: context.appTheme.body3.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.spacing(context, 16)),
          _TaskItem(
            title: 'Complete project proposal',
            time: 'Next 25 min',
            priority: 'High',
            priorityColor: AppColors.priorityHigh,
          ),
          SizedBox(height: Responsive.spacing(context, 12)),
          _TaskItem(
            title: 'Review emails',
            time: 'After break',
            priority: 'Medium',
            priorityColor: AppColors.priorityMedium,
          ),
          SizedBox(height: Responsive.spacing(context, 12)),
          _TaskItem(
            title: 'Team standup prep',
            time: '2:00 PM',
            priority: 'Low',
            priorityColor: AppColors.priorityLow,
          ),
        ],
      ),
    );
  }
}

class _TaskItem extends StatelessWidget {
  final String title;
  final String time;
  final String priority;
  final Color priorityColor;

  const _TaskItem({
    required this.title,
    required this.time,
    required this.priority,
    required this.priorityColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 12)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 8),
        ),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: priorityColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          SizedBox(width: Responsive.spacing(context, 12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.appTheme.body3.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 4)),
                Row(
                  children: [
                    Icon(
                      CustomIcons.clock,
                      size: Responsive.iconSize(context, 14),
                      color: AppColors.textSecondary,
                    ),
                    SizedBox(width: Responsive.spacing(context, 4)),
                    Text(
                      time,
                      style: context.appTheme.body3.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

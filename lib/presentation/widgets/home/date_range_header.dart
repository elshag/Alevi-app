import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:intl/intl.dart';
import '../../../domain/stores/planner_store.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class DateRangeHeader extends StatelessWidget {
  final PlannerStore plannerStore;
  final DateTime selectedDate;
  final DateTime weekStart;

  const DateRangeHeader({
    super.key,
    required this.plannerStore,
    required this.selectedDate,
    required this.weekStart,
  });

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  CustomIcons.calendar,
                  size: Responsive.iconSize(context, 24),
                  color: AppColors.textPrimary,
                ),
                SizedBox(width: Responsive.spacing(context, 12)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      DateFormat('MMMM yyyy').format(selectedDate),
                      style: context.responsiveTextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      'Week of ${DateFormat('MMM d').format(weekStart)}',
                      style: context.responsiveTextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (plannerStore.hasRange)
              GestureDetector(
                onTap: () => plannerStore.clearRange(),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: Responsive.spacing(context, 12),
                    vertical: Responsive.spacing(context, 8),
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(
                      Responsive.borderRadius(context, 8),
                    ),
                  ),
                  child: Text(
                    'Clear',
                    style: context.responsiveTextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

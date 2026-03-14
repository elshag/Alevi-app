import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:intl/intl.dart';
import '../../../domain/stores/planner_store.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';

class DateRangeDayItem extends StatelessWidget {
  final DateTime day;
  final DateTime today;
  final PlannerStore plannerStore;
  final bool Function(DateTime, DateTime) isSameDay;
  final bool Function(DateTime, DateTime?, DateTime?) isInRange;

  const DateRangeDayItem({
    super.key,
    required this.day,
    required this.today,
    required this.plannerStore,
    required this.isSameDay,
    required this.isInRange,
  });

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        final isSelected = isSameDay(day, plannerStore.selectedDate);
        final isInRangeValue = isInRange(
          day,
          plannerStore.rangeStart,
          plannerStore.rangeEnd,
        );
        final isRangeStart =
            plannerStore.rangeStart != null &&
            isSameDay(day, plannerStore.rangeStart!);
        final isRangeEnd =
            plannerStore.rangeEnd != null &&
            isSameDay(day, plannerStore.rangeEnd!);
        final isToday = isSameDay(day, today);
        final isRangeEdge = isRangeStart || isRangeEnd;
        final shouldHighlight = isSelected || isInRangeValue || isRangeEdge;

        return GestureDetector(
          onTap: () => plannerStore.handleDateTap(day),
          child: Container(
            margin: EdgeInsets.only(right: Responsive.spacing(context, 8)),
            padding: EdgeInsets.symmetric(
              vertical: Responsive.spacing(context, 10),
              horizontal: Responsive.spacing(context, 16),
            ),
            constraints: BoxConstraints(
              minWidth: Responsive.iconSize(context, 60),
            ),
            decoration: BoxDecoration(
              color: shouldHighlight
                  ? AppColors.primary
                  : isToday
                  ? AppColors.lightBlue
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(
                Responsive.borderRadius(context, 12),
              ),
              border: isToday && !shouldHighlight
                  ? Border.all(color: AppColors.primary, width: 2)
                  : null,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  DateFormat('EEE').format(day),
                  style: context.appTheme.body3.copyWith(
                    color: shouldHighlight
                        ? Colors.white
                        : isToday
                        ? AppColors.primary
                        : AppColors.textSecondary,
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 4)),
                Text(
                  '${day.day}',
                  style: context.appTheme.body3.copyWith(
                    color: shouldHighlight
                        ? Colors.white
                        : isToday
                        ? AppColors.primary
                        : AppColors.textPrimary,
                  ),
                ),
                if (!shouldHighlight)
                  Container(
                    width: 6,
                    height: 6,
                    margin: EdgeInsets.only(
                      top: Responsive.spacing(context, 4),
                    ),
                    decoration: BoxDecoration(
                      color: isToday
                          ? AppColors.primary
                          : AppColors.textSecondary.withOpacity(0.3),
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

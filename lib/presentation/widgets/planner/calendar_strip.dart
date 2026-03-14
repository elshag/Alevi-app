import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:intl/intl.dart';
import '../../../domain/stores/planner_store.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';

class CalendarStrip extends StatelessWidget {
  final PlannerStore plannerStore;
  final List<DateTime> dates;

  const CalendarStrip({
    super.key,
    required this.plannerStore,
    required this.dates,
  });

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  bool _isInRange(DateTime date, DateTime? rangeStart, DateTime? rangeEnd) {
    if (rangeStart == null || rangeEnd == null) return false;
    final start = rangeStart.isBefore(rangeEnd) ? rangeStart : rangeEnd;
    final end = rangeStart.isBefore(rangeEnd) ? rangeEnd : rangeStart;
    final dateOnly = DateTime(date.year, date.month, date.day);
    final startOnly = DateTime(start.year, start.month, start.day);
    final endOnly = DateTime(end.year, end.month, end.day);
    return !dateOnly.isBefore(startOnly) && !dateOnly.isAfter(endOnly);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Observer(
          builder: (_) {
            if (plannerStore.hasRange) {
              final start = plannerStore.rangeStart!;
              final end = plannerStore.rangeEnd!;
              final days = plannerStore.selectedRangeDays.length;
              final startStr = DateFormat('MMM d').format(start);
              final endStr = DateFormat('MMM d').format(end);
              return Padding(
                padding: Responsive.horizontalPadding(context),
                child: Row(
                  children: [
                    Text(
                      'Selected: $startStr → $endStr ($days days)',
                      style: context.appTheme.body3.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
        SizedBox(
          height: Responsive.iconSize(context, 80),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: Responsive.horizontalPadding(context),
            itemCount: dates.length,
            itemBuilder: (context, index) {
              final date = dates[index];
              return Observer(
                builder: (_) {
                  final isSelected = _isSameDay(
                    date,
                    plannerStore.selectedDate,
                  );
                  final isInRange = _isInRange(
                    date,
                    plannerStore.rangeStart,
                    plannerStore.rangeEnd,
                  );
                  final isRangeStart =
                      plannerStore.rangeStart != null &&
                      _isSameDay(date, plannerStore.rangeStart!);
                  final isRangeEnd =
                      plannerStore.rangeEnd != null &&
                      _isSameDay(date, plannerStore.rangeEnd!);
                  return _DateItem(
                    date: date,
                    isSelected: isSelected,
                    isInRange: isInRange,
                    isRangeStart: isRangeStart,
                    isRangeEnd: isRangeEnd,
                    onTap: () => plannerStore.handleDateTap(date),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _DateItem extends StatelessWidget {
  final DateTime date;
  final bool isSelected;
  final bool isInRange;
  final bool isRangeStart;
  final bool isRangeEnd;
  final VoidCallback onTap;

  const _DateItem({
    required this.date,
    required this.isSelected,
    required this.isInRange,
    required this.isRangeStart,
    required this.isRangeEnd,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isToday = date.day == DateTime.now().day;
    final isRangeEdge = isRangeStart || isRangeEnd;
    final shouldHighlight = isSelected || isInRange || isRangeEdge;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(right: Responsive.spacing(context, 12)),
        padding: EdgeInsets.symmetric(
          vertical: Responsive.spacing(context, 12),
          horizontal: Responsive.spacing(context, 20),
        ),
        constraints: BoxConstraints(minWidth: Responsive.iconSize(context, 70)),
        decoration: BoxDecoration(
          color: shouldHighlight ? AppColors.primary : AppColors.background,
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 20),
          ),
          border: isToday && !shouldHighlight
              ? Border.all(color: AppColors.primary, width: 2)
              : null,
          boxShadow: [
            BoxShadow(
              color: shouldHighlight
                  ? AppColors.primary.withValues(alpha: 0.3)
                  : Colors.black.withValues(alpha: 0.04),
              offset: const Offset(0, 2),
              blurRadius: shouldHighlight ? 8 : 4,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              DateFormat('EEE').format(date),
              style: context.appTheme.body3.copyWith(
                color: shouldHighlight ? Colors.white : AppColors.textSecondary,
              ),
            ),
            SizedBox(height: Responsive.spacing(context, 4)),
            Text(
              '${date.day}',
              style: context.appTheme.body3.copyWith(
                color: shouldHighlight ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

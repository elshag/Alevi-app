import 'package:alevi/core/injection/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../domain/stores/planner_store.dart';
import '../../../core/utils/responsive.dart';
import 'date_range_header.dart';
import 'date_range_day_item.dart';
import 'date_range_stats.dart';

class DateRangeSelector extends StatelessWidget {
  final VoidCallback? onAiPlanMyDay;

  DateRangeSelector({super.key, this.onAiPlanMyDay});

  final PlannerStore plannerStore = getIt<PlannerStore>();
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

  List<DateTime> _generateWeekDays(DateTime date) {
    final days = <DateTime>[];
    final startOfWeek = DateTime(date.year, date.month, date.day);
    final weekday = startOfWeek.weekday;
    final dayOfWeek = weekday == 7 ? 0 : weekday;

    final weekStart = startOfWeek.subtract(Duration(days: dayOfWeek));

    for (int i = 0; i < 7; i++) {
      days.add(weekStart.add(Duration(days: i)));
    }
    return days;
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        final selectedDate = plannerStore.selectedDate;
        final weekDays = _generateWeekDays(selectedDate);
        final today = DateTime.now();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DateRangeHeader(
              selectedDate: selectedDate,
              weekStart: weekDays[0],
              onAiPlanMyDay: onAiPlanMyDay,
            ),
            SizedBox(height: Responsive.spacing(context, 16)),
            SizedBox(
              height: Responsive.iconSize(context, 80),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: weekDays.length,
                itemBuilder: (context, index) {
                  final day = weekDays[index];
                  return DateRangeDayItem(
                    day: day,
                    today: today,
                    plannerStore: plannerStore,
                    isSameDay: _isSameDay,
                    isInRange: _isInRange,
                  );
                },
              ),
            ),
            if (plannerStore.hasRange) ...[
              SizedBox(height: Responsive.spacing(context, 14)),
              DateRangeStats(plannerStore: plannerStore),
            ],
          ],
        );
      },
    );
  }
}

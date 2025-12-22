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

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Responsive.iconSize(context, 80),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: Responsive.horizontalPadding(context),
        itemCount: dates.length,
        itemBuilder: (context, index) {
          final date = dates[index];
          return Observer(
            builder: (_) {
              final isSelected = _isSameDay(date, plannerStore.selectedDate);
              return _DateItem(
                date: date,
                isSelected: isSelected,
                onTap: () => plannerStore.setSelectedDate(date),
              );
            },
          );
        },
      ),
    );
  }
}

class _DateItem extends StatelessWidget {
  final DateTime date;
  final bool isSelected;
  final VoidCallback onTap;

  const _DateItem({
    required this.date,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isToday = date.day == DateTime.now().day;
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
          color: isSelected ? AppColors.primary : AppColors.background,
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 20),
          ),
          border: isToday && !isSelected
              ? Border.all(color: AppColors.primary, width: 2)
              : null,
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.3)
                  : Colors.black.withValues(alpha: 0.04),
              offset: const Offset(0, 2),
              blurRadius: isSelected ? 8 : 4,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              DateFormat('EEE').format(date),
              style: TextStyle(
                fontSize: Responsive.fontSize(context, 12),
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : AppColors.textSecondary,
              ),
            ),
            SizedBox(height: Responsive.spacing(context, 4)),
            Text(
              '${date.day}',
              style: TextStyle(
                fontSize: Responsive.fontSize(context, 20),
                fontWeight: FontWeight.w700,
                color: isSelected ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../theme/app_colors.dart';

class DayRangeEditor extends StatelessWidget {
  final TimeOfDay startTime;
  final TimeOfDay endTime;
  final int dailyEstimate;
  final ValueChanged<TimeOfDay> onStartTimeChanged;
  final ValueChanged<TimeOfDay> onEndTimeChanged;
  final ValueChanged<int> onDailyEstimateChanged;

  const DayRangeEditor({
    super.key,
    required this.startTime,
    required this.endTime,
    required this.dailyEstimate,
    required this.onStartTimeChanged,
    required this.onEndTimeChanged,
    required this.onDailyEstimateChanged,
  });

  String _formatTime(TimeOfDay time) {
    final hour = time.hour;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$displayHour:$minute $period';
  }

  Future<TimeOfDay?> _selectTime(
    BuildContext context,
    TimeOfDay initialTime,
    ValueChanged<TimeOfDay> onChanged,
  ) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      onChanged(picked);
    }
    return picked;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _TimePickerCard(
          label: context.l10n.dayStartTime,
          time: _formatTime(startTime),
          onTap: () {
            _selectTime(context, startTime, (newStart) {
              onStartTimeChanged(newStart);
              final newStartMinutes = newStart.hour * 60 + newStart.minute;
              final endMinutes = endTime.hour * 60 + endTime.minute;
              if (endMinutes > newStartMinutes) {
                onDailyEstimateChanged(endMinutes - newStartMinutes);
              }
            });
          },
        ),
        SizedBox(height: Responsive.spacing(context, 16)),
        _TimePickerCard(
          label: context.l10n.dayEndTime,
          time: _formatTime(endTime),
          onTap: () {
            _selectTime(context, endTime, (newEnd) {
              onEndTimeChanged(newEnd);
              final startMinutes = startTime.hour * 60 + startTime.minute;
              final newEndMinutes = newEnd.hour * 60 + newEnd.minute;
              if (newEndMinutes > startMinutes) {
                onDailyEstimateChanged(newEndMinutes - startMinutes);
              }
            });
          },
        ),
      ],
    );
  }
}

class _TimePickerCard extends StatelessWidget {
  final String label;
  final String time;
  final VoidCallback onTap;

  const _TimePickerCard({
    required this.label,
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(Responsive.spacing(context, 20)),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 16),
          ),
          border: Border.all(
            color: AppColors.border,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 14),
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: Responsive.spacing(context, 8)),
                  Text(
                    time,
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 24),
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.access_time,
              color: AppColors.primary,
              size: Responsive.iconSize(context, 24),
            ),
          ],
        ),
      ),
    );
  }
}

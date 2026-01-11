import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:intl/intl.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../common/submit_button.dart';

class ReminderPickerModal extends HookWidget {
  final DateTime? initialReminder;
  final Function(DateTime?) onReminderSelected;

  const ReminderPickerModal({
    super.key,
    this.initialReminder,
    required this.onReminderSelected,
  });

  @override
  Widget build(BuildContext context) {
    final selectedDate = useState<DateTime?>(initialReminder);
    final selectedTime = useState<TimeOfDay?>(
      initialReminder != null
          ? TimeOfDay.fromDateTime(initialReminder!)
          : null,
    );
    final isReminderSet = useState<bool>(initialReminder != null);

    void handleToggleReminder(bool value) {
      isReminderSet.value = value;
      if (!value) {
        selectedDate.value = null;
        selectedTime.value = null;
      } else {
        // Set default to today at current time + 1 hour
        final now = DateTime.now();
        selectedDate.value = now;
        selectedTime.value = TimeOfDay.fromDateTime(
          now.add(const Duration(hours: 1)),
        );
      }
    }

    Future<void> handleSelectDate() async {
      final now = DateTime.now();
      final pickedDate = await showDatePicker(
        context: context,
        initialDate: selectedDate.value ?? now,
        firstDate: now,
        lastDate: now.add(const Duration(days: 365)),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: AppColors.primary,
                onPrimary: Colors.white,
                surface: AppColors.background,
                onSurface: AppColors.textPrimary,
              ),
            ),
            child: child!,
          );
        },
      );

      if (pickedDate != null) {
        selectedDate.value = pickedDate;
      }
    }

    Future<void> handleSelectTime() async {
      final pickedTime = await showTimePicker(
        context: context,
        initialTime: selectedTime.value ??
            TimeOfDay.fromDateTime(DateTime.now().add(const Duration(hours: 1))),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: AppColors.primary,
                onPrimary: Colors.white,
                surface: AppColors.background,
                onSurface: AppColors.textPrimary,
              ),
            ),
            child: child!,
          );
        },
      );

      if (pickedTime != null) {
        selectedTime.value = pickedTime;
      }
    }

    void handleSubmit() {
      if (!isReminderSet.value) {
        onReminderSelected(null);
        Navigator.of(context).pop();
        return;
      }

      if (selectedDate.value == null || selectedTime.value == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.pleaseSelectDateAndTime),
            backgroundColor: AppColors.priorityHigh,
          ),
        );
        return;
      }

      // Combine date and time
      final reminderDateTime = DateTime(
        selectedDate.value!.year,
        selectedDate.value!.month,
        selectedDate.value!.day,
        selectedTime.value!.hour,
        selectedTime.value!.minute,
      );

      // Check if reminder is in the past
      if (reminderDateTime.isBefore(DateTime.now())) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.reminderMustBeInFuture),
            backgroundColor: AppColors.priorityHigh,
          ),
        );
        return;
      }

      onReminderSelected(reminderDateTime);
      Navigator.of(context).pop();
    }

    String getReminderDisplayText() {
      if (!isReminderSet.value || selectedDate.value == null || selectedTime.value == null) {
        return context.l10n.none;
      }

      final dateTime = DateTime(
        selectedDate.value!.year,
        selectedDate.value!.month,
        selectedDate.value!.day,
        selectedTime.value!.hour,
        selectedTime.value!.minute,
      );

      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final tomorrow = today.add(const Duration(days: 1));
      final selectedDay = DateTime(selectedDate.value!.year, selectedDate.value!.month, selectedDate.value!.day);

      String dateStr;
      if (selectedDay == today) {
        dateStr = context.l10n.today;
      } else if (selectedDay == tomorrow) {
        dateStr = context.l10n.tomorrow;
      } else {
        dateStr = DateFormat('MMM d, yyyy').format(selectedDate.value!);
      }

      final timeStr = DateFormat('h:mm a').format(dateTime);
      return '$dateStr at $timeStr';
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Responsive.borderRadius(context, 24)),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(Responsive.spacing(context, 24)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      context.l10n.setReminder,
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 20),
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    color: AppColors.textSecondary,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              SizedBox(height: Responsive.spacing(context, 24)),
              InkWell(
                onTap: () => handleToggleReminder(!isReminderSet.value),
                borderRadius: BorderRadius.circular(
                  Responsive.borderRadius(context, 12),
                ),
                child: Container(
                  padding: EdgeInsets.all(Responsive.spacing(context, 16)),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isReminderSet.value
                          ? AppColors.primary
                          : AppColors.border,
                      width: isReminderSet.value ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(
                      Responsive.borderRadius(context, 12),
                    ),
                    color: isReminderSet.value
                        ? AppColors.primary.withOpacity(0.05)
                        : Colors.transparent,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isReminderSet.value
                            ? Icons.notifications_active
                            : Icons.notifications_off,
                        color: isReminderSet.value
                            ? AppColors.primary
                            : AppColors.textSecondary,
                        size: Responsive.iconSize(context, 20),
                      ),
                      SizedBox(width: Responsive.spacing(context, 12)),
                      Expanded(
                        child: Text(
                          isReminderSet.value
                              ? context.l10n.reminderEnabled
                              : context.l10n.noReminder,
                          style: TextStyle(
                            fontSize: Responsive.fontSize(context, 15),
                            fontWeight: FontWeight.w600,
                            color: isReminderSet.value
                                ? AppColors.primary
                                : AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (isReminderSet.value) ...[
                SizedBox(height: Responsive.spacing(context, 24)),
                _DateTimePickerButton(
                  label: context.l10n.selectDate,
                  value: selectedDate.value != null
                      ? DateFormat('MMM d, yyyy').format(selectedDate.value!)
                      : context.l10n.selectDate,
                  onTap: handleSelectDate,
                  icon: Icons.calendar_today,
                ),
                SizedBox(height: Responsive.spacing(context, 16)),
                _DateTimePickerButton(
                  label: context.l10n.selectTime,
                  value: selectedTime.value != null
                      ? selectedTime.value!.format(context)
                      : context.l10n.selectTime,
                  onTap: handleSelectTime,
                  icon: Icons.access_time,
                ),
                if (selectedDate.value != null && selectedTime.value != null) ...[
                  SizedBox(height: Responsive.spacing(context, 16)),
                  Container(
                    padding: EdgeInsets.all(Responsive.spacing(context, 16)),
                    decoration: BoxDecoration(
                      color: AppColors.lightBlue,
                      borderRadius: BorderRadius.circular(
                        Responsive.borderRadius(context, 12),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.schedule,
                          color: AppColors.primary,
                          size: Responsive.iconSize(context, 20),
                        ),
                        SizedBox(width: Responsive.spacing(context, 12)),
                        Expanded(
                          child: Text(
                            getReminderDisplayText(),
                            style: TextStyle(
                              fontSize: Responsive.fontSize(context, 14),
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
              SizedBox(height: Responsive.spacing(context, 24)),
              SubmitButton(
                text: context.l10n.setReminder,
                onPressed: handleSubmit,
                enabled: !isReminderSet.value ||
                    (selectedDate.value != null && selectedTime.value != null),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DateTimePickerButton extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onTap;
  final IconData icon;

  const _DateTimePickerButton({
    required this.label,
    required this.value,
    required this.onTap,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(
        Responsive.borderRadius(context, 12),
      ),
      child: Container(
        padding: EdgeInsets.all(Responsive.spacing(context, 16)),
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.border,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 12),
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: AppColors.primary,
              size: Responsive.iconSize(context, 20),
            ),
            SizedBox(width: Responsive.spacing(context, 12)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 12),
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: Responsive.spacing(context, 4)),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 15),
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: AppColors.textSecondary,
              size: Responsive.iconSize(context, 20),
            ),
          ],
        ),
      ),
    );
  }
}


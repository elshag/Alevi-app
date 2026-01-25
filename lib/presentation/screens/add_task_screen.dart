import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:intl/intl.dart';
import '../../domain/stores/task_store.dart';
import '../../domain/entities/task.dart';
import '../../domain/entities/task_status.dart';
import '../../core/injection/injection.dart';
import '../../core/services/navigation_service.dart';
import '../../core/constants/app_routes.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../theme/app_colors.dart';
import '../widgets/common/screen_header.dart';
import '../widgets/common/app_text_field.dart';
import '../widgets/common/form_field_label.dart';
import '../widgets/common/submit_button.dart';
import '../widgets/task/priority_selector.dart';
import '../widgets/task/quick_option_item.dart';
import '../widgets/task/reminder_picker_modal.dart';
import '../widgets/custom_icons.dart';

class AddTaskScreen extends HookWidget {
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _titleController = useTextEditingController();
    final _descriptionController = useTextEditingController();
    final _timeEstimateController = useTextEditingController();
    final _navigationService = useMemoized(() => getIt<NavigationService>());
    final _taskStore = useMemoized(() => getIt<TaskStore>());
    final _priority = useState<String>("medium");
    final _reminder = useState<DateTime?>(null);
    final hasTitleText = useValueNotifier(false);

    useEffect(() {
      void listener() {
        hasTitleText.value = _titleController.text.trim().isNotEmpty;
      }
      _titleController.addListener(listener);
      return () => _titleController.removeListener(listener);
    }, [_titleController]);

    PlannedBlock? _getPlannedBlockFromReminder(DateTime reminder) {
      final hour = reminder.hour;
      if (hour >= 6 && hour < 12) {
        return PlannedBlock.morning;
      } else if (hour >= 12 && hour < 17) {
        return PlannedBlock.afternoon;
      } else if (hour >= 17 && hour < 22) {
        return PlannedBlock.evening;
      }
      return PlannedBlock.morning;
    }

    void _openReminderPicker() {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (modalContext) => ReminderPickerModal(
          initialReminder: _reminder.value,
          onReminderSelected: (reminder) {
            _reminder.value = reminder;
          },
        ),
      );
    }

    String _getReminderDisplayText() {
      if (_reminder.value == null) {
        return context.l10n.none;
      }
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final tomorrow = today.add(const Duration(days: 1));
      final reminderDay = DateTime(_reminder.value!.year, _reminder.value!.month, _reminder.value!.day);

      String dateStr;
      if (reminderDay == today) {
        dateStr = context.l10n.today;
      } else if (reminderDay == tomorrow) {
        dateStr = context.l10n.tomorrow;
      } else {
        dateStr = DateFormat('MMM d, yyyy').format(_reminder.value!);
      }

      final timeStr = DateFormat('h:mm a').format(_reminder.value!);
      return '$dateStr at $timeStr';
    }

    void _createTask() async {
      if (_titleController.text.trim().isEmpty) return;
      
      int? estimate;
      final timeEstimateText = _timeEstimateController.text.trim();
      if (timeEstimateText.isNotEmpty) {
        estimate = int.tryParse(timeEstimateText);
        if (estimate != null && estimate < 10) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.l10n.minimumEstimationRequired),
              backgroundColor: AppColors.priorityHigh,
            ),
          );
          return;
        }
        if (estimate != null && estimate <= 0) estimate = null;
      }

      PlannedBlock? plannedBlock;
      TaskStatus status = TaskStatus.todo;
      
      if (_reminder.value != null) {
        plannedBlock = _getPlannedBlockFromReminder(_reminder.value!);
        status = TaskStatus.planned;
      }

      final newTask = Task(
        id: '',
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        status: status,
        priority: _priority.value,
        estimate: estimate,
        reminder: _reminder.value,
        plannedBlock: plannedBlock,
      );

      await _taskStore.addTask(newTask);
      _navigationService.go(AppRoutes.planner);
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              title: context.l10n.newTask,
              onClose: () => _navigationService.pop(),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(Responsive.spacing(context, 24)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FormFieldLabel(label: context.l10n.taskTitle),
                    SizedBox(height: Responsive.spacing(context, 12)),
                    AppTextField(
                      controller: _titleController,
                      hintText: context.l10n.whatNeedsToBeDone,
                    ),
                    SizedBox(height: Responsive.spacing(context, 24)),
                    FormFieldLabel(label: context.l10n.description),
                    SizedBox(height: Responsive.spacing(context, 12)),
                    AppTextField(
                      controller: _descriptionController,
                      hintText: context.l10n.addDetails,
                      maxLines: 4,
                    ),
                    SizedBox(height: Responsive.spacing(context, 24)),
                    FormFieldLabel(label: context.l10n.timeEstimate),
                    SizedBox(height: Responsive.spacing(context, 12)),
                    AppTextField(
                      controller: _timeEstimateController,
                      hintText: context.l10n.timeEstimateOptional,
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: Responsive.spacing(context, 24)),
                    FormFieldLabel(label: context.l10n.priority),
                    SizedBox(height: Responsive.spacing(context, 12)),
                    PrioritySelector(
                      selectedPriority: _priority.value,
                      onPriorityChanged: (value) => _priority.value = value,
                    ),
                    SizedBox(height: Responsive.spacing(context, 24)),
                    FormFieldLabel(label: context.l10n.quickOptions),
                    SizedBox(height: Responsive.spacing(context, 12)),
                    QuickOptionItem(
                      icon: CustomIcons.calendar,
                      title: context.l10n.setDueDate,
                      subtitle: context.l10n.today,
                    ),
                    QuickOptionItem(
                      icon: CustomIcons.clock,
                      title: context.l10n.setReminder,
                      subtitle: _getReminderDisplayText(),
                      onTap: _openReminderPicker,
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.all(Responsive.spacing(context, 24)),
              decoration: const BoxDecoration(
                color: AppColors.background,
                border: Border(
                  top: BorderSide(color: AppColors.border, width: 1),
                ),
              ),
              child: SafeArea(
                child: ValueListenableBuilder<bool>(
                  valueListenable: hasTitleText,
                  builder: (context, hasText, _) {
                    return SubmitButton(
                      text: context.l10n.createTask,
                      onPressed: _createTask,
                      enabled: hasText,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

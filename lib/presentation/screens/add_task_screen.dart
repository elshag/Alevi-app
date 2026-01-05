import 'package:flutter/material.dart';
import '../../domain/stores/task_store.dart';
import '../../domain/entities/task.dart';
import '../../domain/entities/task_status.dart';
import '../../core/injection/injection.dart';
import '../../core/services/navigation_service.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../theme/app_colors.dart';
import '../widgets/common/screen_header.dart';
import '../widgets/common/app_text_field.dart';
import '../widgets/common/form_field_label.dart';
import '../widgets/common/submit_button.dart';
import '../widgets/task/priority_selector.dart';
import '../widgets/task/quick_option_item.dart';
import '../widgets/custom_icons.dart';

class AddTaskScreen extends StatefulWidget {
  final TaskStore taskStore;

  const AddTaskScreen({super.key, required this.taskStore});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _timeEstimateController = TextEditingController();
  final _navigationService = getIt<NavigationService>();
  String _priority = "medium";

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _timeEstimateController.dispose();
    super.dispose();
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

    final newTask = Task(
      id: '',
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      status: TaskStatus.todo,
      priority: _priority,
      estimate: estimate,
    );

    await widget.taskStore.addTask(newTask);
    if (mounted) {
      _navigationService.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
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
                      onChanged: (_) => setState(() {}),
                    ),
                    SizedBox(height: Responsive.spacing(context, 24)),
                    FormFieldLabel(label: context.l10n.description),
                    SizedBox(height: Responsive.spacing(context, 12)),
                    AppTextField(
                      controller: _descriptionController,
                      hintText: context.l10n.addDetails,
                      maxLines: 4,
                      onChanged: (_) => setState(() {}),
                    ),
                    SizedBox(height: Responsive.spacing(context, 24)),
                    FormFieldLabel(label: context.l10n.timeEstimate),
                    SizedBox(height: Responsive.spacing(context, 12)),
                    AppTextField(
                      controller: _timeEstimateController,
                      hintText: context.l10n.timeEstimateOptional,
                      keyboardType: TextInputType.number,
                      onChanged: (_) => setState(() {}),
                    ),
                    SizedBox(height: Responsive.spacing(context, 24)),
                    FormFieldLabel(label: context.l10n.priority),
                    SizedBox(height: Responsive.spacing(context, 12)),
                    PrioritySelector(
                      selectedPriority: _priority,
                      onPriorityChanged: (value) =>
                          setState(() => _priority = value),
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
                      subtitle: context.l10n.none,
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
                child: SubmitButton(
                  text: context.l10n.createTask,
                  onPressed: _createTask,
                  enabled: _titleController.text.trim().isNotEmpty,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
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
    final hasTitleText = useValueNotifier(false);

    useEffect(() {
      void listener() {
        hasTitleText.value = _titleController.text.trim().isNotEmpty;
      }
      _titleController.addListener(listener);
      return () => _titleController.removeListener(listener);
    }, [_titleController]);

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
        priority: _priority.value,
        estimate: estimate,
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

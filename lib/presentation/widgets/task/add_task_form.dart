part of '../../screens/add_task_page.dart';

class _AddTaskForm extends StatelessWidget {
  final AddTaskStore store;
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final TextEditingController timeEstimateController;
  final String Function() getReminderDisplayText;
  final VoidCallback openReminderPicker;

  const _AddTaskForm({
    required this.store,
    required this.titleController,
    required this.descriptionController,
    required this.timeEstimateController,
    required this.getReminderDisplayText,
    required this.openReminderPicker,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FormFieldLabel(label: context.l10n.taskTitle),
        SizedBox(height: Responsive.spacing(context, 12)),
        AppTextField(
          controller: titleController,
          hintText: context.l10n.whatNeedsToBeDone,
          onChanged: store.setTitle,
        ),
        SizedBox(height: Responsive.spacing(context, 24)),
        FormFieldLabel(label: context.l10n.description),
        SizedBox(height: Responsive.spacing(context, 12)),
        AppTextField(
          controller: descriptionController,
          hintText: context.l10n.addDetails,
          maxLines: 4,
          onChanged: store.setDescription,
        ),
        SizedBox(height: Responsive.spacing(context, 24)),
        FormFieldLabel(label: context.l10n.timeEstimate),
        SizedBox(height: Responsive.spacing(context, 12)),
        AppTextField(
          controller: timeEstimateController,
          hintText: context.l10n.timeEstimateOptional,
          keyboardType: TextInputType.number,
          onChanged: store.setTimeEstimateText,
        ),
        SizedBox(height: Responsive.spacing(context, 24)),
        FormFieldLabel(label: context.l10n.priority),
        SizedBox(height: Responsive.spacing(context, 12)),
        Observer(
          builder: (_) => PrioritySelector(
            selectedPriority: store.priority,
            onPriorityChanged: store.setPriority,
          ),
        ),
        SizedBox(height: Responsive.spacing(context, 24)),
        FormFieldLabel(label: context.l10n.quickOptions),
        SizedBox(height: Responsive.spacing(context, 12)),
        QuickOptionItem(
          icon: CustomIcons.calendar,
          title: context.l10n.setDueDate,
          subtitle: context.l10n.today,
        ),
        Observer(
          builder: (_) => QuickOptionItem(
            icon: CustomIcons.clock,
            title: context.l10n.setReminder,
            subtitle: getReminderDisplayText(),
            onTap: openReminderPicker,
          ),
        ),
      ],
    );
  }
}

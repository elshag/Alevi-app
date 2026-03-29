import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:intl/intl.dart';

import '../../domain/stores/auth_store.dart';
import '../../domain/stores/task_store.dart';
import '../../core/injection/injection.dart';
import '../../core/services/app_navigator.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../../core/utils/tracked_bottom_sheet.dart';
import '../../domain/stores/add_task_store.dart';
import '../theme/app_theme.dart';
import '../theme/app_colors.dart';
import '../widgets/common/screen_header.dart';
import '../widgets/common/app_text_field.dart';
import '../widgets/common/form_field_label.dart';
import '../widgets/common/submit_button.dart';
import '../widgets/common/app_card.dart';
import '../widgets/task/priority_selector.dart';
import '../widgets/task/reminder_picker_modal.dart';
import '../widgets/custom_icons.dart';
import '../widgets/auth/login_modal.dart';

part '../widgets/task/add_task_form.dart';
part '../widgets/task/add_task_footer.dart';
part '../widgets/task/quick_option_item.dart';

@RoutePage()
class AddTaskPage extends HookWidget {
  final DateTime? initialDate;
  final int? initialHour;

  const AddTaskPage({super.key, this.initialDate, this.initialHour});

  @override
  Widget build(BuildContext context) {
    final titleController = useTextEditingController();
    final descriptionController = useTextEditingController();
    final timeEstimateController = useTextEditingController();

    final appNavigator = useMemoized(() => getIt<AppNavigator>());
    final store = useMemoized(() => AddTaskStore(getIt<TaskStore>()));

    useEffect(() {
      void syncTitle() => store.setTitle(titleController.text);
      void syncDescription() =>
          store.setDescription(descriptionController.text);
      void syncTimeEstimate() =>
          store.setTimeEstimateText(timeEstimateController.text);
      titleController.addListener(syncTitle);
      descriptionController.addListener(syncDescription);
      timeEstimateController.addListener(syncTimeEstimate);
      return () {
        titleController.removeListener(syncTitle);
        descriptionController.removeListener(syncDescription);
        timeEstimateController.removeListener(syncTimeEstimate);
      };
    }, [titleController, descriptionController, timeEstimateController, store]);

    void openReminderPicker() {
      showTrackedModalBottomSheet(
        context: context,
        modalName: 'reminder_picker_modal_sheet',
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (modalContext) => ReminderPickerModal(
          initialReminder: store.reminder,
          onReminderSelected: (reminder) => store.setReminder(reminder),
        ),
      );
    }

    String getReminderDisplayText() {
      if (store.reminder == null) return context.l10n.none;
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final tomorrow = today.add(const Duration(days: 1));
      final reminderDay = DateTime(
        store.reminder!.year,
        store.reminder!.month,
        store.reminder!.day,
      );
      String dateStr;
      if (reminderDay == today) {
        dateStr = context.l10n.today;
      } else if (reminderDay == tomorrow) {
        dateStr = context.l10n.tomorrow;
      } else {
        dateStr = DateFormat('MMM d, yyyy').format(store.reminder!);
      }
      final timeStr = DateFormat('h:mm a').format(store.reminder!);
      return '$dateStr at $timeStr';
    }

    Future<void> createTask() async {
      final result = await store.submit(
        prefillDate: initialDate,
        prefillHour: initialHour,
      );
      if (!context.mounted) return;
      if (!result.success) {
        if (result.isEstimateTooSmall) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.l10n.minimumEstimationRequired),
              backgroundColor: AppColors.priorityHigh,
            ),
          );
        }
        return;
      }
      appNavigator.pop();
    }

    final authStore = getIt<AuthStore>();

    return Observer(
      builder: (_) {
        if (!authStore.isAuthenticated) {
          return Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: Column(
                children: [
                  ScreenHeader(
                    title: context.l10n.newTask,
                    onClose: () => appNavigator.pop(),
                  ),
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(
                          Responsive.spacing(context, 24),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              context.l10n.loginToCreateTask,
                              style: context.appTheme.title3,
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: Responsive.spacing(context, 16)),
                            Text(
                              context.l10n.whatYouGetAfterLogin,
                              style: context.appTheme.body3.copyWith(
                                color: AppColors.textSecondary,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: Responsive.spacing(context, 24)),
                            FilledButton(
                              onPressed: () {
                                showTrackedModalBottomSheet(
                                  context: context,
                                  modalName: 'login_modal_sheet',
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  builder: (ctx) => const LoginModal(),
                                ).then((_) {
                                  if (context.mounted &&
                                      authStore.isAuthenticated) {
                                    // Rebuild will show form
                                  }
                                });
                              },
                              child: Text(context.l10n.login),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Column(
              children: [
                ScreenHeader(
                  title: context.l10n.newTask,
                  onClose: () => appNavigator.pop(),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(Responsive.spacing(context, 24)),
                    child: _AddTaskForm(
                      titleController: titleController,
                      descriptionController: descriptionController,
                      timeEstimateController: timeEstimateController,
                      getReminderDisplayText: getReminderDisplayText,
                      openReminderPicker: openReminderPicker,
                    ),
                  ),
                ),
                _AddTaskFooter(store: store, onSubmit: createTask),
              ],
            ),
          ),
        );
      },
    );
  }
}

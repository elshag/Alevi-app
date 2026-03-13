import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/entities/task_status.dart';
import '../../../domain/stores/task_store.dart';
import '../../../core/injection/injection.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';
import 'task_estimate_modal.dart';

class UnfinishedTasksModal extends StatelessWidget {
  final List<Task> tasks;
  final VoidCallback onDismiss;
  final TaskStore taskStore = getIt<TaskStore>();

  UnfinishedTasksModal({
    super.key,
    required this.tasks,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      padding: EdgeInsets.all(Responsive.spacing(context, 24)),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(Responsive.borderRadius(context, 24)),
          topRight: Radius.circular(Responsive.borderRadius(context, 24)),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: Responsive.spacing(context, 40),
            height: 4,
            margin: EdgeInsets.only(bottom: Responsive.spacing(context, 24)),
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Text(
            context.l10n.unfinishedTasks,
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 24),
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: Responsive.spacing(context, 8)),
          Text(
            context.l10n.unfinishedTasksFromPreviousDays,
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 16),
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: Responsive.spacing(context, 24)),
          Flexible(
            child: Observer(
              builder: (_) {
                final unfinishedTasks = taskStore.unfinishedPreviousDayTasks;
                if (unfinishedTasks.isEmpty) {
                  return const SizedBox.shrink();
                }

                return ListView.separated(
                  shrinkWrap: true,
                  itemCount: unfinishedTasks.length,
                  separatorBuilder: (_, __) =>
                      SizedBox(height: Responsive.spacing(context, 12)),
                  itemBuilder: (context, index) {
                    final task = unfinishedTasks[index];
                    return _UnfinishedTaskCard(
                      task: task,
                      onRestart: () => _handleRestart(context, task),
                      onAddToTodaysPlan: () =>
                          _showPlannedBlockPicker(context, task),
                      onComplete: () => taskStore.completeTask(task.id),
                    );
                  },
                );
              },
            ),
          ),
          SizedBox(height: Responsive.spacing(context, 24)),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onDismiss,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: EdgeInsets.symmetric(
                  vertical: Responsive.spacing(context, 16),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    Responsive.borderRadius(context, 12),
                  ),
                ),
              ),
              child: Text(
                context.l10n.done,
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 16),
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleRestart(BuildContext context, Task task) async {
    final hasValidEstimate =
        task.estimate != null &&
        task.estimate! >= TaskEstimateModal.minEstimateMinutes;
    if (hasValidEstimate) {
      await taskStore.startTask(task.id);
      return;
    }
    if (!context.mounted) return;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (modalContext) => TaskEstimateModal(
        onEstimateSelected: (estimate) async {
          await taskStore.updateTaskEstimate(task.id, estimate);
          await taskStore.startTask(task.id);
        },
      ),
    );
  }

  void _showPlannedBlockPicker(BuildContext context, Task task) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => Container(
        padding: EdgeInsets.all(Responsive.spacing(context, 24)),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(Responsive.borderRadius(context, 24)),
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                context.l10n.addToTodaysPlan,
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 18),
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: Responsive.spacing(context, 16)),
              _BlockOption(
                label: context.l10n.morning,
                icon: CustomIcons.sun,
                color: AppColors.morningColor,
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  taskStore.planTaskForToday(task.id, PlannedBlock.morning);
                },
              ),
              SizedBox(height: Responsive.spacing(context, 8)),
              _BlockOption(
                label: context.l10n.afternoon,
                icon: CustomIcons.sunset,
                color: AppColors.afternoonColor,
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  taskStore.planTaskForToday(task.id, PlannedBlock.afternoon);
                },
              ),
              SizedBox(height: Responsive.spacing(context, 8)),
              _BlockOption(
                label: context.l10n.evening,
                icon: CustomIcons.moon,
                color: AppColors.eveningColor,
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  taskStore.planTaskForToday(task.id, PlannedBlock.evening);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UnfinishedTaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onRestart;
  final VoidCallback onAddToTodaysPlan;
  final VoidCallback onComplete;

  const _UnfinishedTaskCard({
    required this.task,
    required this.onRestart,
    required this.onAddToTodaysPlan,
    required this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 16)),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 16),
        ),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            task.title,
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 16),
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          if (task.description != null && task.description!.isNotEmpty) ...[
            SizedBox(height: Responsive.spacing(context, 4)),
            Text(
              task.description!,
              style: TextStyle(
                fontSize: Responsive.fontSize(context, 14),
                color: AppColors.textSecondary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          SizedBox(height: Responsive.spacing(context, 12)),
          Wrap(
            spacing: Responsive.spacing(context, 8),
            runSpacing: Responsive.spacing(context, 8),
            children: [
              _ActionChip(
                label: context.l10n.restart,
                icon: Icons.play_arrow,
                onTap: onRestart,
              ),
              _ActionChip(
                label: context.l10n.addToTodaysPlan,
                icon: CustomIcons.calendar,
                onTap: onAddToTodaysPlan,
              ),
              _ActionChip(
                label: context.l10n.markComplete,
                icon: CustomIcons.checkCircle,
                onTap: onComplete,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionChip({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.spacing(context, 12),
          vertical: Responsive.spacing(context, 8),
        ),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 10),
          ),
          border: Border.all(color: AppColors.primary.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: Responsive.iconSize(context, 16),
              color: AppColors.primary,
            ),
            SizedBox(width: Responsive.spacing(context, 6)),
            Text(
              label,
              style: TextStyle(
                fontSize: Responsive.fontSize(context, 13),
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BlockOption extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _BlockOption({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(Responsive.spacing(context, 16)),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 12),
          ),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: Responsive.iconSize(context, 24)),
            SizedBox(width: Responsive.spacing(context, 12)),
            Text(
              label,
              style: TextStyle(
                fontSize: Responsive.fontSize(context, 16),
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

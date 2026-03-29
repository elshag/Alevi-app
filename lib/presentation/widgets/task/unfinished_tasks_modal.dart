import 'dart:math' as math;

import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import '../../../core/injection/injection.dart';
import '../../../core/utils/localization_extension.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/tracked_bottom_sheet.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/stores/task_store.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';
import 'task_estimate_modal.dart';

class UnfinishedTasksModal extends HookWidget {
  final List<Task> tasks;
  final VoidCallback onDismiss;

  const UnfinishedTasksModal({
    super.key,
    required this.tasks,
    required this.onDismiss,
  });

  static const Duration _entranceDuration = Duration(milliseconds: 720);

  @override
  Widget build(BuildContext context) {
    final taskStore = useMemoized(() => getIt<TaskStore>());
    final entrance = useAnimationController(duration: _entranceDuration);
    useEffect(() {
      entrance.forward();
      return null;
    }, [entrance]);

    Animation<double> interval(double start, double end) {
      return CurvedAnimation(
        parent: entrance,
        curve: Interval(start, end, curve: Curves.easeOutCubic),
      );
    }

    Widget fadeSlide({
      required Animation<double> animation,
      required Widget child,
      Offset slideBegin = const Offset(0, 0.1),
    }) {
      return FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: slideBegin,
            end: Offset.zero,
          ).animate(animation),
          child: child,
        ),
      );
    }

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
          fadeSlide(
            animation: interval(0.0, 0.22),
            slideBegin: const Offset(0, -0.15),
            child: Container(
              width: 20,
              height: 1,
              margin: EdgeInsets.only(bottom: Responsive.spacing(context, 16)),
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          fadeSlide(
            animation: interval(0.06, 0.34),
            child: Text(
              context.l10n.unfinishedTasks,
              style: context.appTheme.title2.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ),
          SizedBox(height: Responsive.spacing(context, 8)),
          fadeSlide(
            animation: interval(0.1, 0.38),
            child: Text(
              context.l10n.unfinishedTasksFromPreviousDays,
              style: context.appTheme.body3.copyWith(
                color: AppColors.textSecondary,
              ),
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

                final n = unfinishedTasks.length;
                return ListView.separated(
                  shrinkWrap: true,
                  itemCount: unfinishedTasks.length,
                  separatorBuilder: (_, __) =>
                      SizedBox(height: Responsive.spacing(context, 12)),
                  itemBuilder: (context, index) {
                    final slot = n <= 1 ? 0.0 : index / (n - 1);
                    final start = 0.16 + slot * 0.38;
                    final end = math.min(start + 0.4, 1.0);
                    final anim = CurvedAnimation(
                      parent: entrance,
                      curve: Interval(start, end, curve: Curves.easeOutCubic),
                    );
                    final task = unfinishedTasks[index];
                    return fadeSlide(
                      animation: anim,
                      slideBegin: const Offset(0, 0.12),
                      child: _UnfinishedTaskCard(
                        task: task,
                        onAddToTodaysPlan: () =>
                            _handleAddToTodaysPlan(context, taskStore, task),
                        onComplete: () => taskStore.completeTask(task.id),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          SizedBox(height: Responsive.spacing(context, 24)),
          fadeSlide(
            animation: interval(0.52, 0.92),
            child: SizedBox(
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
                  style: context.appTheme.body3.copyWith(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _handleAddToTodaysPlan(
  BuildContext context,
  TaskStore taskStore,
  Task task,
) async {
  final hasValidEstimate =
      task.estimate != null &&
      task.estimate! >= TaskEstimateModal.minEstimateMinutes;
  if (hasValidEstimate) {
    await taskStore.planTaskForTodayUsingCurrentTimeBlock(task.id);
    return;
  }
  if (!context.mounted) return;
  showTrackedModalBottomSheet(
    context: context,
    modalName: 'task_estimate_modal_sheet_todays_plan',
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (modalContext) => TaskEstimateModal(
      onEstimateSelected: (estimate) async {
        await taskStore.updateTaskEstimate(task.id, estimate);
        await taskStore.planTaskForTodayUsingCurrentTimeBlock(task.id);
      },
    ),
  );
}

class _UnfinishedTaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onAddToTodaysPlan;
  final VoidCallback onComplete;

  const _UnfinishedTaskCard({
    required this.task,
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
            style: context.appTheme.body3.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          if (task.description != null && task.description!.isNotEmpty) ...[
            SizedBox(height: Responsive.spacing(context, 4)),
            Text(
              task.description!,
              style: context.appTheme.body3.copyWith(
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
    final radius = BorderRadius.circular(Responsive.borderRadius(context, 10));
    return Material(
      color: AppColors.primary.withValues(alpha: 0.1),
      borderRadius: radius,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        splashColor: AppColors.primary.withValues(alpha: 0.2),
        highlightColor: AppColors.primary.withValues(alpha: 0.08),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.spacing(context, 12),
            vertical: Responsive.spacing(context, 8),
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
                style: context.appTheme.body3.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

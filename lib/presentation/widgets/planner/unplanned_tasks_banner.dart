import 'package:flutter/material.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/entities/task_status.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';
import '../../../core/injection/injection.dart';
import '../../../core/services/navigation_service.dart';
import '../../../core/constants/app_routes.dart';
import '../../../domain/stores/subscription_store.dart';
import '../../../domain/stores/task_store.dart';
import '../../../core/services/ai_planning_service.dart';

class UnplannedTasksBanner extends StatelessWidget {
  final List<Task> unplannedTasks;
  final TaskStore taskStore;
  final AiPlanningService aiPlanningService;
  final SubscriptionStore subscriptionStore;
  final VoidCallback? onPlanningComplete;

  const UnplannedTasksBanner({
    super.key,
    required this.unplannedTasks,
    required this.taskStore,
    required this.aiPlanningService,
    required this.subscriptionStore,
    this.onPlanningComplete,
  });

  @override
  Widget build(BuildContext context) {
    if (unplannedTasks.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 20)),
      margin: EdgeInsets.only(bottom: Responsive.spacing(context, 24)),
      decoration: BoxDecoration(
        color: AppColors.lightBlue,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 20),
        ),
        border: Border.all(color: AppColors.primary.withOpacity(0.2), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                CustomIcons.sparkles,
                color: AppColors.primary,
                size: Responsive.iconSize(context, 20),
              ),
              SizedBox(width: Responsive.spacing(context, 8)),
              Expanded(
                child: Text(
                  context.l10n.youHaveUnplannedTasks(
                    unplannedTasks.length,
                    unplannedTasks.length == 1 ? '' : 's',
                  ),
                  style: context.responsiveTextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.spacing(context, 8)),
          Text(
            context.l10n.aleviCanHelpPlan,
            style: context.responsiveTextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
          SizedBox(height: Responsive.spacing(context, 16)),
          Row(
            children: [
              Expanded(
                child: _PlanningButton(
                  icon: CustomIcons.sparkles,
                  label: context.l10n.aiPlanMyDay,
                  onTap: () => _handleAiPlanning(context),
                  isPrimary: true,
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 12)),
              Expanded(
                child: _PlanningButton(
                  icon: CustomIcons.edit,
                  label: context.l10n.planManually,
                  onTap: () => _handleManualPlanning(context),
                  isPrimary: false,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _handleAiPlanning(BuildContext context) async {
    final navigationService = getIt<NavigationService>();
    
    if (!subscriptionStore.isSubscribed) {
      // Show paywall
      navigationService.push(AppRoutes.paywall);
      return;
    }

    // Show loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    try {
      final plannedTasks = await aiPlanningService.planTasksAi(unplannedTasks);
      
      // Update tasks in Firebase
      for (final entry in plannedTasks.entries) {
        final taskId = entry.key;
        final updates = entry.value;
        await taskStore.planTask(
          taskId,
          updates['plannedBlock'] as PlannedBlock,
          estimate: updates['estimate'] as int?,
        );
      }

      if (context.mounted) {
        Navigator.of(context).pop(); // Close loading
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.plannedTasksSuccessfully(plannedTasks.length)),
            backgroundColor: AppColors.primary,
          ),
        );
        onPlanningComplete?.call();
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.of(context).pop(); // Close loading
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.failedToPlanTasks(e.toString())),
            backgroundColor: AppColors.priorityHigh,
          ),
        );
      }
    }
  }

  void _handleManualPlanning(BuildContext context) {
    // Navigate to manual planning view or show bottom sheet
    // For now, we'll show a simple message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l10n.dragTasksToTimeBlocks),
      ),
    );
  }
}

class _PlanningButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isPrimary;

  const _PlanningButton({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.isPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.spacing(context, 16),
          vertical: Responsive.spacing(context, 12),
        ),
        decoration: BoxDecoration(
          color: isPrimary ? AppColors.primary : AppColors.background,
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 12),
          ),
          border: isPrimary
              ? null
              : Border.all(color: AppColors.border, width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isPrimary ? Colors.white : AppColors.textPrimary,
              size: Responsive.iconSize(context, 18),
            ),
            SizedBox(width: Responsive.spacing(context, 8)),
            Flexible(
              child: Text(
                label,
                style: context.responsiveTextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isPrimary ? Colors.white : AppColors.textPrimary,
                ),
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                maxLines: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


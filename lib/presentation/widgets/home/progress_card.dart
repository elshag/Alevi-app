import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../domain/stores/task_store.dart';
import '../../../core/injection/injection.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../common/app_card.dart';

class ProgressCard extends StatelessWidget {
  const ProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    final taskStore = getIt<TaskStore>();
    final isTablet = Responsive.isTablet(context);
    return Observer(
      builder: (_) => AppCard(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.todaysProgress,
                    style: context.responsiveTextStyle(
                      fontSize: isTablet ? 18 : 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: Responsive.spacing(context, 8)),
                  Text(
                    context.l10n.tasksCompleted(
                      taskStore.todayCompletedCount,
                      taskStore.todayTasksForProgress.length,
                    ),
                    style: context.responsiveTextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: Responsive.spacing(context, 16)),
                  _ProgressBar(progress: taskStore.progress),
                ],
              ),
            ),
            SizedBox(width: Responsive.spacing(context, 16)),
            _ProgressCircle(progress: taskStore.progress, isTablet: isTablet),
          ],
        ),
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final double progress;

  const _ProgressBar({required this.progress});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Responsive.spacing(context, 8),
      decoration: BoxDecoration(
        color: AppColors.border,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 4),
        ),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: progress / 100,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(
              Responsive.borderRadius(context, 4),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProgressCircle extends StatelessWidget {
  final double progress;
  final bool isTablet;

  const _ProgressCircle({required this.progress, required this.isTablet});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Responsive.iconSize(context, 80),
      height: Responsive.iconSize(context, 80),
      decoration: BoxDecoration(
        color: AppColors.lightBlue,
        borderRadius: BorderRadius.circular(Responsive.iconSize(context, 40)),
      ),
      child: Center(
        child: Text(
          "${progress.round()}%",
          style: context.responsiveTextStyle(
            fontSize: isTablet ? 28 : 24,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}

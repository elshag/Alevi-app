import 'package:alevi/core/injection/injection.dart';
import 'package:alevi/core/utils/localization_extension.dart';
import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:intl/intl.dart';
import '../../../domain/stores/planner_store.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class DateRangeHeader extends StatelessWidget {
  final DateTime selectedDate;
  final DateTime weekStart;
  final VoidCallback? onAiPlanMyDay;

  DateRangeHeader({
    super.key,
    required this.selectedDate,
    required this.weekStart,
    this.onAiPlanMyDay,
  });

  final PlannerStore plannerStore = getIt<PlannerStore>();
  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  CustomIcons.calendar,
                  size: Responsive.iconSize(context, 24),
                  color: AppColors.textPrimary,
                ),
                SizedBox(width: Responsive.spacing(context, 12)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      DateFormat('MMMM yyyy').format(selectedDate),
                      style: context.appTheme.title2.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      'Week of ${DateFormat('MMM d').format(weekStart)}',
                      style: context.appTheme.body3.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (plannerStore.hasRange) ...[
              _ClearRangeButton(onTap: () => plannerStore.clearRange()),
            ] else ...[
              _AiActionButton(
                label: onAiPlanMyDay != null
                    ? context.l10n.aiPlanMyDay
                    : context.l10n.optimize,
                onTap: onAiPlanMyDay,
              ),
            ],
          ],
        );
      },
    );
  }
}

class _ClearRangeButton extends StatelessWidget {
  const _ClearRangeButton({required this.onTap});

  final VoidCallback onTap;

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
          color: AppColors.border,
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 16),
          ),
        ),
        child: Text(
          'Clear',
          style: context.appTheme.body3.copyWith(color: AppColors.textPrimary),
        ),
      ),
    );
  }
}

class _AiActionButton extends StatelessWidget {
  const _AiActionButton({required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final child = Container(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.spacing(context, 16),
        vertical: Responsive.spacing(context, 12),
      ),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 16),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.3),
            offset: const Offset(0, 4),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            CustomIcons.sparkles,
            color: Colors.white,
            size: Responsive.iconSize(context, 18),
          ),
          SizedBox(width: Responsive.spacing(context, 8)),
          Text(
            label,
            style: context.appTheme.body3.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: child);
    }
    return child;
  }
}

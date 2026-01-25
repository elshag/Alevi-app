import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../domain/entities/draft_plan.dart';
import '../../../domain/entities/task_status.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class MultiDayPlanPreviewModal extends StatelessWidget {
  final MultiDayDraftPlan multiDayPlan;
  final VoidCallback onApply;
  final VoidCallback onEdit;
  final VoidCallback onTryAnother;

  const MultiDayPlanPreviewModal({
    super.key,
    required this.multiDayPlan,
    required this.onApply,
    required this.onEdit,
    required this.onTryAnother,
  });

  @override
  Widget build(BuildContext context) {
    final dates = multiDayPlan.dates;
    
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Responsive.borderRadius(context, 24)),
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: EdgeInsets.only(top: Responsive.spacing(context, 12)),
              width: Responsive.spacing(context, 40),
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(Responsive.spacing(context, 24)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Container(
                        width: Responsive.iconSize(context, 40),
                        height: Responsive.iconSize(context, 40),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(
                            Responsive.iconSize(context, 20),
                          ),
                        ),
                        child: Icon(
                          CustomIcons.sparkles,
                          color: AppColors.primary,
                          size: Responsive.iconSize(context, 20),
                        ),
                      ),
                      SizedBox(width: Responsive.spacing(context, 12)),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.previewPlan,
                              style: context.responsiveTextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            SizedBox(height: Responsive.spacing(context, 4)),
                            Text(
                              context.l10n.tasksAcrossDays(
                                multiDayPlan.totalPlannedTasks,
                                dates.length,
                                dates.length > 1 ? 's' : '',
                              ),
                              style: context.responsiveTextStyle(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (multiDayPlan.explanations.isNotEmpty) ...[
                    SizedBox(height: Responsive.spacing(context, 16)),
                    ...multiDayPlan.explanations.map((explanation) => Padding(
                          padding: EdgeInsets.only(
                            bottom: Responsive.spacing(context, 8),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.info_outline,
                                size: Responsive.iconSize(context, 16),
                                color: AppColors.textSecondary,
                              ),
                              SizedBox(width: Responsive.spacing(context, 8)),
                              Expanded(
                                child: Text(
                                  explanation,
                                  style: context.responsiveTextStyle(
                                    fontSize: 14,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )),
                  ],
                  SizedBox(height: Responsive.spacing(context, 24)),
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(context).size.height * 0.5,
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: dates.length,
                      itemBuilder: (context, index) {
                        final date = dates[index];
                        final plan = multiDayPlan.plansByDate[date]!;
                        return _buildDayPreview(context, date, plan);
                      },
                    ),
                  ),
                  if (multiDayPlan.unplannedTasks.isNotEmpty) ...[
                    SizedBox(height: Responsive.spacing(context, 16)),
                    Container(
                      padding: EdgeInsets.all(Responsive.spacing(context, 16)),
                      decoration: BoxDecoration(
                        color: AppColors.border.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(
                          Responsive.borderRadius(context, 12),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${context.l10n.unplanned} (${multiDayPlan.unplannedTasks.length})',
                            style: context.responsiveTextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          SizedBox(height: Responsive.spacing(context, 8)),
                          ...multiDayPlan.unplannedTasks.map((task) => Padding(
                                padding: EdgeInsets.only(
                                  bottom: Responsive.spacing(context, 4),
                                ),
                                child: Text(
                                  '• ${task.title}',
                                  style: context.responsiveTextStyle(
                                    fontSize: 13,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              )),
                        ],
                      ),
                    ),
                  ],
                  SizedBox(height: Responsive.spacing(context, 24)),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: onEdit,
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                              vertical: Responsive.spacing(context, 16),
                            ),
                            side: BorderSide(color: AppColors.border),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                Responsive.borderRadius(context, 12),
                              ),
                            ),
                          ),
                          child: Text(
                            context.l10n.editManually,
                            style: context.responsiveTextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: Responsive.spacing(context, 12)),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: onTryAnother,
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                              vertical: Responsive.spacing(context, 16),
                            ),
                            side: BorderSide(color: AppColors.border),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                Responsive.borderRadius(context, 12),
                              ),
                            ),
                          ),
                          child: Text(
                            context.l10n.tryAnother,
                            style: context.responsiveTextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: Responsive.spacing(context, 12)),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onApply,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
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
                        context.l10n.applyPlan,
                        style: context.responsiveTextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDayPreview(BuildContext context, DateTime date, DraftPlan plan) {
    final dateStr = DateFormat('MMM d, yyyy').format(date);
    final morningTasks = plan.tasksByBlock[PlannedBlock.morning] ?? [];
    final afternoonTasks = plan.tasksByBlock[PlannedBlock.afternoon] ?? [];
    final eveningTasks = plan.tasksByBlock[PlannedBlock.evening] ?? [];
    final totalTasks = morningTasks.length + afternoonTasks.length + eveningTasks.length;
    
    int totalMinutes = 0;
    for (final task in morningTasks) {
      totalMinutes += task.task.estimate ?? 60;
    }
    for (final task in afternoonTasks) {
      totalMinutes += task.task.estimate ?? 60;
    }
    for (final task in eveningTasks) {
      totalMinutes += task.task.estimate ?? 60;
    }

    return Container(
      margin: EdgeInsets.only(bottom: Responsive.spacing(context, 16)),
      padding: EdgeInsets.all(Responsive.spacing(context, 16)),
      decoration: BoxDecoration(
        color: AppColors.border.withOpacity(0.1),
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 12),
        ),
        border: Border.all(
          color: AppColors.border,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                dateStr,
                style: context.responsiveTextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                '$totalTasks tasks • ${_formatMinutes(totalMinutes)}',
                style: context.responsiveTextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.spacing(context, 12)),
          if (morningTasks.isNotEmpty)
            _buildPeriodSection(context, context.l10n.morning, morningTasks, AppColors.morningColor),
          if (afternoonTasks.isNotEmpty) ...[
            SizedBox(height: Responsive.spacing(context, 8)),
            _buildPeriodSection(context, context.l10n.afternoon, afternoonTasks, AppColors.afternoonColor),
          ],
          if (eveningTasks.isNotEmpty) ...[
            SizedBox(height: Responsive.spacing(context, 8)),
            _buildPeriodSection(context, context.l10n.evening, eveningTasks, AppColors.eveningColor),
          ],
        ],
      ),
    );
  }

  Widget _buildPeriodSection(
    BuildContext context,
    String title,
    List<PlannedTaskItem> tasks,
    Color color,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: Responsive.spacing(context, 4),
          height: Responsive.spacing(context, 40),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        SizedBox(width: Responsive.spacing(context, 8)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: context.responsiveTextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
              SizedBox(height: Responsive.spacing(context, 4)),
              ...tasks.map((item) => Padding(
                    padding: EdgeInsets.only(
                      bottom: Responsive.spacing(context, 4),
                    ),
                    child: Text(
                      '• ${item.task.title}',
                      style: context.responsiveTextStyle(
                        fontSize: 12,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  )),
            ],
          ),
        ),
      ],
    );
  }

  String _formatMinutes(int minutes) {
    if (minutes < 60) {
      return '$minutes min';
    }
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    if (mins == 0) {
      return '$hours ${hours == 1 ? 'hr' : 'hrs'}';
    }
    return '$hours ${hours == 1 ? 'hr' : 'hrs'} $mins min';
  }
}

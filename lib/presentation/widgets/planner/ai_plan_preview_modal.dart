import 'package:flutter/material.dart';
import '../../../domain/entities/draft_plan.dart';
import '../../../domain/entities/task_status.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class AiPlanPreviewModal extends StatelessWidget {
  final DraftPlan draftPlan;
  final VoidCallback onApply;
  final VoidCallback onEdit;
  final VoidCallback onTryAnother;

  const AiPlanPreviewModal({
    super.key,
    required this.draftPlan,
    required this.onApply,
    required this.onEdit,
    required this.onTryAnother,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final maxHeight = screenHeight * 0.7;

    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight),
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
                color: AppColors.textSecondary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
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
                              'Here\'s your plan',
                              style: context.responsiveTextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            SizedBox(height: Responsive.spacing(context, 4)),
                            Text(
                              '${draftPlan.totalPlannedTasks} tasks planned',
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
                  if (draftPlan.explanations.isNotEmpty) ...[
                    SizedBox(height: Responsive.spacing(context, 16)),
                    ...draftPlan.explanations.map((explanation) => Padding(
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
                  _buildSection(
                    context,
                    context.l10n.morning,
                    draftPlan.tasksByBlock[PlannedBlock.morning] ?? [],
                    AppColors.morningColor,
                  ),
                  SizedBox(height: Responsive.spacing(context, 16)),
                  _buildSection(
                    context,
                    context.l10n.afternoon,
                    draftPlan.tasksByBlock[PlannedBlock.afternoon] ?? [],
                    AppColors.afternoonColor,
                  ),
                  SizedBox(height: Responsive.spacing(context, 16)),
                  _buildSection(
                    context,
                    context.l10n.evening,
                    draftPlan.tasksByBlock[PlannedBlock.evening] ?? [],
                    AppColors.eveningColor,
                  ),
                  if (draftPlan.unplannedTasks.isNotEmpty) ...[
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
                            '${context.l10n.notPlanned} (${draftPlan.unplannedTasks.length})',
                            style: context.responsiveTextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          SizedBox(height: Responsive.spacing(context, 8)),
                          ...draftPlan.unplannedTasks.map((task) => Padding(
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
                ]),
              ),
            ),
            Container(
              padding: EdgeInsets.all(Responsive.spacing(context, 24)),
              decoration: BoxDecoration(
                color: AppColors.background,
                border: Border(
                  top: BorderSide(
                    color: AppColors.border,
                    width: 1,
                  ),
                ),
              ),
              child: Column(
                children: [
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

  Widget _buildSection(
    BuildContext context,
    String title,
    List<PlannedTaskItem> tasks,
    Color color,
  ) {
    if (tasks.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 16)),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 12),
        ),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: context.responsiveTextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          SizedBox(height: Responsive.spacing(context, 12)),
          ...tasks.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            return Padding(
              padding: EdgeInsets.only(
                bottom: Responsive.spacing(context, 8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: Responsive.spacing(context, 24),
                    height: Responsive.spacing(context, 24),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(
                        Responsive.borderRadius(context, 6),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: context.responsiveTextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: color,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: Responsive.spacing(context, 12)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.task.title,
                          style: context.responsiveTextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        if (item.task.estimate != null)
                          Text(
                            '${item.task.estimate} min',
                            style: context.responsiveTextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}


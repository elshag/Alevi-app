import 'package:flutter/material.dart';
import '../../../domain/entities/task.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class UnplannedTasksBanner extends StatelessWidget {
  final List<Task> unplannedTasks;

  const UnplannedTasksBanner({
    super.key,
    required this.unplannedTasks,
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
        ],
      ),
    );
  }
}


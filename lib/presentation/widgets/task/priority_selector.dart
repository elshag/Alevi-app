import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class PrioritySelector extends StatelessWidget {
  final String selectedPriority;
  final ValueChanged<String> onPriorityChanged;

  const PrioritySelector({
    super.key,
    required this.selectedPriority,
    required this.onPriorityChanged,
  });

  @override
  Widget build(BuildContext context) {
    final priorities = [
      {
        "value": "low",
        "label": context.l10n.priorityLow,
        "color": AppColors.priorityLow,
      },
      {
        "value": "medium",
        "label": context.l10n.priorityMedium,
        "color": AppColors.priorityMedium,
      },
      {
        "value": "high",
        "label": context.l10n.priorityHigh,
        "color": AppColors.priorityHigh,
      },
    ];

    return Row(
      children: priorities.map((p) {
        final isSelected = selectedPriority == p["value"];
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: p == priorities.last ? 0 : Responsive.spacing(context, 12),
            ),
            child: GestureDetector(
              onTap: () => onPriorityChanged(p["value"] as String),
              child: Container(
                padding: EdgeInsets.all(Responsive.spacing(context, 16)),
                decoration: BoxDecoration(
                  color: isSelected
                      ? p["color"] as Color
                      : AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(
                    Responsive.borderRadius(context, 16),
                  ),
                  border: Border.all(
                    color: isSelected ? p["color"] as Color : AppColors.border,
                    width: 2,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      CustomIcons.flag,
                      color: isSelected
                          ? Colors.white
                          : AppColors.textSecondary,
                      size: Responsive.iconSize(context, 20),
                    ),
                    SizedBox(height: Responsive.spacing(context, 8)),
                    Text(
                      p["label"] as String,
                      style: context.appTheme.body3.copyWith(
                        color: isSelected
                            ? Colors.white
                            : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

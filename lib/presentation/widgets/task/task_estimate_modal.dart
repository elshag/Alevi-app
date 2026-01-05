import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../common/app_text_field.dart';
import '../common/submit_button.dart';

class TaskEstimateModal extends HookWidget {
  final Function(int) onEstimateSelected;

  const TaskEstimateModal({
    super.key,
    required this.onEstimateSelected,
  });

  static const int minEstimateMinutes = 10;

  @override
  Widget build(BuildContext context) {
    final customEstimateController = useTextEditingController();
    final selectedEstimate = useState<int?>(null);
    final isCustom = useState<bool>(false);

    void handleQuickSelect(int minutes) {
      selectedEstimate.value = minutes;
      isCustom.value = false;
      customEstimateController.clear();
    }

    void handleCustomToggle() {
      isCustom.value = !isCustom.value;
      if (!isCustom.value) {
        selectedEstimate.value = null;
        customEstimateController.clear();
      }
    }

    void handleSubmit() {
      int? estimate;
      
      if (isCustom.value) {
        final customValue = int.tryParse(customEstimateController.text.trim());
        if (customValue == null || customValue < minEstimateMinutes) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.l10n.minimumEstimationRequired),
              backgroundColor: AppColors.priorityHigh,
            ),
          );
          return;
        }
        estimate = customValue;
      } else {
        estimate = selectedEstimate.value;
      }

      if (estimate != null && estimate >= minEstimateMinutes) {
        onEstimateSelected(estimate);
        Navigator.of(context).pop();
      }
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Responsive.borderRadius(context, 24)),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(Responsive.spacing(context, 24)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      context.l10n.estimateRequired,
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 20),
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    color: AppColors.textSecondary,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              SizedBox(height: Responsive.spacing(context, 8)),
              Text(
                context.l10n.estimateRequiredMessage,
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 14),
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: Responsive.spacing(context, 24)),
              Text(
                context.l10n.selectEstimate,
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 16),
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: Responsive.spacing(context, 16)),
              Row(
                children: [
                  Expanded(
                    child: _QuickEstimateOption(
                      minutes: 30,
                      label: '30 ${context.l10n.minutes}',
                      isSelected: !isCustom.value && selectedEstimate.value == 30,
                      onTap: () => handleQuickSelect(30),
                    ),
                  ),
                  SizedBox(width: Responsive.spacing(context, 12)),
                  Expanded(
                    child: _QuickEstimateOption(
                      minutes: 90,
                      label: '1.5 ${context.l10n.hours}',
                      isSelected: !isCustom.value && selectedEstimate.value == 90,
                      onTap: () => handleQuickSelect(90),
                    ),
                  ),
                  SizedBox(width: Responsive.spacing(context, 12)),
                  Expanded(
                    child: _QuickEstimateOption(
                      minutes: 180,
                      label: '3 ${context.l10n.hours}',
                      isSelected: !isCustom.value && selectedEstimate.value == 180,
                      onTap: () => handleQuickSelect(180),
                    ),
                  ),
                ],
              ),
              SizedBox(height: Responsive.spacing(context, 16)),
              InkWell(
                onTap: handleCustomToggle,
                borderRadius: BorderRadius.circular(
                  Responsive.borderRadius(context, 12),
                ),
                child: Container(
                  padding: EdgeInsets.all(Responsive.spacing(context, 16)),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isCustom.value
                          ? AppColors.primary
                          : AppColors.border,
                      width: isCustom.value ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(
                      Responsive.borderRadius(context, 12),
                    ),
                    color: isCustom.value
                        ? AppColors.primary.withOpacity(0.05)
                        : Colors.transparent,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isCustom.value ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                        color: isCustom.value
                            ? AppColors.primary
                            : AppColors.textSecondary,
                        size: Responsive.iconSize(context, 20),
                      ),
                      SizedBox(width: Responsive.spacing(context, 12)),
                      Text(
                        context.l10n.customEstimate,
                        style: TextStyle(
                          fontSize: Responsive.fontSize(context, 15),
                          fontWeight: FontWeight.w600,
                          color: isCustom.value
                              ? AppColors.primary
                              : AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (isCustom.value) ...[
                SizedBox(height: Responsive.spacing(context, 16)),
                AppTextField(
                  controller: customEstimateController,
                  hintText: '${context.l10n.minimumEstimationRequired} (${context.l10n.minutes})',
                  keyboardType: TextInputType.number,
                ),
              ],
              SizedBox(height: Responsive.spacing(context, 24)),
              SubmitButton(
                text: context.l10n.setEstimate,
                onPressed: handleSubmit,
                enabled: (isCustom.value && customEstimateController.text.trim().isNotEmpty) ||
                    (!isCustom.value && selectedEstimate.value != null),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickEstimateOption extends StatelessWidget {
  final int minutes;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _QuickEstimateOption({
    required this.minutes,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(
        Responsive.borderRadius(context, 12),
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: Responsive.spacing(context, 16),
          horizontal: Responsive.spacing(context, 12),
        ),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 12),
          ),
          color: isSelected
              ? AppColors.primary.withOpacity(0.05)
              : Colors.transparent,
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 14),
              fontWeight: FontWeight.w600,
              color: isSelected
                  ? AppColors.primary
                  : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../domain/stores/focus_store.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';

class DurationSelector extends StatelessWidget {
  const DurationSelector({super.key, required this.focusStore});

  final FocusStore focusStore;

  static const List<int> focusDurationOptions = [15, 25, 45, 60];
  static const List<int> breakDurationOptions = [5, 10, 15];

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        if (focusStore.isRunning) return const SizedBox.shrink();
        return Padding(
          padding: EdgeInsets.only(
            left: Responsive.spacing(context, 24),
            right: Responsive.spacing(context, 24),
            bottom: Responsive.spacing(context, 16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.selectDuration,
                style: context.responsiveTextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: Responsive.spacing(context, 8)),
              Row(
                children: [
                  Expanded(
                    child: _DurationChips(
                      label: context.l10n.focus,
                      options: focusDurationOptions,
                      selectedMinutes: focusStore.focusDurationMinutes,
                      onSelect: (m) => focusStore.setFocusDurationMinutes(m),
                    ),
                  ),
                  SizedBox(width: Responsive.spacing(context, 12)),
                  Expanded(
                    child: _DurationChips(
                      label: context.l10n.breakMode,
                      options: breakDurationOptions,
                      selectedMinutes: focusStore.breakDurationMinutes,
                      onSelect: (m) => focusStore.setBreakDurationMinutes(m),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DurationChips extends StatelessWidget {
  const _DurationChips({
    required this.label,
    required this.options,
    required this.selectedMinutes,
    required this.onSelect,
  });

  final String label;
  final List<int> options;
  final int selectedMinutes;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: context.responsiveTextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
        SizedBox(height: Responsive.spacing(context, 6)),
        Wrap(
          spacing: Responsive.spacing(context, 8),
          runSpacing: Responsive.spacing(context, 6),
          children: options
              .map(
                (m) => GestureDetector(
                  onTap: () => onSelect(m),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: Responsive.spacing(context, 12),
                      vertical: Responsive.spacing(context, 8),
                    ),
                    decoration: BoxDecoration(
                      color: selectedMinutes == m
                          ? AppColors.primary
                          : AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(
                        Responsive.borderRadius(context, 12),
                      ),
                    ),
                    child: Text(
                      '$m min',
                      style: context.responsiveTextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: selectedMinutes == m
                            ? Colors.white
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

import 'package:alevi/core/injection/injection.dart';
import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../domain/stores/focus_store.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';

class DurationSelector extends StatelessWidget {
  DurationSelector({super.key});

  final FocusStore focusStore = getIt<FocusStore>();

  static const List<int> focusDurationOptions = [15, 25, 45, 60];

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
          child: _DurationChips(
            options: focusDurationOptions,
            selectedMinutes: focusStore.focusDurationMinutes,
            onSelect: (m) => focusStore.setFocusDurationMinutes(m),
          ),
        );
      },
    );
  }
}

class _DurationChips extends StatelessWidget {
  const _DurationChips({
    required this.options,
    required this.selectedMinutes,
    required this.onSelect,
  });

  final List<int> options;
  final int selectedMinutes;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
                      style: context.appTheme.body3.copyWith(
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

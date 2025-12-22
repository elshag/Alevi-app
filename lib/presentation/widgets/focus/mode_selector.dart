import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../domain/stores/focus_store.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class ModeSelector extends StatelessWidget {
  final FocusStore focusStore;

  const ModeSelector({super.key, required this.focusStore});

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) => Container(
        margin: EdgeInsets.only(bottom: Responsive.spacing(context, 60)),
        padding: EdgeInsets.all(Responsive.spacing(context, 4)),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 20),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _ModeButton(
              icon: CustomIcons.zap,
              label: context.l10n.focus,
              isActive: focusStore.mode == "focus",
              onTap: () => focusStore.switchMode("focus"),
            ),
            _ModeButton(
              icon: CustomIcons.coffee,
              label: context.l10n.breakMode,
              isActive: focusStore.mode == "break",
              onTap: () => focusStore.switchMode("break"),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModeButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _ModeButton({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.spacing(context, 32),
          vertical: Responsive.spacing(context, 12),
        ),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 16),
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: Responsive.iconSize(context, 18),
              color: isActive ? Colors.white : AppColors.textSecondary,
            ),
            SizedBox(width: Responsive.spacing(context, 8)),
            Text(
              label,
              style: context.responsiveTextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: isActive ? Colors.white : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

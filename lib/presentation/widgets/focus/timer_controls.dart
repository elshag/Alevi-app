import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../domain/stores/focus_store.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class TimerControls extends StatelessWidget {
  final FocusStore focusStore;
  final VoidCallback? onStartFocus;

  const TimerControls({
    super.key,
    required this.focusStore,
    this.onStartFocus,
  });

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _ControlButton(
            icon: CustomIcons.rotateCcw,
            onTap: focusStore.resetTimer,
          ),
          SizedBox(width: Responsive.spacing(context, 16)),
          _MainControlButton(
            icon: focusStore.isRunning ? CustomIcons.pause : CustomIcons.play,
            onTap: () {
              if (!focusStore.isRunning && 
                  focusStore.mode == "focus" && 
                  focusStore.focusIntention == null &&
                  onStartFocus != null) {
                onStartFocus!();
              } else {
                focusStore.toggleTimer();
              }
            },
          ),
          SizedBox(width: Responsive.spacing(context, 16)),
          SizedBox(width: Responsive.iconSize(context, 56)),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ControlButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: Responsive.iconSize(context, 56),
        height: Responsive.iconSize(context, 56),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: AppColors.textPrimary,
          size: Responsive.iconSize(context, 24),
        ),
      ),
    );
  }
}

class _MainControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _MainControlButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: Responsive.iconSize(context, 80),
        height: Responsive.iconSize(context, 80),
        decoration: BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.4),
              offset: const Offset(0, 8),
              blurRadius: 16,
            ),
          ],
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: Responsive.iconSize(context, 32),
        ),
      ),
    );
  }
}

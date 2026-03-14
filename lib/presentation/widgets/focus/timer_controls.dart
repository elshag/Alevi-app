part of '../../screens/focus_page.dart';

class _TimerControls extends StatelessWidget {
  _TimerControls({this.onStartFocus});

  final VoidCallback? onStartFocus;
  final FocusStore _focusStore = getIt<FocusStore>();

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _ControlButton(
            icon: CustomIcons.rotateCcw,
            onTap: _focusStore.resetTimer,
          ),
          SizedBox(width: Responsive.spacing(context, 16)),
          _MainControlButton(
            icon: _focusStore.isRunning ? CustomIcons.pause : CustomIcons.play,
            onTap: () {
              if (!_focusStore.isRunning &&
                  _focusStore.focusIntention == null &&
                  onStartFocus != null) {
                onStartFocus!();
              } else {
                _focusStore.toggleTimer();
              }
            },
          ),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  const _ControlButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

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
  const _MainControlButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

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

part of '../../screens/focus_page.dart';

class _TimerDisplay extends StatelessWidget {
  _TimerDisplay({required this.pulseScale});

  final double pulseScale;
  final FocusStore _focusStore = getIt<FocusStore>();

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) => Transform.scale(
        scale: pulseScale,
        child: Container(
          width: Responsive.iconSize(context, 280),
          height: Responsive.iconSize(context, 280),
          decoration: BoxDecoration(
            color: AppColors.lightBlue,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Container(
              width: Responsive.iconSize(context, 240),
              height: Responsive.iconSize(context, 240),
              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.15),
                    offset: const Offset(0, 8),
                    blurRadius: 24,
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${_focusStore.minutes.toString().padLeft(2, '0')}:${_focusStore.seconds.toString().padLeft(2, '0')}',
                    style: context.appTheme.body3
                        .copyWith(color: AppColors.textPrimary, height: 1.0)
                        .copyWith(
                          fontFeatures: [const FontFeature.tabularFigures()],
                        ),
                  ),
                  SizedBox(height: Responsive.spacing(context, 8)),
                  Text(
                    context.l10n.stayFocused,
                    style: context.appTheme.body3.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

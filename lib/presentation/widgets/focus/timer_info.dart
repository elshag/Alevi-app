part of '../../screens/focus_page.dart';

class _TimerInfo extends StatelessWidget {
  _TimerInfo();

  final FocusStore _focusStore = getIt<FocusStore>();

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        final duration = _focusStore.focusDurationMinutes;
        return Text(
          context.l10n.focusFor(duration),
          style: context.appTheme.body3.copyWith(
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        );
      },
    );
  }
}

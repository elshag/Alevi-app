import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../domain/stores/focus_store.dart';
import '../../core/injection/injection.dart';
import '../../core/services/app_navigator.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../theme/app_colors.dart';
import '../widgets/common/screen_header.dart';
import '../widgets/focus/mode_selector.dart';
import '../widgets/focus/timer_display.dart';
import '../widgets/focus/timer_controls.dart';
import '../widgets/focus/timer_info.dart';
import '../widgets/focus/duration_selector.dart';
import '../navigation/app_router.dart';

@RoutePage()
class FocusPage extends HookWidget {
  const FocusPage({super.key});

  @override
  Widget build(BuildContext context) {
    final focusStore = getIt<FocusStore>();
    final appNavigator = getIt<AppNavigator>();
    final pulseScale = useState<double>(1.0);
    final appLifecycleState = useAppLifecycleState();

    void showTimeWarning() {
      if (!context.mounted) return;
      HapticFeedback.heavyImpact();

      Future.delayed(const Duration(milliseconds: 150), () {
        if (context.mounted) HapticFeedback.heavyImpact();
      });

      Future.delayed(const Duration(milliseconds: 300), () {
        if (context.mounted) HapticFeedback.mediumImpact();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(
                Icons.timer_outlined,
                color: Colors.white,
                size: Responsive.iconSize(context, 20),
              ),
              SizedBox(width: Responsive.spacing(context, 12)),
              Expanded(
                child: Text(
                  context.l10n.timeAboutToExpire,
                  style: context.appTheme.body3,
                ),
              ),
            ],
          ),
          backgroundColor: AppColors.priorityHigh,
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.all(Responsive.spacing(context, 16)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              Responsive.borderRadius(context, 12),
            ),
          ),
        ),
      );
    }

    void showIntentionScreen() {
      appNavigator.push(
        FocusIntentionRoute(
          onConfirm: (intention) =>
              focusStore.toggleTimer(intention: intention),
          onCancel: () {},
        ),
      );
    }

    void showReflectionScreen() {
      if (!context.mounted || focusStore.focusIntention == null) return;

      final intention = focusStore.focusIntention!;
      appNavigator.push(
        FocusReflectionRoute(
          intention: intention,
          onConfirm: (reflection) => focusStore.setFocusReflection(reflection),
        ),
      );
    }

    useEffect(() {
      focusStore.onTimerComplete = showReflectionScreen;
      focusStore.onTimeWarning = showTimeWarning;

      return () {
        focusStore.onTimerComplete = null;
        focusStore.onTimeWarning = null;
      };
    }, [focusStore]);

    useEffect(() {
      if (appLifecycleState == AppLifecycleState.resumed) {
        focusStore.onAppResumed();
      }
      return null;
    }, [appLifecycleState, focusStore]);

    useEffect(() {
      final timer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
        if (!context.mounted) {
          timer.cancel();
          return;
        }

        if (focusStore.isRunning) {
          pulseScale.value =
              1.0 +
              (0.05 *
                  (timer.tick % 40 < 20
                      ? timer.tick % 40
                      : 40 - (timer.tick % 40)) /
                  20);
        } else {
          pulseScale.value = 1.0;
        }
      });

      return timer.cancel;
    }, [focusStore]);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              title: context.l10n.focusMode,
              onClose: () => appNavigator.pop(),
            ),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ModeSelector(focusStore: focusStore),
                    TimerDisplay(
                      focusStore: focusStore,
                      pulseScale: pulseScale.value,
                    ),
                    SizedBox(height: Responsive.spacing(context, 24)),
                    DurationSelector(focusStore: focusStore),
                    SizedBox(height: Responsive.spacing(context, 36)),
                    TimerControls(
                      focusStore: focusStore,
                      onStartFocus: showIntentionScreen,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                Responsive.spacing(context, 24),
                0,
                Responsive.spacing(context, 24),
                Responsive.spacing(context, 24),
              ),
              child: TimerInfo(focusStore: focusStore),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import '../../domain/stores/focus_store.dart';
import '../../core/injection/injection.dart';
import '../../core/services/navigation_service.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../theme/app_colors.dart';
import '../widgets/common/screen_header.dart';
import '../widgets/focus/mode_selector.dart';
import '../widgets/focus/timer_display.dart';
import '../widgets/focus/timer_controls.dart';
import '../widgets/focus/timer_info.dart';
import '../widgets/focus/duration_selector.dart';
import '../../core/constants/app_routes.dart';

class FocusScreen extends StatefulWidget {
  final FocusStore focusStore;

  const FocusScreen({super.key, required this.focusStore});

  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen> with WidgetsBindingObserver {
  Timer? _animationTimer;
  double _pulseScale = 1.0;
  final _navigationService = getIt<NavigationService>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _startPulseAnimation();
    widget.focusStore.onTimerComplete = _showReflectionScreen;
    widget.focusStore.onTimeWarning = _showTimeWarning;
    // Do NOT call restoreFromPersistence() here — it would overwrite the live
    // timer when navigating back and reset the countdown. Restore only at app startup (main.dart).
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      widget.focusStore.onAppResumed();
    }
  }

  void _startPulseAnimation() {
    _animationTimer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (mounted && widget.focusStore.isRunning) {
        setState(() {
          _pulseScale =
              1.0 +
              (0.05 *
                  (timer.tick % 40 < 20
                      ? timer.tick % 40
                      : 40 - (timer.tick % 40)) /
                  20);
        });
      } else {
        setState(() {
          _pulseScale = 1.0;
        });
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _animationTimer?.cancel();
    widget.focusStore.onTimerComplete = null;
    widget.focusStore.onTimeWarning = null;
    super.dispose();
  }

  void _showTimeWarning() {
    if (!mounted) return;
    HapticFeedback.heavyImpact();

    Future.delayed(const Duration(milliseconds: 150), () {
      if (mounted) HapticFeedback.heavyImpact();
    });

    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) HapticFeedback.mediumImpact();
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
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 14),
                  fontWeight: FontWeight.w600,
                ),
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

  void _showIntentionScreen() {
    _navigationService.push(AppRoutes.focusIntention);
  }

  void _showReflectionScreen() {
    if (!mounted || widget.focusStore.focusIntention == null) return;

    final intention = widget.focusStore.focusIntention!;
    final uri = Uri(
      path: AppRoutes.focusReflection,
      queryParameters: {'intention': intention},
    );
    _navigationService.push(uri.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              title: context.l10n.focusMode,
              onClose: () => _navigationService.pop(),
            ),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ModeSelector(focusStore: widget.focusStore),
                    TimerDisplay(
                      focusStore: widget.focusStore,
                      pulseScale: _pulseScale,
                    ),
                    SizedBox(height: Responsive.spacing(context, 24)),
                    DurationSelector(focusStore: widget.focusStore),
                    SizedBox(height: Responsive.spacing(context, 36)),
                    TimerControls(
                      focusStore: widget.focusStore,
                      onStartFocus: _showIntentionScreen,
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
              child: SafeArea(child: TimerInfo(focusStore: widget.focusStore)),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'dart:async';
import '../../domain/stores/focus_store.dart';
import '../../core/injection/injection.dart';
import '../../core/services/navigation_service.dart';
import '../../core/utils/responsive.dart';
import '../theme/app_colors.dart';
import '../widgets/common/screen_header.dart';
import '../widgets/focus/mode_selector.dart';
import '../widgets/focus/timer_display.dart';
import '../widgets/focus/timer_controls.dart';
import '../widgets/focus/timer_info.dart';
import '../widgets/focus/focus_intention_dialog.dart';
import '../widgets/focus/focus_reflection_dialog.dart';

class FocusScreen extends StatefulWidget {
  final FocusStore focusStore;

  const FocusScreen({super.key, required this.focusStore});

  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen> {
  Timer? _animationTimer;
  double _pulseScale = 1.0;
  final _navigationService = getIt<NavigationService>();

  @override
  void initState() {
    super.initState();
    _startPulseAnimation();
    widget.focusStore.onTimerComplete = _showReflectionDialog;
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
    _animationTimer?.cancel();
    widget.focusStore.onTimerComplete = null;
    super.dispose();
  }

  void _showIntentionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => FocusIntentionDialog(
        onConfirm: (intention) {
          Navigator.of(context).pop();
          widget.focusStore.toggleTimer(intention: intention);
        },
        onCancel: () {
          Navigator.of(context).pop();
        },
      ),
    );
  }

  void _showReflectionDialog() {
    if (!mounted || widget.focusStore.focusIntention == null) return;
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => FocusReflectionDialog(
        intention: widget.focusStore.focusIntention!,
        onConfirm: (reflection) {
          Navigator.of(context).pop();
          widget.focusStore.setFocusReflection(reflection);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              title: 'Focus Mode',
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
                    SizedBox(height: Responsive.spacing(context, 60)),
                    TimerControls(
                      focusStore: widget.focusStore,
                      onStartFocus: _showIntentionDialog,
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

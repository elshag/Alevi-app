import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class PlanSuccessCelebration extends HookWidget {
  final int tasksPlanned;
  final VoidCallback onDismiss;

  const PlanSuccessCelebration({
    super.key,
    required this.tasksPlanned,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final scaleController = useAnimationController(
      duration: const Duration(milliseconds: 600),
    );
    final fadeController = useAnimationController(
      duration: const Duration(milliseconds: 400),
    );
    final confettiController = useAnimationController(
      duration: const Duration(milliseconds: 4000),
    );

    final scaleAnimation = useMemoized(
      () => Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: scaleController, curve: Curves.elasticOut),
      ),
      [scaleController],
    );

    final fadeAnimation = useMemoized(
      () => Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(parent: fadeController, curve: Curves.easeIn)),
      [fadeController],
    );

    useEffect(() {
      fadeController.forward();
      scaleController.forward();
      confettiController.repeat();

      Future.delayed(const Duration(milliseconds: 3500), () async {
        fadeController.reverse();
        await Future.delayed(const Duration(milliseconds: 400));
        onDismiss();
      });

      return () {
        fadeController.stop();
        scaleController.stop();
        confettiController.stop();
      };
    }, [fadeController, scaleController, confettiController, onDismiss]);

    return FadeTransition(
      opacity: fadeAnimation,
      child: Material(
        color: Colors.black.withOpacity(0.5),
        child: Stack(
          children: [
            _ConfettiAnimation(controller: confettiController),
            Center(
              child: ScaleTransition(
                scale: scaleAnimation,
                child: Container(
                  constraints: BoxConstraints(
                    maxWidth: Responsive.spacing(context, 320),
                  ),
                  margin: EdgeInsets.symmetric(
                    horizontal: Responsive.spacing(context, 24),
                    vertical: Responsive.spacing(context, 24),
                  ),
                  padding: EdgeInsets.all(Responsive.spacing(context, 32)),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(
                      Responsive.borderRadius(context, 24),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: Responsive.iconSize(context, 80),
                        height: Responsive.iconSize(context, 80),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          CustomIcons.sparkles,
                          color: AppColors.primary,
                          size: Responsive.iconSize(context, 40),
                        ),
                      ),
                      SizedBox(height: Responsive.spacing(context, 24)),
                      Text(
                        'Your day is planned!',
                        style: context.responsiveTextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: Responsive.spacing(context, 12)),
                      Text(
                        'AI organized $tasksPlanned task${tasksPlanned == 1 ? '' : 's'} for you',
                        style: context.responsiveTextStyle(
                          fontSize: 16,
                          color: AppColors.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: Responsive.spacing(context, 8)),
                      Text(
                        context.l10n.youCanNowFocus,
                        style: context.responsiveTextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ConfettiAnimation extends StatelessWidget {
  final AnimationController controller;

  const _ConfettiAnimation({required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _ConfettiPainter(controller.value),
          size: MediaQuery.of(context).size,
        );
      },
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  final double progress;

  _ConfettiPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final random = math.Random(42);
    final colors = [
      AppColors.primary,
      AppColors.morningColor,
      AppColors.afternoonColor,
      AppColors.eveningColor,
      Colors.purple,
      Colors.pink,
    ];

    for (int i = 0; i < 150; i++) {
      final x = size.width * (0.1 + random.nextDouble() * 0.8);
      final startY = -20.0 - random.nextDouble() * 100.0;
      final color = colors[random.nextInt(colors.length)];
      final sizeConfetti = 3.0 + random.nextDouble() * 8.0;
      final fallSpeed = 0.2 + random.nextDouble() * 0.5;
      final offsetY = startY + (progress * size.height * 1.5 * fallSpeed);

      if (offsetY > size.height) continue;

      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.fill;

      final shapeType = random.nextInt(3);
      if (shapeType == 0) {
        canvas.drawRect(
          Rect.fromCenter(
            center: Offset(x, offsetY),
            width: sizeConfetti,
            height: sizeConfetti,
          ),
          paint,
        );
      } else if (shapeType == 1) {
        canvas.drawCircle(Offset(x, offsetY), sizeConfetti / 2, paint);
      } else {
        final path = Path();
        path.moveTo(x, offsetY - sizeConfetti / 2);
        path.lineTo(x + sizeConfetti / 2, offsetY);
        path.lineTo(x, offsetY + sizeConfetti / 2);
        path.lineTo(x - sizeConfetti / 2, offsetY);
        path.close();
        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter oldDelegate) => true;
}

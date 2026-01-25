import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class TaskCompletionCelebration extends HookWidget {
  final String taskTitle;
  final Offset position;
  final VoidCallback onComplete;

  const TaskCompletionCelebration({
    super.key,
    required this.taskTitle,
    required this.position,
    required this.onComplete,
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
      duration: const Duration(milliseconds: 2000),
    );

    final scaleAnimation = useMemoized(
      () => Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: scaleController,
          curve: Curves.elasticOut,
        ),
      ),
      [scaleController],
    );

    final fadeAnimation = useMemoized(
      () => Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: fadeController,
          curve: Curves.easeIn,
        ),
      ),
      [fadeController],
    );

    final isActive = useRef(true);

    useEffect(() {
      isActive.value = true;
      
      // Start animations
      fadeController.forward();
      scaleController.forward();
      confettiController.forward();

      // Schedule fade out and completion
      Timer? fadeOutTimer;
      Timer? completeTimer;

      fadeOutTimer = Timer(const Duration(milliseconds: 2000), () {
        if (isActive.value) {
          fadeController.reverse();
          completeTimer = Timer(const Duration(milliseconds: 400), () {
            if (isActive.value) {
              onComplete();
            }
          });
        }
      });

      return () {
        isActive.value = false;
        fadeOutTimer?.cancel();
        completeTimer?.cancel();
      };
    }, []);

    return FadeTransition(
      opacity: fadeAnimation,
      child: Material(
        color: Colors.transparent,
        child: Stack(
          children: [
            _ConfettiAnimation(controller: confettiController),
            Center(
              child: ScaleTransition(
                scale: scaleAnimation,
                child: Container(
                  width: Responsive.iconSize(context, 120),
                  height: Responsive.iconSize(context, 120),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    CustomIcons.checkCircle,
                    color: AppColors.primary,
                    size: Responsive.iconSize(context, 60),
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
        canvas.drawCircle(
          Offset(x, offsetY),
          sizeConfetti / 2,
          paint,
        );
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

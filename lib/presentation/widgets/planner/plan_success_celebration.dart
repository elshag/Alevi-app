import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class PlanSuccessCelebration extends StatefulWidget {
  final int tasksPlanned;
  final VoidCallback onDismiss;

  const PlanSuccessCelebration({
    super.key,
    required this.tasksPlanned,
    required this.onDismiss,
  });

  @override
  State<PlanSuccessCelebration> createState() => _PlanSuccessCelebrationState();
}

class _PlanSuccessCelebrationState extends State<PlanSuccessCelebration>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _fadeController;
  late AnimationController _confettiController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _confettiController = AnimationController(
      duration: const Duration(milliseconds: 4000),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _scaleController,
        curve: Curves.elasticOut,
      ),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: Curves.easeIn,
      ),
    );

    _startAnimations();
  }

  void _startAnimations() {
    _fadeController.forward();
    _scaleController.forward();
    _confettiController.repeat();

    Future.delayed(const Duration(milliseconds: 3500), () {
      if (mounted) {
        _fadeController.reverse();
        Future.delayed(const Duration(milliseconds: 400), () {
          if (mounted) {
            widget.onDismiss();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _fadeController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Material(
        color: Colors.black.withOpacity(0.5),
        child: Stack(
          children: [
            _ConfettiAnimation(controller: _confettiController),
            Center(
              child: ScaleTransition(
                scale: _scaleAnimation,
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
                        'AI organized ${widget.tasksPlanned} task${widget.tasksPlanned == 1 ? '' : 's'} for you',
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


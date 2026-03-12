import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';

class TypingIndicator extends HookWidget {
  const TypingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final dot1 = useAnimationController(
      duration: const Duration(milliseconds: 400),
    );
    final dot2 = useAnimationController(
      duration: const Duration(milliseconds: 400),
    );
    final dot3 = useAnimationController(
      duration: const Duration(milliseconds: 400),
    );

    final anim1 = useMemoized(
      () => Tween<double>(
        begin: 0,
        end: -8,
      ).animate(CurvedAnimation(parent: dot1, curve: Curves.easeInOut)),
      [dot1],
    );
    final anim2 = useMemoized(
      () => Tween<double>(
        begin: 0,
        end: -8,
      ).animate(CurvedAnimation(parent: dot2, curve: Curves.easeInOut)),
      [dot2],
    );
    final anim3 = useMemoized(
      () => Tween<double>(
        begin: 0,
        end: -8,
      ).animate(CurvedAnimation(parent: dot3, curve: Curves.easeInOut)),
      [dot3],
    );

    final heightController = useAnimationController(
      duration: const Duration(milliseconds: 280),
    );
    final heightFactor = useMemoized(
      () =>
          CurvedAnimation(parent: heightController, curve: Curves.easeOutCubic),
      [heightController],
    );

    useEffect(() {
      heightController.forward();
      return null;
    }, [heightController]);

    useEffect(() {
      Future.delayed(Duration.zero, () => dot1.repeat(reverse: true));
      Future.delayed(
        const Duration(milliseconds: 150),
        () => dot2.repeat(reverse: true),
      );
      Future.delayed(
        const Duration(milliseconds: 300),
        () => dot3.repeat(reverse: true),
      );
      return () {
        dot1.stop();
        dot2.stop();
        dot3.stop();
      };
    }, [dot1, dot2, dot3]);

    return Padding(
      padding: EdgeInsets.only(bottom: Responsive.spacing(context, 16)),
      child: SizeTransition(
        sizeFactor: heightFactor,
        axisAlignment: -1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              constraints: BoxConstraints(
                maxWidth: Responsive.width(context) * 0.7,
              ),
              padding: EdgeInsets.symmetric(
                horizontal: Responsive.spacing(context, 20),
                vertical: Responsive.spacing(context, 18),
              ),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(
                    Responsive.borderRadius(context, 20),
                  ),
                  topRight: Radius.circular(
                    Responsive.borderRadius(context, 20),
                  ),
                  bottomLeft: Radius.circular(
                    Responsive.borderRadius(context, 4),
                  ),
                  bottomRight: Radius.circular(
                    Responsive.borderRadius(context, 20),
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    offset: const Offset(0, 2),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _BouncingDot(animation: anim1),
                  SizedBox(width: Responsive.spacing(context, 6)),
                  _BouncingDot(animation: anim2),
                  SizedBox(width: Responsive.spacing(context, 6)),
                  _BouncingDot(animation: anim3),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BouncingDot extends StatelessWidget {
  const _BouncingDot({required this.animation});

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, animation.value),
          child: child,
        );
      },
      child: Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: AppColors.textSecondary.withOpacity(0.6),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

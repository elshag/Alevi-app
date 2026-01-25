import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/entities/task_status.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

class TaskItem extends HookWidget {
  final Task task;
  final VoidCallback onTap;
  final VoidCallback? onStart;
  final VoidCallback? onComplete;
  final int index;

  const TaskItem({
    super.key,
    required this.task,
    required this.onTap,
    this.onStart,
    this.onComplete,
    this.index = 0,
  });

  @override
  Widget build(BuildContext context) {
    final enterAnimationController = useAnimationController(
      duration: const Duration(milliseconds: 300),
    );
    final pressAnimationController = useAnimationController(
      duration: const Duration(milliseconds: 150),
    );
    final waveAnimationController = useAnimationController(
      duration: const Duration(seconds: 2),
    )..repeat();
    final ballAnimationController = useAnimationController(
      duration: const Duration(seconds: 60),
    )..repeat();
    final isActive = useState<bool>(false);

    final scaleAnimation = useMemoized(
      () => Tween<double>(begin: 0.9, end: 1.0).animate(
        CurvedAnimation(
          parent: enterAnimationController,
          curve: Curves.easeOut,
        ),
      ),
      [enterAnimationController],
    );
    final fadeAnimation = useMemoized(
      () => Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: enterAnimationController,
          curve: Curves.easeOut,
        ),
      ),
      [enterAnimationController],
    );
    final pressScaleAnimation = useMemoized(
      () => Tween<double>(begin: 1.0, end: 0.97).animate(
        CurvedAnimation(
          parent: pressAnimationController,
          curve: Curves.easeInOut,
        ),
      ),
      [pressAnimationController],
    );

    final progress = useState<double>(0.0);
    final hasCompleted = useRef<bool>(false);
    final enterAnimationActive = useRef<bool>(true);
    final isInProgress = task.status == TaskStatus.inProgress && 
                         task.startedAt != null && 
                         task.totalTimeMinutes > 0;
    final priorityColor = _getPriorityColor(task.priority);

    useEffect(() {
      if (!isInProgress) {
        progress.value = 0.0; 
        hasCompleted.value = false;
        return null;
      }

      hasCompleted.value = false;

      final now = DateTime.now();
      final elapsed = now.difference(task.startedAt!).inMinutes;
      final total = task.totalTimeMinutes;
      final calculatedProgress = (elapsed / total).clamp(0.0, 1.0);
      progress.value = calculatedProgress;

      if (calculatedProgress >= 1.0 && onComplete != null && !hasCompleted.value) {
        hasCompleted.value = true;
      
        onComplete!();
        return null;
      }

      hasCompleted.value = false;

      final timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (task.status != TaskStatus.inProgress || hasCompleted.value) {
          timer.cancel();
          return;
        }
        final now = DateTime.now();
        final elapsed = now.difference(task.startedAt!).inMinutes;
        final total = task.totalTimeMinutes;
        final calculatedProgress = (elapsed / total).clamp(0.0, 1.0);
        progress.value = calculatedProgress;

        if (calculatedProgress >= 1.0 && onComplete != null && !hasCompleted.value) {
          hasCompleted.value = true;
          timer.cancel();
          onComplete!();
        }
      });

      return () => timer.cancel();
    }, [isInProgress, task.id, task.status]);

    useEffect(() {
      enterAnimationActive.value = true;
      Timer? delayTimer;
      delayTimer = Timer(Duration(milliseconds: index * 50), () {
        // Only call forward if the effect is still active (widget not disposed)
        if (enterAnimationActive.value) {
          try {
            enterAnimationController.forward();
          } catch (e) {
            // Controller was disposed, ignore the error
          }
        }
      });
      return () {
        enterAnimationActive.value = false;
        delayTimer?.cancel();
      };
    }, [index]);

    useEffect(() {
      if (isInProgress) {
        waveAnimationController.repeat();
      } else {
        waveAnimationController.stop();
        waveAnimationController.reset();
      }
      return null;
    }, [isInProgress]);

    useEffect(() {
      Timer? timer;
      if (isActive.value) {
        timer = Timer(const Duration(seconds: 2), () {
          isActive.value = false;
        });
      }
      return () => timer?.cancel();
    }, [isActive.value]);

    void handleTapDown(TapDownDetails details) {
      pressAnimationController.forward();
      isActive.value = true;
    }

    void handleTapUp(TapUpDetails details) {
      pressAnimationController.reverse();
      onTap();
    }

    void handleTapCancel() {
      pressAnimationController.reverse();
    }

    final statusInfo = _getStatusInfo(task);
    final canStart = !task.completed &&
        task.status != TaskStatus.inProgress &&
        task.startedAt == null;

    return FadeTransition(
      opacity: fadeAnimation,
      child: ScaleTransition(
        scale: scaleAnimation,
        child: GestureDetector(
          onTapDown: handleTapDown,
          onTapUp: handleTapUp,
          onTapCancel: handleTapCancel,
          child: ScaleTransition(
            scale: pressScaleAnimation,
            child: Container(
              margin: EdgeInsets.only(bottom: Responsive.spacing(context, 12)),
              decoration: BoxDecoration(
                color: priorityColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(
                  Responsive.borderRadius(context, 16),
                ),
                boxShadow: [
                  BoxShadow(
                    color: priorityColor.withOpacity(0.15),
                    offset: const Offset(0, 2),
                    blurRadius: 8,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(
                  Responsive.borderRadius(context, 16),
                ),
                child: Stack(
                  clipBehavior: Clip.hardEdge,
                  children: [
                    Positioned.fill(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return AnimatedBuilder(
                            animation: ballAnimationController,
                            builder: (context, child) {
                              return CustomPaint(
                                size: Size(
                                  constraints.maxWidth.isFinite 
                                      ? constraints.maxWidth 
                                      : 0,
                                  constraints.maxHeight.isFinite 
                                      ? constraints.maxHeight 
                                      : 0,
                                ),
                                painter: _AquariumBallsPainter(
                                  ballAnimationController.value,
                                  priorityColor,
                                  isActive.value,
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(Responsive.spacing(context, 16)),
                      child: Row(
                        children: [
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            transitionBuilder: (child, animation) {
                              return ScaleTransition(
                                scale: animation,
                                child: child,
                              );
                            },
                            child: Container(
                              key: ValueKey(task.status),
                              width: Responsive.iconSize(context, 48),
                              height: Responsive.iconSize(context, 48),
                              decoration: BoxDecoration(
                                color: statusInfo.iconBackgroundColor,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                statusInfo.icon,
                                color: statusInfo.iconColor,
                                size: Responsive.iconSize(context, 24),
                              ),
                            ),
                          ),
                          SizedBox(width: Responsive.spacing(context, 12)),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  task.title,
                                  style: context
                                      .responsiveTextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: task.completed
                                            ? AppColors.textSecondary
                                            : AppColors.textPrimary,
                                        height: 1.4,
                                      )
                                      .copyWith(
                                        decoration: task.completed
                                            ? TextDecoration.lineThrough
                                            : null,
                                      ),
                                ),
                                SizedBox(height: Responsive.spacing(context, 8)),
                                Wrap(
                                  spacing: Responsive.spacing(context, 8),
                                  runSpacing: Responsive.spacing(context, 6),
                                  children: [
                                    _StatusTag(
                                      status: task.status,
                                      context: context,
                                    ),
                                    _PriorityTag(
                                      priority: task.priority,
                                      context: context,
                                    ),
                                  ],
                                ),
                                if (task.status == TaskStatus.inProgress &&
                                    task.startedAt != null)
                                  Padding(
                                    padding: EdgeInsets.only(
                                      top: Responsive.spacing(context, 6),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          CustomIcons.timer,
                                          size: Responsive.iconSize(context, 14),
                                          color: AppColors.primary,
                                        ),
                                        SizedBox(
                                          width: Responsive.spacing(context, 4),
                                        ),
                                        Text(
                                          '${task.totalTimeMinutes} min',
                                          style: context.responsiveTextStyle(
                                            fontSize: 12,
                                            color: AppColors.primary,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                else if (task.estimate != null &&
                                    !task.completed)
                                  Padding(
                                    padding: EdgeInsets.only(
                                      top: Responsive.spacing(context, 6),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          CustomIcons.clock,
                                          size: Responsive.iconSize(context, 14),
                                          color: AppColors.textSecondary,
                                        ),
                                        SizedBox(
                                          width: Responsive.spacing(context, 4),
                                        ),
                                        Text(
                                          '${task.estimate} min',
                                          style: context.responsiveTextStyle(
                                            fontSize: 12,
                                            color: AppColors.textSecondary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          if (canStart && onStart != null)
                            GestureDetector(
                              onTap: onStart,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: EdgeInsets.all(Responsive.spacing(context, 10)),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(
                                    Responsive.borderRadius(context, 10),
                                  ),
                                ),
                                child: Icon(
                                  CustomIcons.play,
                                  color: AppColors.primary,
                                  size: Responsive.iconSize(context, 20),
                                ),
                              ),
                            )
                          else if (task.status == TaskStatus.planned)
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: Responsive.spacing(context, 8),
                                vertical: Responsive.spacing(context, 6),
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(
                                  Responsive.borderRadius(context, 8),
                                ),
                              ),
                              child: Icon(
                                CustomIcons.calendar,
                                color: AppColors.primary,
                                size: Responsive.iconSize(context, 16),
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (isInProgress)
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: AnimatedBuilder(
                          animation: progress,
                          builder: (context, child) {
                            return ClipRRect(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(
                                  Responsive.borderRadius(context, 16),
                                ),
                                bottomRight: Radius.circular(
                                  Responsive.borderRadius(context, 16),
                                ),
                              ),
                              child: Stack(
                                children: [
                                  Container(
                                    height: 4,
                                    color: AppColors.primary.withOpacity(0.1),
                                  ),
                                  FractionallySizedBox(
                                    widthFactor: progress.value,
                                    child: Stack(
                                      children: [
                                        Container(
                                          height: 4,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                AppColors.primary,
                                                AppColors.primary.withOpacity(0.8),
                                              ],
                                            ),
                                          ),
                                        ),
                                        AnimatedBuilder(
                                          animation: waveAnimationController,
                                          builder: (context, child) {
                                            return LayoutBuilder(
                                              builder: (context, constraints) {
                                                return CustomPaint(
                                                  size: Size(
                                                    constraints.maxWidth,
                                                    4,
                                                  ),
                                                  painter: _WavePainter(
                                                    waveAnimationController.value,
                                                    AppColors.primary.withOpacity(0.3),
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return AppColors.priorityHigh;
      case 'medium':
        return AppColors.priorityMedium;
      case 'low':
        return AppColors.priorityLow;
      default:
        return AppColors.priorityMedium;
    }
  }

  _StatusInfo _getStatusInfo(Task task) {
    switch (task.status) {
      case TaskStatus.todo:
        return _StatusInfo(
          icon: CustomIcons.circle,
          iconColor: AppColors.textSecondary,
          iconBackgroundColor: AppColors.border,
          backgroundColor: AppColors.background,
          shadowColor: AppColors.primary,
        );
      case TaskStatus.planned:
        return _StatusInfo(
          icon: CustomIcons.calendar,
          iconColor: AppColors.primary,
          iconBackgroundColor: AppColors.primary.withOpacity(0.1),
          backgroundColor: AppColors.background,
          shadowColor: AppColors.primary,
        );
      case TaskStatus.inProgress:
        return _StatusInfo(
          icon: CustomIcons.play,
          iconColor: Colors.white,
          iconBackgroundColor: AppColors.primary,
          backgroundColor: AppColors.lightBlue,
          shadowColor: AppColors.primary,
        );
      case TaskStatus.completed:
        return _StatusInfo(
          icon: CustomIcons.checkCircle,
          iconColor: AppColors.priorityLow,
          iconBackgroundColor: AppColors.priorityLow.withOpacity(0.1),
          backgroundColor: AppColors.background,
          shadowColor: AppColors.priorityLow,
        );
      case TaskStatus.partial:
        return _StatusInfo(
          icon: CustomIcons.pause,
          iconColor: AppColors.priorityMedium,
          iconBackgroundColor: AppColors.priorityMedium.withOpacity(0.1),
          backgroundColor: AppColors.background,
          shadowColor: AppColors.priorityMedium,
        );
    }
  }
}

class _StatusInfo {
  final IconData icon;
  final Color iconColor;
  final Color iconBackgroundColor;
  final Color backgroundColor;
  final Color shadowColor;

  _StatusInfo({
    required this.icon,
    required this.iconColor,
    required this.iconBackgroundColor,
    required this.backgroundColor,
    required this.shadowColor,
  });
}

class _StatusTag extends StatelessWidget {
  final TaskStatus status;
  final BuildContext context;

  const _StatusTag({
    required this.status,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    final statusInfo = _getStatusTagInfo(status, context);
    
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.spacing(context, 8),
        vertical: Responsive.spacing(context, 4),
      ),
      decoration: BoxDecoration(
        color: statusInfo.backgroundColor,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 6),
        ),
        border: Border.all(
          color: statusInfo.borderColor,
          width: 1,
        ),
      ),
      child: Text(
        statusInfo.text,
        style: context.responsiveTextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: statusInfo.textColor,
        ),
      ),
    );
  }

  _TagInfo _getStatusTagInfo(TaskStatus status, BuildContext context) {
    switch (status) {
      case TaskStatus.todo:
        return _TagInfo(
          text: context.l10n.statusTodo,
          textColor: AppColors.textSecondary,
          backgroundColor: AppColors.border,
          borderColor: AppColors.border,
        );
      case TaskStatus.planned:
        return _TagInfo(
          text: context.l10n.statusPlanned,
          textColor: AppColors.primary,
          backgroundColor: AppColors.primary.withOpacity(0.1),
          borderColor: AppColors.primary.withOpacity(0.3),
        );
      case TaskStatus.inProgress:
        return _TagInfo(
          text: context.l10n.statusInProgress,
          textColor: AppColors.primary,
          backgroundColor: AppColors.lightBlue,
          borderColor: AppColors.primary.withOpacity(0.3),
        );
      case TaskStatus.completed:
        return _TagInfo(
          text: context.l10n.statusCompleted,
          textColor: AppColors.priorityLow,
          backgroundColor: AppColors.priorityLow.withOpacity(0.1),
          borderColor: AppColors.priorityLow.withOpacity(0.3),
        );
      case TaskStatus.partial:
        return _TagInfo(
          text: context.l10n.statusPartial,
          textColor: AppColors.priorityMedium,
          backgroundColor: AppColors.priorityMedium.withOpacity(0.1),
          borderColor: AppColors.priorityMedium.withOpacity(0.3),
        );
    }
  }
}

class _PriorityTag extends StatelessWidget {
  final String priority;
  final BuildContext context;

  const _PriorityTag({
    required this.priority,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    final priorityInfo = _getPriorityTagInfo(priority, context);
    
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.spacing(context, 8),
        vertical: Responsive.spacing(context, 4),
      ),
      decoration: BoxDecoration(
        color: priorityInfo.backgroundColor,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 6),
        ),
        border: Border.all(
          color: priorityInfo.borderColor,
          width: 1,
        ),
      ),
      child: Text(
        priorityInfo.text,
        style: context.responsiveTextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: priorityInfo.textColor,
        ),
      ),
    );
  }

  _TagInfo _getPriorityTagInfo(String priority, BuildContext context) {
    switch (priority.toLowerCase()) {
      case 'high':
        return _TagInfo(
          text: context.l10n.priorityHigh,
          textColor: AppColors.priorityHigh,
          backgroundColor: AppColors.priorityHigh.withOpacity(0.1),
          borderColor: AppColors.priorityHigh.withOpacity(0.3),
        );
      case 'medium':
        return _TagInfo(
          text: context.l10n.priorityMedium,
          textColor: AppColors.priorityMedium,
          backgroundColor: AppColors.priorityMedium.withOpacity(0.1),
          borderColor: AppColors.priorityMedium.withOpacity(0.3),
        );
      case 'low':
        return _TagInfo(
          text: context.l10n.priorityLow,
          textColor: AppColors.priorityLow,
          backgroundColor: AppColors.priorityLow.withOpacity(0.1),
          borderColor: AppColors.priorityLow.withOpacity(0.3),
        );
      default:
        return _TagInfo(
          text: context.l10n.priorityMedium,
          textColor: AppColors.priorityMedium,
          backgroundColor: AppColors.priorityMedium.withOpacity(0.1),
          borderColor: AppColors.priorityMedium.withOpacity(0.3),
        );
    }
  }
}

class _TagInfo {
  final String text;
  final Color textColor;
  final Color backgroundColor;
  final Color borderColor;

  _TagInfo({
    required this.text,
    required this.textColor,
    required this.backgroundColor,
    required this.borderColor,
  });
}

class _WavePainter extends CustomPainter {
  final double animationValue;
  final Color waveColor;

  _WavePainter(this.animationValue, this.waveColor);

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width == 0) return;

    final paint = Paint()
      ..color = waveColor
      ..style = PaintingStyle.fill;

    final path = Path();
    final waveHeight = 2.0;
    final waveLength = size.width / 3;

    path.moveTo(0, size.height / 2);

    for (double x = 0; x <= size.width; x += 1) {
      final y = size.height / 2 +
          waveHeight *
              math.sin((x / waveLength + animationValue * 2 * math.pi) * 2 * math.pi);
      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_WavePainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}

class _AquariumBallsPainter extends CustomPainter {
  final double animationValue;
  final Color ballColor;
  final bool isActive;

  _AquariumBallsPainter(this.animationValue, this.ballColor, this.isActive);

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width == 0 || size.height == 0) return;

    final ballCount = 180;
    final baseRadius = math.min(size.width, size.height) * 0.032;
    final speed = isActive ? 1.8 : 0.5;
    final time = animationValue * 2 * math.pi * speed;

    for (int i = 0; i < ballCount; i++) {
      final seed = i * 7919 + 12347;
      final random = math.Random(seed);
      
      final initialX = size.width * (0.1 + random.nextDouble() * 0.8);
      final initialY = size.height * (0.1 + random.nextDouble() * 0.8);
      
      final velX = (random.nextDouble() - 0.5) * 0.15;
      final velY = (random.nextDouble() - 0.5) * 0.15;
      
      final noiseX1 = random.nextDouble() * 2 * math.pi;
      final noiseY1 = random.nextDouble() * 2 * math.pi;
      final noiseX2 = random.nextDouble() * 2 * math.pi;
      final noiseY2 = random.nextDouble() * 2 * math.pi;
      
      final noiseAmplitudeX = size.width * (0.1 + random.nextDouble() * 0.15);
      final noiseAmplitudeY = size.height * (0.1 + random.nextDouble() * 0.15);
      final noiseFreq1 = 0.3 + random.nextDouble() * 0.5;
      final noiseFreq2 = 0.4 + random.nextDouble() * 0.6;
      
      final noiseX = math.sin(time * noiseFreq1 + noiseX1) * 
                     math.cos(time * noiseFreq2 + noiseX2) * 
                     noiseAmplitudeX;
      final noiseY = math.cos(time * noiseFreq1 + noiseY1) * 
                     math.sin(time * noiseFreq2 + noiseY2) * 
                     noiseAmplitudeY;
      
      final additionalNoiseX = math.sin(time * 1.2 + i * 1.1) * 
                              size.width * 0.05;
      final additionalNoiseY = math.cos(time * 1.1 + i * 0.8) * 
                              size.height * 0.05;
      
      final linearX = math.sin(time + velX * i) * size.width * 0.08;
      final linearY = math.cos(time + velY * i) * size.height * 0.08;
      
      var x = initialX + 
             linearX +
             noiseX +
             additionalNoiseX;
      var y = initialY + 
             linearY +
             noiseY +
             additionalNoiseY;
      
      final radiusTime = time * 1.3 + i * 1.5;
      final radiusVariation = 0.8 + 
                             math.sin(radiusTime) * 0.2 +
                             math.cos(radiusTime * 0.7) * 0.1;
      final currentRadius = baseRadius * radiusVariation.clamp(0.7, 1.1);
      
      final minX = currentRadius;
      final maxX = size.width - currentRadius;
      final minY = currentRadius;
      final maxY = size.height - currentRadius;
      
      x = x.clamp(minX, maxX);
      y = y.clamp(minY, maxY);

      final opacityTime = time * 0.9 + i * 1.4;
      final opacityBase = 0.55 + (random.nextDouble() - 0.5) * 0.15;
      final opacity = opacityBase + 
                     math.sin(opacityTime) * 0.12 +
                     math.cos(opacityTime * 1.2) * 0.08;
      final ballPaint = Paint()
        ..color = ballColor.withOpacity(opacity.clamp(0.4, 0.75))
        ..style = PaintingStyle.fill;

      canvas.drawCircle(
        Offset(x, y),
        currentRadius,
        ballPaint,
      );

      final highlightTime = time * 0.8 + i * 1.2;
      final highlightAngle = highlightTime;
      final highlightX = x - currentRadius * (0.2 + math.sin(highlightAngle) * 0.1);
      final highlightY = y - currentRadius * (0.2 + math.cos(highlightAngle) * 0.1);
      
      final highlightOpacityTime = time * 1.2 + i * 0.9;
      final highlightOpacity = 0.3 + math.sin(highlightOpacityTime) * 0.1;
      final highlightPaint = Paint()
        ..color = ballColor.withOpacity(highlightOpacity.clamp(0.2, 0.4))
        ..style = PaintingStyle.fill;

      final highlightSizeTime = time + i;
      canvas.drawCircle(
        Offset(highlightX, highlightY),
        currentRadius * (0.3 + math.sin(highlightSizeTime) * 0.1),
        highlightPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_AquariumBallsPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.isActive != isActive ||
        oldDelegate.ballColor != ballColor;
  }
}

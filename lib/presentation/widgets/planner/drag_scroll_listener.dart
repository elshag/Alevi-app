import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class DragScrollListener extends HookWidget {
  final Widget child;
  final ScrollController scrollController;
  final double scrollThreshold;
  final double scrollSpeed;

  const DragScrollListener({
    super.key,
    required this.child,
    required this.scrollController,
    this.scrollThreshold = 80.0,
    this.scrollSpeed = 15.0,
  });

  void _handlePointerMove(
    PointerEvent event,
    BuildContext context,
    ScrollController scrollController,
    double scrollThreshold,
    double scrollSpeed,
    ObjectRef<Timer?> scrollTimerNotifier,
    ValueNotifier<bool> isDraggingNotifier,
  ) {
    if (!isDraggingNotifier.value || !scrollController.hasClients) {
      return;
    }

    final screenHeight = MediaQuery.of(context).size.height;
    final dragY = event.position.dy;
    final scrollPosition = scrollController.position;

    final distanceFromTop = dragY;
    final distanceFromBottom = screenHeight - dragY;

    double? scrollDelta;

    if (distanceFromTop < scrollThreshold && scrollPosition.pixels > 0) {
      final speed = (scrollThreshold - distanceFromTop) / scrollThreshold;
      scrollDelta = -scrollSpeed * speed;
    } else if (distanceFromBottom < scrollThreshold &&
        scrollPosition.pixels < scrollPosition.maxScrollExtent) {
      final speed = (scrollThreshold - distanceFromBottom) / scrollThreshold;
      scrollDelta = scrollSpeed * speed;
    }

    if (scrollDelta != null && scrollDelta != 0) {
      scrollTimerNotifier.value?.cancel();
      scrollTimerNotifier.value = Timer.periodic(
        const Duration(milliseconds: 16),
        (timer) {
          if (!scrollController.hasClients || !isDraggingNotifier.value) {
            timer.cancel();
            return;
          }

          final newPosition = (scrollController.position.pixels + scrollDelta!)
              .clamp(0.0, scrollController.position.maxScrollExtent);

          if (newPosition != scrollController.position.pixels) {
            scrollController.jumpTo(newPosition);
          } else {
            timer.cancel();
          }
        },
      );
    } else {
      scrollTimerNotifier.value?.cancel();
    }
  }

  void _stopDragging(
    ObjectRef<Timer?> scrollTimerNotifier,
    ValueNotifier<bool> isDraggingNotifier,
    ValueNotifier<bool> pointerDownNotifier,
  ) {
    scrollTimerNotifier.value?.cancel();
    isDraggingNotifier.value = false;
    pointerDownNotifier.value = false;
  }

  @override
  Widget build(BuildContext context) {
    final scrollTimer = useRef<Timer?>(null);
    final isDragging = useState<bool>(false);
    final pointerDown = useState<bool>(false);

    useEffect(() {
      return () {
        scrollTimer.value?.cancel();
      };
    }, const []);

    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerMove: (event) {
        // Track pointer movement when dragging (buttons pressed or pointer was down)
        if (event.buttons != 0 || pointerDown.value) {
          if (!isDragging.value) {
            isDragging.value = true;
          }
          _handlePointerMove(
            event,
            context,
            scrollController,
            scrollThreshold,
            scrollSpeed,
            scrollTimer,
            isDragging,
          );
        }
      },
      onPointerUp: (_) {
        _stopDragging(scrollTimer, isDragging, pointerDown);
      },
      onPointerCancel: (_) {
        _stopDragging(scrollTimer, isDragging, pointerDown);
      },
      onPointerDown: (_) {
        // Pointer down - track this for touch devices
        pointerDown.value = true;
      },
      child: child,
    );
  }
}

import 'dart:async';
import 'package:flutter/material.dart';

class DragScrollListener extends StatefulWidget {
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

  @override
  State<DragScrollListener> createState() => _DragScrollListenerState();
}

class _DragScrollListenerState extends State<DragScrollListener> {
  Timer? _scrollTimer;
  bool _isDragging = false;
  bool _pointerDown = false;

  @override
  void dispose() {
    _scrollTimer?.cancel();
    super.dispose();
  }

  void _handlePointerMove(PointerEvent event) {
    if (!_isDragging || !widget.scrollController.hasClients) {
      return;
    }

    final screenHeight = MediaQuery.of(context).size.height;
    final dragY = event.position.dy;
    final scrollPosition = widget.scrollController.position;

    final distanceFromTop = dragY;
    final distanceFromBottom = screenHeight - dragY;

    double? scrollDelta;

    if (distanceFromTop < widget.scrollThreshold && scrollPosition.pixels > 0) {
      final speed = (widget.scrollThreshold - distanceFromTop) / widget.scrollThreshold;
      scrollDelta = -widget.scrollSpeed * speed;
    } else if (distanceFromBottom < widget.scrollThreshold &&
        scrollPosition.pixels < scrollPosition.maxScrollExtent) {
      final speed = (widget.scrollThreshold - distanceFromBottom) / widget.scrollThreshold;
      scrollDelta = widget.scrollSpeed * speed;
    }

    if (scrollDelta != null && scrollDelta != 0) {
      _scrollTimer?.cancel();
      _scrollTimer = Timer.periodic(const Duration(milliseconds: 16), (timer) {
        if (!widget.scrollController.hasClients || !_isDragging) {
          timer.cancel();
          return;
        }

        final newPosition = (widget.scrollController.position.pixels + scrollDelta!)
            .clamp(0.0, widget.scrollController.position.maxScrollExtent);

        if (newPosition != widget.scrollController.position.pixels) {
          widget.scrollController.jumpTo(newPosition);
        } else {
          timer.cancel();
        }
      });
    } else {
      _scrollTimer?.cancel();
    }

  }

  void _stopDragging() {
    _scrollTimer?.cancel();
    _isDragging = false;
    _pointerDown = false;
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerMove: (event) {
        // Track pointer movement when dragging (buttons pressed or pointer was down)
        if (event.buttons != 0 || _pointerDown) {
          if (!_isDragging) {
            _isDragging = true;
          }
          _handlePointerMove(event);
        }
      },
      onPointerUp: (_) {
        _stopDragging();
      },
      onPointerCancel: (_) {
        _stopDragging();
      },
      onPointerDown: (_) {
        // Pointer down - track this for touch devices
        _pointerDown = true;
      },
      child: widget.child,
    );
  }
}

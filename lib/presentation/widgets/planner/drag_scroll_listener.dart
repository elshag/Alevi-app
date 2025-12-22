import 'package:flutter/material.dart';
import 'dart:async';

class DragScrollListener extends StatefulWidget {
  final Widget child;
  final ScrollController scrollController;
  final double scrollThreshold;
  final double scrollSpeed;

  const DragScrollListener({
    super.key,
    required this.child,
    required this.scrollController,
    this.scrollThreshold = 100.0,
    this.scrollSpeed = 10.0,
  });

  @override
  State<DragScrollListener> createState() => _DragScrollListenerState();
}

class _DragScrollListenerState extends State<DragScrollListener> {
  Timer? _scrollTimer;
  bool _isDragging = false;

  @override
  void dispose() {
    _scrollTimer?.cancel();
    super.dispose();
  }

  void _startAutoScroll() {
    if (_scrollTimer?.isActive ?? false) return;
    
    _scrollTimer = Timer.periodic(const Duration(milliseconds: 16), (timer) {
      if (!widget.scrollController.hasClients || !_isDragging) {
        timer.cancel();
        return;
      }

      final position = widget.scrollController.position;
      final scrollOffset = position.pixels;
      final maxScroll = position.maxScrollExtent;

      // Auto-scroll down if we can
      if (scrollOffset < maxScroll) {
        final newOffset = (scrollOffset + widget.scrollSpeed).clamp(0.0, maxScroll);
        widget.scrollController.jumpTo(newOffset);
      }
    });
  }

  void _stopAutoScroll() {
    _scrollTimer?.cancel();
    _scrollTimer = null;
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        // Listen for drag start/end
        if (notification is ScrollStartNotification) {
          _isDragging = true;
          _startAutoScroll();
        } else if (notification is ScrollEndNotification) {
          _isDragging = false;
          _stopAutoScroll();
        }
        return false;
      },
      child: Listener(
        onPointerMove: (event) {
          if (!widget.scrollController.hasClients) return;

          final position = widget.scrollController.position;
          final viewportHeight = position.viewportDimension;
          final scrollOffset = position.pixels;
          final maxScroll = position.maxScrollExtent;

          final renderBox = context.findRenderObject() as RenderBox?;
          if (renderBox == null) return;

          final localPosition = renderBox.globalToLocal(event.position);
          final pointerY = localPosition.dy;

          final nearTop = pointerY < widget.scrollThreshold && pointerY >= 0;
          final nearBottom = pointerY > viewportHeight - widget.scrollThreshold && pointerY <= viewportHeight;

          if (nearTop && scrollOffset > 0) {
            // Scroll up
            if (!(_scrollTimer?.isActive ?? false)) {
              _isDragging = true;
              _startAutoScroll();
            }
            final newOffset = (scrollOffset - widget.scrollSpeed * 2).clamp(0.0, maxScroll);
            widget.scrollController.jumpTo(newOffset);
          } else if (nearBottom && scrollOffset < maxScroll) {
            // Scroll down
            if (!(_scrollTimer?.isActive ?? false)) {
              _isDragging = true;
              _startAutoScroll();
            }
            final newOffset = (scrollOffset + widget.scrollSpeed * 2).clamp(0.0, maxScroll);
            widget.scrollController.jumpTo(newOffset);
          } else {
            _stopAutoScroll();
            _isDragging = false;
          }
        },
        onPointerUp: (_) {
          _stopAutoScroll();
          _isDragging = false;
        },
        onPointerCancel: (_) {
          _stopAutoScroll();
          _isDragging = false;
        },
        child: widget.child,
      ),
    );
  }
}


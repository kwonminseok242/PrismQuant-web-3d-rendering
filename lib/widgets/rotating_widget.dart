import 'dart:math' as math;
import 'package:flutter/material.dart';

/// 회전 애니메이션 위젯 (좌우 흔들림 / 360° 회전 지원)
class RotatingWidget extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final double? maxAngle;

  /// maxAngle이 있으면 좌우 흔들림, 없으면 360° 회전
  const RotatingWidget({
    Key? key,
    required this.child,
    this.duration = const Duration(seconds: 25),
    this.maxAngle,
  }) : super(key: key);

  @override
  State<RotatingWidget> createState() => _RotatingWidgetState();
}

class _RotatingWidgetState extends State<RotatingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    if (widget.maxAngle != null) {
      _controller.repeat(reverse: true);
      _animation = Tween<double>(
        begin: -widget.maxAngle!,
        end: widget.maxAngle!,
      ).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
      );
    } else {
      _controller.repeat();
      _animation = Tween<double>(begin: 0, end: 2 * math.pi).animate(
        CurvedAnimation(parent: _controller, curve: Curves.linear),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.rotate(
          angle: _animation.value,
          child: widget.child,
        );
      },
    );
  }
}

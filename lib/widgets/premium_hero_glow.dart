import 'dart:ui';
import 'dart:math' as math;
import 'package:flutter/material.dart';

/// 고급스러운 프리즘 산란 오라
/// 원형 경계를 만들지 않고, 비대칭/저채도 블룸으로 자연스럽게 배경에 녹아들게 구성
class PremiumHeroGlow extends StatefulWidget {
  final Widget child;
  final double size;

  const PremiumHeroGlow({
    Key? key,
    required this.child,
    this.size = 520,
  }) : super(key: key);

  @override
  State<PremiumHeroGlow> createState() => _PremiumHeroGlowState();
}

class _PremiumHeroGlowState extends State<PremiumHeroGlow>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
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
      builder: (context, _) {
        final t = _animation.value;
        // 오로라처럼 밝기 변화 없이 hue(색상)만 천천히 순환
        final purple = _shiftHue(
          const Color(0xFF8E44AD),
          t: t,
          amplitude: 20,
          phase: 0.0,
        );
        final cyan = _shiftHue(
          const Color(0xFF00BCD4),
          t: t,
          amplitude: 26,
          phase: 1.8,
        );
        final magenta = _shiftHue(
          const Color(0xFFE91E63),
          t: t,
          amplitude: 18,
          phase: 3.2,
        );

        return Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            // 좌상단 퍼플 오라 (타원)
            Transform.translate(
              offset: Offset(-widget.size * 0.16, -widget.size * 0.10),
              child: Transform.scale(
                scaleX: 1.15,
                scaleY: 0.86,
                child: _bloomBlob(
                  size: widget.size * 0.92,
                  color: purple.withOpacity(0.24),
                ),
              ),
            ),
            // 우하단 시안 오라 (타원)
            Transform.translate(
              offset: Offset(widget.size * 0.14, widget.size * 0.09),
              child: Transform.scale(
                scaleX: 1.18,
                scaleY: 0.88,
                child: _bloomBlob(
                  size: widget.size * 0.96,
                  color: cyan.withOpacity(0.24),
                ),
              ),
            ),
            // 중심부 저강도 보정 오라 (경계 없는 심도)
            _bloomBlob(
              size: widget.size * 0.70,
              color: magenta.withOpacity(0.10),
            ),
            widget.child,
          ],
        );
      },
    );
  }
}

Color _shiftHue(
  Color color, {
  required double t,
  required double amplitude,
  required double phase,
}) {
  final hsv = HSVColor.fromColor(color);
  final delta = math.sin((t * 2 * math.pi) + phase) * amplitude;
  final hue = (hsv.hue + delta) % 360;
  return hsv.withHue(hue < 0 ? hue + 360 : hue).toColor();
}

Widget _bloomBlob({
  required double size,
  required Color color,
}) {
  return ImageFiltered(
    imageFilter: ImageFilter.blur(sigmaX: 26, sigmaY: 26),
    child: SizedBox(
      width: size * 1.25,
      height: size * 1.25,
      child: Center(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.center,
              radius: 1.05,
              colors: [
                color.withOpacity(color.opacity * 0.95),
                color.withOpacity(color.opacity * 0.45),
                color.withOpacity(color.opacity * 0.18),
                color.withOpacity(color.opacity * 0.05),
                Colors.transparent,
              ],
              stops: const [0.0, 0.34, 0.62, 0.82, 1.0],
            ),
          ),
        ),
      ),
    ),
  );
}

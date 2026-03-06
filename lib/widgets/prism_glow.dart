import 'package:flutter/material.dart';

/// 프리즘 빛 산란 효과 - 스펙트럼 후광
class PrismGlow extends StatelessWidget {
  final Widget child;
  final double size;

  const PrismGlow({
    Key? key,
    required this.child,
    this.size = 500,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // 프리즘 스펙트럼 후광 (중앙 투명 → 가장자리 스펙트럼)
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                Colors.transparent,
                Colors.transparent,
                const Color(0x12FF6B6B), // 빨강
                const Color(0x15FFA94D), // 주황
                const Color(0x12FFE066), // 노랑
                const Color(0x1569DB7C), // 초록
                const Color(0x1574C0FC), // 하늘
                const Color(0x189775FA), // 보라
                const Color(0x12F783AC), // 핑크
              ],
              stops: const [0.0, 0.35, 0.5, 0.58, 0.66, 0.74, 0.82, 0.90, 1.0],
            ),
          ),
        ),
        child,
      ],
    );
  }
}

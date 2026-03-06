import 'dart:ui';
import 'package:flutter/material.dart';

/// 글래스모피즘 카드 위젯
/// borderRadius를 BoxDecoration에 포함하여 테두리 일관성 확보
Widget glassCard({required Widget child, EdgeInsetsGeometry? padding}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(16),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Container(
        padding: padding ?? const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white.withOpacity(0.05), Colors.transparent],
          ),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: child,
      ),
    ),
  );
}

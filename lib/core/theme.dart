import 'package:flutter/material.dart';

/// PrismQuant 테마 정의
/// colorScheme 기반으로 다크 테마 일관성 유지

class AppTheme {
  AppTheme._();

  static const Color primary = Colors.cyanAccent;
  static const Color secondary = Colors.purpleAccent;
  static const Color accent = Colors.pinkAccent;

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF000000),
      fontFamily: 'Pretendard', // 미등록 시 시스템 기본 폰트 사용
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: secondary,
        surface: Color(0xFF0A0A0A),
      ),
    );
  }
}

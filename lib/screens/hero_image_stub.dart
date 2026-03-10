import 'package:flutter/material.dart';

/// 모바일/데스크톱: Image.asset 사용 (Web은 hero_image_web.dart의 iframe 사용)
Widget buildHeroImage() {
  return Image.asset(
    'assets/images/PrismQ-Photoroom_test.png',
    width: 520,
    fit: BoxFit.contain,
    errorBuilder: (context, error, stackTrace) => const Icon(
      Icons.image_not_supported,
      size: 100,
      color: Colors.white24,
    ),
  );
}
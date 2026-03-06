import 'package:flutter/material.dart';

/// 모바일/데스크톱: Image.asset 사용
Widget buildHeroImage() {
  return Image.asset(
    'assets/images/PrismQ-Photoroom.png',
    width: 600,
    fit: BoxFit.contain,
    errorBuilder: (context, error, stackTrace) => const Icon(
      Icons.image_not_supported,
      size: 100,
      color: Colors.white24,
    ),
  );
}

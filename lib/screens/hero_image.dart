import 'package:flutter/material.dart';
import 'hero_image_stub.dart' if (dart.library.html) 'hero_image_web.dart' as impl;

/// 플랫폼별 Hero 이미지 (웹: 네이티브 img, 기타: Image.asset)
Widget buildHeroImage() => impl.buildHeroImage();

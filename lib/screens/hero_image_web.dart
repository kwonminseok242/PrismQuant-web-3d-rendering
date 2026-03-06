import 'dart:html' as html;
import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';

bool _viewRegistered = false;

/// 웹 전용: 네이티브 <img> 사용 (ImageDecoder API 우회)
Widget buildHeroImage() {
  const viewType = 'hero-prismq-photoroom-image';
  if (!_viewRegistered) {
    ui_web.platformViewRegistry.registerViewFactory(
      viewType,
      (int viewId) {
        final img = html.ImageElement()
          ..src = '/assets/assets/images/PrismQ-Photoroom.png'
          ..style.width = '600px'
          ..style.height = '450px'
          ..style.backgroundColor = 'transparent'
          ..style.display = 'block'
          ..style.objectFit = 'contain';
        return img;
      },
    );
    _viewRegistered = true;
  }
  return SizedBox(
    width: 600,
    height: 450,
    child: HtmlElementView(viewType: viewType),
  );
}

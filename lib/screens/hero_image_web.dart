import 'dart:html' as html;
import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';

bool _viewRegistered = false;

/// 웹 전용: PrismQ.html을 iframe으로 임베딩
/// - src: 'PrismQ.html' (web/ 루트 기준 상대경로)
/// - pointer-events: none (장식 요소, 클릭 이벤트 Flutter로 통과)
/// - sandbox: allow-scripts allow-same-origin (Three.js CDN 로드 허용)
Widget buildHeroImage() {
  const viewType = 'hero-prismq-iframe';
  if (!_viewRegistered) {
    ui_web.platformViewRegistry.registerViewFactory(
      viewType,
      (int viewId) {
        final iframe = html.IFrameElement()
          ..src = 'PrismQ.html'
          ..style.width = '520px'
          ..style.height = '520px'
          ..style.border = 'none'
          ..style.pointerEvents = 'none'
          ..style.backgroundColor = 'transparent'
          ..setAttribute('sandbox', 'allow-scripts allow-same-origin');
        return iframe;
      },
    );
    _viewRegistered = true;
  }
  return const SizedBox(
    width: 520,
    height: 520,
    child: HtmlElementView(viewType: viewType),
  );
}
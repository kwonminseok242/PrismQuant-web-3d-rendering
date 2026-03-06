/// PrismQuant Dashboard 상수 정의
/// 백엔드 연동 시 API base URL 등으로 확장 가능

class AppConstants {
  AppConstants._();

  /// 반응형 브레이크포인트 (px)
  static const double desktopBreakpoint = 800;

  /// 스크롤 시 네비게이션 블러 적용 임계값
  static const double scrollBlurThreshold = 50;

  /// 에셋 경로 (프로젝트 루트 PrismQ.png 우선, 웹 호환)
  static const String heroImagePath = 'PrismQ.png';
}

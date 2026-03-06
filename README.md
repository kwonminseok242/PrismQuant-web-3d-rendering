# 🖥️ PrismQuant-dashboard

Flutter 기반 PrismQuant 자동매매 대시보드
<p align="center">
  <strong>PrismQuant 시스템의 모든 자산과 전략을 한눈에 제어하는 고성능 트레이딩 대시보드</strong><br>
  웹 소켓 기반의 실시간 시세 반영 및 직관적인 전략 설정 인터페이스를 제공합니다.
</p>

---

## ✨ Key Capabilities

| 기능 | 상세 설명 |
| :--- | :--- |
| **📈 Live Monitor** | 실시간 포지션 평단가, 자산 가치, 미실현 손익 실시간 트래킹 |
| **⚙️ Strategy Control** | 익절/손절(0.1% 단위), 레버리지, 분할 매수 횟수 실시간 조정 |
| **🔔 Alert Center** | 디스코드, 텔레그램 알림 채널 통합 관리 및 봇 상태 리포트 |
| **🔐 Secure Auth** | Google OAuth 2.0 및 2단계 인증(2FA)을 통한 철저한 관리자 보안 |

## 실행 방법

```bash
# 의존성 설치
flutter pub get

# 웹 실행
flutter run -d chrome

# 또는 특정 디바이스
flutter run -d web-server --web-port=8080
```

## 프로젝트 구조

```
lib/
├── main.dart              # 앱 진입점
├── app.dart               # MaterialApp, 테마
├── core/
│   ├── theme.dart         # 색상, 폰트
│   └── constants.dart     # 브레이크포인트 등
├── widgets/
│   ├── glass_card.dart
│   └── floating_widget.dart
├── screens/
│   ├── main_screen.dart
│   ├── landing_page.dart
│   ├── dashboard_view.dart
│   ├── analytics_view.dart
│   ├── api_management_view.dart
│   ├── strategy_market_view.dart
│   └── settings_view.dart
└── services/
    └── mock_data_service.dart   # 백엔드 연동 시 교체
```

## 백엔드 연동

- `lib/services/mock_data_service.dart`: Mock 데이터. 실제 API 호출로 교체 예정
- API 관리 폼: 유효성 검사 적용, 제출 시 백엔드 엔드포인트 호출 필요
- 전략 설정 모달: 투자 비중/레버리지 저장 API 연동 필요

## 기획서

`docs/PLANNING.md` 참고
# PrismQuant-web-3d-rendering

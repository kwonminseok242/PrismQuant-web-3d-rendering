# PrismQuant Dashboard 기획서

> Flutter 기반 PrismQuant 대시보드 개선 및 추가 개발 계획

---

## 📋 목차

0. [프론트엔드 컨셉 명세서](#0-프론트엔드-컨셉-명세서)
1. [현재 상태 요약](#1-현재-상태-요약)
2. [버그 및 수정 필요 사항](#2-버그-및-수정-필요-사항)
3. [UX/UI 개선](#3-uxui-개선)
4. [아키텍처 및 코드 품질](#4-아키텍처-및-코드-품질)
5. [기능 추가 제안](#5-기능-추가-제안)
6. [구현 우선순위](#6-구현-우선순위)
7. [구현 전 확인·결정 사항](#7-구현-전-확인결정-사항)

---

## 0. 프론트엔드 컨셉 명세서

> PrismQuant 웹사이트 구축을 위한 프론트엔드 컨셉 및 요구사항 정의

### 프로젝트 개요

| 항목 | 내용 |
|------|------|
| **프로젝트명** | PrismQuant (프리즘퀀트) |
| **서비스 목적** | 사용자가 복잡한 코딩 없이 해외 가상화폐 거래소(OKX, Bybit 등) API 키만 등록하면, PrismQuant의 독자적인 **ICE 전략** 및 기타 전략을 통해 24시간 자동매매를 실행해 주는 B2C SaaS 웹 서비스 |
| **핵심 차별점** | 오직 PrismQuant에서만 사용할 수 있는 **독점적인 ICE 전략** 제공 |

### 시스템 아키텍처 (중요)

- **자체 서버에서 차트 데이터를 분석하지 않음**
- **흐름**: TradingView 전략 얼러트(Webhook) → PrismQuant 서버 수신 → 사용자 등록 거래소 API로 매수/매도 주문 실행
- UI/UX는 이 흐름을 **직관적으로** 보여주어야 함

### 디자인 무드 및 테마 (UI/UX)

| 구분 | 명세 |
|------|------|
| **테마** | 신뢰감 있고 세련된 **다크 모드(Dark Mode)** 기반. 포인트 컬러는 신뢰를 주는 블루 또는 브랜드 로고 컬러 |
| **분위기** | 미래지향적, 신비로우면서 고급스러움. 홀로그램 빛이 감도는 프리즘, 메탈릭 질감, 다크 배경 |
| **톤** | 전문적(Professional), 데이터 중심(Data-driven), 깔끔한(Clean) |
| **애니메이션** | 과하지 않게. 실시간 데이터가 잘 보이는 대시보드 형태 지향 |

### 핵심 페이지 및 기능 요구사항

#### 1. 랜딩 페이지 (Landing Page)

- **히어로 섹션**: "당신의 API로 완성되는 완벽한 자동매매, 독점적인 ICE 전략을 경험하세요." 등 카피라이팅
- **전략 소개 (ICE Strategy)**: 타 서비스와 차별화되는 ICE 전략의 백테스트 결과, 승률, 최대 연속 진입(예: 13회) 등 리스크 관리 능력을 **시각적 차트**로 강조
- **작동 방식 설명**: 3단계 프로세스를 인포그래픽으로 표현  
  1. 거래소 API 등록 → 2. 전략 선택 → 3. TradingView 웹훅 연동으로 24시간 자동매매 실행

#### 2. 유저 대시보드 (User Dashboard - 로그인 후)

- **요약 위젯**: 총 자산(Total Balance), 일일/주간/월간 수익률, 현재 실행 중인 전략 수
- **최근 거래 내역**: 웹훅을 통해 실행된 최근 매수/매도 포지션 진입/청산 로그 (시간, 코인, 포지션, 수익)

#### 3. 거래소 API 관리 페이지 (API Management)

- **보안 강조 UI**: 사용자의 API 키가 암호화되어 안전하게 저장됨을 시각적으로 강조
- **입력 폼**: 거래소 선택(Dropdown: OKX, Bybit), API Key, Secret Key, Passphrase 입력란
- **연결 상태**: '연결됨(Connected/Green)', '연결 끊김(Disconnected/Red)' 상태 표시 위젯

#### 4. 전략 마켓/설정 페이지 (Strategy & Execution)

- **전략 리스트**: 'ICE Strategy V7 (독점)', '기타 전략 1', '기타 전략 2'를 카드 형태로 나열
- **설정 모달**: 전략 활성화 시 **투자 비중**(시드의 몇 % 할당), **레버리지 배율** 등을 슬라이더/입력창으로 직관적 설정

### 개발 및 컴포넌트 지침

| 항목 | 요구사항 |
|------|----------|
| **프레임워크** | Flutter (웹/앱) |
| **반응형** | **필수** — 모바일에서도 대시보드 확인 가능해야 함 |
| **유효성 검사** | API 키 입력 시 **빈 값 방지** — 프론트엔드 단 Validation 필수 |

---

## 1. 현재 상태 요약

### ✅ 잘 구현된 부분
- **랜딩 페이지**: Hero 섹션, 아키텍처 소개, 글래스모피즘 카드
- **네비게이션**: 스크롤 시 블러 효과, 로그인/로그아웃 플로우
- **대시보드**: 요약 카드, 거래 내역 테이블
- **수익 분석**: 통계 카드, 막대 차트, 코인별 비중
- **API 관리**: 폼 UI, 연결 상태 표시
- **전략 마켓**: 전략 카드, 설정 모달
- **설정**: 사이드바, 프로필 폼

### ⚠️ 개선 필요
- 단일 파일에 모든 위젯 집중 (약 900줄+)
- 일부 버그 및 미완성 로직
- 모바일 네비게이션 미흡

---

## 2. 버그 및 수정 필요 사항

### 🔴 Critical (즉시 수정 권장)

| 항목 | 현재 상태 | 수정 방안 |
|------|----------|----------|
| **Hero 이미지 로드 실패** | `Image.network('PrismQ.png')` — URL이 아님 | `Image.asset('assets/images/PrismQ.png')` 사용 + `pubspec.yaml`에 assets 등록 |
| **로고 탭 시 로그아웃** | `GestureDetector(onTap: _logout)` — 의도 불명확 | 로고 탭 → 홈/대시보드로 이동, 로그아웃은 별도 버튼만 |
| **미사용 import** | `import 'dart:math' as math;` | 제거 |

### 🟡 Medium (기능 보완)

| 항목 | 현재 상태 | 수정 방안 |
|------|----------|----------|
| **거래소 선택 UI 없음** | `ApiManagementView`에 `exchange = 'OKX'`만 있고 UI 없음 | DropdownButton으로 OKX, Bybit 등 선택 가능하게 |
| **설정 사이드바 비활성** | '프로필 정보'만 표시, 나머지 탭 클릭 시 반응 없음 | 각 탭 클릭 시 해당 설정 패널로 전환 |
| **Pretendard 폰트 미등록** | `fontFamily: 'Pretendard'` 사용 중 | `pubspec.yaml`에 폰트 등록 또는 fallback 지정 |

### 🟢 Low (개선 권장)

| 항목 | 현재 상태 | 수정 방안 |
|------|----------|----------|
| **glassCard border radius** | `ClipRRect`에만 borderRadius, `Container` border는 각진 모서리 | `BoxDecoration`에 `borderRadius` 추가 |
| **DataTable 고정 너비** | 가로 스크롤 시 컬럼 너비 비일관 | `DataColumn`에 `numeric: true` 또는 고정 너비 지정 |

---

## 3. UX/UI 개선

### 3.1 모바일 네비게이션
- **현재**: `isDesktop`일 때만 네비 메뉴(대시보드, 수익 분석 등) 표시
- **문제**: 모바일에서 해당 메뉴 접근 불가
- **제안**: 햄버거 메뉴(☰) + Drawer 또는 하단 네비게이션 바

### 3.2 로딩 및 에러 상태
- **현재**: API 호출, 데이터 fetch 시 로딩/에러 UI 없음
- **제안**: 
  - `FutureBuilder` 또는 `StreamBuilder` + `CircularProgressIndicator`
  - `errorBuilder` 패턴으로 에러 시 재시도 버튼

### 3.3 접근성(A11y)
- **제안**: 
  - `Semantics` 위젯으로 스크린 리더 지원
  - 버튼/링크에 `semanticsLabel` 추가
  - 포커스 순서 검토

### 3.4 다크 테마 일관성
- **현재**: 대체로 일관적이나 `Colors.grey[900]` 등 하드코딩
- **제안**: `ThemeData` 확장으로 `colorScheme` 기반 색상 체계 정리

---

## 4. 아키텍처 및 코드 품질

### 4.1 파일 분리 (권장 구조)

```
lib/
├── main.dart                 # 앱 진입점
├── app.dart                  # MaterialApp, 테마
├── core/
│   ├── theme.dart            # 색상, 폰트 상수
│   └── constants.dart       # 브레이크포인트 등
├── widgets/
│   ├── glass_card.dart      # glassCard
│   └── floating_widget.dart # FloatingWidget
├── screens/
│   ├── main_screen.dart     # MainScreen + 네비게이션
│   ├── landing_page.dart
│   ├── dashboard_view.dart
│   ├── analytics_view.dart
│   ├── api_management_view.dart
│   ├── strategy_market_view.dart
│   └── settings_view.dart
└── models/                  # (향후) Trade, Strategy 등
```

### 4.2 상태 관리
- **현재**: `setState` 기반 단일 위젯 트리
- **단기**: 유지 가능 (규모가 작음)
- **중기**: Provider, Riverpod, Bloc 등 도입 검토 (API 연동, 실시간 데이터 시)

### 4.3 의존성
- **필수**: `flutter`, `dart:ui` (BackdropFilter)
- **선택**: 
  - `fl_chart` — 수익 차트 고급화
  - `go_router` — 라우팅 분리
  - `cached_network_image` — 네트워크 이미지 캐싱

---

## 5. 기능 추가 제안

### 5.1 Phase 1 (MVP 보완)
- [x] Hero 이미지 asset 등록 및 표시
- [x] 로고 탭 동작 수정 (홈 이동)
- [x] API 관리 화면에 거래소 선택 드롭다운
- [x] 설정 사이드바 탭 전환 (프로필/보안/알림/결제)
- [x] 모바일용 햄버거 메뉴 + Drawer
- [x] 랜딩 ICE 전략 시각적 차트 섹션 (승률, 최대 연속 진입 13회 등)
- [x] 대시보드 일일/주간/월간 수익률 위젯
- [x] 전략 설정 모달: 투자 비중·레버리지 슬라이더/입력창 UI

### 5.2 Phase 2 (데이터 연동 준비)
- [ ] Mock 데이터를 별도 서비스/레포지토리로 분리
- [ ] 로딩/에러 상태 UI 패턴 적용
- [ ] 폼 유효성 검사 (API Key, 이메일 등)

### 5.3 Phase 3 (실제 백엔드 연동)
- [ ] FastAPI 백엔드 연동 (Phase 2 코어 엔진)
- [ ] JWT 인증 플로우
- [ ] WebSocket 실시간 거래 로그
- [ ] API Key 암호화 저장 API 호출

### 5.4 Phase 4 (고급 기능)
- [ ] 차트 라이브러리(fl_chart)로 PnL 시계열 차트
- [ ] 다국어(i18n) 지원
- [ ] 다크/라이트 테마 토글

---

## 6. 구현 우선순위

| 순위 | 작업 | 예상 공수 | 비고 |
|------|------|----------|------|
| 1 | Hero 이미지 수정 (asset) | 0.5h | Critical |
| 2 | 로고 탭 → 홈 이동, 로그아웃 분리 | 0.5h | Critical |
| 3 | 미사용 import 제거 | 0.1h | Critical |
| 4 | API 관리 거래소 드롭다운 | 1h | Medium |
| 5 | 설정 사이드바 탭 전환 | 1h | Medium |
| 6 | 모바일 Drawer 네비게이션 | 2h | UX |
| 7 | glassCard borderRadius 수정 | 0.5h | Low |
| 8 | 파일 분리 (위젯/스크린) | 2h | 아키텍처 |
| 9 | Pretendard 폰트 또는 fallback | 1h | Medium |

---

## 7. 구현 전 확인·결정 사항

> 구현 진행 전 검토된 사항 및 결정 내용 (2026-03-03 반영)

### 7.1 프로젝트 구조
- **상태**: Flutter 프로젝트(`lib/`, `pubspec.yaml` 등) 미존재
- **결정**: 프로젝트 루트(`Dashboard/`)에서 Flutter 프로젝트 새로 생성 후 구현

### 7.2 Hero 이미지 경로
- **현재**: `PrismQ.png`가 `Dashboard/PrismQ.png`에 위치
- **권장**: `assets/images/PrismQ.png` 사용. `assets/images/` 폴더 생성 후 이미지 이동 및 `pubspec.yaml`에 assets 등록

### 7.3 컨셉 명세서 vs Phase 1 범위 (결정 반영)

| 항목 | 컨셉 명세서 | Phase 1 반영 결정 |
|------|-------------|-------------------|
| **랜딩 ICE 전략 시각적 차트** | 백테스트 결과, 승률, 최대 연속 진입(13회) 시각적 차트 | ✅ Phase 1에 포함 |
| **대시보드 일일/주간/월간 수익률** | 총 자산, 일일/주간/월간 수익률 | ✅ Phase 1에 포함 |
| **전략 설정 모달 슬라이더** | 투자 비중, 레버리지 배율 슬라이더/입력창 | ✅ Phase 1에 포함 |

### 7.4 백엔드 연동 대비
- Mock 데이터를 서비스/레포지토리 레이어로 분리
- 향후 실제 API 호출로 교체 가능한 구조로 구현

---

## 📌 다음 단계

1. **사용자 승인**: 위 기획서 검토 후 수락/수정 요청
2. **코드 작성**: 승인된 항목부터 우선순위대로 구현
3. **테스트**: Flutter `flutter run -d chrome` 등으로 웹/앱 동작 확인

---

*작성일: 2026-03-03 | PrismQuant Dashboard*

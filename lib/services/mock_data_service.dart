/// Mock 데이터 서비스
/// 백엔드 연동 시 실제 API 호출로 교체
/// 예: class ApiDataService implements DataService { ... }

class MockDataService {
  static final MockDataService _instance = MockDataService._();
  factory MockDataService() => _instance;
  MockDataService._();

  // 대시보드 요약
  String get totalBalance => '\$ 24,500.00';
  String get dailyRoi => '+2.1%';
  String get weeklyRoi => '+5.8%';
  String get monthlyRoi => '+12.4%';
  String get monthlyRoiAmount => '+\$3,038.00';
  String get activeStrategy => 'ICE Strategy V7';
  String get strategyDetail => '비중: 100% | 레버리지: 3x';
  String get exchangeBadge => '연결됨 (OKX)';

  // ICE 전략 시각화
  double get iceWinRate => 0.784;
  int get iceMaxConsecutiveEntries => 13;
  double get iceMdd => 0.082;

  // 거래 내역
  List<Map<String, String>> get recentTrades => [
        {
          'time': '2026-03-02 23:45',
          'pair': 'BTC/USDT',
          'position': 'LONG',
          'entry': '\$64,200',
          'pnl': '+2.4%',
          'status': 'Closed',
        },
        {
          'time': '2026-03-02 18:20',
          'pair': 'ETH/USDT',
          'position': 'SHORT',
          'entry': '\$3,450',
          'pnl': '+1.1%',
          'status': 'Closed',
        },
        {
          'time': '2026-03-02 14:10',
          'pair': 'SOL/USDT',
          'position': 'LONG',
          'entry': '\$142.5',
          'pnl': '-0.5%',
          'status': 'Closed',
        },
        {
          'time': '2026-03-02 09:05',
          'pair': 'BTC/USDT',
          'position': 'LONG',
          'entry': '\$63,800',
          'pnl': '+4.2%',
          'status': 'Active',
        },
      ];

  // API 연결 상태
  bool get isApiConnected => true;

  // 전략 목록
  List<Map<String, dynamic>> get strategies => [
        {
          'name': 'ICE Strategy V7',
          'badge': '독점 제공',
          'desc':
              '추세 추종 및 역추세 스위칭 알고리즘. 최대 13회 연속 진입 방어.',
          'winRate': '78.4%',
          'mdd': '8.2%',
          'color': 'purple',
          'isActive': true,
        },
        {
          'name': 'Alpha Trend',
          'badge': '안정형',
          'desc':
              '이동평균선 및 거래량 다이버전스를 활용한 중장기 추세 추종 전략.',
          'winRate': '62.1%',
          'mdd': '12.5%',
          'color': 'cyan',
          'isActive': false,
        },
        {
          'name': 'Micro Scalper',
          'badge': '고위험',
          'desc':
              '1분봉 이하 타임프레임에서 오더북 불균형을 노리는 초단타.',
          'winRate': '55.8%',
          'mdd': '24.1%',
          'color': 'pink',
          'isActive': false,
        },
      ];
}

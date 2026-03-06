import 'package:flutter/material.dart';
import '../widgets/glass_card.dart';

class AnalyticsView extends StatelessWidget {
  final bool isDesktop;

  const AnalyticsView({Key? key, required this.isDesktop}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1200),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '수익 분석 (Analytics)',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '알고리즘의 누적 성과와 통계 지표를 다각도로 분석합니다.',
              style: TextStyle(color: Colors.grey[400], fontSize: 14),
            ),
            const SizedBox(height: 32),
            GridView.count(
              crossAxisCount: isDesktop ? 4 : 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 2.5,
              children: [
                _buildStatCard('승률 (Win Rate)', '72.5%', Colors.cyanAccent),
                _buildStatCard('손익비 (Profit Factor)', '1.84', Colors.purpleAccent),
                _buildStatCard('최대 낙폭 (MDD)', '6.2%', Colors.pinkAccent),
                _buildStatCard('총 거래 횟수', '1,204', Colors.white),
              ],
            ),
            const SizedBox(height: 32),
            isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 2, child: _buildChartArea()),
                      const SizedBox(width: 24),
                      Expanded(flex: 1, child: _buildCoinBreakdown()),
                    ],
                  )
                : Column(
                    children: [
                      _buildChartArea(),
                      const SizedBox(height: 24),
                      _buildCoinBreakdown(),
                    ],
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return glassCard(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.grey[500],
              fontSize: 10,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 24,
              fontWeight: FontWeight.w300,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartArea() {
    return glassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '주간 PnL 히스토리',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w300,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white24),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  '이번 주',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 200,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildBar('Mon', 0.4, false),
                _buildBar('Tue', 0.15, true),
                _buildBar('Wed', 0.7, false),
                _buildBar('Thu', 1.0, false),
                _buildBar('Fri', 0.25, false),
                _buildBar('Sat', 0.08, true),
                _buildBar('Sun', 0.5, false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBar(String day, double heightRatio, bool isNegative) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 30,
          height: 150 * heightRatio,
          decoration: BoxDecoration(
            color: isNegative
                ? Colors.pinkAccent.withOpacity(0.3)
                : Colors.cyanAccent.withOpacity(0.3),
            border: Border(
              top: BorderSide(
                color: isNegative ? Colors.pinkAccent : Colors.cyanAccent,
                width: 2,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          day,
          style: TextStyle(color: Colors.grey[500], fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildCoinBreakdown() {
    return glassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '코인별 수익 비중',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: 24),
          _buildCoinLine('BTC', 0.45, Colors.cyanAccent),
          const SizedBox(height: 16),
          _buildCoinLine('ETH', 0.30, Colors.purpleAccent),
          const SizedBox(height: 16),
          _buildCoinLine('SOL', 0.15, Colors.pinkAccent),
          const SizedBox(height: 16),
          _buildCoinLine('기타', 0.10, Colors.grey),
        ],
      ),
    );
  }

  Widget _buildCoinLine(String coin, double percent, Color color) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              coin,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
            Text(
              '${(percent * 100).toInt()}%',
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 12,
                fontFamily: 'monospace',
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: percent,
          backgroundColor: Colors.white.withOpacity(0.1),
          valueColor: AlwaysStoppedAnimation<Color>(color),
          minHeight: 6,
          borderRadius: BorderRadius.circular(3),
        ),
      ],
    );
  }
}

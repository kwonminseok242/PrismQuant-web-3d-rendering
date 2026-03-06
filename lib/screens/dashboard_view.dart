import 'package:flutter/material.dart';
import '../services/mock_data_service.dart';
import '../widgets/glass_card.dart';

class DashboardView extends StatelessWidget {
  final bool isDesktop;

  const DashboardView({Key? key, required this.isDesktop}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final mock = MockDataService();

    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1200),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '대시보드 오버뷰',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w300,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 32),
            isDesktop
                ? LayoutBuilder(
                    builder: (context, constraints) {
                      final cardWidth = (constraints.maxWidth - 96) / 5;
                      if (cardWidth < 140) {
                        return Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            _buildSummaryCard(
                              Icons.account_balance_wallet,
                              Colors.purpleAccent,
                              '총 운용 자산',
                              mock.totalBalance,
                              badge: mock.exchangeBadge,
                            ),
                            _buildSummaryCard(
                              Icons.trending_up,
                              Colors.cyanAccent,
                              '일일 수익률',
                              mock.dailyRoi,
                            ),
                            _buildSummaryCard(
                              Icons.bar_chart,
                              Colors.cyanAccent,
                              '주간 수익률',
                              mock.weeklyRoi,
                            ),
                            _buildSummaryCard(
                              Icons.show_chart,
                              Colors.cyanAccent,
                              '월간 수익률',
                              mock.monthlyRoi,
                              subText: mock.monthlyRoiAmount,
                            ),
                            _buildSummaryCard(
                              Icons.data_usage,
                              Colors.pinkAccent,
                              '실행 중인 전략',
                              mock.activeStrategy,
                              subText: mock.strategyDetail,
                            ),
                          ],
                        );
                      }
                      return Row(
                        children: [
                          Expanded(
                            child: _buildSummaryCard(
                              Icons.account_balance_wallet,
                              Colors.purpleAccent,
                              '총 운용 자산 (Total Balance)',
                              mock.totalBalance,
                              badge: mock.exchangeBadge,
                            ),
                          ),
                          const SizedBox(width: 24),
                          Expanded(
                            child: _buildSummaryCard(
                              Icons.trending_up,
                              Colors.cyanAccent,
                              '일일 수익률 (Daily ROI)',
                              mock.dailyRoi,
                            ),
                          ),
                          const SizedBox(width: 24),
                          Expanded(
                            child: _buildSummaryCard(
                              Icons.bar_chart,
                              Colors.cyanAccent,
                              '주간 수익률 (Weekly ROI)',
                              mock.weeklyRoi,
                            ),
                          ),
                          const SizedBox(width: 24),
                          Expanded(
                            child: _buildSummaryCard(
                              Icons.show_chart,
                              Colors.cyanAccent,
                              '월간 수익률 (Monthly ROI)',
                              mock.monthlyRoi,
                              subText: mock.monthlyRoiAmount,
                            ),
                          ),
                          const SizedBox(width: 24),
                          Expanded(
                            child: _buildSummaryCard(
                              Icons.data_usage,
                              Colors.pinkAccent,
                              '실행 중인 전략',
                              mock.activeStrategy,
                              subText: mock.strategyDetail,
                            ),
                          ),
                        ],
                      );
                    },
                  )
                : Column(
                    children: [
                      _buildSummaryCard(
                        Icons.account_balance_wallet,
                        Colors.purpleAccent,
                        '총 운용 자산 (Total Balance)',
                        mock.totalBalance,
                        badge: mock.exchangeBadge,
                      ),
                      const SizedBox(height: 16),
                      _buildSummaryCard(
                        Icons.trending_up,
                        Colors.cyanAccent,
                        '일일 수익률 (Daily ROI)',
                        mock.dailyRoi,
                      ),
                      const SizedBox(height: 16),
                      _buildSummaryCard(
                        Icons.bar_chart,
                        Colors.cyanAccent,
                        '주간 수익률 (Weekly ROI)',
                        mock.weeklyRoi,
                      ),
                      const SizedBox(height: 16),
                      _buildSummaryCard(
                        Icons.show_chart,
                        Colors.cyanAccent,
                        '월간 수익률 (Monthly ROI)',
                        mock.monthlyRoi,
                        subText: mock.monthlyRoiAmount,
                      ),
                      const SizedBox(height: 16),
                      _buildSummaryCard(
                        Icons.data_usage,
                        Colors.pinkAccent,
                        '실행 중인 전략',
                        mock.activeStrategy,
                        subText: mock.strategyDetail,
                      ),
                    ],
                  ),
            const SizedBox(height: 40),
            glassCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          '최근 거래 내역 (Webhook Log)',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        Text(
                          '전체 보기',
                          style: TextStyle(
                            color: Colors.cyanAccent,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 1,
                    color: Colors.white.withOpacity(0.05),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      headingTextStyle: TextStyle(
                        color: Colors.grey[400],
                        fontWeight: FontWeight.w300,
                      ),
                      dataTextStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w300,
                      ),
                      dividerThickness: 0.5,
                      columns: const [
                        DataColumn(label: Text('시간')),
                        DataColumn(label: Text('코인')),
                        DataColumn(label: Text('포지션')),
                        DataColumn(label: Text('진입가')),
                        DataColumn(label: Text('수익률')),
                        DataColumn(label: Text('상태')),
                      ],
                      rows: mock.recentTrades.map((t) {
                        return _buildTradeRow(
                          t['time']!,
                          t['pair']!,
                          t['position']!,
                          t['entry']!,
                          t['pnl']!,
                          t['status']!,
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(
    IconData icon,
    Color color,
    String title,
    String value, {
    String? badge,
    String? subText,
  }) {
    return glassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              if (badge != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.cyanAccent.withOpacity(0.1),
                    border: Border.all(
                      color: Colors.cyanAccent.withOpacity(0.2),
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    badge,
                    style: const TextStyle(
                      color: Colors.cyanAccent,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 14,
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Flexible(
                child: Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w300,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (subText != null) ...[
                const SizedBox(width: 8),
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 4.0),
                    child: Text(
                      subText,
                      style: TextStyle(
                        color: subText.startsWith('+')
                            ? Colors.cyanAccent
                            : Colors.grey[500],
                        fontSize: 12,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  DataRow _buildTradeRow(
    String time,
    String pair,
    String pos,
    String entry,
    String pnl,
    String status,
  ) {
    bool isLong = pos == 'LONG';
    bool isPos = pnl.startsWith('+');
    bool isActive = status == 'Active';

    return DataRow(
      cells: [
        DataCell(Text(time, style: TextStyle(color: Colors.grey[400]))),
        DataCell(Text(pair, style: const TextStyle(fontWeight: FontWeight.w500))),
        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: isLong
                  ? Colors.cyanAccent.withOpacity(0.1)
                  : Colors.pinkAccent.withOpacity(0.1),
              border: Border.all(
                color: isLong
                    ? Colors.cyanAccent.withOpacity(0.2)
                    : Colors.pinkAccent.withOpacity(0.2),
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              pos,
              style: TextStyle(
                color: isLong ? Colors.cyanAccent : Colors.pinkAccent,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        DataCell(Text(entry)),
        DataCell(
          Text(
            pnl,
            style: TextStyle(
              color: isPos ? Colors.cyanAccent : Colors.pinkAccent,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        DataCell(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isActive) ...[
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: Colors.purpleAccent,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
              ],
              Text(
                status,
                style: TextStyle(
                  color: isActive ? Colors.purpleAccent : Colors.grey[500],
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

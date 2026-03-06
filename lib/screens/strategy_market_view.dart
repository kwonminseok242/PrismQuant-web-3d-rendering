import 'package:flutter/material.dart';
import '../services/mock_data_service.dart';
import '../widgets/glass_card.dart';

class StrategyMarketView extends StatelessWidget {
  final bool isDesktop;

  const StrategyMarketView({Key? key, required this.isDesktop}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final strategies = MockDataService().strategies;

    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1200),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '전략 마켓 및 설정',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '포트폴리오에 맞는 전략을 선택하고 투자 비중을 설정하세요.',
              style: TextStyle(color: Colors.grey[400], fontSize: 14),
            ),
            const SizedBox(height: 32),
            isDesktop
                ? Row(
                    children: strategies.asMap().entries.map((e) {
                      final i = e.key;
                      final s = e.value;
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: i < strategies.length - 1 ? 24 : 0,
                          ),
                          child: _buildStrategyCard(context, s),
                        ),
                      );
                    }).toList(),
                  )
                : Column(
                    children: strategies.asMap().entries.map((e) {
                      final i = e.key;
                      final s = e.value;
                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: i < strategies.length - 1 ? 24 : 0,
                        ),
                        child: _buildStrategyCard(context, s),
                      );
                    }).toList(),
                  ),
          ],
        ),
      ),
    );
  }

  Color _colorFromString(String colorName) {
    switch (colorName) {
      case 'purple':
        return Colors.purpleAccent;
      case 'cyan':
        return Colors.cyanAccent;
      case 'pink':
        return Colors.pinkAccent;
      default:
        return Colors.grey;
    }
  }

  Widget _buildStrategyCard(BuildContext context, Map<String, dynamic> s) {
    final color = _colorFromString(s['color'] as String);
    final isActive = s['isActive'] as bool;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: isActive ? color.withOpacity(0.5) : Colors.white.withOpacity(0.05),
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: isActive
            ? [BoxShadow(color: color.withOpacity(0.15), blurRadius: 30)]
            : [],
      ),
      child: glassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                border: Border.all(color: color.withOpacity(0.3)),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                s['badge'] as String,
                style: TextStyle(
                  color: color,
                  fontSize: 10,
                  letterSpacing: 1,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              s['name'] as String,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              s['desc'] as String,
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 14,
                height: 1.5,
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 24),
            Container(height: 1, color: Colors.white.withOpacity(0.05)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '승률',
                      style: TextStyle(color: Colors.grey[500], fontSize: 12),
                    ),
                    Text(
                      s['winRate'] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'MDD',
                      style: TextStyle(color: Colors.grey[500], fontSize: 12),
                    ),
                    Text(
                      s['mdd'] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () => _showStrategyConfigModal(context, s, color, isActive),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isActive
                      ? Colors.white.withOpacity(0.1)
                      : Colors.white,
                  foregroundColor: isActive ? Colors.white : Colors.black,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                    side: isActive
                        ? BorderSide(color: Colors.white.withOpacity(0.1))
                        : BorderSide.none,
                  ),
                ),
                child: Text(isActive ? '설정 변경' : '이 전략 선택하기'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showStrategyConfigModal(
    BuildContext context,
    Map<String, dynamic> strategy,
    Color color,
    bool isActive,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => _StrategyConfigModalContent(
        strategyName: strategy['name'] as String,
        color: color,
      ),
    );
  }
}

class _StrategyConfigModalContent extends StatefulWidget {
  final String strategyName;
  final Color color;

  const _StrategyConfigModalContent({
    required this.strategyName,
    required this.color,
  });

  @override
  State<_StrategyConfigModalContent> createState() =>
      _StrategyConfigModalContentState();
}

class _StrategyConfigModalContentState extends State<_StrategyConfigModalContent> {
  double _allocationPercent = 100.0;
  int _leverage = 3;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${widget.strategyName} 설정',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.grey),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              '투자 비중 (%)',
              style: TextStyle(color: Colors.grey[400], fontSize: 14),
            ),
            Slider(
              value: _allocationPercent,
              min: 10,
              max: 100,
              divisions: 9,
              activeColor: widget.color,
              onChanged: (v) => setState(() => _allocationPercent = v),
            ),
            Text(
              '${_allocationPercent.toInt()}%',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              '레버리지 배율',
              style: TextStyle(color: Colors.grey[400], fontSize: 14),
            ),
            Slider(
              value: _leverage.toDouble(),
              min: 1,
              max: 10,
              divisions: 9,
              activeColor: widget.color,
              onChanged: (v) => setState(() => _leverage = v.toInt()),
            ),
            Text(
              '${_leverage}x',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: 백엔드 API 호출 - _allocationPercent, _leverage 전달
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.color,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: const Text('설정 저장'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../widgets/rotating_widget.dart';
import '../widgets/premium_hero_glow.dart';
import 'hero_image.dart';
import '../widgets/glass_card.dart';

class LandingPage extends StatelessWidget {
  final VoidCallback onLogin;
  final bool isDesktop;

  const LandingPage({
    Key? key,
    required this.onLogin,
    required this.isDesktop,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildHeroSection(context),
        _buildIceStrategySection(context),
        _buildArchitectureSection(context),
      ],
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.85,
      child: Stack(
        children: [
          Positioned(
            top: 100,
            left: 100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.withOpacity(0.15),
                    blurRadius: 150,
                    spreadRadius: 100,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 100,
            right: 100,
            child: Container(
              width: 500,
              height: 500,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.cyan.withOpacity(0.1),
                    blurRadius: 150,
                    spreadRadius: 150,
                  ),
                ],
              ),
            ),
          ),
          Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 1200),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: isDesktop
                  ? Row(
                      children: [
                        Expanded(flex: 5, child: _buildHeroText(context)),
                        Expanded(flex: 5, child: _buildHeroImage()),
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildHeroImage(),
                        const SizedBox(height: 40),
                        _buildHeroText(context),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroText(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Colors.cyanAccent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'EXCLUSIVE ICE STRATEGY',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 10,
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        Text(
          '당신의 API로 완성되는',
          style: TextStyle(
            fontSize: isDesktop ? 48 : 36,
            color: Colors.white,
            fontWeight: FontWeight.w300,
            height: 1.2,
          ),
        ),
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) => const LinearGradient(
            colors: [
              Colors.purpleAccent,
              Colors.cyanAccent,
              Colors.pinkAccent,
            ],
          ).createShader(bounds),
          child: Text(
            '완벽한 자동매매',
            style: TextStyle(
              fontSize: isDesktop ? 64 : 48,
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          '복잡한 코딩은 필요 없습니다. 거래소 API만 연결하면 PrismQuant의 독점적인 ICE 전략이 24시간 당신의 자산을 운용합니다.',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey[400],
            height: 1.6,
            fontWeight: FontWeight.w300,
          ),
        ),
        const SizedBox(height: 40),
        ElevatedButton(
          onPressed: onLogin,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '대시보드 시작하기',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              SizedBox(width: 8),
              Icon(Icons.arrow_forward, size: 18),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeroImage() {
    return PremiumHeroGlow(
      size: 520,
      child: RotatingWidget(
        duration: const Duration(seconds: 10),
        maxAngle: math.pi / 15, // 12° 좌우 흔들림
        child: buildHeroImage(),
      ),
    );
  }

  Widget _buildIceStrategySection(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.white.withOpacity(0.05))),
        color: Colors.white.withOpacity(0.01),
      ),
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              Text(
                'ICE STRATEGY',
                style: TextStyle(
                  color: Colors.cyanAccent,
                  letterSpacing: 4,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                '독점 전략, 리스크 관리의 극대화',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.w300,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                '백테스트 기반 검증된 성과. 최대 13회 연속 진입 방어로 변동성 시장에서도 안정적 운용.',
                style: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              isDesktop
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildIceStatCard('승률', '78.4%', Colors.cyanAccent),
                        const SizedBox(width: 24),
                        _buildIceStatCard(
                            '최대 연속 진입', '13회', Colors.purpleAccent),
                        const SizedBox(width: 24),
                        _buildIceStatCard('MDD', '8.2%', Colors.pinkAccent),
                      ],
                    )
                  : Column(
                      children: [
                        _buildIceStatCard('승률', '78.4%', Colors.cyanAccent),
                        const SizedBox(height: 16),
                        _buildIceStatCard(
                            '최대 연속 진입', '13회', Colors.purpleAccent),
                        const SizedBox(height: 16),
                        _buildIceStatCard('MDD', '8.2%', Colors.pinkAccent),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIceStatCard(String label, String value, Color color) {
    return glassCard(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.grey[500],
              fontSize: 12,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 28,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildArchitectureSection(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.white.withOpacity(0.05))),
        color: Colors.white.withOpacity(0.01),
      ),
      padding: const EdgeInsets.symmetric(vertical: 100),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              Text(
                'ARCHITECTURE',
                style: TextStyle(
                  color: Colors.cyanAccent,
                  letterSpacing: 4,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                '완전 자동화 프로세스',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.w300,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'TradingView의 정밀한 시그널이 당신의 거래소에서 즉각 실행됩니다.',
                style: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                ),
              ),
              const SizedBox(height: 60),
              isDesktop
                  ? Row(
                      children: [
                        Expanded(
                          child: _buildFeatureCard(
                            Icons.vpn_key,
                            Colors.purpleAccent,
                            '1. API 등록',
                            'OKX, Bybit 등 이용 중인 거래소의 API Key를 안전하게 암호화하여 등록합니다.',
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: _buildFeatureCard(
                            Icons.stacked_line_chart,
                            Colors.cyanAccent,
                            '2. 전략 선택',
                            '최대 13회 연속 진입 방어를 자랑하는 독점 ICE 전략 등 원하는 전략을 선택합니다.',
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: _buildFeatureCard(
                            Icons.flash_on,
                            Colors.pinkAccent,
                            '3. 24/7 자동 실행',
                            'TradingView Webhook을 통해 실시간 얼러트를 수신하고 서버가 주문을 체결합니다.',
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        _buildFeatureCard(
                          Icons.vpn_key,
                          Colors.purpleAccent,
                          '1. API 등록',
                          'OKX, Bybit 등 이용 중인 거래소의 API Key를 안전하게 암호화하여 등록합니다.',
                        ),
                        const SizedBox(height: 24),
                        _buildFeatureCard(
                          Icons.stacked_line_chart,
                          Colors.cyanAccent,
                          '2. 전략 선택',
                          '최대 13회 연속 진입 방어를 자랑하는 독점 ICE 전략 등 원하는 전략을 선택합니다.',
                        ),
                        const SizedBox(height: 24),
                        _buildFeatureCard(
                          Icons.flash_on,
                          Colors.pinkAccent,
                          '3. 24/7 자동 실행',
                          'TradingView Webhook을 통해 실시간 얼러트를 수신하고 서버가 주문을 체결합니다.',
                        ),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
      IconData icon, Color color, String title, String desc) {
    return glassCard(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 14,
              height: 1.6,
              fontWeight: FontWeight.w300,
            ),
          ),
        ],
      ),
    );
  }
}

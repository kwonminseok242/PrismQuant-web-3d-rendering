import 'package:flutter/material.dart';
import '../widgets/glass_card.dart';

class SettingsView extends StatefulWidget {
  final bool isDesktop;

  const SettingsView({Key? key, required this.isDesktop}) : super(key: key);

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  String _activeTab = 'profile';

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1000),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '계정 설정',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '보안, 알림 및 구독 플랜을 관리하세요.',
              style: TextStyle(color: Colors.grey[400], fontSize: 14),
            ),
            const SizedBox(height: 32),
            widget.isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 1, child: _buildSidebar()),
                      const SizedBox(width: 32),
                      Expanded(flex: 2, child: _buildSettingsContent()),
                    ],
                  )
                : Column(
                    children: [
                      _buildSidebar(),
                      const SizedBox(height: 32),
                      _buildSettingsContent(),
                    ],
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildSidebar() {
    return Column(
      children: [
        _sidebarItem(Icons.person, '프로필 정보', 'profile'),
        _sidebarItem(Icons.lock, '보안 설정 (2FA)', 'security'),
        _sidebarItem(Icons.notifications, '알림 설정', 'notifications'),
        _sidebarItem(Icons.credit_card, '결제 및 구독', 'payment'),
      ],
    );
  }

  Widget _sidebarItem(IconData icon, String title, String tabKey) {
    bool isActive = _activeTab == tabKey;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => setState(() => _activeTab = tabKey),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: isActive ? Colors.white.withOpacity(0.05) : Colors.transparent,
            border: Border(
              left: BorderSide(
                color: isActive ? Colors.cyanAccent : Colors.transparent,
                width: 2,
              ),
            ),
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(4),
              bottomRight: Radius.circular(4),
            ),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: isActive ? Colors.cyanAccent : Colors.grey[500],
                size: 18,
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  color: isActive ? Colors.white : Colors.grey[500],
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsContent() {
    switch (_activeTab) {
      case 'profile':
        return _buildProfileContent();
      case 'security':
        return _buildSecurityContent();
      case 'notifications':
        return _buildNotificationsContent();
      case 'payment':
        return _buildPaymentContent();
      default:
        return _buildProfileContent();
    }
  }

  Widget _buildProfileContent() {
    return glassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '기본 정보',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: 16),
          Container(height: 1, color: Colors.white.withOpacity(0.05)),
          const SizedBox(height: 24),
          const Text('이메일 주소', style: TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 8),
          TextField(
            enabled: false,
            decoration: InputDecoration(
              hintText: 'user@prismquant.io',
              hintStyle: TextStyle(color: Colors.grey[600]),
              filled: true,
              fillColor: Colors.black54,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text('닉네임', style: TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 8),
          TextField(
            decoration: InputDecoration(
              hintText: 'QuantTrader99',
              hintStyle: const TextStyle(color: Colors.white),
              filled: true,
              fillColor: Colors.black54,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
              ),
            ),
          ),
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: BorderSide(color: Colors.white.withOpacity(0.2)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            ),
            child: const Text('변경사항 저장'),
          ),
        ],
      ),
    );
  }

  Widget _buildSecurityContent() {
    return glassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '보안 설정 (2FA)',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: 16),
          Container(height: 1, color: Colors.white.withOpacity(0.05)),
          const SizedBox(height: 24),
          Text(
            '2단계 인증을 활성화하여 계정 보안을 강화하세요.',
            style: TextStyle(color: Colors.grey[400], fontSize: 14),
          ),
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.cyanAccent,
              side: const BorderSide(color: Colors.cyanAccent),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: const Text('2FA 설정하기'),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationsContent() {
    return glassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '알림 설정',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: 16),
          Container(height: 1, color: Colors.white.withOpacity(0.05)),
          const SizedBox(height: 24),
          Text(
            '거래 알림, 시스템 장애 등 푸시 알림을 설정하세요.',
            style: TextStyle(color: Colors.grey[400], fontSize: 14),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Text('이메일 알림', style: TextStyle(color: Colors.grey[400])),
              const Spacer(),
              Switch(value: true, onChanged: (_) {}),
            ],
          ),
          Row(
            children: [
              Text('텔레그램 알림', style: TextStyle(color: Colors.grey[400])),
              const Spacer(),
              Switch(value: false, onChanged: (_) {}),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentContent() {
    return glassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '결제 및 구독',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: 16),
          Container(height: 1, color: Colors.white.withOpacity(0.05)),
          const SizedBox(height: 24),
          Text(
            '현재 구독 플랜: ICE Strategy Pro',
            style: TextStyle(color: Colors.grey[400], fontSize: 14),
          ),
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: BorderSide(color: Colors.white.withOpacity(0.2)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: const Text('플랜 변경'),
          ),
        ],
      ),
    );
  }
}

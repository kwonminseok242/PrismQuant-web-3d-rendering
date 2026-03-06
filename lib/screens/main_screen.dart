import 'dart:ui';
import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../widgets/glass_card.dart';
import 'landing_page.dart';
import 'dashboard_view.dart';
import 'analytics_view.dart';
import 'api_management_view.dart';
import 'strategy_market_view.dart';
import 'settings_view.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  bool isLoggedIn = false;
  String currentView = 'dashboard';
  final ScrollController _scrollController = ScrollController();
  bool isScrolled = false;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.offset > AppConstants.scrollBlurThreshold &&
          !isScrolled) {
        setState(() => isScrolled = true);
      } else if (_scrollController.offset <=
              AppConstants.scrollBlurThreshold &&
          isScrolled) {
        setState(() => isScrolled = false);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _login() {
    setState(() {
      isLoggedIn = true;
      currentView = 'dashboard';
    });
  }

  void _logout() {
    setState(() {
      isLoggedIn = false;
      currentView = 'dashboard';
    });
  }

  void _navigateTo(String view) {
    setState(() => currentView = view);
    if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isDesktop =
        MediaQuery.of(context).size.width > AppConstants.desktopBreakpoint;

    return Scaffold(
      key: _scaffoldKey,
      drawer: !isDesktop && isLoggedIn ? _buildDrawer() : null,
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                const SizedBox(height: 80),
                if (!isLoggedIn)
                  LandingPage(onLogin: _login, isDesktop: isDesktop)
                else
                  Padding(
                    padding: const EdgeInsets.only(top: 40, bottom: 60),
                    child: _buildCurrentView(isDesktop),
                  ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _buildNavigationBar(isDesktop),
          ),
        ],
      ),
    );
  }

  Widget? _buildDrawer() {
    return Drawer(
      backgroundColor: Colors.black87,
      child: ListView(
        padding: const EdgeInsets.only(top: 48, left: 16, right: 16),
        children: [
          _drawerItem('대시보드', Icons.dashboard, 'dashboard'),
          _drawerItem('수익 분석', Icons.analytics, 'analytics'),
          _drawerItem('전략 마켓', Icons.store, 'strategies'),
          _drawerItem('API 관리', Icons.vpn_key, 'api'),
          const Divider(color: Colors.white24),
          _drawerItem('설정', Icons.settings, 'settings'),
        ],
      ),
    );
  }

  Widget _drawerItem(String title, IconData icon, String viewKey) {
    bool isActive = currentView == viewKey;
    return ListTile(
      leading: Icon(icon, color: isActive ? Colors.cyanAccent : Colors.grey),
      title: Text(
        title,
        style: TextStyle(
          color: isActive ? Colors.white : Colors.grey[400],
          fontWeight: isActive ? FontWeight.w500 : FontWeight.w300,
        ),
      ),
      onTap: () => _navigateTo(viewKey),
    );
  }

  Widget _buildCurrentView(bool isDesktop) {
    switch (currentView) {
      case 'dashboard':
        return DashboardView(isDesktop: isDesktop);
      case 'analytics':
        return AnalyticsView(isDesktop: isDesktop);
      case 'api':
        return ApiManagementView(isDesktop: isDesktop);
      case 'strategies':
        return StrategyMarketView(isDesktop: isDesktop);
      case 'settings':
        return SettingsView(isDesktop: isDesktop);
      default:
        return DashboardView(isDesktop: isDesktop);
    }
  }

  Widget _buildNavigationBar(bool isDesktop) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: isScrolled || isLoggedIn ? 15 : 0,
          sigmaY: isScrolled || isLoggedIn ? 15 : 0,
        ),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 48.0 : 24.0,
            vertical: isScrolled || isLoggedIn ? 16.0 : 24.0,
          ),
          decoration: BoxDecoration(
            color: (isScrolled || isLoggedIn)
                ? Colors.black.withOpacity(0.7)
                : Colors.transparent,
            border: Border(
              bottom: BorderSide(
                color: (isScrolled || isLoggedIn)
                    ? Colors.white.withOpacity(0.1)
                    : Colors.transparent,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  if (!isDesktop && isLoggedIn)
                    IconButton(
                      icon: const Icon(Icons.menu, color: Colors.white),
                      onPressed: () =>
                          _scaffoldKey.currentState?.openDrawer(),
                    ),
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () {
                        if (isLoggedIn) {
                          _navigateTo('dashboard');
                        }
                      },
                      child: Row(
                        children: [
                          ShaderMask(
                            blendMode: BlendMode.srcIn,
                            shaderCallback: (bounds) => const LinearGradient(
                              colors: [
                                Colors.white,
                                Colors.grey,
                                Colors.white,
                              ],
                            ).createShader(bounds),
                            child: const Text(
                              'PRISM',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 2,
                              ),
                            ),
                          ),
                          Text(
                            'QUANT',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w300,
                              color: Colors.white.withOpacity(0.8),
                              letterSpacing: 2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              if (isLoggedIn)
                Row(
                  children: [
                    if (isDesktop) ...[
                      _navButton('대시보드', 'dashboard'),
                      const SizedBox(width: 24),
                      _navButton('수익 분석', 'analytics'),
                      const SizedBox(width: 24),
                      _navButton('전략 마켓', 'strategies'),
                      const SizedBox(width: 24),
                      _navButton('API 관리', 'api'),
                      const SizedBox(width: 32),
                    ],
                    Container(
                      height: 24,
                      width: 1,
                      color: Colors.white.withOpacity(0.1),
                    ),
                    const SizedBox(width: 24),
                    IconButton(
                      icon: const Icon(Icons.settings,
                          color: Colors.grey, size: 20),
                      onPressed: () => _navigateTo('settings'),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            Colors.purpleAccent,
                            Colors.cyanAccent,
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.purpleAccent,
                            blurRadius: 10,
                            spreadRadius: -2,
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        'U',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    IconButton(
                      icon: const Icon(Icons.logout,
                          color: Colors.grey, size: 20),
                      onPressed: _logout,
                    ),
                  ],
                )
              else
                OutlinedButton(
                  onPressed: _login,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.white.withOpacity(0.2)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                  ),
                  child: const Text(
                    '클라이언트 로그인',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navButton(String title, String viewKey) {
    bool isActive = currentView == viewKey;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _navigateTo(viewKey),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isActive ? FontWeight.w500 : FontWeight.w300,
            color: isActive ? Colors.white : Colors.grey[400],
            decoration: isActive ? TextDecoration.underline : TextDecoration.none,
            decorationColor: Colors.cyanAccent,
          ),
        ),
      ),
    );
  }
}

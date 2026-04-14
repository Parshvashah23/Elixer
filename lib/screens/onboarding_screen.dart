import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/app_theme.dart';
import '../widgets/neon_button.dart';
import 'auth/login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<_OnboardingPage> _pages = [
    _OnboardingPage(
      icon: Icons.bolt_rounded,
      title: 'Find Charging\nStations',
      body: 'Discover nearby EV charging hubs on a live map. Filter by speed, connector type, and availability in real time.',
      gradient: [const Color(0xFF2DD4BF), const Color(0xFF0EA5E9)],
    ),
    _OnboardingPage(
      icon: Icons.wallet_rounded,
      title: 'Seamless\nPayments',
      body: 'Top up your ELIXER wallet via UPI in seconds. Pay for sessions instantly — no fumbling with cards or cash.',
      gradient: [const Color(0xFF8B5CF6), const Color(0xFF2DD4BF)],
    ),
    _OnboardingPage(
      icon: Icons.qr_code_scanner_rounded,
      title: 'Scan & Start\nCharging',
      body: 'Arrive at a station, scan the QR code, and your session begins instantly. Track cost and energy in real time.',
      gradient: [const Color(0xFF0EA5E9), const Color(0xFF22C55E)],
    ),
  ];

  Future<void> _complete() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_done', true);
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDeep,
      body: Stack(
        children: [
          // Background gradient
          Container(decoration: const BoxDecoration(gradient: AppTheme.bgGradient)),

          PageView.builder(
            controller: _controller,
            itemCount: _pages.length,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (ctx, i) => _buildPage(_pages[i]),
          ),

          // Bottom controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 48),
              child: Column(
                children: [
                  // Page indicators
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_pages.length, (i) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: _currentPage == i ? 24 : 6,
                        height: 6,
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(3),
                          color: _currentPage == i
                              ? AppTheme.primary
                              : AppTheme.textMuted,
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 32),

                  if (_currentPage < _pages.length - 1)
                    Row(
                      children: [
                        Expanded(
                          child: NeonButton(
                            label: 'Skip',
                            isOutlined: true,
                            onPressed: _complete,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: NeonButton(
                            label: 'Next',
                            onPressed: () => _controller.nextPage(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                            ),
                          ),
                        ),
                      ],
                    )
                  else
                    NeonButton(
                      label: 'Get Started',
                      icon: Icons.arrow_forward_rounded,
                      onPressed: _complete,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(_OnboardingPage page) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 80, 32, 200),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon blob
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: page.gradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: page.gradient.first.withOpacity(0.3),
                  blurRadius: 32,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: Icon(page.icon, color: AppTheme.bgBase, size: 56),
          )
              .animate()
              .scale(duration: 500.ms, curve: Curves.elasticOut)
              .fadeIn(duration: 300.ms),

          const SizedBox(height: 48),

          Text(
            page.title,
            textAlign: TextAlign.center,
            style: AppTheme.displayMedium.copyWith(height: 1.15),
          )
              .animate()
              .fadeIn(delay: 150.ms, duration: 500.ms)
              .slideY(begin: 0.2, end: 0),

          const SizedBox(height: 16),

          Text(
            page.body,
            textAlign: TextAlign.center,
            style: AppTheme.bodyMedium.copyWith(height: 1.6),
          )
              .animate()
              .fadeIn(delay: 300.ms, duration: 500.ms)
              .slideY(begin: 0.2, end: 0),
        ],
      ),
    );
  }
}

class _OnboardingPage {
  final IconData icon;
  final String title;
  final String body;
  final List<Color> gradient;

  _OnboardingPage({
    required this.icon,
    required this.title,
    required this.body,
    required this.gradient,
  });
}

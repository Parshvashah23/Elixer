import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../stations/list_page.dart';
import '../wallet/wallet_screen.dart';
import '../scanner/qr_scanner_screen.dart';
import '../profile/profile_screen.dart';
import 'map_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  void _onNavTap(int index) {
    if (index == 2) {
      // QR scanner opens as full-screen modal
      Navigator.push(
        _scaffoldKey.currentContext!,
        MaterialPageRoute(
          fullscreenDialog: true,
          builder: (_) => const QrScannerScreen(),
        ),
      );
      return;
    }
    setState(() => _currentIndex = index > 2 ? index - 1 : index);
  }

  // Screens mapped without the scanner placeholder
  Widget get _activeScreen {
    switch (_currentIndex) {
      case 0:
        return const MapScreen();
      case 1:
        return const ListPage();
      case 2:
        return const WalletScreen();
      case 3:
        return const ProfileScreen();
      default:
        return const MapScreen();
    }
  }

  int _navIndex(int screenIndex) {
    // Map screen index back to nav index (skipping 2 = scanner)
    return screenIndex >= 2 ? screenIndex + 1 : screenIndex;
  }

  static final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppTheme.bgBase,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: child,
        ),
        child: KeyedSubtree(
          key: ValueKey(_currentIndex),
          child: _activeScreen,
        ),
      ),
      bottomNavigationBar: ElixerBottomNav(
        currentIndex: _navIndex(_currentIndex),
        onTap: _onNavTap,
      ),
    );
  }
}

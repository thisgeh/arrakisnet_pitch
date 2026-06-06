import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';
import 'home_screen_content.dart';
import 'risk_map_content.dart';
import 'alerts_content.dart';
import 'profile_content.dart';
import 'sos_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  void _onTabChange(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomeContent(onTabChange: _onTabChange),
      const RiskMapContent(),
      const AlertsContent(),
      const ProfileContent(),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(child: pages[_currentIndex]),
      bottomNavigationBar: ArrakisBottomNav(
        currentIndex: _currentIndex,
        onTap: _onTabChange,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:englishlms/presentation/home/app_colors.dart';
import 'home_screen.dart';
import 'ranking_page.dart';
import 'profile_page.dart';
import 'custom_bottom_nav.dart';

class MainShell extends StatefulWidget {
  final int initialIndex;
  const MainShell({super.key, this.initialIndex = 0});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _currentIndex;
  Key _homeKey = UniqueKey();

  void _refreshHomeScreen() {
    setState(() {
      _homeKey = UniqueKey();
    });
  }

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _onTabTapped(int index) {
    if (_currentIndex == index) return;
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      HomeScreen(key: _homeKey),
      const RankingPage(),
      ProfilePage(onLevelChanged: _refreshHomeScreen),
    ];

    return Scaffold(
      backgroundColor: AppColors.bgDeep,
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
      ),
    );
  }
}

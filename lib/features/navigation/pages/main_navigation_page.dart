import 'package:flutter/material.dart';

import '../../alarms/pages/alarms_page.dart';
import '../../progress/pages/progress_page.dart';
import '../../badges/pages/badges_page.dart';
import '../widgets/bottom_nav_bar.dart';
import '../../settings/pages/settings_page.dart';

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    AlarmsPage(),
    ProgressPage(),
    BadgesPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        onAddTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Alarm creation coming soon!')),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../alarms/presentation/pages/alarms_page.dart';
import '../../progress/pages/progress_page.dart';
import '../widgets/bottom_nav_bar.dart';
import '../../settings/pages/settings_page.dart';
import '../widgets/add_menu_button.dart';
import '../../alarms/presentation/pages/add_alarm_page.dart';
import '../../alarms/presentation/widgets/quick_alarm_sheet.dart';

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _currentIndex = 0;

  void _soon(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  final List<Widget> _pages = const [
    AlarmsPage(),
    ProgressPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        addOptions: [
          AddMenuOption(
            icon: Icons.extension_rounded,
            title: 'Alarm',
            subtitle: 'Solve a puzzle to stop it',
            onTap: () => Navigator.of(context).push(AddAlarmPage.route()),
          ),
          AddMenuOption(
            icon: Icons.timer_rounded,
            title: 'Quick alarm',
            subtitle: 'Ring in 5 to 60 minutes',
            onTap: () async {
              final minutes = await showQuickAlarmSheet(context);
              if (minutes != null && mounted) {
                _soon('Quick alarm set for ${minutes}m');
              }
            },
          ),
        ],
      ),
    );
  }
}

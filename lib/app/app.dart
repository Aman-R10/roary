import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../features/navigation/pages/main_navigation_page.dart';

class RoaryApp extends StatelessWidget {
  const RoaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Roary',
      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,

      home: const MainNavigationPage(),
    );
  }
}

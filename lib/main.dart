import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDark = false;
  Color _seedColor = Colors.deepPurple;
  ColorSystemType _systemType = ColorSystemType.dynamicSeed;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material 3 Components Showcase',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(_seedColor, _systemType),
      darkTheme: AppTheme.darkTheme(_seedColor, _systemType),
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      home: HomeScreen(
        isDark: _isDark,
        seedColor: _seedColor,
        systemType: _systemType,
        onDarkChanged: (bool val) {
          setState(() {
            _isDark = val;
          });
        },
        onSeedColorChanged: (Color color) {
          setState(() {
            _seedColor = color;
          });
        },
        onSystemTypeChanged: (ColorSystemType type) {
          setState(() {
            _systemType = type;
          });
        },
      ),
    );
  }
}

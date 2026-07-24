import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/floating_performance_overlay.dart';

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
  bool _showPerformanceOverlay = false;
  double _textScaleFactor = 1.0;
  double _uiDensity = 0.0;

  @override
  Widget build(BuildContext context) {
    final baseTheme = AppTheme.lightTheme(_seedColor, _systemType).copyWith(
      visualDensity: VisualDensity(horizontal: _uiDensity, vertical: _uiDensity),
    );
    final baseDarkTheme = AppTheme.darkTheme(_seedColor, _systemType).copyWith(
      visualDensity: VisualDensity(horizontal: _uiDensity, vertical: _uiDensity),
    );

    return MaterialApp(
      title: 'OS UI Kit Playground',
      debugShowCheckedModeBanner: false,
      theme: baseTheme,
      darkTheme: baseDarkTheme,
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('zh', 'CN'),
        Locale('en', 'US'),
        Locale('ar', 'SA'),
      ],
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);
        return MediaQuery(
          data: mediaQuery.copyWith(
            textScaler: TextScaler.linear(_textScaleFactor),
          ),
          child: Stack(
            children: [
              if (child != null) child,
              if (_showPerformanceOverlay)
                FloatingPerformanceOverlay(
                  onClose: () {
                    setState(() {
                      _showPerformanceOverlay = false;
                    });
                  },
                  textScale: _textScaleFactor,
                  uiDensity: _uiDensity,
                ),
            ],
          ),
        );
      },
      home: HomeScreen(
        isDark: _isDark,
        seedColor: _seedColor,
        systemType: _systemType,
        showPerformanceOverlay: _showPerformanceOverlay,
        textScaleFactor: _textScaleFactor,
        uiDensity: _uiDensity,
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
        onPerformanceOverlayChanged: (bool val) {
          setState(() {
            _showPerformanceOverlay = val;
          });
        },
        onTextScaleFactorChanged: (double val) {
          setState(() {
            _textScaleFactor = val;
          });
        },
        onUiDensityChanged: (double val) {
          setState(() {
            _uiDensity = val;
          });
        },
      ),
    );
  }
}

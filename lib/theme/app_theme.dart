import 'package:flutter/material.dart';

enum ColorSystemType {
  brand,
  dynamicSeed,
}

class AppTheme {
  // ===========================================================================
  // 1. 严格的品牌自定义色彩系统 (静态 Token，完全手动填入，不走算法)
  // ===========================================================================
  static const ColorScheme _brandLightTheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF0F62FE), // 品牌蓝 (Cobalt Blue)
    onPrimary: Colors.white,
    primaryContainer: Color(0xFFD0E1FF),
    onPrimaryContainer: Color(0xFF001D6F),
    secondary: Color(0xFF393939),
    onSecondary: Colors.white,
    secondaryContainer: Color(0xFFF4F4F4),
    onSecondaryContainer: Color(0xFF161616),
    tertiary: Color(0xFF007D79),
    onTertiary: Colors.white,
    tertiaryContainer: Color(0xFFC8F0EE),
    onTertiaryContainer: Color(0xFF00201E),
    error: Color(0xFFDA1E28),
    onError: Colors.white,
    errorContainer: Color(0xFFFFDAD7),
    onErrorContainer: Color(0xFF410002),
    outline: Color(0xFF8D8D8D),
    background: Color(0xFFF4F4F4),
    onBackground: Color(0xFF161616),
    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xFF161616),
    surfaceVariant: Color(0xFFE0E0E0),
    onSurfaceVariant: Color(0xFF474747),
    inverseSurface: Color(0xFF262626),
    onInverseSurface: Color(0xFFF4F4F4),
    inversePrimary: Color(0xFF78A9FF),
    shadow: Colors.black,
    scrim: Colors.black,
  );

  static const ColorScheme _brandDarkTheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF78A9FF), // 品牌蓝 (亮色)
    onPrimary: Color(0xFF002D9C),
    primaryContainer: Color(0xFF0043CE),
    onPrimaryContainer: Color(0xFFD0E1FF),
    secondary: Color(0xFFC6C6C6),
    onSecondary: Color(0xFF313131),
    secondaryContainer: Color(0xFF474747),
    onSecondaryContainer: Color(0xFFF4F4F4),
    tertiary: Color(0xFF6EE0DC),
    onTertiary: Color(0xFF003735),
    tertiaryContainer: Color(0xFF004F4D),
    onTertiaryContainer: Color(0xFFC8F0EE),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    errorContainer: Color(0xFF93000A),
    onErrorContainer: Color(0xFFFFDAD7),
    outline: Color(0xFF8D8D8D),
    background: Color(0xFF161616),
    onBackground: Color(0xFFF4F4F4),
    surface: Color(0xFF161616),
    onSurface: Color(0xFFE0E0E0),
    surfaceVariant: Color(0xFF393939),
    onSurfaceVariant: Color(0xFFC6C6C6),
    inverseSurface: Color(0xFFE0E0E0),
    onInverseSurface: Color(0xFF161616),
    inversePrimary: Color(0xFF0F62FE),
    shadow: Colors.black,
    scrim: Colors.black,
  );

  static ThemeData lightTheme(Color seedColor, ColorSystemType? systemType) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: (systemType ?? ColorSystemType.brand) == ColorSystemType.brand
          ? _brandLightTheme
          : ColorScheme.fromSeed(
              seedColor: seedColor,
              brightness: Brightness.light,
            ),
    );
  }

  static ThemeData darkTheme(Color seedColor, ColorSystemType? systemType) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: (systemType ?? ColorSystemType.brand) == ColorSystemType.brand
          ? _brandDarkTheme
          : ColorScheme.fromSeed(
              seedColor: seedColor,
              brightness: Brightness.dark,
            ),
    );
  }

  // Predefined seed colors for the user to pick from
  static const List<Map<String, dynamic>> seedColors = [
    {'name': 'Deep Purple', 'color': Colors.deepPurple},
    {'name': 'Blue', 'color': Colors.blue},
    {'name': 'Green', 'color': Colors.green},
    {'name': 'Amber', 'color': Colors.amber},
    {'name': 'Red', 'color': Colors.red},
    {'name': 'Orange', 'color': Colors.orange},
    {'name': 'Teal', 'color': Colors.teal},
  ];
}

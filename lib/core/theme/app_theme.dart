import 'package:flutter/material.dart';

class AppTheme {
  // --- Game Colors ---
  static const Color emeraldGreen = Color(0xFF2ECC71);
  static const Color greenShadow = Color(0xFF27AE60);

  static const Color royalGold = Color(0xFFF1C40F);
  static const Color goldShadow = Color(0xFFF39C12);

  static const Color skyBlue = Color(0xFF3498DB);
  static const Color blueShadow = Color(0xFF2980B9);

  static const Color stoneGray = Color(0xFF95A5A6);
  static const Color darkStone = Color(0xFF7F8C8D);

  static const Color textDark = Color(0xFF2C3E50);
  static const Color white = Colors.white;

  // Ocean Theme Colors
  static const Color oceanPrimary = Color(0xFF006994);
  static const Color oceanSecondary = Color(0xFF00A8CC);
  static const Color oceanBackground = Color(0xFFE8F4F8);

  // Forest Theme Colors
  static const Color forestPrimary = Color(0xFF2D5016);
  static const Color forestSecondary = Color(0xFF6A994E);
  static const Color forestBackground = Color(0xFFF1F8E9);

  // --- Gradients ---
  static const LinearGradient premiumGradient = LinearGradient(
    colors: [royalGold, goldShadow],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // --- Text Styles (Static getters for backward compatibility) ---
  static TextStyle get headingStyle => TextStyle(
        fontFamily: 'Fredoka',
        fontSize: 24,
        color: textDark,
        fontWeight: FontWeight.w600,
      );

  static TextStyle get bodyStyle => TextStyle(
        fontFamily: 'Nunito',
        fontSize: 16,
        color: textDark,
        fontWeight: FontWeight.w600,
      );

  // --- Text Style Methods (for dynamic theming) ---
  static TextStyle headingStyleWithColor(Color color) => TextStyle(
        fontFamily: 'Fredoka',
        fontSize: 24,
        color: color,
        fontWeight: FontWeight.w600,
      );

  static TextStyle bodyStyleWithColor(Color color) => TextStyle(
        fontFamily: 'Nunito',
        fontSize: 16,
        color: color,
        fontWeight: FontWeight.w600,
      );

  // --- Card Styles (Minecraft/Game Feel) ---
  static BoxDecoration gameCardDecoration = BoxDecoration(
    color: white,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: textDark, width: 2),
    boxShadow: [
      BoxShadow(
        color: textDark,
        offset: Offset(4, 4),
        blurRadius: 0,
      ),
    ],
  );

  // --- Theme Data Factory ---
  static ThemeData getTheme(String themeName) {
    switch (themeName) {
      case 'ocean':
        return _oceanTheme;
      case 'forest':
        return _forestTheme;
      default:
        return lightTheme;
    }
  }

  static Color getPrimaryColor(String themeName) {
    switch (themeName) {
      case 'ocean':
        return oceanPrimary;
      case 'forest':
        return forestPrimary;
      default:
        return emeraldGreen;
    }
  }

  static Color getBackgroundColor(String themeName) {
    switch (themeName) {
      case 'ocean':
        return oceanBackground;
      case 'forest':
        return forestBackground;
      default:
        return Color(0xFFF5F5F5);
    }
  }

  // --- Default Theme ---
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: Color(0xFFF0F3F5),
      primaryColor: emeraldGreen,
      colorScheme: ColorScheme.fromSeed(
        seedColor: emeraldGreen,
        secondary: royalGold,
        surface: white,
      ),
      textTheme: TextTheme(
        displayLarge: headingStyleWithColor(textDark).copyWith(fontSize: 32),
        bodyLarge: bodyStyleWithColor(textDark),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: emeraldGreen,
          foregroundColor: white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: greenShadow, width: 3),
          ),
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      ),
    );
  }

  // --- Ocean Theme ---
  static ThemeData get _oceanTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: oceanBackground,
      primaryColor: oceanPrimary,
      colorScheme: ColorScheme.fromSeed(
        seedColor: oceanPrimary,
        secondary: oceanSecondary,
        surface: white,
      ),
      textTheme: TextTheme(
        displayLarge: headingStyleWithColor(oceanPrimary).copyWith(fontSize: 32),
        bodyLarge: bodyStyleWithColor(oceanPrimary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: oceanPrimary,
          foregroundColor: white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: oceanSecondary, width: 3),
          ),
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      ),
    );
  }

  // --- Forest Theme ---
  static ThemeData get _forestTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: forestBackground,
      primaryColor: forestPrimary,
      colorScheme: ColorScheme.fromSeed(
        seedColor: forestPrimary,
        secondary: forestSecondary,
        surface: white,
      ),
      textTheme: TextTheme(
        displayLarge: headingStyleWithColor(forestPrimary).copyWith(fontSize: 32),
        bodyLarge: bodyStyleWithColor(forestPrimary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: forestPrimary,
          foregroundColor: white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: forestSecondary, width: 3),
          ),
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Couleurs principales et secondaires de l'application
class AppColors {
  // Dégradé bleu spirituel
  static const blueLight = Color(0xFF4FC3F7);
  static const blueDeep = Color(0xFF0B3D91);

  // Fond clair et sombre
  static const backgroundLight = Color(0xFFFAF7F2); // creamy background
  static const backgroundDark = Color(0xFF121212);

  // Texte
  static const textLight = Colors.black87;
  static const textDark = Colors.white70;

  // Cartes et surfaces
  static const cardLight = Colors.white;
  static const cardDark = Color(0xFF1E1E1E);

  // Couleur accent
  static const accent = Color(0xFFE1BEE7); // violet doux, spirituel
}

/// Dégradé spirituel pour AppBar et boutons
LinearGradient appGradient = const LinearGradient(
  colors: [AppColors.blueLight, AppColors.blueDeep],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

/// Thème clair
ThemeData buildLightTheme() {
  return ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.backgroundLight,
    primaryColor: AppColors.blueDeep,
    colorScheme: ColorScheme.light(
      primary: AppColors.blueDeep,
      secondary: AppColors.accent,
      surface: AppColors.cardLight, // white surfaces on creamy background
      onPrimary: Colors.white,
      onSecondary: Colors.black87,
      onSurface: AppColors.textLight,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.blueDeep,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: const TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    // CardTheme
    cardTheme: CardThemeData(
      color: AppColors.cardLight,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      shadowColor: Colors.black.withValues(alpha: 0.06),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
        backgroundColor: AppColors.blueDeep,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        shadowColor: AppColors.blueDeep.withValues(alpha: 0.25),
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: AppColors.textLight, fontSize: 16),
      bodyMedium: TextStyle(color: AppColors.textLight, fontSize: 14),
      titleLarge: TextStyle(
        color: AppColors.textLight,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      headlineSmall: TextStyle(
        color: AppColors.textLight,
        fontSize: 22,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.2,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.cardLight,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    ),
  );
}

/// Thème sombre
ThemeData buildDarkTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    primaryColor: AppColors.blueDeep,
    colorScheme: ColorScheme.dark(
      primary: AppColors.blueDeep,
      secondary: AppColors.accent,
      surface: AppColors.backgroundDark,
      onPrimary: Colors.white,
      onSecondary: Colors.white70,
      onSurface: AppColors.textDark,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.blueDeep,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: const TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.cardDark,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      shadowColor: Colors.black.withValues(alpha: 0.35),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
        backgroundColor: AppColors.blueDeep,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        shadowColor: Colors.black.withValues(alpha: 0.54),
      ),
    ),
    // textTheme: const TextTheme(
    //   bodyLarge: TextStyle(color: AppColors.textDark, fontSize: 16),
    //   bodyMedium: TextStyle(color: AppColors.textDark, fontSize: 14),
    //   titleLarge: TextStyle(
    //     color: Colors.white,
    //     fontSize: 20,
    //     fontWeight: FontWeight.bold,
    //   ),
    // ),
    textTheme: GoogleFonts.notoSerifDisplayTextTheme(
      const TextTheme(
        bodyLarge: TextStyle(color: AppColors.textLight, fontSize: 16),
        bodyMedium: TextStyle(color: AppColors.textLight, fontSize: 14),
        titleLarge: TextStyle(
          color: AppColors.textLight,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.cardDark,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    ),
  );
}

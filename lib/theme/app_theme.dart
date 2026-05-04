import 'package:flutter/material.dart';
import 'colors.dart';

class AppTheme {
  AppTheme._();

  // ── Day (Light) ───────────────────────────────────
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary:        DayColors.primary,
      onPrimary:      DayColors.onPrimary,
      secondary:      DayColors.primaryDark,
      surface:        DayColors.surface,
      onSurface:      DayColors.onSurface,
      error:          DayColors.error,
    ),
    scaffoldBackgroundColor: DayColors.scaffold,

    // AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: DayColors.primary,
      foregroundColor: DayColors.onPrimary,
      elevation: 0,
      centerTitle: true,
    ),

    // Input fields
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: DayColors.surface,
      hintStyle: const TextStyle(color: DayColors.hint, fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: DayColors.divider),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: DayColors.divider),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: DayColors.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: DayColors.error),
      ),
    ),

    // Elevated Button
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: DayColors.primary,
        foregroundColor: DayColors.onPrimary,
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),

    // Card
    cardTheme: CardThemeData(
      color: DayColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: DayColors.divider),
      ),
    ),

    // Divider
    dividerColor: DayColors.divider,
  );

  // ── Night (Dark) ──────────────────────────────────
  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary:        NightColors.primary,
      onPrimary:      NightColors.onPrimary,
      secondary:      NightColors.primaryDark,
      surface:        NightColors.surface,
      onSurface:      NightColors.onSurface,
      error:          NightColors.error,
    ),
    scaffoldBackgroundColor: NightColors.scaffold,

    appBarTheme: const AppBarTheme(
      backgroundColor: NightColors.background,
      foregroundColor: NightColors.onBackground,
      elevation: 0,
      centerTitle: true,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: NightColors.surface,
      hintStyle: const TextStyle(color: NightColors.hint, fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: NightColors.divider),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: NightColors.divider),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: NightColors.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: NightColors.error),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: NightColors.primary,
        foregroundColor: NightColors.onPrimary,
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),

    cardTheme: CardThemeData(
      color: NightColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: NightColors.divider),
      ),
    ),

    dividerColor: NightColors.divider,
  );
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const navy = Color(0xFF101820);
  static const panel = Color(0xFF1B2830);
  static const panelLight = Color(0xFF263842);
  static const green = Color(0xFF2E6F5E);
  static const gold = Color(0xFFD4A373);
  static const muted = Color(0xFF9AA5B4);
  static const bone = Color(0xFFE8DFD1);
  static const terracotta = Color(0xFFD95D39);

  static ThemeData dark() {
    const scheme = ColorScheme(
      brightness: Brightness.dark,
      primary: green,
      onPrimary: bone,
      secondary: gold,
      onSecondary: navy,
      error: terracotta,
      onError: Colors.white,
      surface: panel,
      onSurface: bone,
    );
    final base = ThemeData.dark();
    final pixelText = GoogleFonts.silkscreenTextTheme(base.textTheme).copyWith(
      displayLarge: GoogleFonts.pressStart2p(fontSize: 18, color: bone, height: 1.5),
      displayMedium: GoogleFonts.pressStart2p(fontSize: 15, color: bone, height: 1.5),
      headlineLarge: GoogleFonts.pressStart2p(fontSize: 13, color: bone, height: 1.5),
      headlineMedium: GoogleFonts.pressStart2p(fontSize: 11, color: bone, height: 1.5),
      titleLarge: GoogleFonts.silkscreen(fontSize: 15, color: bone, fontWeight: FontWeight.bold),
      titleMedium: GoogleFonts.silkscreen(fontSize: 12, color: bone, fontWeight: FontWeight.bold),
      bodyLarge: GoogleFonts.silkscreen(fontSize: 12, color: bone, height: 1.45),
      bodyMedium: GoogleFonts.silkscreen(fontSize: 10, color: bone, height: 1.4),
      bodySmall: GoogleFonts.silkscreen(fontSize: 9, color: muted, height: 1.35),
      labelLarge: GoogleFonts.silkscreen(fontSize: 11, color: bone, fontWeight: FontWeight.bold),
      labelMedium: GoogleFonts.silkscreen(fontSize: 9, color: muted),
      labelSmall: GoogleFonts.silkscreen(fontSize: 8, color: muted),
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: navy,
      textTheme: pixelText,
      fontFamily: GoogleFonts.silkscreen().fontFamily,
      appBarTheme: AppBarTheme(
        backgroundColor: navy,
        foregroundColor: bone,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.pressStart2p(fontSize: 11, color: bone, height: 1.5),
      ),
      cardTheme: CardThemeData(
        color: panel,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: gold.withValues(alpha: 0.16)),
        ),
        margin: EdgeInsets.zero,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        backgroundColor: const Color(0xFF0D171D),
        indicatorColor: green.withValues(alpha: 0.35),
        elevation: 0,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: WidgetStateProperty.resolveWith((states) => GoogleFonts.silkscreen(
          fontSize: 8,
          fontWeight: states.contains(WidgetState.selected) ? FontWeight.bold : FontWeight.normal,
          color: states.contains(WidgetState.selected) ? gold : muted,
        )),
        iconTheme: WidgetStateProperty.resolveWith((states) => IconThemeData(
          size: 22,
          color: states.contains(WidgetState.selected) ? gold : muted,
        )),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: green,
          foregroundColor: bone,
          minimumSize: const Size(0, 48),
          textStyle: GoogleFonts.silkscreen(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: bone,
          side: BorderSide(color: gold.withValues(alpha: 0.25)),
          textStyle: GoogleFonts.silkscreen(fontSize: 10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: panel,
        hintStyle: GoogleFonts.silkscreen(fontSize: 9, color: muted),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(9), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(9), borderSide: BorderSide(color: gold.withValues(alpha: 0.14))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(9), borderSide: const BorderSide(color: gold, width: 1.4)),
      ),
      dividerColor: gold.withValues(alpha: 0.12),
    );
  }
}

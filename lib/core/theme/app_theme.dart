import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Brand & Surface Colors (Modern Ledger - DESIGN.md)
  static const Color primary = Color(0xFF0D6E52);       // Deep Emerald (Brand & Primary CTA)
  static const Color secondary = Color(0xFF141817);     // Charcoal Ink (Headlines & Hero Surface)
  static const Color tertiary = Color(0xFFD97706);      // Warm Amber (1-moment Accent)
  static const Color accent = Color(0xFFD97706);        // Alias for Accent
  static const Color neutral = Color(0xFFF6F5F1);       // Warm Paper Base

  // Hero Card Tonal Gradient (Single-hue dark depth)
  static const Color heroGradientStart = Color(0xFF1D2220);
  static const Color heroGradientEnd = Color(0xFF121615);

  // Text & Borders
  static const Color textPrimary = Color(0xFF141817);
  static const Color mutedText = Color(0xFF5C6360);
  static const Color hairlineBorder = Color(0xFFE5E4DE);
  static const Color secondaryButtonBg = Color(0xFFEAE8E1);

  // Semantic Financial Colors (WCAG AA >= 4.5:1 on white/warm paper)
  static const Color income = Color(0xFF15803D);        // Forest Green
  static const Color incomeDark = Color(0xFF166534);
  static const Color incomeLight = Color(0xFFDCFCE7);

  static const Color expense = Color(0xFFB91C1C);       // Crimson Red
  static const Color expenseDark = Color(0xFF991B1B);
  static const Color expenseLight = Color(0xFFFEE2E2);

  static const Color transfer = Color(0xFF1D4ED8);      // Cobalt Blue (Distinct from Brand)
  static const Color transferDark = Color(0xFF1E40AF);
  static const Color transferLight = Color(0xFFDBEAFE);

  // Negative balance card alert tint
  static const Color negativeAlertBg = Color(0xFFFEF2F2);
  static const Color negativeAlertBorder = Color(0xFFFECACA);
  static const Color negativeAlertText = Color(0xFF991B1B);

  // Background & Surfaces
  static const Color background = Color(0xFFF6F5F1);    // Warm Paper Background
  static const Color cardSurface = Colors.white;
}

class AppTheme {
  /// Helper untuk angka nominal dan tanggal agar kolom sejajar vertikal.
  static TextStyle tabularStyle([TextStyle? base]) {
    return (base ?? const TextStyle()).copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }

  static ThemeData get lightTheme {
    final baseColorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      tertiary: AppColors.tertiary,
      brightness: Brightness.light,
      surface: AppColors.cardSurface,
    );

    final baseTextTheme = GoogleFonts.plusJakartaSansTextTheme().copyWith(
      headlineLarge: GoogleFonts.plusJakartaSans(
        fontWeight: FontWeight.w700,
        color: AppColors.secondary,
      ),
      headlineMedium: GoogleFonts.plusJakartaSans(
        fontWeight: FontWeight.w700,
        color: AppColors.secondary,
      ),
      headlineSmall: GoogleFonts.plusJakartaSans(
        fontWeight: FontWeight.w700,
        color: AppColors.secondary,
      ),
      titleLarge: GoogleFonts.plusJakartaSans(
        fontWeight: FontWeight.w700,
        color: AppColors.secondary,
      ),
      titleMedium: GoogleFonts.plusJakartaSans(
        fontWeight: FontWeight.w600,
        color: AppColors.secondary,
      ),
      titleSmall: GoogleFonts.plusJakartaSans(
        fontWeight: FontWeight.w600,
        color: AppColors.secondary,
      ),
      bodyLarge: GoogleFonts.plusJakartaSans(
        fontWeight: FontWeight.w500,
        color: AppColors.secondary,
      ),
      bodyMedium: GoogleFonts.plusJakartaSans(
        fontWeight: FontWeight.w400,
        color: AppColors.secondary,
      ),
      bodySmall: GoogleFonts.plusJakartaSans(
        fontWeight: FontWeight.w400,
        color: AppColors.mutedText,
      ),
      labelLarge: GoogleFonts.plusJakartaSans(
        fontWeight: FontWeight.w600,
        color: AppColors.secondary,
      ),
      labelMedium: GoogleFonts.plusJakartaSans(
        fontWeight: FontWeight.w500,
        color: AppColors.mutedText,
      ),
      labelSmall: GoogleFonts.plusJakartaSans(
        fontWeight: FontWeight.w400,
        color: AppColors.mutedText,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: baseColorScheme.copyWith(
        surface: AppColors.cardSurface,
      ),
      textTheme: baseTextTheme,
      scaffoldBackgroundColor: AppColors.background,
      dividerTheme: const DividerThemeData(
        color: AppColors.hairlineBorder,
        thickness: 1,
        space: 1,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        iconTheme: const IconThemeData(color: AppColors.secondary),
        titleTextStyle: GoogleFonts.plusJakartaSans(
          color: AppColors.secondary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.cardSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.cardSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.cardSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.hairlineBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.hairlineBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.secondary,
          minimumSize: const Size(0, 48),
          side: const BorderSide(color: AppColors.secondary, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand Colors
  static const Color backgroundDark = Color(0xFF0B0F19);
  static const Color backgroundLight = Color(0xFFF8FAFC);
  
  static const Color surfaceDark = Color(0xFF111827);
  static const Color surfaceLight = Colors.white;

  static const Color cardBgDark = Color(0xFF1F2937);
  static const Color cardBgLight = Color(0xFFF1F5F9);

  static const Color primary = Color(0xFF6366F1);    // Indigo-500
  static const Color primaryLight = Color(0xFF818CF8); // Indigo-400
  static const Color secondary = Color(0xFF06B6D4);  // Cyan-500
  static const Color accent = Color(0xFF10B981);     // Emerald-500

  // Text Colors
  static const Color textPrimaryDark = Color(0xFFF9FAFB);
  static const Color textPrimaryLight = Color(0xFF0F172A);

  static const Color textSecondaryDark = Color(0xFFD1D5DB);
  static const Color textSecondaryLight = Color(0xFF475569);

  static const Color textMutedDark = Color(0xFF9CA3AF);
  static const Color textMutedLight = Color(0xFF64748B);

  // Context-Aware Getters
  static Color getBackground(BuildContext context) => Theme.of(context).scaffoldBackgroundColor;
  static Color getSurface(BuildContext context) => Theme.of(context).colorScheme.surface;
  static Color getCardBg(BuildContext context) => Theme.of(context).cardTheme.color ?? Theme.of(context).cardColor;
  
  static Color getPrimary(BuildContext context) => Theme.of(context).colorScheme.primary;
  static Color getSecondary(BuildContext context) => Theme.of(context).colorScheme.secondary;

  static Color getTextPrimary(BuildContext context) => 
      Theme.of(context).brightness == Brightness.dark ? textPrimaryDark : textPrimaryLight;
  static Color getTextSecondary(BuildContext context) => 
      Theme.of(context).brightness == Brightness.dark ? textSecondaryDark : textSecondaryLight;
  static Color getTextMuted(BuildContext context) => 
      Theme.of(context).brightness == Brightness.dark ? textMutedDark : textMutedLight;

  static Color getCardBorder(BuildContext context) => 
      Theme.of(context).brightness == Brightness.dark ? const Color(0xFF374151) : const Color(0xFFE2E8F0);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient getBorderGradient(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return LinearGradient(
      colors: isDark
          ? [const Color(0x40FFFFFF), const Color(0x05FFFFFF)]
          : [const Color(0x20000000), const Color(0x05000000)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }

  // Shadows
  static const List<BoxShadow> premiumShadow = [
    BoxShadow(
      color: Color(0x266366F1), // primary with 0.15 opacity
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];

  static const List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Color(0x4D000000), // black with 0.3 opacity
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> glowShadow = [
    BoxShadow(
      color: Color(0x4D06B6D4), // secondary with 0.3 opacity
      blurRadius: 20,
      spreadRadius: 2,
    ),
  ];

  static List<BoxShadow> getGlowShadow(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark 
        ? glowShadow 
        : [
            BoxShadow(
              color: secondary.withValues( alpha: .12),
              blurRadius: 15,
              spreadRadius: 1,
            )
          ];
  }

  static List<BoxShadow> getCardShadow(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark 
        ? cardShadow 
        : [
            BoxShadow(
              color: Colors.black.withValues( alpha: .05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            )
          ];
  }

  static List<BoxShadow> getPremiumShadow(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark 
        ? premiumShadow 
        : [
            BoxShadow(
              color: primary.withValues( alpha: .12),
              blurRadius: 20,
              offset: const Offset(0, 6),
            )
          ];
  }

  // ThemeData Definitions
  static ThemeData get darkTheme {
    final baseTextTheme = GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme);
    
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: backgroundDark,
      primaryColor: primary,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: secondary,
        surface: surfaceDark,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: textPrimaryDark,
      ),
      textTheme: baseTextTheme.copyWith(
        displayLarge: GoogleFonts.outfit(
          fontSize: 48,
          fontWeight: FontWeight.bold,
          color: textPrimaryDark,
          letterSpacing: -1.0,
        ),
        displayMedium: GoogleFonts.outfit(
          fontSize: 36,
          fontWeight: FontWeight.bold,
          color: textPrimaryDark,
        ),
        titleLarge: GoogleFonts.outfit(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: textPrimaryDark,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          color: textSecondaryDark,
          height: 1.5,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          color: textMutedDark,
          height: 1.4,
        ),
      ),
      cardTheme: const CardThemeData(
        color: cardBgDark,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
    );
  }

  static ThemeData get lightTheme {
    final baseTextTheme = GoogleFonts.outfitTextTheme(ThemeData.light().textTheme);
    
    return ThemeData.light().copyWith(
      scaffoldBackgroundColor: backgroundLight,
      primaryColor: primary,
      colorScheme: const ColorScheme.light(
        primary: primary,
        secondary: secondary,
        surface: surfaceLight,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: textPrimaryLight,
      ),
      textTheme: baseTextTheme.copyWith(
        displayLarge: GoogleFonts.outfit(
          fontSize: 48,
          fontWeight: FontWeight.bold,
          color: textPrimaryLight,
          letterSpacing: -1.0,
        ),
        displayMedium: GoogleFonts.outfit(
          fontSize: 36,
          fontWeight: FontWeight.bold,
          color: textPrimaryLight,
        ),
        titleLarge: GoogleFonts.outfit(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: textPrimaryLight,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          color: textSecondaryLight,
          height: 1.5,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          color: textMutedLight,
          height: 1.4,
        ),
      ),
      cardTheme: const CardThemeData(
        color: cardBgLight,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // ─── Color Palette ────────────────────────────────────────────────────────
  static const Color primary = Color(0xFF2DD4BF);       // Teal
  static const Color primaryDark = Color(0xFF14B8A6);
  static const Color primaryGlow = Color(0x402DD4BF);   // Teal glow

  static const Color bgDeep = Color(0xFF0A0F1E);        // Deepest bg
  static const Color bgBase = Color(0xFF0F172A);        // Main bg
  static const Color bgSurface = Color(0xFF1E293B);     // Cards
  static const Color bgElevated = Color(0xFF273548);    // Elevated cards
  static const Color bgDark = Color(0xFF0A0F1E);        // Alias for bgDeep

  static const Color glass = Color(0x0DFFFFFF);         // Glass base
  static const Color glassBorder = Color(0x1AFFFFFF);   // Glass border

  static const Color textPrimary = Color(0xFFF1F5F9);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF475569);

  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  static const Color stationAvailable = Color(0xFF22C55E);
  static const Color stationBusy = Color(0xFFF59E0B);
  static const Color stationOffline = Color(0xFFEF4444);

  // ─── Gradients ────────────────────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF2DD4BF), Color(0xFF0EA5E9)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient bgGradient = LinearGradient(
    colors: [Color(0xFF0A0F1E), Color(0xFF0F172A), Color(0xFF0D1929)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF1E293B), Color(0xFF162030)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ─── Typography ───────────────────────────────────────────────────────────
  static TextStyle get displayLarge => GoogleFonts.syne(
        fontSize: 36,
        fontWeight: FontWeight.w800,
        color: textPrimary,
        letterSpacing: -1.0,
      );

  static TextStyle get displayMedium => GoogleFonts.syne(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: textPrimary,
        letterSpacing: -0.5,
      );

  static TextStyle get displaySmall => GoogleFonts.syne(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: textPrimary,
        letterSpacing: -0.5,
      );

  static TextStyle get headlineLarge => GoogleFonts.syne(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: textPrimary,
      );

  static TextStyle get headlineMedium => GoogleFonts.syne(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      );

  static TextStyle get headlineSmall => GoogleFonts.syne(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      );

  static TextStyle get bodyLarge => GoogleFonts.dmSans(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: textPrimary,
      );

  static TextStyle get bodyMedium => GoogleFonts.dmSans(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: textSecondary,
      );

  static TextStyle get bodySmall => GoogleFonts.dmSans(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: textSecondary,
      );

  static TextStyle get labelLarge => GoogleFonts.dmSans(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        letterSpacing: 0.5,
      );

  static TextStyle get labelSmall => GoogleFonts.dmSans(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: textMuted,
        letterSpacing: 0.8,
      );

  // ─── Theme Data ───────────────────────────────────────────────────────────
  static ThemeData get darkTheme => _buildTheme(Brightness.dark);
  static ThemeData get lightTheme => _buildTheme(Brightness.light);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final bg = isDark ? bgBase : const Color(0xFFF8FAFC);
    final surface = isDark ? bgSurface : Colors.white;
    final text = isDark ? textPrimary : const Color(0xFF0F172A);
    final textSub = isDark ? textSecondary : const Color(0xFF64748B);

    return ThemeData(
      brightness: brightness,
      scaffoldBackgroundColor: bg,
      primaryColor: primary,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: primary,
        onPrimary: Colors.white,
        secondary: primaryDark,
        onSecondary: Colors.white,
        surface: surface,
        onSurface: text,
        background: bg,
        onBackground: text,
        error: error,
        onError: Colors.white,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: headlineMedium.copyWith(color: text),
        iconTheme: IconThemeData(color: text),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? bgSurface : const Color(0xFFE2E8F0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: isDark ? glassBorder : Colors.transparent),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: isDark ? glassBorder : Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: primary, width: 1.5),
        ),
        labelStyle: GoogleFonts.dmSans(color: textSub, fontSize: 14),
        hintStyle: GoogleFonts.dmSans(color: textMuted, fontSize: 14),
      ),
      textTheme: GoogleFonts.dmSansTextTheme(
        (isDark ? ThemeData.dark() : ThemeData.light()).textTheme,
      ).copyWith(
        displayLarge: displayLarge.copyWith(color: text),
        displayMedium: displayMedium.copyWith(color: text),
        headlineLarge: headlineLarge.copyWith(color: text),
        headlineMedium: headlineMedium.copyWith(color: text),
        bodyLarge: bodyLarge.copyWith(color: text),
        bodyMedium: bodyMedium.copyWith(color: textSub),
      ),
      dividerColor: isDark ? glassBorder : Colors.black12,
    );
  }

  // ─── Shadows & Decorations ───────────────────────────────────────────────
  static List<BoxShadow> get primaryGlowShadow => [
        BoxShadow(
          color: primary.withOpacity(0.3),
          blurRadius: 20,
          spreadRadius: -4,
        ),
      ];

  static BoxDecoration glassDecoration({
    double borderRadius = 16,
    Color? borderColor,
  }) =>
      BoxDecoration(
        color: glass,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: borderColor ?? glassBorder,
          width: 1,
        ),
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.07),
            Colors.white.withOpacity(0.02),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      );
}

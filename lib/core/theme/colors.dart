import 'package:flutter/material.dart';

/// Unified Apna Batwa design system — inspired by Revolut / Wise minimalist fintech.
class AppColors {
  AppColors._();

  // Brand Accents
  static const Color primaryDark = Color(0xFF3B82F6); // Crisp Electric Cobalt
  static const Color primaryLight = Color(0xFF0057FF); // Deep Revolut Cobalt
  static const Color primaryBlue = Color(0xFF3B82F6);
  static const Color primaryNavy = Color(0xFF131720);
  static const Color accentColor = Color(0xFF10D9A0); // Wise Mint Emerald
  static const Color irisAccent = Color(0xFF8B5CF6); // Subtle Savings / Analytics Violet
  static const Color brandGlow = Color(0x283B82F6);

  // Semantic Colors
  static const Color successGreen = Color(0xFF10D9A0);
  static const Color successGreenLight = Color(0xFF00A372);
  static const Color expenseRed = Color(0xFFFF5A65);
  static const Color expenseRedLight = Color(0xFFE12D39);
  static const Color warningAmber = Color(0xFFF5A623);
  static const Color warningAmberLight = Color(0xFFD97706);
  static const Color infoCyan = Color(0xFF38BDF8);

  // Dark Mode Surfaces (Silky Obsidian — Default)
  static const Color backgroundDark = Color(0xFF0B0E14);
  static const Color cardDark = Color(0xFF131720);
  static const Color cardElevatedDark = Color(0xFF1A202C);
  static const Color borderDark = Color(0xFF212838);
  static const Color borderSubtleDark = Color(0x14FFFFFF);
  static const Color textMainDark = Color(0xFFF5F7FA);
  static const Color textSecondaryDark = Color(0xFF949EB2);
  static const Color textMutedDark = Color(0xFF5E687B);

  // Light Mode Surfaces (Clean Porcelain)
  static const Color backgroundLight = Color(0xFFF4F6FA);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardElevatedLight = Color(0xFFEDF0F7);
  static const Color borderLight = Color(0xFFE3E8F2);
  static const Color borderSubtleLight = Color(0x0D0D1117);
  static const Color textMainLight = Color(0xFF0D1117);
  static const Color textSecondaryLight = Color(0xFF5A6475);
  static const Color textMutedLight = Color(0xFF8B95A7);

  // Signature Card / Hero Gradients
  static const LinearGradient balanceGradientDark = LinearGradient(
    colors: [Color(0xFF141B2D), Color(0xFF101827), Color(0xFF0E1D2F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient balanceGradientLight = LinearGradient(
    colors: [Color(0xFF0F172A), Color(0xFF162447), Color(0xFF0D2B4E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF2563EB), Color(0xFF3B82F6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient emeraldGradient = LinearGradient(
    colors: [Color(0xFF059669), Color(0xFF10D9A0)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Context-aware helpers
  static bool isDark(BuildContext context) => Theme.of(context).brightness == Brightness.dark;

  static Color bg(BuildContext context) => isDark(context) ? backgroundDark : backgroundLight;
  static Color card(BuildContext context) => isDark(context) ? cardDark : cardLight;
  static Color elevated(BuildContext context) =>
      isDark(context) ? cardElevatedDark : cardElevatedLight;
  static Color border(BuildContext context) => isDark(context) ? borderDark : borderLight;
  static Color textPrimary(BuildContext context) => isDark(context) ? textMainDark : textMainLight;
  static Color textSecondary(BuildContext context) =>
      isDark(context) ? textSecondaryDark : textSecondaryLight;
  static Color textMuted(BuildContext context) => isDark(context) ? textMutedDark : textMutedLight;
  static Color primary(BuildContext context) => isDark(context) ? primaryDark : primaryLight;
  static Color positive(BuildContext context) =>
      isDark(context) ? successGreen : successGreenLight;
  static Color negative(BuildContext context) =>
      isDark(context) ? expenseRed : expenseRedLight;
  static Color warning(BuildContext context) =>
      isDark(context) ? warningAmber : warningAmberLight;

  static List<BoxShadow> softShadow(BuildContext context) {
    if (isDark(context)) {
      return [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.28),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ];
    }
    return [
      BoxShadow(
        color: const Color(0xFF0F172A).withValues(alpha: 0.05),
        blurRadius: 18,
        offset: const Offset(0, 6),
      ),
      BoxShadow(
        color: const Color(0xFF0F172A).withValues(alpha: 0.02),
        blurRadius: 4,
        offset: const Offset(0, 1),
      ),
    ];
  }
}

class AppSpacing {
  AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
}

class AppRadii {
  AppRadii._();

  static const double sm = 10;
  static const double md = 14;
  static const double lg = 18;
  static const double xl = 22;
  static const double xxl = 28;
  static const double pill = 999;
}

class AppTypography {
  AppTypography._();

  static const List<FontFeature> tabular = [FontFeature.tabularFigures()];

  static TextStyle heroBalance(Color color) => TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.w800,
        letterSpacing: -1.4,
        height: 1.05,
        color: color,
        fontFeatures: tabular,
      );

  static TextStyle screenTitle(Color color) => TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.6,
        color: color,
      );

  static TextStyle sectionTitle(Color color) => TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.25,
        color: color,
      );

  static TextStyle cardValue(Color color, {double size = 18}) => TextStyle(
        fontSize: size,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        color: color,
        fontFeatures: tabular,
      );

  static TextStyle money(Color color, {double size = 15, FontWeight weight = FontWeight.w700}) =>
      TextStyle(
        fontSize: size,
        fontWeight: weight,
        letterSpacing: -0.2,
        color: color,
        fontFeatures: tabular,
      );

  static TextStyle microLabel(Color color) => TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
        color: color,
      );
}

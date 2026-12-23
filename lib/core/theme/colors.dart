import 'package:flutter/material.dart';

enum BankThemePreset {
  apnaBatwa,
  sadapay,
  nayapay,
  meezan,
  hbl,
  ubl,
}

class BankThemeConfig {
  final BankThemePreset preset;
  final String id;
  final String name;
  final String subtitle;
  final Color primaryColor; // Used on solid buttons, FABs, and gradients
  final Color primaryDarkTextColor; // High-contrast tint for icons/text on dark surface
  final Color primaryLightColor; // Used on light backgrounds
  final Color accentColor;
  final LinearGradient cardGradient;
  final Color chipColor;
  final IconData bankIcon;

  const BankThemeConfig({
    required this.preset,
    required this.id,
    required this.name,
    required this.subtitle,
    required this.primaryColor,
    required this.primaryDarkTextColor,
    required this.primaryLightColor,
    required this.accentColor,
    required this.cardGradient,
    required this.chipColor,
    required this.bankIcon,
  });

  /// Default Apna Batwa 3-Color Signature Theme:
  /// 1) Royal Plum (#701E7D)  2) Mint Emerald (#00C48C)  3) Rose Coral (#FF5E73)
  static const BankThemeConfig apnaBatwa = BankThemeConfig(
    preset: BankThemePreset.apnaBatwa,
    id: 'apnaBatwa',
    name: 'Apna Batwa',
    subtitle: 'Royal Plum Signature (Default)',
    primaryColor: Color(0xFF701E7D),
    primaryDarkTextColor: Color(0xFFC978D6),
    primaryLightColor: Color(0xFF701E7D),
    accentColor: Color(0xFF00C48C),
    cardGradient: LinearGradient(
      colors: [Color(0xFF701E7D), Color(0xFF4D1357), Color(0xFF1E0A24)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    chipColor: Color(0xFFE5C97B),
    bankIcon: Icons.account_balance_wallet_rounded,
  );

  static const BankThemeConfig sadapay = BankThemeConfig(
    preset: BankThemePreset.sadapay,
    id: 'sadapay',
    name: 'SadaPay',
    subtitle: 'Coral & Mint',
    primaryColor: Color(0xFFFF6B57),
    primaryDarkTextColor: Color(0xFFFF7A68),
    primaryLightColor: Color(0xFFE55340),
    accentColor: Color(0xFF00C48C),
    cardGradient: LinearGradient(
      colors: [Color(0xFFFF6B57), Color(0xFFE85A4A), Color(0xFF2B1822)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    chipColor: Color(0xFFFFD700),
    bankIcon: Icons.flash_on_rounded,
  );

  static const BankThemeConfig nayapay = BankThemeConfig(
    preset: BankThemePreset.nayapay,
    id: 'nayapay',
    name: 'NayaPay',
    subtitle: 'Vibrant Orange',
    primaryColor: Color(0xFFFF5A00),
    primaryDarkTextColor: Color(0xFFFF762B),
    primaryLightColor: Color(0xFFE65100),
    accentColor: Color(0xFF00C2A8),
    cardGradient: LinearGradient(
      colors: [Color(0xFFFF5A00), Color(0xFFD94800), Color(0xFF24140D)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    chipColor: Color(0xFFFFE082),
    bankIcon: Icons.all_inclusive_rounded,
  );

  static const BankThemeConfig meezan = BankThemeConfig(
    preset: BankThemePreset.meezan,
    id: 'meezan',
    name: 'Meezan Bank',
    subtitle: 'Royal Navy & Gold',
    primaryColor: Color(0xFF004080),
    primaryDarkTextColor: Color(0xFF60A5FA),
    primaryLightColor: Color(0xFF004080),
    accentColor: Color(0xFFD4AF37),
    cardGradient: LinearGradient(
      colors: [Color(0xFF001F3F), Color(0xFF003366), Color(0xFF8C7235)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    chipColor: Color(0xFFE5C158),
    bankIcon: Icons.account_balance_rounded,
  );

  static const BankThemeConfig hbl = BankThemeConfig(
    preset: BankThemePreset.hbl,
    id: 'hbl',
    name: 'HBL',
    subtitle: 'Deep Emerald',
    primaryColor: Color(0xFF008269),
    primaryDarkTextColor: Color(0xFF10D9A0),
    primaryLightColor: Color(0xFF008269),
    accentColor: Color(0xFF00BFA5),
    cardGradient: LinearGradient(
      colors: [Color(0xFF008269), Color(0xFF005E4C), Color(0xFF032D25)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    chipColor: Color(0xFFFFD700),
    bankIcon: Icons.assured_workload_rounded,
  );

  static const BankThemeConfig ubl = BankThemeConfig(
    preset: BankThemePreset.ubl,
    id: 'ubl',
    name: 'UBL',
    subtitle: 'Azure Blue',
    primaryColor: Color(0xFF0055A5),
    primaryDarkTextColor: Color(0xFF4DA3FF),
    primaryLightColor: Color(0xFF0055A5),
    accentColor: Color(0xFFFFC72C),
    cardGradient: LinearGradient(
      colors: [Color(0xFF003E78), Color(0xFF0055A5), Color(0xFF00274D)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    chipColor: Color(0xFFFFD700),
    bankIcon: Icons.shield_rounded,
  );

  static List<BankThemeConfig> get allBanks => [
        apnaBatwa,
        sadapay,
        nayapay,
        meezan,
        hbl,
        ubl,
      ];

  static BankThemeConfig getConfig(BankThemePreset preset) {
    switch (preset) {
      case BankThemePreset.sadapay:
        return sadapay;
      case BankThemePreset.nayapay:
        return nayapay;
      case BankThemePreset.meezan:
        return meezan;
      case BankThemePreset.hbl:
        return hbl;
      case BankThemePreset.ubl:
        return ubl;
      case BankThemePreset.apnaBatwa:
        return apnaBatwa;
    }
  }

  static BankThemePreset fromId(String? id) {
    switch (id) {
      case 'sadapay':
        return BankThemePreset.sadapay;
      case 'nayapay':
        return BankThemePreset.nayapay;
      case 'meezan':
        return BankThemePreset.meezan;
      case 'hbl':
        return BankThemePreset.hbl;
      case 'ubl':
        return BankThemePreset.ubl;
      case 'apnaBatwa':
      case 'defaultBatwa':
      default:
        return BankThemePreset.apnaBatwa;
    }
  }
}

/// Apna Batwa 3-Color Design System:
/// 1) #701E7D Royal Plum (Primary)  2) #00C48C Mint Emerald (Positive)  3) #FF5E73 Rose Coral (Negative)
class AppColors {
  AppColors._();

  static BankThemeConfig _activeBank = BankThemeConfig.apnaBatwa;

  static void setBankConfig(BankThemeConfig config) {
    _activeBank = config;
  }

  static BankThemeConfig get currentBank => _activeBank;

  // Brand Accents
  static Color get primaryDark => _activeBank.primaryDarkTextColor;
  static Color get primaryLight => _activeBank.primaryLightColor;
  static Color get primaryBlue => _activeBank.primaryDarkTextColor;
  static const Color primaryNavy = Color(0xFF15101A);
  static Color get accentColor => _activeBank.accentColor;
  static Color get irisAccent => _activeBank.primaryDarkTextColor;
  static Color get brandGlow => _activeBank.primaryColor.withValues(alpha: 0.22);

  // 2 Complementary Semantic Colors paired with #701E7D
  static const Color successGreen = Color(0xFF00C48C);
  static const Color successGreenLight = Color(0xFF008F63);
  static const Color expenseRed = Color(0xFFFF5E73);
  static const Color expenseRedLight = Color(0xFFE12D48);
  static const Color warningAmber = Color(0xFFF5A623);
  static const Color warningAmberLight = Color(0xFFD97706);
  static const Color infoCyan = Color(0xFF00C48C);

  // Dark Mode Surfaces (Subtle Plum-Obsidian)
  static const Color backgroundDark = Color(0xFF0D0A12);
  static const Color cardDark = Color(0xFF16121D);
  static const Color cardElevatedDark = Color(0xFF1E1828);
  static const Color borderDark = Color(0xFF282035);
  static const Color borderSubtleDark = Color(0x14FFFFFF);
  static const Color textMainDark = Color(0xFFF6F4F9);
  static const Color textSecondaryDark = Color(0xFF9F96AD);
  static const Color textMutedDark = Color(0xFF6B627A);

  // Light Mode Surfaces (Clean Warm Porcelain)
  static const Color backgroundLight = Color(0xFFF7F5FA);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardElevatedLight = Color(0xFFEFECF5);
  static const Color borderLight = Color(0xFFE6E0EE);
  static const Color borderSubtleLight = Color(0x0D0D1117);
  static const Color textMainLight = Color(0xFF130E18);
  static const Color textSecondaryLight = Color(0xFF5F5669);
  static const Color textMutedLight = Color(0xFF8F8699);

  // Card Gradients
  static LinearGradient get balanceGradientDark => _activeBank.cardGradient;
  static LinearGradient get balanceGradientLight => _activeBank.cardGradient;

  static LinearGradient get primaryGradient => LinearGradient(
        colors: [_activeBank.primaryColor, _activeBank.primaryDarkTextColor],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  static const LinearGradient emeraldGradient = LinearGradient(
    colors: [Color(0xFF008F63), Color(0xFF00C48C)],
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

  /// Readable brand accent for text & icons on surface backgrounds.
  static Color primary(BuildContext context) =>
      isDark(context) ? _activeBank.primaryDarkTextColor : _activeBank.primaryLightColor;

  /// True solid brand color (#701E7D for Apna Batwa) used on filled buttons & badges with white text.
  static Color solidPrimary(BuildContext context) => _activeBank.primaryColor;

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
          color: Colors.black.withValues(alpha: 0.30),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ];
    }
    return [
      BoxShadow(
        color: const Color(0xFF1A0A24).withValues(alpha: 0.05),
        blurRadius: 18,
        offset: const Offset(0, 6),
      ),
      BoxShadow(
        color: const Color(0xFF1A0A24).withValues(alpha: 0.02),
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

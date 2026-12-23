import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData buildTheme(
    Brightness brightness, [
    BankThemeConfig? bank,
    String? fontFamily,
  ]) {
    final bankConfig = bank ?? AppColors.currentBank;
    final isDark = brightness == Brightness.dark;
    final isMono = bankConfig.preset == BankThemePreset.apnaBatwa;
    final solidPrimary = isMono
        ? (isDark ? const Color(0xFFFFFFFF) : const Color(0xFF09090B))
        : bankConfig.primaryColor;
    final onSolidPrimary = (isMono && isDark) ? const Color(0xFF09090B) : Colors.white;
    final primary = isDark ? bankConfig.primaryDarkTextColor : bankConfig.primaryLightColor;
    final secondary = isDark ? AppColors.successGreen : AppColors.successGreenLight;
    final error = isDark ? AppColors.expenseRed : AppColors.expenseRedLight;
    final bg = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final elevated = isDark ? AppColors.cardElevatedDark : AppColors.cardElevatedLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final textMain = isDark ? AppColors.textMainDark : AppColors.textMainLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final textMuted = isDark ? AppColors.textMutedDark : AppColors.textMutedLight;
    final effectiveFont = fontFamily ?? AppTypography.mathFontFamily;
    const fallbackFonts = AppTypography.fallbackFonts;

    final baseTextTheme = ThemeData(brightness: brightness).textTheme;
    final rawTextTheme = baseTextTheme.copyWith(
      displaySmall: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w800,
        letterSpacing: -1.1,
        color: textMain,
        fontFamilyFallback: fallbackFonts,
      ),
      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.6,
        color: textMain,
        fontFamilyFallback: fallbackFonts,
      ),
      headlineSmall: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        color: textMain,
        fontFamilyFallback: fallbackFonts,
      ),
      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: textMain,
        fontFamilyFallback: fallbackFonts,
      ),
      titleMedium: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.15,
        color: textMain,
        fontFamilyFallback: fallbackFonts,
      ),
      titleSmall: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: textMain,
        fontFamilyFallback: fallbackFonts,
      ),
      bodyLarge: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: textMain,
        fontFamilyFallback: fallbackFonts,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: textSecondary,
        fontFamilyFallback: fallbackFonts,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: textMuted,
        fontFamilyFallback: fallbackFonts,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
        color: textMain,
        fontFamilyFallback: fallbackFonts,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: textSecondary,
        fontFamilyFallback: fallbackFonts,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
        color: textMuted,
        fontFamilyFallback: fallbackFonts,
      ),
    );
    final textTheme = rawTextTheme.apply(
      fontFamily: effectiveFont,
      fontFamilyFallback: fallbackFonts,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: effectiveFont,
      fontFamilyFallback: fallbackFonts,
      primaryColor: primary,
      scaffoldBackgroundColor: bg,
      canvasColor: bg,
      splashFactory: kIsWeb ? InkRipple.splashFactory : InkSparkle.splashFactory,
      textTheme: textTheme,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: primary,
        onPrimary: onSolidPrimary,
        secondary: secondary,
        onSecondary: Colors.white,
        tertiary: secondary,
        onTertiary: Colors.white,
        error: error,
        onError: Colors.white,
        surface: cardBg,
        onSurface: textMain,
        surfaceContainerHighest: elevated,
        onSurfaceVariant: textSecondary,
        outline: border,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        foregroundColor: textMain,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        systemOverlayStyle: isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
        iconTheme: IconThemeData(color: textMain, size: 22),
        titleTextStyle: TextStyle(
          fontFamily: effectiveFont,
          fontFamilyFallback: fallbackFonts,
          color: textMain,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: border,
        thickness: 1,
        space: 1,
      ),
      cardTheme: CardThemeData(
        color: cardBg,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.xl),
          side: BorderSide(color: border, width: 1),
        ),
      ),
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        iconColor: textSecondary,
        titleTextStyle: TextStyle(
          fontFamily: effectiveFont,
          fontFamilyFallback: fallbackFonts,
          fontSize: 15,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.15,
          color: textMain,
        ),
        subtitleTextStyle: TextStyle(
          fontFamily: effectiveFont,
          fontFamilyFallback: fallbackFonts,
          fontSize: 12.5,
          fontWeight: FontWeight.w400,
          color: textSecondary,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: solidPrimary,
          foregroundColor: onSolidPrimary,
          disabledBackgroundColor: elevated,
          disabledForegroundColor: textMuted,
          elevation: 0,
          minimumSize: const Size(0, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: TextStyle(
            fontFamily: effectiveFont,
            fontFamilyFallback: fallbackFonts,
            fontWeight: FontWeight.w700,
            fontSize: 15,
            letterSpacing: -0.15,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: solidPrimary,
          foregroundColor: onSolidPrimary,
          elevation: 0,
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          textStyle: TextStyle(
            fontFamily: effectiveFont,
            fontFamilyFallback: fallbackFonts,
            fontWeight: FontWeight.w700,
            fontSize: 14,
            letterSpacing: -0.1,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: textMain,
          side: BorderSide(color: border, width: 1.2),
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          textStyle: TextStyle(
            fontFamily: effectiveFont,
            fontFamilyFallback: fallbackFonts,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,
          textStyle: TextStyle(
            fontFamily: effectiveFont,
            fontFamilyFallback: fallbackFonts,
            fontWeight: FontWeight.w600,
            fontSize: 14,
            letterSpacing: -0.1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.sm),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: textMain,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: solidPrimary,
        foregroundColor: onSolidPrimary,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.pill),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) return solidPrimary;
            return elevated;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) return onSolidPrimary;
            return textSecondary;
          }),
          side: WidgetStateProperty.all(BorderSide(color: border, width: 1)),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadii.md)),
          ),
          textStyle: WidgetStateProperty.all(
            TextStyle(
              fontFamily: effectiveFont,
              fontFamilyFallback: fallbackFonts,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
      tabBarTheme: TabBarThemeData(
        indicatorColor: primary,
        labelColor: textMain,
        unselectedLabelColor: textSecondary,
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        labelStyle: TextStyle(
          fontFamily: effectiveFont,
          fontFamilyFallback: fallbackFonts,
          fontSize: 13.5,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: effectiveFont,
          fontFamilyFallback: fallbackFonts,
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: cardBg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.xl),
          side: BorderSide(color: border, width: 1),
        ),
        titleTextStyle: TextStyle(
          color: textMain,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        contentTextStyle: TextStyle(
          color: textSecondary,
          fontSize: 14,
          height: 1.45,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: cardBg,
        modalBackgroundColor: cardBg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        showDragHandle: true,
        dragHandleColor: isDark ? Colors.white24 : Colors.black12,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadii.xxl)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? AppColors.cardElevatedDark : AppColors.textMainLight,
        contentTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return onSolidPrimary;
          return textSecondary;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return solidPrimary;
          return elevated;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.transparent;
          return border;
        }),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: elevated,
        selectedColor: solidPrimary,
        secondarySelectedColor: solidPrimary,
        checkmarkColor: onSolidPrimary,
        side: BorderSide(color: border, width: 1),
        labelStyle: TextStyle(
          color: textMain,
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
        ),
        secondaryLabelStyle: TextStyle(
          color: onSolidPrimary,
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.pill),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: primary,
        linearTrackColor: elevated,
        circularTrackColor: elevated,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: elevated,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: BorderSide(color: border, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: BorderSide(color: border, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: BorderSide(color: primary, width: 1.8),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: BorderSide(color: error, width: 1.2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          borderSide: BorderSide(color: error, width: 1.8),
        ),
        labelStyle: TextStyle(color: textSecondary, fontSize: 14, fontWeight: FontWeight.w500),
        hintStyle: TextStyle(color: textMuted, fontSize: 14),
        prefixIconColor: textSecondary,
        suffixIconColor: textSecondary,
      ),
    );
  }

  static final ThemeData lightTheme = buildTheme(Brightness.light);
  static final ThemeData darkTheme = buildTheme(Brightness.dark);
}

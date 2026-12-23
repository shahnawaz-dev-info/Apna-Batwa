import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:apnabatwa/core/localization/app_language.dart';
import 'package:apnabatwa/core/localization/app_translations.dart';
import 'package:apnabatwa/core/providers/dashboard_settings_provider.dart';
import 'package:apnabatwa/core/providers/theme_providers.dart';
import 'package:apnabatwa/core/theme/app_theme.dart';
import 'package:apnabatwa/core/theme/colors.dart';
import 'package:apnabatwa/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:apnabatwa/features/more/presentation/screens/settings/appearance_settings_screen.dart';
import 'package:apnabatwa/features/more/presentation/screens/settings/language_settings_screen.dart';
import 'package:apnabatwa/features/onboarding/presentation/screens/onboarding_screen.dart';

void main() {
  test('BankThemeConfig defaults to Apna Batwa monochrome + Emerald & Coral 2-color palette and System theme', () {
    expect(BankThemeConfig.allBanks.length, equals(6));
    expect(BankThemeConfig.getConfig(BankThemePreset.apnaBatwa).name, equals('Apna Batwa'));
    expect(BankThemeConfig.apnaBatwa.primaryColor, equals(const Color(0xFF09090B)));
    expect(BankThemeConfig.apnaBatwa.accentColor, equals(const Color(0xFF10B981)));
    expect(AppColors.successGreen, equals(const Color(0xFF10B981)));
    expect(AppColors.expenseRed, equals(const Color(0xFFEF4444)));
    expect(ThemeModeNotifier().state, equals(ThemeMode.system));

    final darkTheme = AppTheme.buildTheme(Brightness.dark, BankThemeConfig.apnaBatwa);
    final lightTheme = AppTheme.buildTheme(Brightness.light, BankThemeConfig.apnaBatwa);
    expect(darkTheme.colorScheme.primary, equals(const Color(0xFFFFFFFF)));
    expect(darkTheme.colorScheme.onPrimary, equals(const Color(0xFF09090B)));
    expect(lightTheme.colorScheme.primary, equals(const Color(0xFF09090B)));
    expect(lightTheme.colorScheme.onPrimary, equals(Colors.white));
  });

  test('DashboardSettingsState keeps focused pure-finance toggles', () {
    const initial = DashboardSettingsState();
    expect(initial.enableKhata, isTrue);
    expect(initial.enableSavings, isTrue);
    expect(initial.showIncomeExpenseCards, isTrue);
    expect(initial.showBudgets, isTrue);
    expect(initial.showRecurring, isTrue);
    expect(initial.showRecentTransaction, isTrue);
    expect(initial.showFinancialTips, isTrue);

    final updated = initial.copyWith(enableKhata: false, showBudgets: false);
    expect(updated.enableKhata, isFalse);
    expect(updated.showBudgets, isFalse);
    expect(updated.enableSavings, isTrue);
  });

  test('Localization supports strictly English and Roman Urdu with PlusJakartaSans font', () {
    expect(AppLanguage.values, equals([AppLanguage.english, AppLanguage.romanUrdu]));
    expect(AppLanguage.english.fontFamily, equals('PlusJakartaSans'));
    expect(AppLanguage.romanUrdu.fontFamily, equals('PlusJakartaSans'));
    expect(AppLanguage.english.isRtl, isFalse);
    expect(AppLanguage.romanUrdu.isRtl, isFalse);
    expect(AppLanguage.english.textDirection, equals(TextDirection.ltr));
    expect(AppLanguage.romanUrdu.textDirection, equals(TextDirection.ltr));

    expect(AppTranslations.tr('app_name', AppLanguage.english), equals('Apna Batwa'));
    expect(AppTranslations.tr('app_name', AppLanguage.romanUrdu), equals('Apna Batwa'));
    expect(AppTranslations.tr('tab_reports', AppLanguage.romanUrdu), isNotEmpty);
  });

  testWidgets('Onboarding, Appearance, Language settings, and Dashboard render cleanly in Light & Dark themes', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.buildTheme(Brightness.light, BankThemeConfig.apnaBatwa),
          home: const OnboardingScreen(),
        ),
      ),
    );
    expect(find.text('Apna Batwa'), findsOneWidget);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.buildTheme(Brightness.dark, BankThemeConfig.apnaBatwa),
          home: const AppearanceSettingsScreen(),
        ),
      ),
    );
    expect(find.text('Apna Batwa'), findsWidgets);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.buildTheme(Brightness.dark, BankThemeConfig.apnaBatwa),
          home: const LanguageSettingsScreen(),
        ),
      ),
    );
    expect(find.text('English'), findsOneWidget);
    expect(find.text('Roman Urdu'), findsOneWidget);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.buildTheme(Brightness.light, BankThemeConfig.apnaBatwa),
          home: const DashboardScreen(),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Apna Batwa'), findsOneWidget);
  });
}

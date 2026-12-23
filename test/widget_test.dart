import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:apnabatwa/core/providers/dashboard_settings_provider.dart';
import 'package:apnabatwa/core/theme/app_theme.dart';
import 'package:apnabatwa/core/theme/colors.dart';
import 'package:apnabatwa/features/campus/presentation/screens/student_discounts_screen.dart';
import 'package:apnabatwa/features/campus/presentation/screens/study_timer_screen.dart';

void main() {
  test('BankThemeConfig has 6 valid themes with Apna Batwa Royal Plum (#701E7D) default', () {
    expect(BankThemeConfig.allBanks.length, equals(6));
    expect(BankThemeConfig.getConfig(BankThemePreset.apnaBatwa).name, equals('Apna Batwa'));
    expect(BankThemeConfig.apnaBatwa.primaryColor, equals(const Color(0xFF701E7D)));
    expect(BankThemeConfig.getConfig(BankThemePreset.sadapay).name, equals('SadaPay'));
    expect(BankThemeConfig.getConfig(BankThemePreset.nayapay).name, equals('NayaPay'));
    expect(BankThemeConfig.getConfig(BankThemePreset.meezan).name, equals('Meezan Bank'));
    expect(BankThemeConfig.getConfig(BankThemePreset.hbl).name, equals('HBL'));
    expect(BankThemeConfig.getConfig(BankThemePreset.ubl).name, equals('UBL'));

    final darkTheme = AppTheme.buildTheme(Brightness.dark, BankThemeConfig.apnaBatwa);
    final lightTheme = AppTheme.buildTheme(Brightness.light, BankThemeConfig.apnaBatwa);
    expect(darkTheme.colorScheme.primary, equals(BankThemeConfig.apnaBatwa.primaryDarkTextColor));
    expect(lightTheme.colorScheme.primary, equals(const Color(0xFF701E7D)));
  });

  test('DashboardSettingsState Student Packs control anyStudentPackEnabled flag', () {
    const initial = DashboardSettingsState();
    expect(initial.anyStudentPackEnabled, isTrue);

    final allOff = initial.copyWith(
      enableCampusPack: false,
      enableHostelPack: false,
      enableStudentFinancePack: false,
    );
    expect(allOff.anyStudentPackEnabled, isFalse);
  });

  testWidgets('StudyTimerScreen and StudentDiscountsScreen render cleanly', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.buildTheme(Brightness.dark, BankThemeConfig.apnaBatwa),
          home: const StudyTimerScreen(),
        ),
      ),
    );
    expect(find.text('Focus & Study Timer'), findsOneWidget);
    expect(find.text('25:00'), findsOneWidget);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.buildTheme(Brightness.dark, BankThemeConfig.apnaBatwa),
          home: const StudentDiscountsScreen(),
        ),
      ),
    );
    expect(find.text('Student Perks & Discounts'), findsOneWidget);
    expect(find.text('GitHub Student Developer Pack'), findsOneWidget);
  });
}

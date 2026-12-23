import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:apnabatwa/core/theme/app_theme.dart';
import 'package:apnabatwa/core/theme/colors.dart';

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
}

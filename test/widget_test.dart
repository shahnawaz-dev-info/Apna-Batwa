import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:apnabatwa/core/theme/app_theme.dart';
import 'package:apnabatwa/core/theme/colors.dart';

void main() {
  test('Unified Apna Batwa theme configures dark and light Material 3 palettes', () {
    expect(AppTheme.darkTheme.brightness, equals(Brightness.dark));
    expect(AppTheme.lightTheme.brightness, equals(Brightness.light));
    expect(AppTheme.darkTheme.scaffoldBackgroundColor, equals(AppColors.backgroundDark));
    expect(AppTheme.lightTheme.scaffoldBackgroundColor, equals(AppColors.backgroundLight));
    expect(AppTheme.darkTheme.colorScheme.primary, equals(AppColors.primaryDark));
    expect(AppTheme.lightTheme.colorScheme.primary, equals(AppColors.primaryLight));
  });
}

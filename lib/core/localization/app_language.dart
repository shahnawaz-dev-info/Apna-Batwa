import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppLanguage {
  english,
  urdu,
  romanUrdu,
  arabic,
  punjabi,
}

extension AppLanguageX on AppLanguage {
  String get storageKey {
    switch (this) {
      case AppLanguage.english:
        return 'english';
      case AppLanguage.urdu:
        return 'urdu';
      case AppLanguage.romanUrdu:
        return 'roman_urdu';
      case AppLanguage.arabic:
        return 'arabic';
      case AppLanguage.punjabi:
        return 'punjabi';
    }
  }

  String get nativeLabel {
    switch (this) {
      case AppLanguage.english:
        return 'English';
      case AppLanguage.urdu:
        return 'اردو';
      case AppLanguage.romanUrdu:
        return 'Roman Urdu';
      case AppLanguage.arabic:
        return 'العربية';
      case AppLanguage.punjabi:
        return 'پنجابی';
    }
  }

  String get subtitleLabel {
    switch (this) {
      case AppLanguage.english:
        return 'Use English across all screens & reports';
      case AppLanguage.urdu:
        return 'پوری ایپ میں خوبصورت نستعلیق اردو استعمال کریں';
      case AppLanguage.romanUrdu:
        return 'Poore app mein asaan Roman Urdu istemaal karein';
      case AppLanguage.arabic:
        return 'استخدم اللغة العربية في جميع الشاشات والتقارير';
      case AppLanguage.punjabi:
        return 'پوری ایپ وچ سوہنی پنجابی ورتو (شاہ مکھی نستعلیق)';
    }
  }

  bool get isRtl =>
      this == AppLanguage.urdu ||
      this == AppLanguage.arabic ||
      this == AppLanguage.punjabi;

  String? get fontFamily {
    switch (this) {
      case AppLanguage.urdu:
      case AppLanguage.punjabi:
        return 'NotoNastaliqUrdu';
      case AppLanguage.arabic:
        return 'NotoSansArabic';
      case AppLanguage.english:
      case AppLanguage.romanUrdu:
        return null;
    }
  }

  TextDirection get textDirection =>
      isRtl ? TextDirection.rtl : TextDirection.ltr;
}

class AppLanguageNotifier extends StateNotifier<AppLanguage> {
  static const String _key = 'app_language';

  AppLanguageNotifier() : super(AppLanguage.english) {
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedStr = prefs.getString(_key);
      state = fromStorageKey(savedStr);
    } catch (_) {
      state = AppLanguage.english;
    }
  }

  static AppLanguage fromStorageKey(String? val) {
    switch (val) {
      case 'urdu':
        return AppLanguage.urdu;
      case 'roman_urdu':
        return AppLanguage.romanUrdu;
      case 'arabic':
        return AppLanguage.arabic;
      case 'punjabi':
        return AppLanguage.punjabi;
      case 'english':
      default:
        return AppLanguage.english;
    }
  }

  Future<void> setLanguage(AppLanguage language) async {
    state = language;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, language.storageKey);
    } catch (_) {}
  }
}

final appLanguageProvider =
    StateNotifierProvider<AppLanguageNotifier, AppLanguage>((ref) {
  return AppLanguageNotifier();
});

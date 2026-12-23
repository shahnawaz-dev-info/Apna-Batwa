import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppLanguage {
  english,
  romanUrdu,
}

extension AppLanguageX on AppLanguage {
  String get storageKey {
    switch (this) {
      case AppLanguage.english:
        return 'english';
      case AppLanguage.romanUrdu:
        return 'roman_urdu';
    }
  }

  String get nativeLabel {
    switch (this) {
      case AppLanguage.english:
        return 'English';
      case AppLanguage.romanUrdu:
        return 'Roman Urdu';
    }
  }

  String get subtitleLabel {
    switch (this) {
      case AppLanguage.english:
        return 'Use English across all screens & reports';
      case AppLanguage.romanUrdu:
        return 'Poore app mein asaan Roman Urdu istemaal karein';
    }
  }

  bool get isRtl => false;

  String? get fontFamily => 'PlusJakartaSans';

  List<String> get fontFamilyFallback => const ['PlusJakartaSans'];

  TextDirection get textDirection => TextDirection.ltr;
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
      case 'roman_urdu':
        return AppLanguage.romanUrdu;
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

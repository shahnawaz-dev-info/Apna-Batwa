import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DashboardSettingsState {
  final bool enableKhata;
  final bool enableSavings;
  final bool showIncomeExpenseCards;
  final bool showBudgets;
  final bool showRecurring;
  final bool showRecentTransaction;
  final bool showFinancialTips;

  const DashboardSettingsState({
    this.enableKhata = true,
    this.enableSavings = true,
    this.showIncomeExpenseCards = true,
    this.showBudgets = true,
    this.showRecurring = true,
    this.showRecentTransaction = true,
    this.showFinancialTips = true,
  });

  DashboardSettingsState copyWith({
    bool? enableKhata,
    bool? enableSavings,
    bool? showIncomeExpenseCards,
    bool? showBudgets,
    bool? showRecurring,
    bool? showRecentTransaction,
    bool? showFinancialTips,
  }) {
    return DashboardSettingsState(
      enableKhata: enableKhata ?? this.enableKhata,
      enableSavings: enableSavings ?? this.enableSavings,
      showIncomeExpenseCards:
          showIncomeExpenseCards ?? this.showIncomeExpenseCards,
      showBudgets: showBudgets ?? this.showBudgets,
      showRecurring: showRecurring ?? this.showRecurring,
      showRecentTransaction:
          showRecentTransaction ?? this.showRecentTransaction,
      showFinancialTips: showFinancialTips ?? this.showFinancialTips,
    );
  }
}

class DashboardSettingsNotifier extends StateNotifier<DashboardSettingsState> {
  static const _kKhata = 'dash_enable_khata';
  static const _kSavings = 'dash_enable_savings';
  static const _kIncomeExpense = 'dash_show_income_expense';
  static const _kBudgets = 'dash_show_budgets';
  static const _kRecurring = 'dash_show_recurring';
  static const _kRecent = 'dash_show_recent';
  static const _kTips = 'dash_show_tips';

  DashboardSettingsNotifier() : super(const DashboardSettingsState()) {
    _load();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      state = DashboardSettingsState(
        enableKhata: prefs.getBool(_kKhata) ?? true,
        enableSavings: prefs.getBool(_kSavings) ?? true,
        showIncomeExpenseCards: prefs.getBool(_kIncomeExpense) ?? true,
        showBudgets: prefs.getBool(_kBudgets) ?? true,
        showRecurring: prefs.getBool(_kRecurring) ?? true,
        showRecentTransaction: prefs.getBool(_kRecent) ?? true,
        showFinancialTips: prefs.getBool(_kTips) ?? true,
      );
    } catch (_) {}
  }

  Future<void> _saveBool(String key, bool value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(key, value);
    } catch (_) {}
  }

  Future<void> setEnableKhata(bool val) async {
    state = state.copyWith(enableKhata: val);
    await _saveBool(_kKhata, val);
  }

  Future<void> setEnableSavings(bool val) async {
    state = state.copyWith(enableSavings: val);
    await _saveBool(_kSavings, val);
  }

  Future<void> setShowIncomeExpenseCards(bool val) async {
    state = state.copyWith(showIncomeExpenseCards: val);
    await _saveBool(_kIncomeExpense, val);
  }

  Future<void> setShowBudgets(bool val) async {
    state = state.copyWith(showBudgets: val);
    await _saveBool(_kBudgets, val);
  }

  Future<void> setShowRecurring(bool val) async {
    state = state.copyWith(showRecurring: val);
    await _saveBool(_kRecurring, val);
  }

  Future<void> setShowRecentTransaction(bool val) async {
    state = state.copyWith(showRecentTransaction: val);
    await _saveBool(_kRecent, val);
  }

  Future<void> setShowFinancialTips(bool val) async {
    state = state.copyWith(showFinancialTips: val);
    await _saveBool(_kTips, val);
  }

  Future<void> resetAll() async {
    state = const DashboardSettingsState();
    await _saveBool(_kKhata, true);
    await _saveBool(_kSavings, true);
    await _saveBool(_kIncomeExpense, true);
    await _saveBool(_kBudgets, true);
    await _saveBool(_kRecurring, true);
    await _saveBool(_kRecent, true);
    await _saveBool(_kTips, true);
  }
}

final dashboardSettingsProvider =
    StateNotifierProvider<DashboardSettingsNotifier, DashboardSettingsState>(
  (ref) => DashboardSettingsNotifier(),
);

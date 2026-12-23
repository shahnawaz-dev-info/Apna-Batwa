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
  final bool enableHostelPack;
  final bool enableCampusPack;
  final bool enableStudentFinancePack;
  final bool showSafeToSpend;
  final bool showQuickChips;
  final bool showCampusGlance;

  const DashboardSettingsState({
    this.enableKhata = true,
    this.enableSavings = true,
    this.showIncomeExpenseCards = true,
    this.showBudgets = true,
    this.showRecurring = true,
    this.showRecentTransaction = true,
    this.showFinancialTips = true,
    this.enableHostelPack = true,
    this.enableCampusPack = true,
    this.enableStudentFinancePack = true,
    this.showSafeToSpend = true,
    this.showQuickChips = true,
    this.showCampusGlance = true,
  });

  bool get anyStudentPackEnabled =>
      enableHostelPack || enableCampusPack || enableStudentFinancePack;

  DashboardSettingsState copyWith({
    bool? enableKhata,
    bool? enableSavings,
    bool? showIncomeExpenseCards,
    bool? showBudgets,
    bool? showRecurring,
    bool? showRecentTransaction,
    bool? showFinancialTips,
    bool? enableHostelPack,
    bool? enableCampusPack,
    bool? enableStudentFinancePack,
    bool? showSafeToSpend,
    bool? showQuickChips,
    bool? showCampusGlance,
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
      enableHostelPack: enableHostelPack ?? this.enableHostelPack,
      enableCampusPack: enableCampusPack ?? this.enableCampusPack,
      enableStudentFinancePack:
          enableStudentFinancePack ?? this.enableStudentFinancePack,
      showSafeToSpend: showSafeToSpend ?? this.showSafeToSpend,
      showQuickChips: showQuickChips ?? this.showQuickChips,
      showCampusGlance: showCampusGlance ?? this.showCampusGlance,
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
  static const _kHostelPack = 'dash_enable_hostel_pack';
  static const _kCampusPack = 'dash_enable_campus_pack';
  static const _kStudentFinPack = 'dash_enable_student_fin_pack';
  static const _kSafeToSpend = 'dash_show_safe_to_spend';
  static const _kQuickChips = 'dash_show_quick_chips';
  static const _kCampusGlance = 'dash_show_campus_glance';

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
        enableHostelPack: prefs.getBool(_kHostelPack) ?? true,
        enableCampusPack: prefs.getBool(_kCampusPack) ?? true,
        enableStudentFinancePack: prefs.getBool(_kStudentFinPack) ?? true,
        showSafeToSpend: prefs.getBool(_kSafeToSpend) ?? true,
        showQuickChips: prefs.getBool(_kQuickChips) ?? true,
        showCampusGlance: prefs.getBool(_kCampusGlance) ?? true,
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

  Future<void> setEnableHostelPack(bool val) async {
    state = state.copyWith(enableHostelPack: val);
    await _saveBool(_kHostelPack, val);
  }

  Future<void> setEnableCampusPack(bool val) async {
    state = state.copyWith(enableCampusPack: val);
    await _saveBool(_kCampusPack, val);
  }

  Future<void> setEnableStudentFinancePack(bool val) async {
    state = state.copyWith(enableStudentFinancePack: val);
    await _saveBool(_kStudentFinPack, val);
  }

  Future<void> setShowSafeToSpend(bool val) async {
    state = state.copyWith(showSafeToSpend: val);
    await _saveBool(_kSafeToSpend, val);
  }

  Future<void> setShowQuickChips(bool val) async {
    state = state.copyWith(showQuickChips: val);
    await _saveBool(_kQuickChips, val);
  }

  Future<void> setShowCampusGlance(bool val) async {
    state = state.copyWith(showCampusGlance: val);
    await _saveBool(_kCampusGlance, val);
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
    await _saveBool(_kHostelPack, true);
    await _saveBool(_kCampusPack, true);
    await _saveBool(_kStudentFinPack, true);
    await _saveBool(_kSafeToSpend, true);
    await _saveBool(_kQuickChips, true);
    await _saveBool(_kCampusGlance, true);
  }
}

final dashboardSettingsProvider =
    StateNotifierProvider<DashboardSettingsNotifier, DashboardSettingsState>(
  (ref) => DashboardSettingsNotifier(),
);

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StudentSettingsState {
  final int messBreakfastCents;
  final int messLunchCents;
  final int messDinnerCents;
  final int monthlyAllowanceOverrideCents;
  final int zeroSpendStreakDays;
  final String lastZeroSpendDate;
  final int zeroSpendTargetDays;
  final int pomodoroSessions;
  final int pomodoroTotalMinutes;
  final String universityName;
  final String rollNumber;
  final String bloodGroup;
  final String hostelRoom;
  final String emergencyContactName;
  final String emergencyContactPhone;
  final List<String> claimedDiscountIds;

  const StudentSettingsState({
    this.messBreakfastCents = 12000, // Rs. 120
    this.messLunchCents = 20000, // Rs. 200
    this.messDinnerCents = 22000, // Rs. 220
    this.monthlyAllowanceOverrideCents = 0,
    this.zeroSpendStreakDays = 0,
    this.lastZeroSpendDate = '',
    this.zeroSpendTargetDays = 7,
    this.pomodoroSessions = 0,
    this.pomodoroTotalMinutes = 0,
    this.universityName = '',
    this.rollNumber = '',
    this.bloodGroup = 'O+',
    this.hostelRoom = '',
    this.emergencyContactName = '',
    this.emergencyContactPhone = '',
    this.claimedDiscountIds = const [],
  });

  StudentSettingsState copyWith({
    int? messBreakfastCents,
    int? messLunchCents,
    int? messDinnerCents,
    int? monthlyAllowanceOverrideCents,
    int? zeroSpendStreakDays,
    String? lastZeroSpendDate,
    int? zeroSpendTargetDays,
    int? pomodoroSessions,
    int? pomodoroTotalMinutes,
    String? universityName,
    String? rollNumber,
    String? bloodGroup,
    String? hostelRoom,
    String? emergencyContactName,
    String? emergencyContactPhone,
    List<String>? claimedDiscountIds,
  }) {
    return StudentSettingsState(
      messBreakfastCents: messBreakfastCents ?? this.messBreakfastCents,
      messLunchCents: messLunchCents ?? this.messLunchCents,
      messDinnerCents: messDinnerCents ?? this.messDinnerCents,
      monthlyAllowanceOverrideCents:
          monthlyAllowanceOverrideCents ?? this.monthlyAllowanceOverrideCents,
      zeroSpendStreakDays: zeroSpendStreakDays ?? this.zeroSpendStreakDays,
      lastZeroSpendDate: lastZeroSpendDate ?? this.lastZeroSpendDate,
      zeroSpendTargetDays: zeroSpendTargetDays ?? this.zeroSpendTargetDays,
      pomodoroSessions: pomodoroSessions ?? this.pomodoroSessions,
      pomodoroTotalMinutes: pomodoroTotalMinutes ?? this.pomodoroTotalMinutes,
      universityName: universityName ?? this.universityName,
      rollNumber: rollNumber ?? this.rollNumber,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      hostelRoom: hostelRoom ?? this.hostelRoom,
      emergencyContactName: emergencyContactName ?? this.emergencyContactName,
      emergencyContactPhone:
          emergencyContactPhone ?? this.emergencyContactPhone,
      claimedDiscountIds: claimedDiscountIds ?? this.claimedDiscountIds,
    );
  }
}

class StudentSettingsNotifier extends StateNotifier<StudentSettingsState> {
  static const _kBreakfast = 'student_mess_breakfast_cents';
  static const _kLunch = 'student_mess_lunch_cents';
  static const _kDinner = 'student_mess_dinner_cents';
  static const _kAllowance = 'student_monthly_allowance_cents';
  static const _kZeroStreak = 'student_zero_spend_streak';
  static const _kZeroLastDate = 'student_zero_spend_last_date';
  static const _kZeroTarget = 'student_zero_spend_target';
  static const _kPomoSessions = 'student_pomo_sessions';
  static const _kPomoMinutes = 'student_pomo_minutes';
  static const _kUniName = 'student_uni_name';
  static const _kRollNo = 'student_roll_number';
  static const _kBlood = 'student_blood_group';
  static const _kRoom = 'student_hostel_room';
  static const _kEmergName = 'student_emerg_name';
  static const _kEmergPhone = 'student_emerg_phone';
  static const _kDiscounts = 'student_claimed_discounts';

  StudentSettingsNotifier() : super(const StudentSettingsState()) {
    _load();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      state = StudentSettingsState(
        messBreakfastCents: prefs.getInt(_kBreakfast) ?? 12000,
        messLunchCents: prefs.getInt(_kLunch) ?? 20000,
        messDinnerCents: prefs.getInt(_kDinner) ?? 22000,
        monthlyAllowanceOverrideCents: prefs.getInt(_kAllowance) ?? 0,
        zeroSpendStreakDays: prefs.getInt(_kZeroStreak) ?? 0,
        lastZeroSpendDate: prefs.getString(_kZeroLastDate) ?? '',
        zeroSpendTargetDays: prefs.getInt(_kZeroTarget) ?? 7,
        pomodoroSessions: prefs.getInt(_kPomoSessions) ?? 0,
        pomodoroTotalMinutes: prefs.getInt(_kPomoMinutes) ?? 0,
        universityName: prefs.getString(_kUniName) ?? '',
        rollNumber: prefs.getString(_kRollNo) ?? '',
        bloodGroup: prefs.getString(_kBlood) ?? 'O+',
        hostelRoom: prefs.getString(_kRoom) ?? '',
        emergencyContactName: prefs.getString(_kEmergName) ?? '',
        emergencyContactPhone: prefs.getString(_kEmergPhone) ?? '',
        claimedDiscountIds: prefs.getStringList(_kDiscounts) ?? const [],
      );
    } catch (_) {}
  }

  Future<void> setMessRates({
    required int breakfastCents,
    required int lunchCents,
    required int dinnerCents,
  }) async {
    state = state.copyWith(
      messBreakfastCents: breakfastCents,
      messLunchCents: lunchCents,
      messDinnerCents: dinnerCents,
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kBreakfast, breakfastCents);
    await prefs.setInt(_kLunch, lunchCents);
    await prefs.setInt(_kDinner, dinnerCents);
  }

  Future<void> setMonthlyAllowanceOverride(int cents) async {
    state = state.copyWith(monthlyAllowanceOverrideCents: cents);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kAllowance, cents);
  }

  Future<void> checkInZeroSpendToday() async {
    final now = DateTime.now();
    final todayKey =
        '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    if (state.lastZeroSpendDate == todayKey) return;

    final yesterday = now.subtract(const Duration(days: 1));
    final yesterdayKey =
        '${yesterday.year.toString().padLeft(4, '0')}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')}';

    final newStreak = state.lastZeroSpendDate == yesterdayKey
        ? state.zeroSpendStreakDays + 1
        : 1;

    state = state.copyWith(
      zeroSpendStreakDays: newStreak,
      lastZeroSpendDate: todayKey,
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kZeroStreak, newStreak);
    await prefs.setString(_kZeroLastDate, todayKey);
  }

  Future<void> setZeroSpendTarget(int days) async {
    state = state.copyWith(zeroSpendTargetDays: days);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kZeroTarget, days);
  }

  Future<void> recordPomodoroSession(int minutes) async {
    final newSessions = state.pomodoroSessions + 1;
    final newMinutes = state.pomodoroTotalMinutes + minutes;
    state = state.copyWith(
      pomodoroSessions: newSessions,
      pomodoroTotalMinutes: newMinutes,
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kPomoSessions, newSessions);
    await prefs.setInt(_kPomoMinutes, newMinutes);
  }

  Future<void> updateEmergencyProfile({
    required String universityName,
    required String rollNumber,
    required String bloodGroup,
    required String hostelRoom,
    required String emergencyContactName,
    required String emergencyContactPhone,
  }) async {
    state = state.copyWith(
      universityName: universityName,
      rollNumber: rollNumber,
      bloodGroup: bloodGroup,
      hostelRoom: hostelRoom,
      emergencyContactName: emergencyContactName,
      emergencyContactPhone: emergencyContactPhone,
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kUniName, universityName);
    await prefs.setString(_kRollNo, rollNumber);
    await prefs.setString(_kBlood, bloodGroup);
    await prefs.setString(_kRoom, hostelRoom);
    await prefs.setString(_kEmergName, emergencyContactName);
    await prefs.setString(_kEmergPhone, emergencyContactPhone);
  }

  Future<void> toggleDiscountClaimed(String id) async {
    final list = List<String>.from(state.claimedDiscountIds);
    if (list.contains(id)) {
      list.remove(id);
    } else {
      list.add(id);
    }
    state = state.copyWith(claimedDiscountIds: list);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kDiscounts, list);
  }
}

final studentSettingsProvider =
    StateNotifierProvider<StudentSettingsNotifier, StudentSettingsState>(
  (ref) => StudentSettingsNotifier(),
);

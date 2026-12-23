import 'package:flutter_test/flutter_test.dart';
import 'package:apnabatwa/features/campus/domain/student_math.dart';

void main() {
  group('StudentMath Tests', () {
    test('calculateDailySafeToSpend computes mid-month daily limit and today remainder', () {
      // Month: Dec 2026 (31 days). On Dec 22 -> 10 days left (22..31)
      final summary = StudentMath.calculateDailySafeToSpend(
        monthBudgetOrIncomeCents: 2000000, // Rs. 20,000
        monthExpensesBeforeTodayCents: 1000000, // Rs. 10,000 spent before today
        todayExpensesCents: 30000, // Rs. 300 spent today
        now: DateTime(2026, 12, 22),
      );

      expect(summary.remainingDaysInMonth, equals(10));
      expect(summary.dailyLimitCents, equals(100000)); // Rs. 1,000/day
      expect(summary.todayRemainingCents, equals(70000)); // Rs. 700 left today
      expect(summary.isOverDailyLimit, isFalse);
    });

    test('calculateDailySafeToSpend flags overspend today', () {
      final summary = StudentMath.calculateDailySafeToSpend(
        monthBudgetOrIncomeCents: 100000,
        monthExpensesBeforeTodayCents: 50000,
        todayExpensesCents: 60000,
        now: DateTime(2026, 12, 30), // 2 days left -> daily cap 25000
      );

      expect(summary.dailyLimitCents, equals(25000));
      expect(summary.isOverDailyLimit, isTrue);
    });

    test('calculateAttendanceStatus computes safe skips and recovery classes', () {
      // 18 / 20 = 90% >= 75%. Can miss 4 classes (18 / 24 = 75%)
      final safe = StudentMath.calculateAttendanceStatus(
        attendedClasses: 18,
        totalClasses: 20,
        targetPct: 75.0,
      );
      expect(safe.isSafe, isTrue);
      expect(safe.currentPercentage, closeTo(90.0, 0.01));
      expect(safe.classesCanSkip, equals(4));
      expect(safe.classesNeededToRecover, equals(0));

      // 6 / 10 = 60% < 75%. Need 6 consecutive attends: (6+6)/(10+6) = 12/16 = 75%
      final danger = StudentMath.calculateAttendanceStatus(
        attendedClasses: 6,
        totalClasses: 10,
        targetPct: 75.0,
      );
      expect(danger.isSafe, isFalse);
      expect(danger.classesNeededToRecover, equals(6));
    });

    test('calculateSgpa and calculateRequiredSgpa compute accurate HEC GPAs', () {
      final sgpa = StudentMath.calculateSgpa([
        const GpaCourseInput(creditHours: 3, gradePoints: 4.0),
        const GpaCourseInput(creditHours: 3, gradePoints: 3.0),
      ]);
      expect(sgpa, closeTo(3.50, 0.001));

      final needed = StudentMath.calculateRequiredSgpa(
        currentCgpa: 3.00,
        completedCredits: 30,
        nextSemesterCredits: 15,
        targetCgpa: 3.20,
      );
      // (3.20*45 - 3.00*30) / 15 = (144 - 90) / 15 = 54 / 15 = 3.60
      expect(needed, closeTo(3.60, 0.001));
    });

    test('calculateEqualSplitShares divides cents cleanly with remainder', () {
      final shares = StudentMath.calculateEqualSplitShares(
        totalCents: 10000,
        participantCount: 3,
      );
      expect(shares, equals([3334, 3333, 3333]));
      expect(shares.fold<int>(0, (a, b) => a + b), equals(10000));
    });

    test('calculateUtilitySplit computes room meter bill and share', () {
      final res = StudentMath.calculateUtilitySplit(
        previousUnits: 1000,
        currentUnits: 1200,
        unitRateCents: 4000, // Rs. 40/unit
        fixedExtrasCents: 100000, // Rs. 1,000 fixed Wi-Fi
        roommatesCount: 3,
      );
      // 200 * 40 = Rs. 8000 + Rs. 1000 = Rs. 9000 / 3 = Rs. 3000
      expect(res.unitsConsumed, equals(200));
      expect(res.electricityCostCents, equals(800000));
      expect(res.totalPoolCents, equals(900000));
      expect(res.perPersonCents, equals(300000));
    });
  });
}

class SafeToSpendSummary {
  final int availableMonthCents;
  final int remainingDaysInMonth;
  final int dailyLimitCents;
  final int spentTodayCents;
  final int todayRemainingCents;
  final bool isOverDailyLimit;

  const SafeToSpendSummary({
    required this.availableMonthCents,
    required this.remainingDaysInMonth,
    required this.dailyLimitCents,
    required this.spentTodayCents,
    required this.todayRemainingCents,
    required this.isOverDailyLimit,
  });
}

class AttendanceStatusResult {
  final double currentPercentage;
  final double targetPercentage;
  final int classesCanSkip;
  final int classesNeededToRecover;
  final bool isSafe;

  const AttendanceStatusResult({
    required this.currentPercentage,
    required this.targetPercentage,
    required this.classesCanSkip,
    required this.classesNeededToRecover,
    required this.isSafe,
  });
}

class GpaCourseInput {
  final double creditHours;
  final double gradePoints;

  const GpaCourseInput({
    required this.creditHours,
    required this.gradePoints,
  });
}

class UtilitySplitResult {
  final int unitsConsumed;
  final int electricityCostCents;
  final int totalPoolCents;
  final int perPersonCents;

  const UtilitySplitResult({
    required this.unitsConsumed,
    required this.electricityCostCents,
    required this.totalPoolCents,
    required this.perPersonCents,
  });
}

class StudentMath {
  static SafeToSpendSummary calculateDailySafeToSpend({
    required int monthBudgetOrIncomeCents,
    required int monthExpensesBeforeTodayCents,
    required int todayExpensesCents,
    required DateTime now,
  }) {
    final daysInMonth = DateTime(now.year, now.month + 1, 0).day;
    final remainingDays = (daysInMonth - now.day + 1).clamp(1, 31);
    final availableAtStartOfToday =
        monthBudgetOrIncomeCents - monthExpensesBeforeTodayCents;

    final dailyLimitCents = availableAtStartOfToday > 0
        ? (availableAtStartOfToday / remainingDays).floor()
        : 0;

    final todayRemainingCents = dailyLimitCents - todayExpensesCents;

    return SafeToSpendSummary(
      availableMonthCents: monthBudgetOrIncomeCents -
          monthExpensesBeforeTodayCents -
          todayExpensesCents,
      remainingDaysInMonth: remainingDays,
      dailyLimitCents: dailyLimitCents,
      spentTodayCents: todayExpensesCents,
      todayRemainingCents: todayRemainingCents,
      isOverDailyLimit: todayRemainingCents < 0 || availableAtStartOfToday <= 0,
    );
  }

  static AttendanceStatusResult calculateAttendanceStatus({
    required int attendedClasses,
    required int totalClasses,
    double targetPct = 75.0,
  }) {
    if (totalClasses <= 0) {
      return AttendanceStatusResult(
        currentPercentage: 100.0,
        targetPercentage: targetPct,
        classesCanSkip: 0,
        classesNeededToRecover: 0,
        isSafe: true,
      );
    }

    final pct = (attendedClasses / totalClasses) * 100.0;
    final ratio = (targetPct / 100.0).clamp(0.01, 0.99);
    final isSafe = pct + 1e-6 >= targetPct;

    int canSkip = 0;
    int needed = 0;

    if (isSafe) {
      // Max skips s such that attended / (total + s) >= ratio
      // => attended >= ratio * total + ratio * s
      // => s <= (attended / ratio) - total
      final raw = ((attendedClasses / ratio) - totalClasses).floor();
      canSkip = raw > 0 ? raw : 0;
    } else {
      // Min future consecutive attends n such that (attended + n) / (total + n) >= ratio
      // => attended + n >= ratio * total + ratio * n
      // => n * (1 - ratio) >= ratio * total - attended
      final numerator = (ratio * totalClasses) - attendedClasses;
      final denom = 1.0 - ratio;
      final raw = (numerator / denom).ceil();
      needed = raw > 0 ? raw : 0;
    }

    return AttendanceStatusResult(
      currentPercentage: pct,
      targetPercentage: targetPct,
      classesCanSkip: canSkip,
      classesNeededToRecover: needed,
      isSafe: isSafe,
    );
  }

  static double calculateSgpa(List<GpaCourseInput> courses) {
    double totalPoints = 0.0;
    double totalCredits = 0.0;
    for (final c in courses) {
      if (c.creditHours <= 0) continue;
      totalPoints += c.creditHours * c.gradePoints;
      totalCredits += c.creditHours;
    }
    if (totalCredits <= 0) return 0.0;
    return totalPoints / totalCredits;
  }

  /// Returns required SGPA next semester (or null if unachievable / > 4.0)
  static double calculateRequiredSgpa({
    required double currentCgpa,
    required double completedCredits,
    required double nextSemesterCredits,
    required double targetCgpa,
  }) {
    if (nextSemesterCredits <= 0) return targetCgpa;
    final totalTargetPoints =
        targetCgpa * (completedCredits + nextSemesterCredits);
    final currentPoints = currentCgpa * completedCredits;
    return (totalTargetPoints - currentPoints) / nextSemesterCredits;
  }

  static List<int> calculateEqualSplitShares({
    required int totalCents,
    required int participantCount,
  }) {
    if (participantCount <= 0) return const [];
    final base = totalCents ~/ participantCount;
    final remainder = totalCents % participantCount;
    return List<int>.generate(
      participantCount,
      (i) => i < remainder ? base + 1 : base,
    );
  }

  static UtilitySplitResult calculateUtilitySplit({
    required int previousUnits,
    required int currentUnits,
    required int unitRateCents,
    required int fixedExtrasCents,
    required int roommatesCount,
  }) {
    final consumed =
        currentUnits > previousUnits ? (currentUnits - previousUnits) : 0;
    final elecCost = consumed * unitRateCents;
    final totalPool = elecCost + fixedExtrasCents;
    final count = roommatesCount <= 0 ? 1 : roommatesCount;
    final perPerson = (totalPool / count).round();

    return UtilitySplitResult(
      unitsConsumed: consumed,
      electricityCostCents: elecCost,
      totalPoolCents: totalPool,
      perPersonCents: perPerson,
    );
  }

  /// Standard Pakistani HEC 4.0 Grade Scale map
  static const Map<String, double> hecGradeScale = {
    'A / A+': 4.00,
    'A-': 3.67,
    'B+': 3.33,
    'B': 3.00,
    'B-': 2.67,
    'C+': 2.33,
    'C': 2.00,
    'C-': 1.67,
    'D+': 1.33,
    'D': 1.00,
    'F': 0.00,
  };
}

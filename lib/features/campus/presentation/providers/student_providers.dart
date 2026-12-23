import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/providers/student_settings_provider.dart';
import '../../../../data/local/app_database.dart';
import '../../../expenses/presentation/providers/expense_providers.dart';
import '../../../income/presentation/providers/income_providers.dart';
import '../../domain/student_math.dart';

final watchStudentDocumentsProvider =
    StreamProvider<List<StudentDocumentTableData>>((ref) {
  return ref.watch(databaseProvider).watchAllStudentDocuments();
});

final watchStudentCoursesProvider =
    StreamProvider<List<StudentCourseTableData>>((ref) {
  return ref.watch(databaseProvider).watchAllStudentCourses();
});

final watchAcademicTasksProvider =
    StreamProvider<List<AcademicTaskTableData>>((ref) {
  return ref.watch(databaseProvider).watchAllAcademicTasks();
});

final watchMessMealLogsProvider =
    StreamProvider<List<MessMealLogTableData>>((ref) {
  return ref.watch(databaseProvider).watchAllMessMealLogs();
});

final watchBillSplitsProvider =
    StreamProvider<List<BillSplitTableData>>((ref) {
  return ref.watch(databaseProvider).watchAllBillSplits();
});

final watchAllBillSplitParticipantsProvider =
    StreamProvider<List<BillSplitParticipantTableData>>((ref) {
  return ref.watch(databaseProvider).watchAllBillSplitParticipants();
});

final watchKametiGroupsProvider =
    StreamProvider<List<KametiGroupTableData>>((ref) {
  return ref.watch(databaseProvider).watchAllKametiGroups();
});

final watchStudentFeesProvider =
    StreamProvider<List<StudentFeeTableData>>((ref) {
  return ref.watch(databaseProvider).watchAllStudentFees();
});

final watchTuitionStudentsProvider =
    StreamProvider<List<TuitionStudentTableData>>((ref) {
  return ref.watch(databaseProvider).watchAllTuitionStudents();
});

final watchBorrowedItemsProvider =
    StreamProvider<List<BorrowedItemTableData>>((ref) {
  return ref.watch(databaseProvider).watchAllBorrowedItems();
});

final watchStudyHabitsProvider =
    StreamProvider<List<StudyHabitTableData>>((ref) {
  return ref.watch(databaseProvider).watchAllStudyHabits();
});

final dailySafeToSpendProvider = Provider<SafeToSpendSummary>((ref) {
  final now = DateTime.now();
  final incomes = ref.watch(watchAllIncomeProvider).maybeWhen(
        data: (l) => l,
        orElse: () => const [],
      );
  final expenses = ref.watch(watchAllExpensesProvider).maybeWhen(
        data: (l) => l,
        orElse: () => const [],
      );
  final studentSettings = ref.watch(studentSettingsProvider);

  int monthIncomeCents = 0;
  for (final inc in incomes) {
    if (inc.date.year == now.year && inc.date.month == now.month) {
      monthIncomeCents += inc.amountCents as int;
    }
  }

  final budgetPoolCents = studentSettings.monthlyAllowanceOverrideCents > 0
      ? studentSettings.monthlyAllowanceOverrideCents
      : monthIncomeCents;

  int beforeTodayCents = 0;
  int todayCents = 0;

  for (final exp in expenses) {
    if (exp.date.year == now.year && exp.date.month == now.month) {
      if (exp.date.day == now.day) {
        todayCents += exp.amountCents as int;
      } else if (exp.date.day < now.day) {
        beforeTodayCents += exp.amountCents as int;
      }
    }
  }

  return StudentMath.calculateDailySafeToSpend(
    monthBudgetOrIncomeCents: budgetPoolCents,
    monthExpensesBeforeTodayCents: beforeTodayCents,
    todayExpensesCents: todayCents,
    now: now,
  );
});

class MessMonthSummary {
  final int totalMealsCount;
  final int estimatedBillCents;
  final int loggedDaysCount;

  const MessMonthSummary({
    required this.totalMealsCount,
    required this.estimatedBillCents,
    required this.loggedDaysCount,
  });
}

final currentMonthMessSummaryProvider = Provider<MessMonthSummary>((ref) {
  final now = DateTime.now();
  final logs = ref.watch(watchMessMealLogsProvider).maybeWhen(
        data: (l) => l,
        orElse: () => <MessMealLogTableData>[],
      );
  final monthLogs = logs
      .where((m) => m.mealDate.year == now.year && m.mealDate.month == now.month)
      .toList();

  int meals = 0;
  int totalCents = 0;
  for (final m in monthLogs) {
    if (m.breakfast) meals++;
    if (m.lunch) meals++;
    if (m.dinner) meals++;
    totalCents += m.dailyRateCents;
  }

  return MessMonthSummary(
    totalMealsCount: meals,
    estimatedBillCents: totalCents,
    loggedDaysCount: monthLogs.length,
  );
});

final totalUnpaidFeesCentsProvider = Provider<int>((ref) {
  final fees = ref.watch(watchStudentFeesProvider).maybeWhen(
        data: (l) => l,
        orElse: () => <StudentFeeTableData>[],
      );
  return fees.where((f) => !f.isPaid).fold<int>(
        0,
        (sum, f) =>
            sum +
            ((f.totalAmountCents - f.scholarshipDiscountCents) > 0
                ? (f.totalAmountCents - f.scholarshipDiscountCents)
                : 0),
      );
});

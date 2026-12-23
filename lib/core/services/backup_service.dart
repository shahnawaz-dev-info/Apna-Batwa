import 'dart:convert';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import '../../data/local/app_database.dart';
import 'file_export_helper.dart';

class BackupResult {
  final bool success;
  final String message;
  final int recordCount;

  BackupResult({
    required this.success,
    required this.message,
    this.recordCount = 0,
  });
}

class BackupService {
  static final BackupService instance = BackupService._internal();
  BackupService._internal();

  Future<BackupResult> createBackup(AppDatabase db) async {
    try {
      final categories = await db.getAllCategories();
      final income = await db.getAllIncomeEntries();
      final expenses = await db.getAllExpenseEntries();
      final persons = await db.getAllPersons();
      final borrowed = await db.getAllBorrowedRecords();
      final lent = await db.getAllLentRecords();
      final repayments = await db.getAllRepayments();
      final wishlist = await db.getAllWishlistItems();
      final purchases = await db.getAllPurchases();
      final budgets = await db.getAllBudgets();
      final savingsGoals = await db.getAllSavingsGoals();
      final savingsContributions = await db.getAllSavingsContributions();
      final recurring = await db.getAllRecurringTransactions();
      final studentDocs = await db.getAllStudentDocuments();
      final studentCourses = await db.getAllStudentCourses();
      final academicTasks = await db.getAllAcademicTasks();
      final messLogs = await db.getAllMessMealLogs();
      final billSplits = await db.getAllBillSplits();
      final billSplitParticipants = await db.getAllBillSplitParticipants();
      final kametiGroups = await db.getAllKametiGroups();
      final studentFees = await db.getAllStudentFees();
      final tuitionStudents = await db.getAllTuitionStudents();
      final borrowedItems = await db.getAllBorrowedItems();
      final studyHabits = await db.getAllStudyHabits();
      final runSessions = await db.getAllRunSessions();
      final gymWorkouts = await db.getAllGymWorkouts();

      final totalRecords = categories.length +
          income.length +
          expenses.length +
          persons.length +
          borrowed.length +
          lent.length +
          repayments.length +
          wishlist.length +
          purchases.length +
          budgets.length +
          savingsGoals.length +
          savingsContributions.length +
          recurring.length +
          studentDocs.length +
          studentCourses.length +
          academicTasks.length +
          messLogs.length +
          billSplits.length +
          billSplitParticipants.length +
          kametiGroups.length +
          studentFees.length +
          tuitionStudents.length +
          borrowedItems.length +
          studyHabits.length +
          runSessions.length +
          gymWorkouts.length;

      final backupData = {
        'app': 'Apna Batwa',
        'version': 2,
        'exportedAt': DateTime.now().toIso8601String(),
        'data': {
          'categories': categories.map((c) => c.toJson()).toList(),
          'incomeEntries': income.map((i) => i.toJson()).toList(),
          'expenseEntries': expenses.map((e) => e.toJson()).toList(),
          'persons': persons.map((p) => p.toJson()).toList(),
          'borrowedRecords': borrowed.map((b) => b.toJson()).toList(),
          'lentRecords': lent.map((l) => l.toJson()).toList(),
          'repayments': repayments.map((r) => r.toJson()).toList(),
          'wishlistItems': wishlist.map((w) => w.toJson()).toList(),
          'purchases': purchases.map((p) => p.toJson()).toList(),
          'budgets': budgets.map((b) => b.toJson()).toList(),
          'savingsGoals': savingsGoals.map((g) => g.toJson()).toList(),
          'savingsContributions':
              savingsContributions.map((c) => c.toJson()).toList(),
          'recurringTransactions': recurring.map((r) => r.toJson()).toList(),
          'studentDocuments': studentDocs.map((d) => d.toJson()).toList(),
          'studentCourses': studentCourses.map((c) => c.toJson()).toList(),
          'academicTasks': academicTasks.map((t) => t.toJson()).toList(),
          'messMealLogs': messLogs.map((m) => m.toJson()).toList(),
          'billSplits': billSplits.map((s) => s.toJson()).toList(),
          'billSplitParticipants':
              billSplitParticipants.map((p) => p.toJson()).toList(),
          'kametiGroups': kametiGroups.map((k) => k.toJson()).toList(),
          'studentFees': studentFees.map((f) => f.toJson()).toList(),
          'tuitionStudents': tuitionStudents.map((t) => t.toJson()).toList(),
          'borrowedItems': borrowedItems.map((b) => b.toJson()).toList(),
          'studyHabits': studyHabits.map((h) => h.toJson()).toList(),
          'runSessions': runSessions.map((r) => r.toJson()).toList(),
          'gymWorkouts': gymWorkouts.map((g) => g.toJson()).toList(),
        }
      };

      final jsonString = const JsonEncoder.withIndent('  ').convert(backupData);
      final filename =
          'ApnaBatwa_Backup_${DateTime.now().millisecondsSinceEpoch}.json';

      await exportBytesOrFile(
        filename: filename,
        bytes: Uint8List.fromList(utf8.encode(jsonString)),
        mimeType: 'application/json',
        shareSubject: 'Apna Batwa Backup File',
        shareText: 'Backup file exported from Apna Batwa.',
      );

      return BackupResult(
        success: true,
        message: 'Backup created successfully ($totalRecords records).',
        recordCount: totalRecords,
      );
    } catch (e) {
      return BackupResult(
        success: false,
        message: 'Failed to create backup: $e',
      );
    }
  }

  Future<BackupResult> restoreBackup(AppDatabase db) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
        withData: true,
      );

      if (result == null || result.files.isEmpty) {
        return BackupResult(
          success: false,
          message: 'Restore cancelled (no file selected).',
        );
      }

      final file = result.files.first;
      String content = '';

      try {
        content = await readPickedFileAsString(
          bytes: file.bytes,
          path: file.path,
        );
      } catch (_) {
        return BackupResult(
          success: false,
          message: 'Could not read backup file content.',
        );
      }

      final Map<String, dynamic> rootMap = jsonDecode(content);
      if (rootMap['app'] != 'Apna Batwa' && rootMap['app'] != 'Apna Sathi') {
        return BackupResult(
          success: false,
          message:
              'Invalid backup file format. This is not an Apna Batwa backup.',
        );
      }

      final Map<String, dynamic> dataMap = rootMap['data'] ?? {};

      final categoriesList = (dataMap['categories'] as List? ?? [])
          .map((item) =>
              CategoryTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final incomeList = (dataMap['incomeEntries'] as List? ?? [])
          .map((item) =>
              IncomeEntryTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final expenseList = (dataMap['expenseEntries'] as List? ?? [])
          .map((item) =>
              ExpenseEntryTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final personsList = (dataMap['persons'] as List? ?? [])
          .map(
              (item) => PersonTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final borrowedList = (dataMap['borrowedRecords'] as List? ?? [])
          .map((item) =>
              BorrowedRecordTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final lentList = (dataMap['lentRecords'] as List? ?? [])
          .map((item) =>
              LentRecordTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final repaymentsList = (dataMap['repayments'] as List? ?? [])
          .map((item) =>
              RepaymentTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final wishlistList = (dataMap['wishlistItems'] as List? ?? [])
          .map((item) =>
              WishlistItemTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final purchasesList = (dataMap['purchases'] as List? ?? [])
          .map((item) =>
              PurchaseTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final budgetsList = (dataMap['budgets'] as List? ?? [])
          .map(
              (item) => BudgetTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final savingsGoalsList = (dataMap['savingsGoals'] as List? ?? [])
          .map((item) =>
              SavingsGoalTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final savingsContributionsList =
          (dataMap['savingsContributions'] as List? ?? [])
              .map((item) => SavingsContributionTableData.fromJson(
                  item as Map<String, dynamic>))
              .toList();

      final recurringList = (dataMap['recurringTransactions'] as List? ?? [])
          .map((item) => RecurringTransactionTableData.fromJson(
              item as Map<String, dynamic>))
          .toList();

      final studentDocumentsList = (dataMap['studentDocuments'] as List? ?? [])
          .map((item) =>
              StudentDocumentTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final studentCoursesList = (dataMap['studentCourses'] as List? ?? [])
          .map((item) =>
              StudentCourseTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final academicTasksList = (dataMap['academicTasks'] as List? ?? [])
          .map((item) =>
              AcademicTaskTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final messMealLogsList = (dataMap['messMealLogs'] as List? ?? [])
          .map((item) =>
              MessMealLogTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final billSplitsList = (dataMap['billSplits'] as List? ?? [])
          .map((item) =>
              BillSplitTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final billSplitParticipantsList =
          (dataMap['billSplitParticipants'] as List? ?? [])
              .map((item) => BillSplitParticipantTableData.fromJson(
                  item as Map<String, dynamic>))
              .toList();

      final kametiGroupsList = (dataMap['kametiGroups'] as List? ?? [])
          .map((item) =>
              KametiGroupTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final studentFeesList = (dataMap['studentFees'] as List? ?? [])
          .map((item) =>
              StudentFeeTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final tuitionStudentsList = (dataMap['tuitionStudents'] as List? ?? [])
          .map((item) =>
              TuitionStudentTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final borrowedItemsList = (dataMap['borrowedItems'] as List? ?? [])
          .map((item) =>
              BorrowedItemTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final studyHabitsList = (dataMap['studyHabits'] as List? ?? [])
          .map((item) =>
              StudyHabitTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final runSessionsList = (dataMap['runSessions'] as List? ?? [])
          .map((item) =>
              RunSessionTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final gymWorkoutsList = (dataMap['gymWorkouts'] as List? ?? [])
          .map((item) =>
              GymWorkoutTableData.fromJson(item as Map<String, dynamic>))
          .toList();

      final totalRecords = categoriesList.length +
          incomeList.length +
          expenseList.length +
          personsList.length +
          borrowedList.length +
          lentList.length +
          repaymentsList.length +
          wishlistList.length +
          purchasesList.length +
          budgetsList.length +
          savingsGoalsList.length +
          savingsContributionsList.length +
          recurringList.length +
          studentDocumentsList.length +
          studentCoursesList.length +
          academicTasksList.length +
          messMealLogsList.length +
          billSplitsList.length +
          billSplitParticipantsList.length +
          kametiGroupsList.length +
          studentFeesList.length +
          tuitionStudentsList.length +
          borrowedItemsList.length +
          studyHabitsList.length +
          runSessionsList.length +
          gymWorkoutsList.length;

      await db.restoreAllData(
        categoriesList: categoriesList,
        incomeList: incomeList,
        expenseList: expenseList,
        personsList: personsList,
        borrowedList: borrowedList,
        lentList: lentList,
        repaymentsList: repaymentsList,
        wishlistList: wishlistList,
        purchasesList: purchasesList,
        budgetsList: budgetsList,
        savingsGoalsList: savingsGoalsList,
        savingsContributionsList: savingsContributionsList,
        recurringList: recurringList,
        studentDocumentsList: studentDocumentsList,
        studentCoursesList: studentCoursesList,
        academicTasksList: academicTasksList,
        messMealLogsList: messMealLogsList,
        billSplitsList: billSplitsList,
        billSplitParticipantsList: billSplitParticipantsList,
        kametiGroupsList: kametiGroupsList,
        studentFeesList: studentFeesList,
        tuitionStudentsList: tuitionStudentsList,
        borrowedItemsList: borrowedItemsList,
        studyHabitsList: studyHabitsList,
        runSessionsList: runSessionsList,
        gymWorkoutsList: gymWorkoutsList,
      );

      return BackupResult(
        success: true,
        message: 'Backup restored successfully ($totalRecords records updated).',
        recordCount: totalRecords,
      );
    } catch (e) {
      return BackupResult(
        success: false,
        message: 'Failed to restore backup: $e',
      );
    }
  }
}

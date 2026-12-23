import 'package:drift/drift.dart';
import '../../core/constants/app_constants.dart';
import 'connection/connection.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  Categories,
  IncomeEntries,
  ExpenseEntries,
  Persons,
  BorrowedRecords,
  LentRecords,
  Repayments,
  WishlistItems,
  Purchases,
  Budgets,
  SavingsGoals,
  SavingsContributions,
  RecurringTransactions,
  StudentDocuments,
  StudentCourses,
  AcademicTasks,
  MessMealLogs,
  BillSplits,
  BillSplitParticipants,
  KametiGroups,
  StudentFees,
  TuitionStudents,
  BorrowedItems,
  StudyHabits,
  RunSessions,
  GymWorkouts,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(openConnection());

  AppDatabase.forTesting(QueryExecutor executor) : super(executor);

  @override
  int get schemaVersion => 8;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
          // Seed default expense categories
          for (final catName in AppConstants.defaultExpenseCategories) {
            await into(categories).insert(
              CategoriesCompanion.insert(
                name: catName,
                type: 'expense',
                isDefault: const Value(true),
              ),
            );
          }
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 2) {
            await m.createTable(persons);
            await m.createTable(borrowedRecords);
            await m.createTable(lentRecords);
            await m.createTable(repayments);
          }
          if (from < 3) {
            await m.addColumn(repayments, repayments.entryType);

            // Merge duplicate BorrowedRecords per person
            final allBorrowed = await select(borrowedRecords).get();
            final Map<int, List<BorrowedRecordTableData>> borrowedByPerson = {};
            for (final b in allBorrowed) {
              borrowedByPerson.putIfAbsent(b.personId, () => []).add(b);
            }

            for (final entry in borrowedByPerson.entries) {
              final records = entry.value;
              records.sort((a, b) => a.id.compareTo(b.id));
              final surviving = records.first;

              final totalSum = records.fold<int>(0, (sum, r) => sum + r.totalAmountCents);

              for (final r in records) {
                // Add addition history entry
                await into(repayments).insert(
                  RepaymentsCompanion.insert(
                    recordType: 'borrowed',
                    recordId: surviving.id,
                    amountCents: r.totalAmountCents,
                    entryType: const Value('addition'),
                    date: r.date,
                    note: Value(r.note),
                    createdAt: r.createdAt,
                  ),
                );

                if (r.id != surviving.id) {
                  // Re-point existing repayments to surviving record
                  await (update(repayments)
                        ..where((t) => t.recordType.equals('borrowed') & t.recordId.equals(r.id)))
                      .write(RepaymentsCompanion(recordId: Value(surviving.id)));
                  // Delete duplicate record
                  await (delete(borrowedRecords)..where((t) => t.id.equals(r.id))).go();
                }
              }

              // Update surviving record total
              await (update(borrowedRecords)..where((t) => t.id.equals(surviving.id)))
                  .write(BorrowedRecordsCompanion(totalAmountCents: Value(totalSum)));
            }

            // Merge duplicate LentRecords per person
            final allLent = await select(lentRecords).get();
            final Map<int, List<LentRecordTableData>> lentByPerson = {};
            for (final l in allLent) {
              lentByPerson.putIfAbsent(l.personId, () => []).add(l);
            }

            for (final entry in lentByPerson.entries) {
              final records = entry.value;
              records.sort((a, b) => a.id.compareTo(b.id));
              final surviving = records.first;

              final totalSum = records.fold<int>(0, (sum, r) => sum + r.totalAmountCents);

              for (final r in records) {
                // Add addition history entry
                await into(repayments).insert(
                  RepaymentsCompanion.insert(
                    recordType: 'lent',
                    recordId: surviving.id,
                    amountCents: r.totalAmountCents,
                    entryType: const Value('addition'),
                    date: r.date,
                    note: Value(r.note),
                    createdAt: r.createdAt,
                  ),
                );

                if (r.id != surviving.id) {
                  // Re-point existing repayments to surviving record
                  await (update(repayments)
                        ..where((t) => t.recordType.equals('lent') & t.recordId.equals(r.id)))
                      .write(RepaymentsCompanion(recordId: Value(surviving.id)));
                  // Delete duplicate record
                  await (delete(lentRecords)..where((t) => t.id.equals(r.id))).go();
                }
              }

              // Update surviving record total
              await (update(lentRecords)..where((t) => t.id.equals(surviving.id)))
                  .write(LentRecordsCompanion(totalAmountCents: Value(totalSum)));
            }
          }
          if (from < 4) {
            await m.createTable(wishlistItems);
            await m.createTable(purchases);
            await m.createTable(budgets);
            await m.createTable(savingsGoals);
            await m.createTable(savingsContributions);
          }
          if (from < 5) {
            await m.createTable(recurringTransactions);
          }
          if (from < 6) {
            await m.addColumn(persons, persons.phoneNumber);
          }
          if (from < 7) {
            await m.createTable(studentDocuments);
            await m.createTable(studentCourses);
            await m.createTable(academicTasks);
            await m.createTable(messMealLogs);
            await m.createTable(billSplits);
            await m.createTable(billSplitParticipants);
            await m.createTable(kametiGroups);
            await m.createTable(studentFees);
            await m.createTable(tuitionStudents);
            await m.createTable(borrowedItems);
            await m.createTable(studyHabits);
          }
          if (from < 8) {
            await m.createTable(runSessions);
            await m.createTable(gymWorkouts);
          }
        },
      );

  // Category Operations
  Stream<List<CategoryTableData>> watchAllCategories() => select(categories).watch();
  Future<List<CategoryTableData>> getAllCategories() => select(categories).get();
  Future<int> insertCategory(CategoriesCompanion entry) => into(categories).insert(entry);

  // Income Operations
  Stream<List<IncomeEntryTableData>> watchAllIncomeEntries() {
    return (select(incomeEntries)
          ..orderBy([
            (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
            (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  Future<List<IncomeEntryTableData>> getAllIncomeEntries() {
    return (select(incomeEntries)
          ..orderBy([
            (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
            (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
          ]))
        .get();
  }

  Future<int> insertIncomeEntry(IncomeEntriesCompanion entry) {
    return into(incomeEntries).insert(entry);
  }

  Future<bool> updateIncomeEntry(IncomeEntriesCompanion entry) {
    return update(incomeEntries).replace(entry);
  }

  Future<int> deleteIncomeEntry(String id) {
    return (delete(incomeEntries)..where((t) => t.id.equals(id))).go();
  }

  // Expense Operations
  Stream<List<ExpenseEntryTableData>> watchAllExpenseEntries() {
    return (select(expenseEntries)
          ..orderBy([
            (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
            (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  Future<List<ExpenseEntryTableData>> getAllExpenseEntries() {
    return (select(expenseEntries)
          ..orderBy([
            (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
            (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
          ]))
        .get();
  }

  Future<int> insertExpenseEntry(ExpenseEntriesCompanion entry) {
    return into(expenseEntries).insert(entry);
  }

  Future<bool> updateExpenseEntry(ExpenseEntriesCompanion entry) {
    return update(expenseEntries).replace(entry);
  }

  Future<int> deleteExpenseEntry(String id) {
    return (delete(expenseEntries)..where((t) => t.id.equals(id))).go();
  }

  // Person Operations
  Stream<List<PersonTableData>> watchAllPersons() =>
      (select(persons)
            ..orderBy([
              (t) => OrderingTerm(expression: t.updatedAt, mode: OrderingMode.desc),
              (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
            ]))
          .watch();
  Future<List<PersonTableData>> getAllPersons() =>
      (select(persons)
            ..orderBy([
              (t) => OrderingTerm(expression: t.updatedAt, mode: OrderingMode.desc),
              (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
            ]))
          .get();
  Future<int> insertPerson(PersonsCompanion entry) => into(persons).insert(entry);
  Future<bool> updatePerson(PersonsCompanion entry) => update(persons).replace(entry);
  Future<int> deletePerson(int id) => (delete(persons)..where((t) => t.id.equals(id))).go();

  // BorrowedRecord Operations
  Stream<List<TypedResult>> watchAllBorrowedRecordsWithPerson() {
    final query = select(borrowedRecords).join([
      innerJoin(persons, persons.id.equalsExp(borrowedRecords.personId)),
    ]);
    query.orderBy([
      OrderingTerm(expression: borrowedRecords.date, mode: OrderingMode.desc),
      OrderingTerm(expression: borrowedRecords.createdAt, mode: OrderingMode.desc),
    ]);
    return query.watch();
  }

  Future<List<TypedResult>> getAllBorrowedRecordsWithPerson() {
    final query = select(borrowedRecords).join([
      innerJoin(persons, persons.id.equalsExp(borrowedRecords.personId)),
    ]);
    query.orderBy([
      OrderingTerm(expression: borrowedRecords.date, mode: OrderingMode.desc),
      OrderingTerm(expression: borrowedRecords.createdAt, mode: OrderingMode.desc),
    ]);
    return query.get();
  }

  Future<int> insertBorrowedRecord(BorrowedRecordsCompanion entry) => into(borrowedRecords).insert(entry);
  Future<bool> updateBorrowedRecord(BorrowedRecordsCompanion entry) => update(borrowedRecords).replace(entry);
  Future<int> deleteBorrowedRecord(int id) async {
    await (delete(repayments)..where((t) => t.recordType.equals('borrowed') & t.recordId.equals(id))).go();
    return (delete(borrowedRecords)..where((t) => t.id.equals(id))).go();
  }

  // LentRecord Operations
  Stream<List<TypedResult>> watchAllLentRecordsWithPerson() {
    final query = select(lentRecords).join([
      innerJoin(persons, persons.id.equalsExp(lentRecords.personId)),
    ]);
    query.orderBy([
      OrderingTerm(expression: lentRecords.date, mode: OrderingMode.desc),
      OrderingTerm(expression: lentRecords.createdAt, mode: OrderingMode.desc),
    ]);
    return query.watch();
  }

  Future<List<TypedResult>> getAllLentRecordsWithPerson() {
    final query = select(lentRecords).join([
      innerJoin(persons, persons.id.equalsExp(lentRecords.personId)),
    ]);
    query.orderBy([
      OrderingTerm(expression: lentRecords.date, mode: OrderingMode.desc),
      OrderingTerm(expression: lentRecords.createdAt, mode: OrderingMode.desc),
    ]);
    return query.get();
  }

  Future<int> insertLentRecord(LentRecordsCompanion entry) => into(lentRecords).insert(entry);
  Future<bool> updateLentRecord(LentRecordsCompanion entry) => update(lentRecords).replace(entry);
  Future<int> deleteLentRecord(int id) async {
    await (delete(repayments)..where((t) => t.recordType.equals('lent') & t.recordId.equals(id))).go();
    return (delete(lentRecords)..where((t) => t.id.equals(id))).go();
  }

  // Repayment Operations
  Stream<List<RepaymentTableData>> watchRepaymentsForRecord(String recordType, int recordId) {
    return (select(repayments)
          ..where((t) => t.recordType.equals(recordType) & t.recordId.equals(recordId))
          ..orderBy([
            (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
            (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  Future<List<RepaymentTableData>> getRepaymentsForRecord(String recordType, int recordId) {
    return (select(repayments)
          ..where((t) => t.recordType.equals(recordType) & t.recordId.equals(recordId))
          ..orderBy([
            (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
            (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
          ]))
        .get();
  }

  Stream<List<RepaymentTableData>> watchAllRepayments() {
    return select(repayments).watch();
  }

  Future<List<RepaymentTableData>> getAllRepayments() {
    return select(repayments).get();
  }

  Future<int> insertRepayment(RepaymentsCompanion entry) => into(repayments).insert(entry);
  Future<int> deleteRepayment(int id) => (delete(repayments)..where((t) => t.id.equals(id))).go();

  // Wishlist Operations
  Stream<List<WishlistItemTableData>> watchAllWishlistItems() =>
      (select(wishlistItems)..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)])).watch();
  Future<List<WishlistItemTableData>> getAllWishlistItems() =>
      (select(wishlistItems)..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)])).get();
  Future<int> insertWishlistItem(WishlistItemsCompanion entry) => into(wishlistItems).insert(entry);
  Future<bool> updateWishlistItem(WishlistItemsCompanion entry) => update(wishlistItems).replace(entry);
  Future<int> deleteWishlistItem(String id) => (delete(wishlistItems)..where((t) => t.id.equals(id))).go();

  // Purchases Operations
  Stream<List<PurchaseTableData>> watchAllPurchases() =>
      (select(purchases)..orderBy([(t) => OrderingTerm(expression: t.purchaseDate, mode: OrderingMode.desc)])).watch();
  Future<List<PurchaseTableData>> getAllPurchases() =>
      (select(purchases)..orderBy([(t) => OrderingTerm(expression: t.purchaseDate, mode: OrderingMode.desc)])).get();
  Future<int> insertPurchase(PurchasesCompanion entry) => into(purchases).insert(entry);
  Future<bool> updatePurchase(PurchasesCompanion entry) => update(purchases).replace(entry);
  Future<int> deletePurchase(String id) => (delete(purchases)..where((t) => t.id.equals(id))).go();

  // Budget Operations
  Stream<List<BudgetTableData>> watchBudgetsForMonth(int month, int year) =>
      (select(budgets)..where((t) => t.month.equals(month) & t.year.equals(year))).watch();
  Future<List<BudgetTableData>> getBudgetsForMonth(int month, int year) =>
      (select(budgets)..where((t) => t.month.equals(month) & t.year.equals(year))).get();
  Stream<List<BudgetTableData>> watchAllBudgets() => select(budgets).watch();
  Future<int> insertBudget(BudgetsCompanion entry) => into(budgets).insert(entry);
  Future<bool> updateBudget(BudgetsCompanion entry) => update(budgets).replace(entry);
  Future<int> deleteBudget(String id) => (delete(budgets)..where((t) => t.id.equals(id))).go();

  // Savings Goal Operations
  Stream<List<SavingsGoalTableData>> watchAllSavingsGoals() =>
      (select(savingsGoals)..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)])).watch();
  Future<List<SavingsGoalTableData>> getAllSavingsGoals() =>
      (select(savingsGoals)..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)])).get();
  Future<int> insertSavingsGoal(SavingsGoalsCompanion entry) => into(savingsGoals).insert(entry);
  Future<bool> updateSavingsGoal(SavingsGoalsCompanion entry) => update(savingsGoals).replace(entry);
  Future<int> deleteSavingsGoal(String id) async {
    await (delete(savingsContributions)..where((t) => t.savingsGoalId.equals(id))).go();
    return (delete(savingsGoals)..where((t) => t.id.equals(id))).go();
  }

  // Savings Contribution Operations
  Stream<List<SavingsContributionTableData>> watchContributionsForGoal(String goalId) =>
      (select(savingsContributions)
            ..where((t) => t.savingsGoalId.equals(goalId))
            ..orderBy([(t) => OrderingTerm(expression: t.contributionDate, mode: OrderingMode.desc)]))
          .watch();
  Stream<List<SavingsContributionTableData>> watchAllSavingsContributions() =>
      select(savingsContributions).watch();
  Future<List<SavingsContributionTableData>> getAllSavingsContributions() =>
      select(savingsContributions).get();
  Future<int> insertSavingsContribution(SavingsContributionsCompanion entry) =>
      into(savingsContributions).insert(entry);
  Future<int> deleteSavingsContribution(String id) =>
      (delete(savingsContributions)..where((t) => t.id.equals(id))).go();

  // Recurring Transaction Operations
  Stream<List<RecurringTransactionTableData>> watchAllRecurringTransactions() =>
      (select(recurringTransactions)
            ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)]))
          .watch();
  Future<List<RecurringTransactionTableData>> getAllRecurringTransactions() =>
      (select(recurringTransactions)
            ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)]))
          .get();
  Future<int> insertRecurringTransaction(RecurringTransactionsCompanion entry) =>
      into(recurringTransactions).insert(entry);
  Future<bool> updateRecurringTransaction(RecurringTransactionsCompanion entry) =>
      update(recurringTransactions).replace(entry);
  Future<int> deleteRecurringTransaction(String id) =>
      (delete(recurringTransactions)..where((t) => t.id.equals(id))).go();

  // Student Documents Vault Operations
  Stream<List<StudentDocumentTableData>> watchAllStudentDocuments() =>
      (select(studentDocuments)
            ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)]))
          .watch();
  Future<List<StudentDocumentTableData>> getAllStudentDocuments() =>
      (select(studentDocuments)
            ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)]))
          .get();
  Future<int> insertStudentDocument(StudentDocumentsCompanion entry) =>
      into(studentDocuments).insert(entry);
  Future<bool> updateStudentDocument(StudentDocumentsCompanion entry) =>
      update(studentDocuments).replace(entry);
  Future<int> deleteStudentDocument(String id) =>
      (delete(studentDocuments)..where((t) => t.id.equals(id))).go();

  // Student Courses (Attendance, Timetable & GPA) Operations
  Stream<List<StudentCourseTableData>> watchAllStudentCourses() =>
      (select(studentCourses)
            ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.asc)]))
          .watch();
  Future<List<StudentCourseTableData>> getAllStudentCourses() =>
      (select(studentCourses)
            ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.asc)]))
          .get();
  Future<int> insertStudentCourse(StudentCoursesCompanion entry) =>
      into(studentCourses).insert(entry);
  Future<bool> updateStudentCourse(StudentCoursesCompanion entry) =>
      update(studentCourses).replace(entry);
  Future<int> deleteStudentCourse(String id) =>
      (delete(studentCourses)..where((t) => t.id.equals(id))).go();

  // Academic Tasks (Exams, Assignments, Quizzes, Viva) Operations
  Stream<List<AcademicTaskTableData>> watchAllAcademicTasks() =>
      (select(academicTasks)
            ..orderBy([
              (t) => OrderingTerm(expression: t.isCompleted, mode: OrderingMode.asc),
              (t) => OrderingTerm(expression: t.dueDate, mode: OrderingMode.asc),
            ]))
          .watch();
  Future<List<AcademicTaskTableData>> getAllAcademicTasks() =>
      (select(academicTasks)
            ..orderBy([(t) => OrderingTerm(expression: t.dueDate, mode: OrderingMode.asc)]))
          .get();
  Future<int> insertAcademicTask(AcademicTasksCompanion entry) =>
      into(academicTasks).insert(entry);
  Future<bool> updateAcademicTask(AcademicTasksCompanion entry) =>
      update(academicTasks).replace(entry);
  Future<int> deleteAcademicTask(String id) =>
      (delete(academicTasks)..where((t) => t.id.equals(id))).go();

  // Mess Meal Logs Operations
  Stream<List<MessMealLogTableData>> watchAllMessMealLogs() =>
      (select(messMealLogs)
            ..orderBy([(t) => OrderingTerm(expression: t.mealDate, mode: OrderingMode.desc)]))
          .watch();
  Future<List<MessMealLogTableData>> getAllMessMealLogs() =>
      (select(messMealLogs)
            ..orderBy([(t) => OrderingTerm(expression: t.mealDate, mode: OrderingMode.desc)]))
          .get();
  Future<int> upsertMessMealLog(MessMealLogsCompanion entry) =>
      into(messMealLogs).insertOnConflictUpdate(entry);
  Future<int> deleteMessMealLog(String id) =>
      (delete(messMealLogs)..where((t) => t.id.equals(id))).go();

  // Bill Splits & Participants Operations
  Stream<List<BillSplitTableData>> watchAllBillSplits() =>
      (select(billSplits)
            ..orderBy([(t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)]))
          .watch();
  Future<List<BillSplitTableData>> getAllBillSplits() =>
      (select(billSplits)
            ..orderBy([(t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)]))
          .get();
  Future<int> insertBillSplit(BillSplitsCompanion entry) =>
      into(billSplits).insert(entry);
  Future<bool> updateBillSplit(BillSplitsCompanion entry) =>
      update(billSplits).replace(entry);
  Future<int> deleteBillSplit(String id) async {
    await (delete(billSplitParticipants)..where((t) => t.splitId.equals(id))).go();
    return (delete(billSplits)..where((t) => t.id.equals(id))).go();
  }

  Stream<List<BillSplitParticipantTableData>> watchAllBillSplitParticipants() =>
      select(billSplitParticipants).watch();
  Future<List<BillSplitParticipantTableData>> getAllBillSplitParticipants() =>
      select(billSplitParticipants).get();
  Stream<List<BillSplitParticipantTableData>> watchParticipantsForSplit(String splitId) =>
      (select(billSplitParticipants)..where((t) => t.splitId.equals(splitId))).watch();
  Future<int> insertBillSplitParticipant(BillSplitParticipantsCompanion entry) =>
      into(billSplitParticipants).insert(entry);
  Future<bool> updateBillSplitParticipant(BillSplitParticipantsCompanion entry) =>
      update(billSplitParticipants).replace(entry);
  Future<int> deleteBillSplitParticipant(String id) =>
      (delete(billSplitParticipants)..where((t) => t.id.equals(id))).go();

  // Kameti Groups Operations
  Stream<List<KametiGroupTableData>> watchAllKametiGroups() =>
      (select(kametiGroups)
            ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)]))
          .watch();
  Future<List<KametiGroupTableData>> getAllKametiGroups() =>
      (select(kametiGroups)
            ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)]))
          .get();
  Future<int> insertKametiGroup(KametiGroupsCompanion entry) =>
      into(kametiGroups).insert(entry);
  Future<bool> updateKametiGroup(KametiGroupsCompanion entry) =>
      update(kametiGroups).replace(entry);
  Future<int> deleteKametiGroup(String id) =>
      (delete(kametiGroups)..where((t) => t.id.equals(id))).go();

  // Student Fees & Trial Alerts Operations
  Stream<List<StudentFeeTableData>> watchAllStudentFees() =>
      (select(studentFees)
            ..orderBy([
              (t) => OrderingTerm(expression: t.isPaid, mode: OrderingMode.asc),
              (t) => OrderingTerm(expression: t.dueDate, mode: OrderingMode.asc),
            ]))
          .watch();
  Future<List<StudentFeeTableData>> getAllStudentFees() =>
      (select(studentFees)
            ..orderBy([(t) => OrderingTerm(expression: t.dueDate, mode: OrderingMode.asc)]))
          .get();
  Future<int> insertStudentFee(StudentFeesCompanion entry) =>
      into(studentFees).insert(entry);
  Future<bool> updateStudentFee(StudentFeesCompanion entry) =>
      update(studentFees).replace(entry);
  Future<int> deleteStudentFee(String id) =>
      (delete(studentFees)..where((t) => t.id.equals(id))).go();

  // Tuition Students Operations
  Stream<List<TuitionStudentTableData>> watchAllTuitionStudents() =>
      (select(tuitionStudents)
            ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)]))
          .watch();
  Future<List<TuitionStudentTableData>> getAllTuitionStudents() =>
      (select(tuitionStudents)
            ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)]))
          .get();
  Future<int> insertTuitionStudent(TuitionStudentsCompanion entry) =>
      into(tuitionStudents).insert(entry);
  Future<bool> updateTuitionStudent(TuitionStudentsCompanion entry) =>
      update(tuitionStudents).replace(entry);
  Future<int> deleteTuitionStudent(String id) =>
      (delete(tuitionStudents)..where((t) => t.id.equals(id))).go();

  // Borrowed Physical Items Operations
  Stream<List<BorrowedItemTableData>> watchAllBorrowedItems() =>
      (select(borrowedItems)
            ..orderBy([
              (t) => OrderingTerm(expression: t.isReturned, mode: OrderingMode.asc),
              (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
            ]))
          .watch();
  Future<List<BorrowedItemTableData>> getAllBorrowedItems() =>
      (select(borrowedItems)
            ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)]))
          .get();
  Future<int> insertBorrowedItem(BorrowedItemsCompanion entry) =>
      into(borrowedItems).insert(entry);
  Future<bool> updateBorrowedItem(BorrowedItemsCompanion entry) =>
      update(borrowedItems).replace(entry);
  Future<int> deleteBorrowedItem(String id) =>
      (delete(borrowedItems)..where((t) => t.id.equals(id))).go();

  // Study Habits & Daily Routine Operations
  Stream<List<StudyHabitTableData>> watchAllStudyHabits() =>
      (select(studyHabits)
            ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.asc)]))
          .watch();
  Future<List<StudyHabitTableData>> getAllStudyHabits() =>
      (select(studyHabits)
            ..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.asc)]))
          .get();
  Future<int> insertStudyHabit(StudyHabitsCompanion entry) =>
      into(studyHabits).insert(entry);
  Future<bool> updateStudyHabit(StudyHabitsCompanion entry) =>
      update(studyHabits).replace(entry);
  Future<int> deleteStudyHabit(String id) =>
      (delete(studyHabits)..where((t) => t.id.equals(id))).go();

  // RunSessions (Running & Walk Distance Tracker) Operations
  Stream<List<RunSessionTableData>> watchAllRunSessions() =>
      (select(runSessions)
            ..orderBy([
              (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
              (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
            ]))
          .watch();
  Future<List<RunSessionTableData>> getAllRunSessions() =>
      (select(runSessions)
            ..orderBy([(t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)]))
          .get();
  Future<int> insertRunSession(RunSessionsCompanion entry) =>
      into(runSessions).insert(entry);
  Future<int> deleteRunSession(String id) =>
      (delete(runSessions)..where((t) => t.id.equals(id))).go();

  // GymWorkouts Operations
  Stream<List<GymWorkoutTableData>> watchAllGymWorkouts() =>
      (select(gymWorkouts)
            ..orderBy([
              (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
              (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
            ]))
          .watch();
  Future<List<GymWorkoutTableData>> getAllGymWorkouts() =>
      (select(gymWorkouts)
            ..orderBy([(t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)]))
          .get();
  Future<int> insertGymWorkout(GymWorkoutsCompanion entry) =>
      into(gymWorkouts).insert(entry);
  Future<bool> updateGymWorkout(GymWorkoutsCompanion entry) =>
      update(gymWorkouts).replace(entry);
  Future<int> deleteGymWorkout(String id) =>
      (delete(gymWorkouts)..where((t) => t.id.equals(id))).go();

  // Backup & Restore Helper Operations
  Future<List<BorrowedRecordTableData>> getAllBorrowedRecords() => select(borrowedRecords).get();
  Future<List<LentRecordTableData>> getAllLentRecords() => select(lentRecords).get();
  Future<List<BudgetTableData>> getAllBudgets() => select(budgets).get();

  Future<void> restoreAllData({
    required List<CategoryTableData> categoriesList,
    required List<IncomeEntryTableData> incomeList,
    required List<ExpenseEntryTableData> expenseList,
    required List<PersonTableData> personsList,
    required List<BorrowedRecordTableData> borrowedList,
    required List<LentRecordTableData> lentList,
    required List<RepaymentTableData> repaymentsList,
    required List<WishlistItemTableData> wishlistList,
    required List<PurchaseTableData> purchasesList,
    required List<BudgetTableData> budgetsList,
    required List<SavingsGoalTableData> savingsGoalsList,
    required List<SavingsContributionTableData> savingsContributionsList,
    required List<RecurringTransactionTableData> recurringList,
    List<StudentDocumentTableData> studentDocumentsList = const [],
    List<StudentCourseTableData> studentCoursesList = const [],
    List<AcademicTaskTableData> academicTasksList = const [],
    List<MessMealLogTableData> messMealLogsList = const [],
    List<BillSplitTableData> billSplitsList = const [],
    List<BillSplitParticipantTableData> billSplitParticipantsList = const [],
    List<KametiGroupTableData> kametiGroupsList = const [],
    List<StudentFeeTableData> studentFeesList = const [],
    List<TuitionStudentTableData> tuitionStudentsList = const [],
    List<BorrowedItemTableData> borrowedItemsList = const [],
    List<StudyHabitTableData> studyHabitsList = const [],
    List<RunSessionTableData> runSessionsList = const [],
    List<GymWorkoutTableData> gymWorkoutsList = const [],
  }) async {
    await transaction(() async {
      // 1. Clear existing data in reverse dependency order
      await delete(repayments).go();
      await delete(purchases).go();
      await delete(savingsContributions).go();
      await delete(borrowedRecords).go();
      await delete(lentRecords).go();
      await delete(persons).go();
      await delete(expenseEntries).go();
      await delete(incomeEntries).go();
      await delete(wishlistItems).go();
      await delete(budgets).go();
      await delete(savingsGoals).go();
      await delete(recurringTransactions).go();
      await delete(categories).go();
      await delete(billSplitParticipants).go();
      await delete(billSplits).go();
      await delete(studentDocuments).go();
      await delete(studentCourses).go();
      await delete(academicTasks).go();
      await delete(messMealLogs).go();
      await delete(kametiGroups).go();
      await delete(studentFees).go();
      await delete(tuitionStudents).go();
      await delete(borrowedItems).go();
      await delete(studyHabits).go();
      await delete(runSessions).go();
      await delete(gymWorkouts).go();

      // 2. Re-insert all restored records
      for (final item in categoriesList) {
        await into(categories).insert(item);
      }
      for (final item in incomeList) {
        await into(incomeEntries).insert(item);
      }
      for (final item in expenseList) {
        await into(expenseEntries).insert(item);
      }
      for (final item in personsList) {
        await into(persons).insert(item);
      }
      for (final item in borrowedList) {
        await into(borrowedRecords).insert(item);
      }
      for (final item in lentList) {
        await into(lentRecords).insert(item);
      }
      for (final item in repaymentsList) {
        await into(repayments).insert(item);
      }
      for (final item in wishlistList) {
        await into(wishlistItems).insert(item);
      }
      for (final item in purchasesList) {
        await into(purchases).insert(item);
      }
      for (final item in budgetsList) {
        await into(budgets).insert(item);
      }
      for (final item in savingsGoalsList) {
        await into(savingsGoals).insert(item);
      }
      for (final item in savingsContributionsList) {
        await into(savingsContributions).insert(item);
      }
      for (final item in recurringList) {
        await into(recurringTransactions).insert(item);
      }
      for (final item in studentDocumentsList) {
        await into(studentDocuments).insert(item);
      }
      for (final item in studentCoursesList) {
        await into(studentCourses).insert(item);
      }
      for (final item in academicTasksList) {
        await into(academicTasks).insert(item);
      }
      for (final item in messMealLogsList) {
        await into(messMealLogs).insert(item);
      }
      for (final item in billSplitsList) {
        await into(billSplits).insert(item);
      }
      for (final item in billSplitParticipantsList) {
        await into(billSplitParticipants).insert(item);
      }
      for (final item in kametiGroupsList) {
        await into(kametiGroups).insert(item);
      }
      for (final item in studentFeesList) {
        await into(studentFees).insert(item);
      }
      for (final item in tuitionStudentsList) {
        await into(tuitionStudents).insert(item);
      }
      for (final item in borrowedItemsList) {
        await into(borrowedItems).insert(item);
      }
      for (final item in studyHabitsList) {
        await into(studyHabits).insert(item);
      }
      for (final item in runSessionsList) {
        await into(runSessions).insert(item);
      }
      for (final item in gymWorkoutsList) {
        await into(gymWorkouts).insert(item);
      }
    });
  }
}


import 'package:drift/drift.dart';

@DataClassName('CategoryTableData')
class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get type => text().withLength(min: 1, max: 20)(); // 'income' or 'expense'
  BoolColumn get isDefault => boolean().withDefault(const Constant(true))();
}

@DataClassName('IncomeEntryTableData')
class IncomeEntries extends Table {
  TextColumn get id => text()();
  IntColumn get amountCents => integer()();
  TextColumn get source => text()();
  DateTimeColumn get date => dateTime()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ExpenseEntryTableData')
class ExpenseEntries extends Table {
  TextColumn get id => text()();
  IntColumn get amountCents => integer()();
  IntColumn get categoryId => integer().references(Categories, #id)();
  DateTimeColumn get date => dateTime()();
  TextColumn get note => text().nullable()();
  TextColumn get paymentMethod => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PersonTableData')
class Persons extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get phoneNumber => text().nullable()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

@DataClassName('BorrowedRecordTableData')
class BorrowedRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get personId => integer().references(Persons, #id)();
  IntColumn get totalAmountCents => integer()();
  DateTimeColumn get date => dateTime()();
  TextColumn get note => text().nullable()();
  TextColumn get status => text()(); // 'pending', 'partiallyPaid', 'fullyPaid', 'overpaid'
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

@DataClassName('LentRecordTableData')
class LentRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get personId => integer().references(Persons, #id)();
  IntColumn get totalAmountCents => integer()();
  DateTimeColumn get date => dateTime()();
  TextColumn get note => text().nullable()();
  TextColumn get status => text()(); // 'pending', 'partiallyPaid', 'fullyPaid', 'overpaid'
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

@DataClassName('RepaymentTableData')
class Repayments extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get recordType => text()(); // 'borrowed' or 'lent'
  IntColumn get recordId => integer()(); // FK to BorrowedRecords.id or LentRecords.id
  IntColumn get amountCents => integer()();
  TextColumn get entryType => text().withDefault(const Constant('repayment'))(); // 'addition' or 'repayment'
  DateTimeColumn get date => dateTime()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

@DataClassName('WishlistItemTableData')
class WishlistItems extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get priceCents => integer()();
  TextColumn get category => text()();
  TextColumn get priority => text()(); // 'high', 'medium', 'low'
  TextColumn get notes => text().nullable()();
  BoolColumn get isPurchased => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get purchasedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PurchaseTableData')
class Purchases extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get amountCents => integer()();
  TextColumn get category => text()();
  DateTimeColumn get purchaseDate => dateTime()();
  TextColumn get linkedWishlistItemId => text().nullable()();
  TextColumn get linkedExpenseId => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BudgetTableData')
class Budgets extends Table {
  TextColumn get id => text()();
  TextColumn get category => text()();
  IntColumn get monthlyLimitCents => integer()();
  IntColumn get month => integer()();
  IntColumn get year => integer()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SavingsGoalTableData')
class SavingsGoals extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get targetAmountCents => integer()();
  DateTimeColumn get targetDate => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SavingsContributionTableData')
class SavingsContributions extends Table {
  TextColumn get id => text()();
  TextColumn get savingsGoalId => text()();
  IntColumn get amountCents => integer()();
  DateTimeColumn get contributionDate => dateTime()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('RecurringTransactionTableData')
class RecurringTransactions extends Table {
  TextColumn get id => text()();
  TextColumn get type => text()(); // 'income' or 'expense'
  TextColumn get name => text()();
  IntColumn get amountCents => integer()();
  TextColumn get category => text()();
  TextColumn get frequency => text()(); // 'daily', 'weekly', 'monthly'
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get nextDueDate => dateTime()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get lastGeneratedDate => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('StudentDocumentTableData')
class StudentDocuments extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get docType => text()(); // 'id_card', 'roll_slip', 'challan', 'receipt', 'notes', 'other'
  TextColumn get note => text().nullable()();
  TextColumn get fileName => text().nullable()();
  TextColumn get mimeType => text().nullable()();
  TextColumn get fileBytesBase64 => text().nullable()();
  TextColumn get linkedTransactionId => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('StudentCourseTableData')
class StudentCourses extends Table {
  TextColumn get id => text()();
  TextColumn get code => text()();
  TextColumn get name => text()();
  TextColumn get instructor => text().nullable()();
  TextColumn get room => text().nullable()();
  RealColumn get creditHours => real().withDefault(const Constant(3.0))();
  RealColumn get targetAttendancePct => real().withDefault(const Constant(75.0))();
  IntColumn get attendedClasses => integer().withDefault(const Constant(0))();
  IntColumn get totalClasses => integer().withDefault(const Constant(0))();
  RealColumn get gradePoints => real().nullable()();
  TextColumn get semester => text().withDefault(const Constant('Current'))();
  TextColumn get scheduleDays => text().withDefault(const Constant(''))(); // comma separated e.g. 'Mon,Wed'
  TextColumn get scheduleTime => text().withDefault(const Constant(''))(); // e.g. '09:00 AM'
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AcademicTaskTableData')
class AcademicTasks extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get courseName => text().nullable()();
  TextColumn get taskType => text()(); // 'exam', 'assignment', 'quiz', 'viva', 'project'
  DateTimeColumn get dueDate => dateTime()();
  TextColumn get priority => text().withDefault(const Constant('medium'))(); // 'high', 'medium', 'low'
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MessMealLogTableData')
class MessMealLogs extends Table {
  TextColumn get id => text()();
  DateTimeColumn get mealDate => dateTime()();
  BoolColumn get breakfast => boolean().withDefault(const Constant(false))();
  BoolColumn get lunch => boolean().withDefault(const Constant(true))();
  BoolColumn get dinner => boolean().withDefault(const Constant(true))();
  IntColumn get dailyRateCents => integer().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BillSplitTableData')
class BillSplits extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get category => text()(); // 'hostel', 'food', 'ride', 'utility', 'trip', 'other'
  IntColumn get totalAmountCents => integer()();
  TextColumn get splitMode => text().withDefault(const Constant('equal'))(); // 'equal', 'custom', 'pool'
  BoolColumn get paidByMe => boolean().withDefault(const Constant(true))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get date => dateTime()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BillSplitParticipantTableData')
class BillSplitParticipants extends Table {
  TextColumn get id => text()();
  TextColumn get splitId => text()();
  TextColumn get name => text()();
  IntColumn get shareCents => integer()();
  IntColumn get paidCents => integer().withDefault(const Constant(0))();
  BoolColumn get isSettled => boolean().withDefault(const Constant(false))();
  IntColumn get khataRecordId => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('KametiGroupTableData')
class KametiGroups extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get monthlyContributionCents => integer()();
  IntColumn get totalMembers => integer()();
  IntColumn get paidMonths => integer().withDefault(const Constant(0))();
  IntColumn get myTurnMonth => integer().withDefault(const Constant(1))();
  BoolColumn get hasReceivedPayout => boolean().withDefault(const Constant(false))();
  DateTimeColumn get startDate => dateTime()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('StudentFeeTableData')
class StudentFees extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get feeType => text()(); // 'semester', 'hostel', 'exam', 'transport', 'subscription', 'other'
  IntColumn get totalAmountCents => integer()();
  IntColumn get scholarshipDiscountCents => integer().withDefault(const Constant(0))();
  DateTimeColumn get dueDate => dateTime()();
  BoolColumn get isPaid => boolean().withDefault(const Constant(false))();
  DateTimeColumn get paidDate => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('TuitionStudentTableData')
class TuitionStudents extends Table {
  TextColumn get id => text()();
  TextColumn get studentName => text()();
  TextColumn get subject => text()();
  IntColumn get monthlyFeeCents => integer()();
  IntColumn get classesTarget => integer().withDefault(const Constant(20))();
  IntColumn get classesCompleted => integer().withDefault(const Constant(0))();
  BoolColumn get isCurrentMonthPaid => boolean().withDefault(const Constant(false))();
  DateTimeColumn get lastPaidDate => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BorrowedItemTableData')
class BorrowedItems extends Table {
  TextColumn get id => text()();
  TextColumn get itemName => text()();
  TextColumn get personName => text()();
  TextColumn get direction => text()(); // 'lent' or 'borrowed'
  DateTimeColumn get dueDate => dateTime().nullable()();
  BoolColumn get isReturned => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('StudyHabitTableData')
class StudyHabits extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get category => text()(); // 'study', 'prayer', 'health', 'skill'
  IntColumn get streak => integer().withDefault(const Constant(0))();
  TextColumn get lastCompletedDate => text().nullable()(); // YYYY-MM-DD
  IntColumn get totalCompletions => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('RunSessionTableData')
class RunSessions extends Table {
  TextColumn get id => text()();
  TextColumn get activityType => text()(); // 'run', 'walk', 'treadmill'
  IntColumn get distanceMeters => integer()();
  IntColumn get durationSeconds => integer()();
  IntColumn get caloriesBurned => integer().withDefault(const Constant(0))();
  IntColumn get avgPaceSecPerKm => integer().withDefault(const Constant(0))();
  BoolColumn get usedGps => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get date => dateTime()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('GymWorkoutTableData')
class GymWorkouts extends Table {
  TextColumn get id => text()();
  TextColumn get splitName => text()(); // 'Push', 'Pull', 'Legs', 'Full Body', etc.
  TextColumn get exerciseName => text()();
  IntColumn get sets => integer().withDefault(const Constant(3))();
  IntColumn get reps => integer().withDefault(const Constant(10))();
  RealColumn get weightKg => real().withDefault(const Constant(20.0))();
  IntColumn get durationMinutes => integer().withDefault(const Constant(45))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get date => dateTime()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}



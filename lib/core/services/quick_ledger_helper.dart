import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/local/app_database.dart';
import '../../features/expenses/domain/entities/expense_entry.dart';
import '../../features/expenses/presentation/providers/expense_providers.dart';
import '../../features/income/domain/entities/income_entry.dart';
import '../../features/income/presentation/providers/income_providers.dart';
import '../../features/khata/presentation/providers/khata_providers.dart';
import '../providers/database_provider.dart';
import '../utils/id_generator.dart';

class QuickLedgerHelper {
  static Future<String> addQuickExpense(
    WidgetRef ref, {
    required int amountCents,
    required String categoryName,
    String? note,
    String paymentMethod = 'Cash',
    DateTime? date,
  }) async {
    final repo = ref.read(expenseRepositoryProvider);
    final db = ref.read(databaseProvider);
    var categories = await repo.getCategories();

    final lowerTarget = categoryName.toLowerCase();
    var matched = categories.where((c) => c.name.toLowerCase() == lowerTarget).toList();
    if (matched.isEmpty) {
      matched = categories.where((c) => c.name.toLowerCase() == 'other').toList();
    }

    int catId;
    String resolvedName;
    if (matched.isNotEmpty) {
      catId = matched.first.id;
      resolvedName = matched.first.name;
    } else {
      catId = await db.insertCategory(
        CategoriesCompanion.insert(
          name: categoryName,
          type: 'expense',
        ),
      );
      resolvedName = categoryName;
    }

    final now = DateTime.now();
    final entryId = IdGenerator.generate();
    final entry = ExpenseEntryEntity(
      id: entryId,
      amountCents: amountCents,
      categoryId: catId,
      categoryName: resolvedName,
      paymentMethod: paymentMethod,
      date: date ?? now,
      note: note,
      createdAt: now,
      updatedAt: now,
    );
    await repo.addExpense(entry);
    return entryId;
  }

  static Future<String> addQuickIncome(
    WidgetRef ref, {
    required int amountCents,
    required String source,
    String? note,
    DateTime? date,
  }) async {
    final repo = ref.read(incomeRepositoryProvider);
    final now = DateTime.now();
    final entryId = IdGenerator.generate();
    final entry = IncomeEntryEntity(
      id: entryId,
      amountCents: amountCents,
      source: source,
      date: date ?? now,
      note: note,
      createdAt: now,
      updatedAt: now,
    );
    await repo.addIncome(entry);
    return entryId;
  }

  static Future<int> addLentToKhataByName(
    WidgetRef ref, {
    required String personName,
    required int amountCents,
    String? note,
    DateTime? date,
  }) async {
    final khataRepo = ref.read(khataRepositoryProvider);
    final persons = await khataRepo.getAllPersons();
    final normalized = personName.trim().toLowerCase();
    final existing = persons.where((p) => p.name.trim().toLowerCase() == normalized).toList();

    final int personId;
    if (existing.isNotEmpty) {
      personId = existing.first.id;
    } else {
      personId = await khataRepo.addPerson(name: personName.trim());
    }

    return khataRepo.addLentRecord(
      personId: personId,
      totalAmountCents: amountCents,
      date: date ?? DateTime.now(),
      note: note,
    );
  }
}

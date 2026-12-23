import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../data/local/app_database.dart';
import '../../../campus/presentation/providers/student_providers.dart';

class BorrowedItemsScreen extends ConsumerStatefulWidget {
  const BorrowedItemsScreen({super.key});

  @override
  ConsumerState<BorrowedItemsScreen> createState() => _BorrowedItemsScreenState();
}

class _BorrowedItemsScreenState extends ConsumerState<BorrowedItemsScreen> {
  String _directionFilter = 'lent';

  void _showAddItemModal() {
    final itemCtrl = TextEditingController();
    final personCtrl = TextEditingController();
    String direction = _directionFilter;
    const presets = [
      'Phone Charger',
      'Power Bank',
      'Calculator',
      'Lab Coat',
      'Notes / Book',
      'Bike Keys',
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            4,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppModalHeader(
                  title: 'Track Lent / Borrowed Item',
                  subtitle: 'Charger, Book, Calculator, Lab Coat waghera',
                  icon: Icons.inventory_2_outlined,
                  iconColor: AppColors.primary(ctx),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: presets
                      .map(
                        (p) => ActionChip(
                          label: Text(p, style: const TextStyle(fontSize: 12)),
                          onPressed: () => itemCtrl.text = p,
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: itemCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Item Name',
                    hintText: 'e.g. USB-C Charger, Linear Algebra Book',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: personCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Friend / Classmate Name',
                    hintText: 'e.g. Hamza (Room 14)',
                  ),
                ),
                const SizedBox(height: 12),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'lent', label: Text('I Lent Out')),
                    ButtonSegment(value: 'borrowed', label: Text('I Borrowed')),
                  ],
                  selected: {direction},
                  onSelectionChanged: (s) =>
                      setModalState(() => direction = s.first),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      final item = itemCtrl.text.trim();
                      final person = personCtrl.text.trim();
                      if (item.isEmpty || person.isEmpty) return;

                      await ref.read(databaseProvider).insertBorrowedItem(
                            BorrowedItemsCompanion.insert(
                              id: IdGenerator.generate(),
                              itemName: item,
                              personName: person,
                              direction: direction,
                              createdAt: DateTime.now(),
                            ),
                          );
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                    child: const Text('Save Item Record'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(watchBorrowedItemsProvider).maybeWhen(
          data: (l) => l,
          orElse: () => <BorrowedItemTableData>[],
        );
    final filtered = items.where((i) => i.direction == _directionFilter).toList();
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Kis Ko Kya Diya (Items)')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddItemModal,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Item'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'lent', label: Text('Maine Diya (Lent)')),
                ButtonSegment(value: 'borrowed', label: Text('Maine Liya (Borrowed)')),
              ],
              selected: {_directionFilter},
              onSelectionChanged: (s) => setState(() => _directionFilter = s.first),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      AppSurfaceCard(
                        child: AppEmptyState(
                          icon: Icons.devices_other_rounded,
                          title: 'No Items Recorded',
                          subtitle: 'Charger, Power Bank, Lab Coat ya Books kis ko diye — yahan log karein taake bhool na jayein.',
                          actionLabel: 'Add First Item',
                          onAction: _showAddItemModal,
                        ),
                      ),
                    ],
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                    itemCount: filtered.length,
                    itemBuilder: (context, idx) {
                      final item = filtered[idx];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: AppSurfaceCard(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          child: Row(
                            children: [
                              AppIconBadge(
                                icon: item.isReturned
                                    ? Icons.check_circle_outline_rounded
                                    : Icons.inventory_2_outlined,
                                color: item.isReturned ? positive : primary,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.itemName,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 15,
                                        decoration: item.isReturned
                                            ? TextDecoration.lineThrough
                                            : null,
                                      ),
                                    ),
                                    Text(
                                      '${item.direction == 'lent' ? 'With' : 'From'}: ${item.personName} · ${DateFormatters.formatDate(item.createdAt)}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppColors.textSecondary(context),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: item.isReturned ? 'Returned' : 'Mark Returned',
                                icon: Icon(
                                  item.isReturned
                                      ? Icons.undo_rounded
                                      : Icons.assignment_turned_in_rounded,
                                  color: item.isReturned ? AppColors.textMuted(context) : positive,
                                ),
                                onPressed: () => ref
                                    .read(databaseProvider)
                                    .updateBorrowedItem(
                                      BorrowedItemsCompanion(
                                        id: Value(item.id),
                                        itemName: Value(item.itemName),
                                        personName: Value(item.personName),
                                        direction: Value(item.direction),
                                        dueDate: Value(item.dueDate),
                                        isReturned: Value(!item.isReturned),
                                        notes: Value(item.notes),
                                        createdAt: Value(item.createdAt),
                                      ),
                                    ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline_rounded, size: 18),
                                onPressed: () => ref
                                    .read(databaseProvider)
                                    .deleteBorrowedItem(item.id),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

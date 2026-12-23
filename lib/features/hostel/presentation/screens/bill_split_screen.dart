import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/services/quick_ledger_helper.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../core/widgets/fintech_bouncing_widget.dart';
import '../../../../data/local/app_database.dart';
import '../../../campus/domain/student_math.dart';
import '../../../campus/presentation/providers/student_providers.dart';

class BillSplitScreen extends ConsumerStatefulWidget {
  const BillSplitScreen({super.key});

  @override
  ConsumerState<BillSplitScreen> createState() => _BillSplitScreenState();
}

class _BillSplitScreenState extends ConsumerState<BillSplitScreen> {
  void _showUtilityMeterSheet() {
    final prevCtrl = TextEditingController(text: '1240');
    final currCtrl = TextEditingController(text: '1365');
    final rateCtrl = TextEditingController(text: '45');
    final extrasCtrl = TextEditingController(text: '3000');
    final countCtrl = TextEditingController(text: '3');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final prev = int.tryParse(prevCtrl.text.trim()) ?? 0;
            final curr = int.tryParse(currCtrl.text.trim()) ?? 0;
            final rateCents = CurrencyFormatter.parseToCents(rateCtrl.text);
            final extrasCents = CurrencyFormatter.parseToCents(extrasCtrl.text);
            final roommates = int.tryParse(countCtrl.text.trim()) ?? 1;
            final result = StudentMath.calculateUtilitySplit(
              previousUnits: prev,
              currentUnits: curr,
              unitRateCents: rateCents,
              fixedExtrasCents: extrasCents,
              roommatesCount: roommates,
            );

            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                4,
                20,
                MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppModalHeader(
                      title: 'Room Meter & Utility Split',
                      subtitle: 'Bijli sub-meter + Wi-Fi/Rent split calculator',
                      icon: Icons.electric_bolt_rounded,
                      iconColor: AppColors.warning(ctx),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: prevCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Previous Units'),
                            onChanged: (_) => setModalState(() {}),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: currCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Current Units'),
                            onChanged: (_) => setModalState(() {}),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: rateCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Rate/Unit (Rs.)'),
                            onChanged: (_) => setModalState(() {}),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: extrasCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Wi-Fi / Gas / Rent (Rs.)'),
                            onChanged: (_) => setModalState(() {}),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: countCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Roommates Count (Including You)'),
                      onChanged: (_) => setModalState(() {}),
                    ),
                    const SizedBox(height: 16),
                    AppSurfaceCard(
                      elevated: true,
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Units Consumed'),
                              Text(
                                '${result.unitsConsumed} kWh',
                                style: const TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Total Pool Bill'),
                              Text(
                                CurrencyFormatter.formatCents(result.totalPoolCents),
                                style: const TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                          const Divider(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Per Roommate Share',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                              Text(
                                CurrencyFormatter.formatCents(result.perPersonCents),
                                style: AppTypography.cardValue(
                                  AppColors.primary(ctx),
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: result.totalPoolCents <= 0
                            ? null
                            : () async {
                                Navigator.pop(ctx);
                                _showCreateSplitModal(
                                  initialTitle: 'Room Utility & Meter (${result.unitsConsumed} Units)',
                                  initialAmountCents: result.totalPoolCents,
                                  initialCategory: 'utility',
                                );
                              },
                        icon: const Icon(Icons.group_add_rounded, size: 18),
                        label: const Text('Create Split with Friends'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showCreateSplitModal({
    String initialTitle = '',
    int initialAmountCents = 0,
    String initialCategory = 'food',
  }) {
    final titleCtrl = TextEditingController(text: initialTitle);
    final amountCtrl = TextEditingController(
      text: initialAmountCents > 0
          ? CurrencyFormatter.centsToInputString(initialAmountCents)
          : '',
    );
    final namesCtrl = TextEditingController(text: 'Ali, Bilal, Hamza');
    String category = initialCategory;
    String splitMode = 'equal';
    bool includeMe = true;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) {
          return Padding(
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
                    title: 'New Bill Split / Trip Pool',
                    icon: Icons.call_split_rounded,
                    iconColor: AppColors.primary(ctx),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Title',
                      hintText: 'e.g. Hostel Biryani, Careem Ride, Murree Trip',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: amountCtrl,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Total Amount (Rs.)',
                      prefixText: 'Rs. ',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: namesCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Friends / Roommates (comma separated)',
                      hintText: 'e.g. Usman, Saad, Bilal',
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: category,
                          decoration: const InputDecoration(labelText: 'Category'),
                          items: const [
                            DropdownMenuItem(value: 'food', child: Text('Food / Chai')),
                            DropdownMenuItem(value: 'hostel', child: Text('Hostel')),
                            DropdownMenuItem(value: 'utility', child: Text('Utility / Wi-Fi')),
                            DropdownMenuItem(value: 'ride', child: Text('Ride / Fuel')),
                            DropdownMenuItem(value: 'trip', child: Text('Trip / Pool')),
                            DropdownMenuItem(value: 'other', child: Text('Other')),
                          ],
                          onChanged: (v) {
                            if (v != null) setModalState(() => category = v);
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: splitMode,
                          decoration: const InputDecoration(labelText: 'Mode'),
                          items: const [
                            DropdownMenuItem(value: 'equal', child: Text('Equal Split')),
                            DropdownMenuItem(value: 'pool', child: Text('Trip Fund Pool')),
                          ],
                          onChanged: (v) {
                            if (v != null) setModalState(() => splitMode = v);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'Include Me in Equal Split',
                      style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600),
                    ),
                    subtitle: const Text(
                      'Total ÷ (Friends + 1), or Friends only if off',
                      style: TextStyle(fontSize: 11.5),
                    ),
                    value: includeMe,
                    onChanged: (v) => setModalState(() => includeMe = v),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        final title = titleCtrl.text.trim();
                        final totalCents = CurrencyFormatter.parseToCents(amountCtrl.text);
                        final names = namesCtrl.text
                            .split(',')
                            .map((e) => e.trim())
                            .where((e) => e.isNotEmpty)
                            .toList();

                        if (title.isEmpty || totalCents <= 0 || names.isEmpty) {
                          return;
                        }

                        final db = ref.read(databaseProvider);
                        final splitId = IdGenerator.generate();
                        final now = DateTime.now();

                        await db.insertBillSplit(
                          BillSplitsCompanion.insert(
                            id: splitId,
                            title: title,
                            category: category,
                            totalAmountCents: totalCents,
                            splitMode: Value(splitMode),
                            paidByMe: const Value(true),
                            date: now,
                            createdAt: now,
                          ),
                        );

                        final totalHeads = names.length + (includeMe ? 1 : 0);
                        final shares = StudentMath.calculateEqualSplitShares(
                          totalCents: totalCents,
                          participantCount: totalHeads,
                        );

                        for (int i = 0; i < names.length; i++) {
                          await db.insertBillSplitParticipant(
                            BillSplitParticipantsCompanion.insert(
                              id: IdGenerator.generate(),
                              splitId: splitId,
                              name: names[i],
                              shareCents: shares[i],
                            ),
                          );
                        }

                        if (ctx.mounted) Navigator.pop(ctx);
                      },
                      child: const Text('Save Bill Split'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _syncPendingToKhata(
    BillSplitTableData split,
    List<BillSplitParticipantTableData> participants,
  ) async {
    final db = ref.read(databaseProvider);
    int synced = 0;
    for (final p in participants) {
      if (p.isSettled || p.khataRecordId != null) continue;
      final remaining = p.shareCents - p.paidCents;
      if (remaining <= 0) continue;

      final recId = await QuickLedgerHelper.addLentToKhataByName(
        ref,
        personName: p.name,
        amountCents: remaining,
        note: 'Split: ${split.title}',
        date: split.date,
      );
      await db.updateBillSplitParticipant(
        BillSplitParticipantsCompanion(
          id: Value(p.id),
          splitId: Value(p.splitId),
          name: Value(p.name),
          shareCents: Value(p.shareCents),
          paidCents: Value(p.paidCents),
          isSettled: Value(p.isSettled),
          khataRecordId: Value(recId),
        ),
      );
      synced++;
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            synced > 0
                ? '$synced unpaid shares added to Khata (Lent)!'
                : 'All pending shares already synced or settled.',
          ),
          backgroundColor: AppColors.positive(context),
        ),
      );
    }
  }

  void _copySplitWhatsApp(
    BillSplitTableData split,
    List<BillSplitParticipantTableData> participants,
  ) {
    final buffer = StringBuffer()
      ..writeln('*Apna Batwa · Bill Split*')
      ..writeln('Item: ${split.title}')
      ..writeln('Total: ${CurrencyFormatter.formatCents(split.totalAmountCents)}')
      ..writeln('----------------------');
    for (final p in participants) {
      final status = p.isSettled ? 'PAID' : 'DUE';
      buffer.writeln('• ${p.name}: ${CurrencyFormatter.formatCents(p.shareCents)} [$status]');
    }
    Clipboard.setData(ClipboardData(text: buffer.toString()));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Split breakdown copied for WhatsApp!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final splitsAsync = ref.watch(watchBillSplitsProvider);
    final participantsAsync = ref.watch(watchAllBillSplitParticipantsProvider);
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);

    final splits = splitsAsync.maybeWhen(
      data: (l) => l,
      orElse: () => <BillSplitTableData>[],
    );
    final allParticipants = participantsAsync.maybeWhen(
      data: (l) => l,
      orElse: () => <BillSplitParticipantTableData>[],
    );

    final pendingCollectCents = allParticipants
        .where((p) => !p.isSettled)
        .fold<int>(0, (sum, p) => sum + (p.shareCents - p.paidCents));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bill Split & Trip Pool'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: AppHeaderIconButton(
              icon: Icons.electric_bolt_rounded,
              tooltip: 'Meter & Rent Split Calculator',
              onTap: _showUtilityMeterSheet,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateSplitModal(),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Split Bill'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
        children: [
          AppSurfaceCard(
            padding: const EdgeInsets.all(18),
            color: primary.withValues(alpha: AppColors.isDark(context) ? 0.14 : 0.08),
            borderColor: primary.withValues(alpha: 0.25),
            child: Row(
              children: [
                AppIconBadge(
                  icon: Icons.groups_rounded,
                  color: primary,
                  size: 46,
                  iconSize: 22,
                  circle: true,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'PENDING TO COLLECT FROM FRIENDS',
                        style: AppTypography.microLabel(primary),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        CurrencyFormatter.formatCents(pendingCollectCents),
                        style: AppTypography.cardValue(
                          AppColors.textPrimary(context),
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),
                FintechBounce(
                  onTap: _showUtilityMeterSheet,
                  child: AppStatusPill(
                    label: 'Meter Calc',
                    color: AppColors.warning(context),
                    icon: Icons.bolt_rounded,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          if (splits.isEmpty)
            AppSurfaceCard(
              child: AppEmptyState(
                icon: Icons.call_split_rounded,
                title: 'No Shared Bills Yet',
                subtitle:
                    'Split hostel food, rides, bijli sub-meter, ya class trip pool doston ke saath — aur pending shares ek click mein Khata mein bhejein.',
                actionLabel: 'Create First Split',
                onAction: () => _showCreateSplitModal(),
              ),
            )
          else
            ...splits.map((split) {
              final parts = allParticipants
                  .where((p) => p.splitId == split.id)
                  .toList();
              final settledCount = parts.where((p) => p.isSettled).length;

              return Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: AppSurfaceCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AppIconBadge(
                            icon: split.splitMode == 'pool'
                                ? Icons.hiking_rounded
                                : Icons.receipt_long_rounded,
                            color: primary,
                            size: 40,
                            iconSize: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  split.title,
                                  style: TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary(context),
                                  ),
                                ),
                                Text(
                                  '${DateFormatters.formatDate(split.date)} · $settledCount/${parts.length} settled',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary(context),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                CurrencyFormatter.formatCents(split.totalAmountCents),
                                style: AppTypography.cardValue(
                                  AppColors.textPrimary(context),
                                  size: 16,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline_rounded, size: 18),
                                visualDensity: VisualDensity.compact,
                                onPressed: () =>
                                    ref.read(databaseProvider).deleteBillSplit(split.id),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ...parts.map((p) {
                        return CheckboxListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          value: p.isSettled,
                          activeColor: positive,
                          title: Text(
                            p.name,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              decoration:
                                  p.isSettled ? TextDecoration.lineThrough : null,
                            ),
                          ),
                          subtitle: p.khataRecordId != null
                              ? Text(
                                  'Synced to Khata',
                                  style: TextStyle(fontSize: 11, color: primary),
                                )
                              : null,
                          secondary: Text(
                            CurrencyFormatter.formatCents(p.shareCents),
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: p.isSettled
                                  ? positive
                                  : AppColors.textPrimary(context),
                              fontFeatures: AppTypography.tabular,
                            ),
                          ),
                          onChanged: (checked) async {
                            final isDone = checked ?? false;
                            await ref
                                .read(databaseProvider)
                                .updateBillSplitParticipant(
                                  BillSplitParticipantsCompanion(
                                    id: Value(p.id),
                                    splitId: Value(p.splitId),
                                    name: Value(p.name),
                                    shareCents: Value(p.shareCents),
                                    paidCents: Value(isDone ? p.shareCents : 0),
                                    isSettled: Value(isDone),
                                    khataRecordId: Value(p.khataRecordId),
                                  ),
                                );
                          },
                        );
                      }),
                      const Divider(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () => _copySplitWhatsApp(split, parts),
                              icon: const Icon(Icons.share_rounded, size: 16),
                              label: const Text('Copy Split'),
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size(0, 40),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => _syncPendingToKhata(split, parts),
                              icon: const Icon(Icons.menu_book_rounded, size: 16),
                              label: const Text('Add to Khata'),
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size(0, 40),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}

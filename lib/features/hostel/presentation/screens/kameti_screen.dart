import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/services/quick_ledger_helper.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../data/local/app_database.dart';
import '../../../campus/presentation/providers/student_providers.dart';

class KametiScreen extends ConsumerWidget {
  const KametiScreen({super.key});

  void _showAddKametiModal(BuildContext context, WidgetRef ref) {
    final nameCtrl = TextEditingController();
    final amountCtrl = TextEditingController();
    final membersCtrl = TextEditingController(text: '10');
    final turnCtrl = TextEditingController(text: '3');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          MediaQuery.of(ctx).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppModalHeader(
              title: 'New Bachat Kameti (BC)',
              icon: Icons.savings_outlined,
              iconColor: AppColors.primary(ctx),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Kameti Name',
                hintText: 'e.g. Hostel Room Kameti, Laptop BC',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: amountCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Monthly Installment (Rs.)',
                prefixText: 'Rs. ',
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: membersCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Total Months/Members'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: turnCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'My Turn Month #'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  final name = nameCtrl.text.trim();
                  final monthlyCents = CurrencyFormatter.parseToCents(amountCtrl.text);
                  final members = int.tryParse(membersCtrl.text.trim()) ?? 10;
                  final turn = int.tryParse(turnCtrl.text.trim()) ?? 1;
                  if (name.isEmpty || monthlyCents <= 0 || members <= 0) return;

                  final now = DateTime.now();
                  await ref.read(databaseProvider).insertKametiGroup(
                        KametiGroupsCompanion.insert(
                          id: IdGenerator.generate(),
                          name: name,
                          monthlyContributionCents: monthlyCents,
                          totalMembers: members,
                          myTurnMonth: Value(turn.clamp(1, members)),
                          startDate: now,
                          createdAt: now,
                        ),
                      );
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Save Kameti'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kametis = ref.watch(watchKametiGroupsProvider).maybeWhen(
          data: (l) => l,
          orElse: () => <KametiGroupTableData>[],
        );
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);

    final totalDeposited = kametis.fold<int>(
      0,
      (s, k) => s + (k.monthlyContributionCents * k.paidMonths),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Kameti / Bachat BC')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddKametiModal(context, ref),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Kameti'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
        children: [
          AppSurfaceCard(
            padding: const EdgeInsets.all(18),
            color: primary.withValues(alpha: AppColors.isDark(context) ? 0.14 : 0.08),
            borderColor: primary.withValues(alpha: 0.25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('TOTAL DEPOSITED IN KAMETIS', style: AppTypography.microLabel(primary)),
                const SizedBox(height: 4),
                Text(
                  CurrencyFormatter.formatCents(totalDeposited),
                  style: AppTypography.cardValue(AppColors.textPrimary(context), size: 24),
                ),
                const SizedBox(height: 4),
                Text(
                  '${kametis.length} active committee group(s)',
                  style: TextStyle(fontSize: 12, color: AppColors.textSecondary(context)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          if (kametis.isEmpty)
            AppSurfaceCard(
              child: AppEmptyState(
                icon: Icons.loop_rounded,
                title: 'No Kameti Groups Yet',
                subtitle: 'Apne hostel ya doston ki monthly Kameti (BC) installments, payout month aur total bachat track karein.',
                actionLabel: 'Start Kameti Tracker',
                onAction: () => _showAddKametiModal(context, ref),
              ),
            )
          else
            ...kametis.map((k) {
              final poolTotal = k.monthlyContributionCents * k.totalMembers;
              final progress = k.totalMembers > 0 ? k.paidMonths / k.totalMembers : 0.0;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: AppSurfaceCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  k.name,
                                  style: TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary(context),
                                  ),
                                ),
                                Text(
                                  '${CurrencyFormatter.formatCents(k.monthlyContributionCents)}/mo · Pool: ${CurrencyFormatter.formatCents(poolTotal)}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary(context),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          AppStatusPill(
                            label: k.hasReceivedPayout
                                ? 'Received'
                                : 'Turn: Month #${k.myTurnMonth}',
                            color: k.hasReceivedPayout ? positive : primary,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      AppProgressBar(progress: progress, color: positive),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Paid: ${k.paidMonths}/${k.totalMembers} months',
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                          ),
                          Text(
                            'Deposited: ${CurrencyFormatter.formatCents(k.paidMonths * k.monthlyContributionCents)}',
                            style: TextStyle(fontSize: 12, color: positive, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                      const Divider(height: 16),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (k.paidMonths < k.totalMembers)
                            OutlinedButton.icon(
                              onPressed: () async {
                                await ref.read(databaseProvider).updateKametiGroup(
                                      KametiGroupsCompanion(
                                        id: Value(k.id),
                                        name: Value(k.name),
                                        monthlyContributionCents: Value(k.monthlyContributionCents),
                                        totalMembers: Value(k.totalMembers),
                                        paidMonths: Value(k.paidMonths + 1),
                                        myTurnMonth: Value(k.myTurnMonth),
                                        hasReceivedPayout: Value(k.hasReceivedPayout),
                                        startDate: Value(k.startDate),
                                        notes: Value(k.notes),
                                        createdAt: Value(k.createdAt),
                                      ),
                                    );
                                await QuickLedgerHelper.addQuickExpense(
                                  ref,
                                  amountCents: k.monthlyContributionCents,
                                  categoryName: 'Other',
                                  note: 'Kameti Installment #${k.paidMonths + 1}: ${k.name}',
                                );
                              },
                              icon: const Icon(Icons.add_rounded, size: 16),
                              label: const Text('Pay Month + Log'),
                              style: OutlinedButton.styleFrom(minimumSize: const Size(0, 38)),
                            ),
                          if (!k.hasReceivedPayout)
                            ElevatedButton.icon(
                              onPressed: () async {
                                await ref.read(databaseProvider).updateKametiGroup(
                                      KametiGroupsCompanion(
                                        id: Value(k.id),
                                        name: Value(k.name),
                                        monthlyContributionCents: Value(k.monthlyContributionCents),
                                        totalMembers: Value(k.totalMembers),
                                        paidMonths: Value(k.paidMonths),
                                        myTurnMonth: Value(k.myTurnMonth),
                                        hasReceivedPayout: const Value(true),
                                        startDate: Value(k.startDate),
                                        notes: Value(k.notes),
                                        createdAt: Value(k.createdAt),
                                      ),
                                    );
                                await QuickLedgerHelper.addQuickIncome(
                                  ref,
                                  amountCents: poolTotal,
                                  source: 'Other',
                                  note: 'Kameti Payout Received: ${k.name}',
                                );
                              },
                              icon: const Icon(Icons.check_rounded, size: 16),
                              label: const Text('Receive Payout'),
                              style: ElevatedButton.styleFrom(minimumSize: const Size(0, 38)),
                            ),
                          IconButton(
                            onPressed: () =>
                                ref.read(databaseProvider).deleteKametiGroup(k.id),
                            icon: const Icon(Icons.delete_outline_rounded, size: 18),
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

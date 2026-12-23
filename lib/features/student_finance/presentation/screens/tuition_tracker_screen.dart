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

class TuitionTrackerScreen extends ConsumerWidget {
  const TuitionTrackerScreen({super.key});

  void _showAddTuitionModal(BuildContext context, WidgetRef ref) {
    final nameCtrl = TextEditingController();
    final subjectCtrl = TextEditingController(text: 'Math & Physics');
    final feeCtrl = TextEditingController();
    final targetCtrl = TextEditingController(text: '20');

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
              title: 'Add Tuition Student',
              subtitle: 'Home tuition classes aur monthly fees track karein',
              icon: Icons.cast_for_education_rounded,
              iconColor: AppColors.primary(ctx),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Student Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: subjectCtrl,
              decoration: const InputDecoration(labelText: 'Subject / Grade'),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: feeCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Monthly Fee (Rs.)',
                      prefixText: 'Rs. ',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: targetCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Monthly Classes'),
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
                  final subject = subjectCtrl.text.trim();
                  final feeCents = CurrencyFormatter.parseToCents(feeCtrl.text);
                  final target = int.tryParse(targetCtrl.text.trim()) ?? 20;
                  if (name.isEmpty || feeCents <= 0) return;

                  await ref.read(databaseProvider).insertTuitionStudent(
                        TuitionStudentsCompanion.insert(
                          id: IdGenerator.generate(),
                          studentName: name,
                          subject: subject.isEmpty ? 'Tuition' : subject,
                          monthlyFeeCents: feeCents,
                          classesTarget: Value(target),
                          createdAt: DateTime.now(),
                        ),
                      );
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Save Tuition Student'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFreelanceLogModal(BuildContext context, WidgetRef ref) {
    final clientCtrl = TextEditingController();
    final usdCtrl = TextEditingController();
    final rateCtrl = TextEditingController(text: '278');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) {
          final usd = double.tryParse(usdCtrl.text.trim()) ?? 0.0;
          final rate = double.tryParse(rateCtrl.text.trim()) ?? 278.0;
          final pkrCents = (usd * rate * 100).round();

          return Padding(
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
                  title: 'Log Freelancing Payout (USD -> PKR)',
                  subtitle: 'Fiverr, Upwork ya Direct Client earnings',
                  icon: Icons.laptop_mac_rounded,
                  iconColor: AppColors.positive(ctx),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: clientCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Platform / Project',
                    hintText: 'e.g. Fiverr Flutter Gig, Logo Design',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: usdCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(
                          labelText: 'Amount (USD)',
                          prefixText: '\$ ',
                        ),
                        onChanged: (_) => setModalState(() {}),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: rateCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(labelText: 'USD to PKR Rate'),
                        onChanged: (_) => setModalState(() {}),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                AppSurfaceCard(
                  elevated: true,
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('PKR Income to Log'),
                      Text(
                        CurrencyFormatter.formatCents(pkrCents),
                        style: AppTypography.cardValue(
                          AppColors.positive(ctx),
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: pkrCents <= 0
                        ? null
                        : () async {
                            final messenger = ScaffoldMessenger.of(context);
                            final positiveColor = AppColors.positive(context);
                            await QuickLedgerHelper.addQuickIncome(
                              ref,
                              amountCents: pkrCents,
                              source: 'Freelancing',
                              note: '${clientCtrl.text.trim()} (\$${usd.toStringAsFixed(2)})',
                            );
                            if (ctx.mounted) {
                              Navigator.pop(ctx);
                            }
                            messenger.showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${CurrencyFormatter.formatCents(pkrCents)} Freelancing Income logged!',
                                ),
                                backgroundColor: positiveColor,
                              ),
                            );
                          },
                    child: const Text('Add Freelancing Income'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final students = ref.watch(watchTuitionStudentsProvider).maybeWhen(
          data: (l) => l,
          orElse: () => <TuitionStudentTableData>[],
        );
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);

    final totalMonthlyPotential = students.fold<int>(
      0,
      (sum, s) => sum + s.monthlyFeeCents,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tuition & Freelance Income'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: AppHeaderIconButton(
              icon: Icons.currency_exchange_rounded,
              tooltip: 'Log Freelance USD -> PKR',
              onTap: () => _showFreelanceLogModal(context, ref),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddTuitionModal(context, ref),
        icon: const Icon(Icons.person_add_alt_1_rounded),
        label: const Text('Add Student'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
        children: [
          AppSurfaceCard(
            padding: const EdgeInsets.all(18),
            color: positive.withValues(alpha: AppColors.isDark(context) ? 0.14 : 0.08),
            borderColor: positive.withValues(alpha: 0.28),
            child: Row(
              children: [
                AppIconBadge(
                  icon: Icons.auto_graph_rounded,
                  color: positive,
                  size: 46,
                  iconSize: 22,
                  circle: true,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('MONTHLY TUITION POTENTIAL', style: AppTypography.microLabel(positive)),
                      const SizedBox(height: 4),
                      Text(
                        CurrencyFormatter.formatCents(totalMonthlyPotential),
                        style: AppTypography.cardValue(AppColors.textPrimary(context), size: 22),
                      ),
                    ],
                  ),
                ),
                OutlinedButton(
                  onPressed: () => _showFreelanceLogModal(context, ref),
                  style: OutlinedButton.styleFrom(minimumSize: const Size(0, 38)),
                  child: const Text('USD Payout'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          if (students.isEmpty)
            AppSurfaceCard(
              child: AppEmptyState(
                icon: Icons.cast_for_education_outlined,
                title: 'No Tuition Students Yet',
                subtitle: 'Home tuition classes count karein aur fee milte hi ek click mein Income log karein — ya upar se Freelancing payout add karein.',
                actionLabel: 'Add Tuition Student',
                onAction: () => _showAddTuitionModal(context, ref),
              ),
            )
          else
            ...students.map((st) {
              final progress =
                  st.classesTarget > 0 ? st.classesCompleted / st.classesTarget : 0.0;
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
                                  st.studentName,
                                  style: const TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  '${st.subject} · ${CurrencyFormatter.formatCents(st.monthlyFeeCents)}/month',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary(context),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          AppStatusPill(
                            label: st.isCurrentMonthPaid ? 'FEE PAID' : 'DUE',
                            color: st.isCurrentMonthPaid
                                ? positive
                                : AppColors.warning(context),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      AppProgressBar(progress: progress, color: primary),
                      const SizedBox(height: 8),
                      Text(
                        'Classes This Cycle: ${st.classesCompleted} / ${st.classesTarget}',
                        style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
                      ),
                      const Divider(height: 16),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () =>
                                ref.read(databaseProvider).updateTuitionStudent(
                                      TuitionStudentsCompanion(
                                        id: Value(st.id),
                                        studentName: Value(st.studentName),
                                        subject: Value(st.subject),
                                        monthlyFeeCents: Value(st.monthlyFeeCents),
                                        classesTarget: Value(st.classesTarget),
                                        classesCompleted: Value(st.classesCompleted + 1),
                                        isCurrentMonthPaid: Value(st.isCurrentMonthPaid),
                                        lastPaidDate: Value(st.lastPaidDate),
                                        notes: Value(st.notes),
                                        createdAt: Value(st.createdAt),
                                      ),
                                    ),
                            icon: const Icon(Icons.add_rounded, size: 16),
                            label: const Text('+1 Class'),
                            style: OutlinedButton.styleFrom(minimumSize: const Size(0, 38)),
                          ),
                          if (!st.isCurrentMonthPaid)
                            ElevatedButton.icon(
                              onPressed: () async {
                                await ref
                                    .read(databaseProvider)
                                    .updateTuitionStudent(
                                      TuitionStudentsCompanion(
                                        id: Value(st.id),
                                        studentName: Value(st.studentName),
                                        subject: Value(st.subject),
                                        monthlyFeeCents: Value(st.monthlyFeeCents),
                                        classesTarget: Value(st.classesTarget),
                                        classesCompleted: Value(st.classesCompleted),
                                        isCurrentMonthPaid: const Value(true),
                                        lastPaidDate: Value(DateTime.now()),
                                        notes: Value(st.notes),
                                        createdAt: Value(st.createdAt),
                                      ),
                                    );
                                await QuickLedgerHelper.addQuickIncome(
                                  ref,
                                  amountCents: st.monthlyFeeCents,
                                  source: 'Salary',
                                  note: 'Tuition Fee: ${st.studentName}',
                                );
                              },
                              icon: const Icon(Icons.payments_outlined, size: 16),
                              label: const Text('Collect Fee'),
                              style: ElevatedButton.styleFrom(minimumSize: const Size(0, 38)),
                            )
                          else
                            OutlinedButton(
                              onPressed: () =>
                                  ref.read(databaseProvider).updateTuitionStudent(
                                        TuitionStudentsCompanion(
                                          id: Value(st.id),
                                          studentName: Value(st.studentName),
                                          subject: Value(st.subject),
                                          monthlyFeeCents: Value(st.monthlyFeeCents),
                                          classesTarget: Value(st.classesTarget),
                                          classesCompleted: const Value(0),
                                          isCurrentMonthPaid: const Value(false),
                                          lastPaidDate: Value(st.lastPaidDate),
                                          notes: Value(st.notes),
                                          createdAt: Value(st.createdAt),
                                        ),
                                      ),
                              style: OutlinedButton.styleFrom(minimumSize: const Size(0, 38)),
                              child: const Text('New Cycle'),
                            ),
                          IconButton(
                            onPressed: () =>
                                ref.read(databaseProvider).deleteTuitionStudent(st.id),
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

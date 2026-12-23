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

class StudentFeesScreen extends ConsumerWidget {
  const StudentFeesScreen({super.key});

  void _showAddFeeModal(BuildContext context, WidgetRef ref) {
    final titleCtrl = TextEditingController();
    final amountCtrl = TextEditingController();
    final scholarshipCtrl = TextEditingController(text: '0');
    String feeType = 'semester';
    DateTime dueDate = DateTime.now().add(const Duration(days: 7));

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
                  title: 'Add Fee / Trial Alert',
                  subtitle: 'Semester, Hostel, Exam ya Free Trial cancellation alert',
                  icon: Icons.school_outlined,
                  iconColor: AppColors.primary(ctx),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Fee / Subscription Title',
                    hintText: 'e.g. Fall Semester Fee, Hostel Rent, Canva Trial',
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: feeType,
                  decoration: const InputDecoration(labelText: 'Type'),
                  items: const [
                    DropdownMenuItem(value: 'semester', child: Text('Semester / Tuition Fee')),
                    DropdownMenuItem(value: 'hostel', child: Text('Hostel / Room Fee')),
                    DropdownMenuItem(value: 'exam', child: Text('Exam / Supply Fee')),
                    DropdownMenuItem(value: 'transport', child: Text('Transport / Bus Card')),
                    DropdownMenuItem(value: 'subscription', child: Text('Free Trial / Subscription Killer')),
                    DropdownMenuItem(value: 'other', child: Text('Other Fee')),
                  ],
                  onChanged: (v) {
                    if (v != null) setModalState(() => feeType = v);
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: amountCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Total Amount (Rs.)',
                          prefixText: 'Rs. ',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: scholarshipCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Scholarship Less (Rs.)',
                          prefixText: 'Rs. ',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                InkWell(
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: ctx,
                      initialDate: dueDate,
                      firstDate: DateTime(2024),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null) setModalState(() => dueDate = picked);
                  },
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'Due / Trial Renewal Date',
                      suffixIcon: Icon(Icons.calendar_today_rounded),
                    ),
                    child: Text(DateFormatters.formatDate(dueDate)),
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      final title = titleCtrl.text.trim();
                      final totalCents = CurrencyFormatter.parseToCents(amountCtrl.text);
                      final discCents = CurrencyFormatter.parseToCents(scholarshipCtrl.text);
                      if (title.isEmpty || totalCents <= 0) return;

                      await ref.read(databaseProvider).insertStudentFee(
                            StudentFeesCompanion.insert(
                              id: IdGenerator.generate(),
                              title: title,
                              feeType: feeType,
                              totalAmountCents: totalCents,
                              scholarshipDiscountCents: Value(discCents),
                              dueDate: dueDate,
                              createdAt: DateTime.now(),
                            ),
                          );
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                    child: const Text('Save Schedule'),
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
  Widget build(BuildContext context, WidgetRef ref) {
    final fees = ref.watch(watchStudentFeesProvider).maybeWhen(
          data: (l) => l,
          orElse: () => <StudentFeeTableData>[],
        );
    final totalUnpaidCents = ref.watch(totalUnpaidFeesCentsProvider);
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);
    final negative = AppColors.negative(context);
    final warning = AppColors.warning(context);
    final now = DateTime.now();

    return Scaffold(
      appBar: AppBar(title: const Text('Fees, Scholarships & Trials')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddFeeModal(context, ref),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Fee / Trial'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
        children: [
          AppSurfaceCard(
            padding: const EdgeInsets.all(18),
            color: (totalUnpaidCents > 0 ? warning : positive)
                .withValues(alpha: AppColors.isDark(context) ? 0.14 : 0.08),
            borderColor: (totalUnpaidCents > 0 ? warning : positive)
                .withValues(alpha: 0.28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'NET UNPAID FEES (AFTER SCHOLARSHIP)',
                  style: AppTypography.microLabel(
                    totalUnpaidCents > 0 ? warning : positive,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  CurrencyFormatter.formatCents(totalUnpaidCents),
                  style: AppTypography.cardValue(AppColors.textPrimary(context), size: 24),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          if (fees.isEmpty)
            AppSurfaceCard(
              child: AppEmptyState(
                icon: Icons.school_outlined,
                title: 'No Fees or Trials Scheduled',
                subtitle: 'Semester fee installments, hostel fees, scholarship discounts, ya Canva/Spotify free trial expiry dates yahan add karein.',
                actionLabel: 'Add First Fee Alert',
                onAction: () => _showAddFeeModal(context, ref),
              ),
            )
          else
            ...fees.map((fee) {
              final netPayable = (fee.totalAmountCents - fee.scholarshipDiscountCents)
                  .clamp(0, fee.totalAmountCents);
              final daysLeft = fee.dueDate
                  .difference(DateTime(now.year, now.month, now.day))
                  .inDays;
              final isUrgent = !fee.isPaid && daysLeft <= 2;

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: AppSurfaceCard(
                  padding: const EdgeInsets.all(16),
                  borderColor: isUrgent ? negative.withValues(alpha: 0.45) : null,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AppIconBadge(
                            icon: fee.feeType == 'subscription'
                                ? Icons.cancel_schedule_send_outlined
                                : Icons.account_balance_outlined,
                            color: fee.isPaid
                                ? positive
                                : (isUrgent ? negative : primary),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  fee.title,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    decoration: fee.isPaid
                                        ? TextDecoration.lineThrough
                                        : null,
                                  ),
                                ),
                                Text(
                                  '${fee.feeType.toUpperCase()} · Due ${DateFormatters.formatDate(fee.dueDate)}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isUrgent
                                        ? negative
                                        : AppColors.textSecondary(context),
                                    fontWeight:
                                        isUrgent ? FontWeight.w700 : FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          AppStatusPill(
                            label: fee.isPaid
                                ? 'PAID'
                                : (daysLeft < 0
                                    ? 'OVERDUE'
                                    : (daysLeft == 0 ? 'TODAY' : '${daysLeft}d left')),
                            color: fee.isPaid
                                ? positive
                                : (isUrgent ? negative : warning),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Payable: ${CurrencyFormatter.formatCents(netPayable)}',
                                style: AppTypography.cardValue(
                                  AppColors.textPrimary(context),
                                  size: 16,
                                ),
                              ),
                              if (fee.scholarshipDiscountCents > 0)
                                Text(
                                  'Scholarship Discount: -${CurrencyFormatter.formatCents(fee.scholarshipDiscountCents)}',
                                  style: TextStyle(fontSize: 11.5, color: positive),
                                ),
                            ],
                          ),
                          Row(
                            children: [
                              if (!fee.isPaid)
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    minimumSize: const Size(0, 38),
                                    padding: const EdgeInsets.symmetric(horizontal: 14),
                                  ),
                                  onPressed: () async {
                                    await ref.read(databaseProvider).updateStudentFee(
                                          StudentFeesCompanion(
                                            id: Value(fee.id),
                                            title: Value(fee.title),
                                            feeType: Value(fee.feeType),
                                            totalAmountCents: Value(fee.totalAmountCents),
                                            scholarshipDiscountCents:
                                                Value(fee.scholarshipDiscountCents),
                                            dueDate: Value(fee.dueDate),
                                            isPaid: const Value(true),
                                            paidDate: Value(DateTime.now()),
                                            notes: Value(fee.notes),
                                            createdAt: Value(fee.createdAt),
                                          ),
                                        );
                                    if (netPayable > 0) {
                                      await QuickLedgerHelper.addQuickExpense(
                                        ref,
                                        amountCents: netPayable,
                                        categoryName: fee.feeType == 'hostel'
                                            ? 'Hostel/Rent'
                                            : (fee.feeType == 'subscription'
                                                ? 'Software/Subscriptions'
                                                : 'Education'),
                                        note: 'Paid Fee: ${fee.title}',
                                      );
                                    }
                                  },
                                  child: const Text('Pay & Log'),
                                ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline_rounded, size: 18),
                                onPressed: () => ref
                                    .read(databaseProvider)
                                    .deleteStudentFee(fee.id),
                              ),
                            ],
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

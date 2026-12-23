import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/localization/app_translations.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/entities/borrowed_record.dart';
import '../../domain/entities/lent_record.dart';
import '../../domain/entities/repayment.dart';
import '../providers/khata_providers.dart';
import '../widgets/add_borrowed_lent_modal.dart';
import '../widgets/add_repayment_modal.dart';

class KhataDetailScreen extends ConsumerWidget {
  final String recordType; // 'borrowed' or 'lent'
  final int recordId;

  const KhataDetailScreen({
    super.key,
    required this.recordType,
    required this.recordId,
  });

  Future<void> _launchWhatsAppReminder({
    required BuildContext context,
    required String rawPhone,
    required String personName,
    required int remainingCents,
    required bool isBorrowed,
  }) async {
    String digitsOnly = rawPhone.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.startsWith('0')) {
      digitsOnly = '92${digitsOnly.substring(1)}';
    }

    final formattedAmount = CurrencyFormatter.formatCents(remainingCents.abs());

    final message = !isBorrowed
        ? "Hi $personName, just a friendly reminder — your remaining balance on our Khata is $formattedAmount. Let me know when you get a chance to settle it. Thanks!"
        : "Hi $personName, just a quick note regarding our Khata balance — my remaining balance owed to you is $formattedAmount. Let me know when is a good time to settle it. Thanks!";

    final url = Uri.parse("https://wa.me/$digitsOnly?text=${Uri.encodeComponent(message)}");

    try {
      final launched = await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('WhatsApp is not installed on this device'),
            backgroundColor: AppColors.expenseRed,
          ),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('WhatsApp is not installed on this device'),
            backgroundColor: AppColors.expenseRed,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isBorrowed = recordType == 'borrowed';

    final borrowedAsync = isBorrowed ? ref.watch(watchAllBorrowedRecordsProvider) : null;
    final lentAsync = !isBorrowed ? ref.watch(watchAllLentRecordsProvider) : null;
    final personsAsync = ref.watch(watchAllPersonsProvider);

    final repaymentsAsync = ref.watch(
      watchRepaymentsForRecordProvider(
        RepaymentRecordParam(recordType: recordType, recordId: recordId),
      ),
    );

    BorrowedRecordEntity? borrowedRecord;
    LentRecordEntity? lentRecord;

    if (isBorrowed) {
      borrowedRecord = borrowedAsync?.maybeWhen(
        data: (list) => list.firstWhere((r) => r.id == recordId, orElse: () => list.first),
        orElse: () => null,
      );
    } else {
      lentRecord = lentAsync?.maybeWhen(
        data: (list) => list.firstWhere((r) => r.id == recordId, orElse: () => list.first),
        orElse: () => null,
      );
    }

    final personId = borrowedRecord?.personId ?? lentRecord?.personId;
    final person = personsAsync.maybeWhen(
      data: (list) => list.firstWhere((p) => p.id == personId, orElse: () => list.first),
      orElse: () => null,
    );

    final personName = borrowedRecord?.personName ?? lentRecord?.personName ?? 'Khata Detail';
    final totalCents = borrowedRecord?.totalAmountCents ?? lentRecord?.totalAmountCents ?? 0;
    final paidCents = borrowedRecord?.paidAmountCents ?? lentRecord?.paidAmountCents ?? 0;
    final remainingCents = borrowedRecord?.remainingCents ?? lentRecord?.remainingCents ?? 0;
    final status = borrowedRecord?.status ?? lentRecord?.status ?? DebtStatus.pending;
    final date = borrowedRecord?.date ?? lentRecord?.date ?? DateTime.now();
    final note = borrowedRecord?.note ?? lentRecord?.note;

    final statusColor = (remainingCents <= 0 || status == DebtStatus.fullyPaid)
        ? AppColors.successGreen
        : (status == DebtStatus.partiallyPaid ? AppColors.primary(context) : AppColors.warningAmber);

    final statusLabel = (remainingCents <= 0 || status == DebtStatus.fullyPaid)
        ? 'Fully Paid'
        : (status == DebtStatus.partiallyPaid ? 'Partially Paid' : 'Pending');

    return Scaffold(
      appBar: AppBar(
        title: Text(personName),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {
              if (isBorrowed && borrowedRecord != null) {
                AddBorrowedLentModal.show(
                  context,
                  isBorrowed: true,
                  existingBorrowed: borrowedRecord,
                );
              } else if (!isBorrowed && lentRecord != null) {
                AddBorrowedLentModal.show(
                  context,
                  isBorrowed: false,
                  existingLent: lentRecord,
                );
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: AppColors.expenseRed),
            onPressed: () => _confirmDeleteRecord(context, ref),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overview Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? AppColors.cardDark : AppColors.cardLight,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isDark ? AppColors.borderDark : AppColors.borderLight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isBorrowed ? 'I Borrowed' : 'I Lent',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: statusColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(AppRadii.pill),
                          border: Border.all(color: statusColor.withValues(alpha: 0.3)),
                        ),
                        child: Text(
                          statusLabel,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: statusColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Remaining Amount Display
                  Text(
                    remainingCents < 0
                        ? '−${CurrencyFormatter.formatCents(remainingCents.abs())}'
                        : CurrencyFormatter.formatCents(remainingCents),
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: isBorrowed ? AppColors.expenseRed : AppColors.successGreen,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Remaining Balance',
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                  const SizedBox(height: 16),

                  const Divider(),

                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildDetailStat('Total Amount', CurrencyFormatter.formatCents(totalCents), isDark),
                      _buildDetailStat('Paid So Far', CurrencyFormatter.formatCents(paidCents), isDark),
                      _buildDetailStat('Date', DateFormatters.formatDate(date), isDark),
                    ],
                  ),

                  if (note != null && note.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text(
                      'Note: $note',
                      style: TextStyle(
                        fontSize: 13,
                        fontStyle: FontStyle.italic,
                        color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                      ),
                    ),
                  ],

                  if (person?.phoneNumber != null && person!.phoneNumber!.trim().isNotEmpty) ...[
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF25D366),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        icon: const Icon(Icons.chat_bubble_outline, size: 18),
                        label: const Text(
                          'Send Reminder via WhatsApp',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        onPressed: () => _launchWhatsAppReminder(
                          context: context,
                          rawPhone: person.phoneNumber!,
                          personName: personName,
                          remainingCents: remainingCents,
                          isBorrowed: isBorrowed,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Repayment Action Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Transaction History',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isDark ? AppColors.textMainDark : AppColors.textMainLight,
                  ),
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isBorrowed ? AppColors.successGreen : AppColors.solidPrimary(context),
                    foregroundColor: isBorrowed ? Colors.white : AppColors.onSolidPrimary(context),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    AddRepaymentModal.show(
                      context,
                      recordType: recordType,
                      recordId: recordId,
                      personId: borrowedRecord?.personId ?? lentRecord?.personId ?? 0,
                      personName: personName,
                      remainingCents: remainingCents,
                    );
                  },
                  icon: const Icon(Icons.add_circle_outline, size: 18),
                  label: Text(isBorrowed ? 'Return Money' : 'Receive Money'),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Transaction History List (Additions & Repayments)
            repaymentsAsync.when(
              data: (repayments) {
                if (repayments.isEmpty) {
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.cardDark : AppColors.cardLight,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isDark ? AppColors.borderDark : AppColors.borderLight,
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.receipt_outlined,
                          size: 40,
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'No transactions logged yet',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: isDark ? AppColors.textMainDark : AppColors.textMainLight,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final sorted = [...repayments]..sort((a, b) => b.date.compareTo(a.date));

                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: sorted.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final item = sorted[index];
                    final isAddition = item.entryType == 'addition';

                    final iconData = isAddition ? Icons.add_circle_outline : Icons.check_circle_outline;
                    final iconColor = isAddition
                        ? (isBorrowed ? AppColors.warningAmber : AppColors.primary(context))
                        : AppColors.successGreen;

                    final actionPrefix = isAddition
                        ? (isBorrowed ? 'Borrowed' : 'Lent')
                        : (isBorrowed ? 'Returned' : 'Received');

                    return Container(
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.cardDark : AppColors.cardLight,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isDark ? AppColors.borderDark : AppColors.borderLight,
                        ),
                      ),
                      child: ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: iconColor.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(iconData, color: iconColor, size: 20),
                        ),
                        title: Text(
                          '$actionPrefix ${CurrencyFormatter.formatCents(item.amountCents)}',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                        subtitle: Text(
                          '${DateFormatters.formatDateTime(item.date)}${item.note != null && item.note!.isNotEmpty ? " • ${item.note}" : ""}',
                          style: TextStyle(
                            fontSize: 12,
                            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                          ),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline, color: AppColors.expenseRed, size: 20),
                          onPressed: () => _confirmDeleteRepayment(context, ref, item),
                        ),
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Text('Error loading history: $err'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailStat(String label, String value, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: isDark ? AppColors.textMainDark : AppColors.textMainLight,
          ),
        ),
      ],
    );
  }

  void _confirmDeleteRecord(BuildContext context, WidgetRef ref) {
    final tr = ref.read(translationsProvider);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('khata_delete_entry_title')),
        content: Text(tr('khata_delete_entry_msg')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(tr('common_cancel')),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppColors.expenseRed),
            onPressed: () async {
              Navigator.pop(ctx);
              final repo = ref.read(khataRepositoryProvider);
              if (recordType == 'borrowed') {
                await repo.deleteBorrowedRecord(recordId);
              } else {
                await repo.deleteLentRecord(recordId);
              }
              if (context.mounted) Navigator.pop(context);
            },
            child: Text(tr('common_delete')),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteRepayment(BuildContext context, WidgetRef ref, RepaymentEntity item) {
    final tr = ref.read(translationsProvider);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(item.entryType == 'addition' ? 'Delete Transaction Entry' : 'Delete Payment Log'),
        content: Text(
          'Are you sure you want to delete this ${item.entryType == 'addition' ? 'addition' : 'payment'} entry of ${CurrencyFormatter.formatCents(item.amountCents)}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(tr('common_cancel')),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppColors.expenseRed),
            onPressed: () async {
              Navigator.pop(ctx);
              final repo = ref.read(khataRepositoryProvider);
              await repo.deleteRepayment(item.id);
            },
            child: Text(tr('common_delete')),
          ),
        ],
      ),
    );
  }
}

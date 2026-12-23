import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/providers/theme_providers.dart';
import '../../../../core/services/pdf_export_service.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../dashboard/presentation/providers/dashboard_providers.dart';

class BankReceiptModal extends ConsumerWidget {
  final CombinedTransactionItem item;

  const BankReceiptModal({super.key, required this.item});

  static Future<void> show(BuildContext context, CombinedTransactionItem item) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BankReceiptModal(item: item),
    );
  }

  String get _refId {
    return 'BATWA-${item.id.toUpperCase().replaceAll('-', '').padRight(8).substring(0, 8)}';
  }

  Future<void> _shareViaWhatsApp(BuildContext context, String bankName) async {
    final dateTimeStr = DateFormatters.formatDateTime(item.date);
    final amountStr =
        '${item.isIncome ? "+" : "-"}${CurrencyFormatter.formatCents(item.amountCents)}';

    final text = '''
*$bankName Official Transaction Receipt*
━━━━━━━━━━━━━━━━━━━━━━
Status: Successful
Amount: $amountStr
Category: ${item.title}
Date & Time: $dateTimeStr
Ref ID: #$_refId
${item.subtitle != null && item.subtitle!.isNotEmpty ? "Details: ${item.subtitle}\n" : ""}━━━━━━━━━━━━━━━━━━━━━━
Generated securely via Apna Batwa
'''
        .trim();

    try {
      await Share.share(text, subject: '$bankName Transaction Receipt');
    } catch (_) {
      await Clipboard.setData(ClipboardData(text: text));
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Receipt copied to clipboard')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = AppColors.isDark(context);
    final activeBank = ref.watch(activeBankConfigProvider);
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);
    final negative = AppColors.negative(context);
    final amountColor = item.isIncome ? positive : negative;
    final formattedAmount =
        '${item.isIncome ? "+" : "−"}${CurrencyFormatter.formatCents(item.amountCents)}';
    final dateTimeStr = DateFormatters.formatDateTime(item.date);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          0,
          16,
          MediaQuery.of(context).viewInsets.bottom + 16,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.card(context),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: isDark ? Colors.white.withValues(alpha: 0.08) : AppColors.borderLight,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.5 : 0.14),
                blurRadius: 36,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Clean Receipt Header
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 16, 12),
                child: Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        gradient: activeBank.cardGradient,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        activeBank.bankIcon,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            activeBank.name,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary(context),
                            ),
                          ),
                          Text(
                            'OFFICIAL E-RECEIPT',
                            style: TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.0,
                              color: AppColors.textMuted(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                    AppHeaderIconButton(
                      icon: Icons.close_rounded,
                      onTap: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),

              const Divider(height: 1),

              Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  children: [
                    AppIconBadge(
                      icon: Icons.check_rounded,
                      color: positive,
                      size: 56,
                      iconSize: 28,
                      circle: true,
                    ),
                    const SizedBox(height: 12),
                    AppStatusPill(
                      label: 'Transaction Successful',
                      color: positive,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      formattedAmount,
                      style: AppTypography.heroBalance(amountColor).copyWith(fontSize: 32),
                    ),
                    const SizedBox(height: 20),

                    // Details Card
                    AppSurfaceCard(
                      elevated: true,
                      radius: AppRadii.lg,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      child: Column(
                        children: [
                          _buildRow(context, 'Reference ID', '#$_refId', isBold: true),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: Divider(height: 1),
                          ),
                          _buildRow(
                            context,
                            'Type',
                            item.isIncome ? 'Income / Money In' : 'Expense / Money Out',
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: Divider(height: 1),
                          ),
                          _buildRow(context, 'Category', item.title),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: Divider(height: 1),
                          ),
                          _buildRow(context, 'Date & Time', dateTimeStr),
                          if (item.subtitle != null && item.subtitle!.isNotEmpty) ...[
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 10),
                              child: Divider(height: 1),
                            ),
                            _buildRow(context, 'Note', item.subtitle!),
                          ],
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Actions
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF1FAF54),
                              foregroundColor: Colors.white,
                            ),
                            onPressed: () => _shareViaWhatsApp(context, activeBank.name),
                            icon: const Icon(Icons.share_rounded, size: 18),
                            label: const Text('Share'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              await PdfExportService.instance.exportSingleTransactionReceiptPdf(
                                item: item,
                                bankName: activeBank.name,
                              );
                            },
                            icon: const Icon(Icons.download_rounded, size: 18),
                            label: const Text('Save PDF'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRow(BuildContext context, String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            color: AppColors.textSecondary(context),
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
              color: AppColors.textPrimary(context),
              fontFeatures: isBold ? AppTypography.tabular : null,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/services/quick_ledger_helper.dart';
import '../../../../core/services/sms_parser_service.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/design_system.dart';

class SmsParserModal extends ConsumerStatefulWidget {
  const SmsParserModal({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const SmsParserModal(),
    );
  }

  @override
  ConsumerState<SmsParserModal> createState() => _SmsParserModalState();
}

class _SmsParserModalState extends ConsumerState<SmsParserModal> {
  final TextEditingController _smsCtrl = TextEditingController();
  ParsedSmsTransaction? _parsed;
  bool _saving = false;

  static const _samples = [
    'JazzCash: Rs. 1,250 paid to Foodpanda Chai & Snacks from your account.',
    'Easypaisa: You received Rs. 15,000 from Abu Pocket Money. Ref 84920.',
    'SadaPay: PKR 450.00 spent at InDrive Transport via debit card.',
  ];

  @override
  void dispose() {
    _smsCtrl.dispose();
    super.dispose();
  }

  void _runParse(String text) {
    setState(() {
      _parsed = SmsParserService.parse(text);
    });
  }

  Future<void> _saveParsed() async {
    final p = _parsed;
    if (p == null || _saving) return;
    setState(() => _saving = true);
    try {
      if (p.isIncome) {
        await QuickLedgerHelper.addQuickIncome(
          ref,
          amountCents: p.amountCents,
          source: p.categoryOrSourceGuess,
          note: p.counterparty != null ? 'SMS: ${p.counterparty}' : 'Auto-parsed SMS',
        );
      } else {
        await QuickLedgerHelper.addQuickExpense(
          ref,
          amountCents: p.amountCents,
          categoryName: p.categoryOrSourceGuess,
          paymentMethod: p.paymentMethod,
          note: p.counterparty != null ? 'SMS: ${p.counterparty}' : 'Auto-parsed SMS',
        );
      }
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '${p.isIncome ? "Income" : "Expense"} ${CurrencyFormatter.formatCents(p.amountCents)} saved!',
            ),
            backgroundColor: AppColors.positive(context),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);
    final negative = AppColors.negative(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        4,
        20,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppModalHeader(
              title: 'Smart Wallet & Bank SMS Parser',
              subtitle: 'JazzCash, EasyPaisa, SadaPay, NayaPay ya Bank SMS paste karein',
              icon: Icons.sms_outlined,
              iconColor: primary,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: List.generate(_samples.length, (i) {
                return ActionChip(
                  label: Text('Sample ${i + 1}', style: const TextStyle(fontSize: 11.5)),
                  onPressed: () {
                    _smsCtrl.text = _samples[i];
                    _runParse(_samples[i]);
                  },
                );
              }),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _smsCtrl,
              maxLines: 4,
              onChanged: _runParse,
              decoration: const InputDecoration(
                labelText: 'Paste Bank / Wallet SMS Here',
                hintText: 'e.g. Rs. 850 paid to Cafe via Easypaisa...',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 14),
            if (_parsed != null)
              AppSurfaceCard(
                elevated: true,
                padding: const EdgeInsets.all(14),
                borderColor: (_parsed!.isIncome ? positive : negative)
                    .withValues(alpha: 0.35),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppStatusPill(
                          label: _parsed!.isIncome ? 'MONEY IN (INCOME)' : 'MONEY OUT (EXPENSE)',
                          color: _parsed!.isIncome ? positive : negative,
                        ),
                        Text(
                          CurrencyFormatter.formatCents(_parsed!.amountCents),
                          style: AppTypography.cardValue(
                            _parsed!.isIncome ? positive : negative,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Method: ${_parsed!.paymentMethod} · Category: ${_parsed!.categoryOrSourceGuess}',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary(context),
                      ),
                    ),
                    if (_parsed!.counterparty != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Merchant / Person: ${_parsed!.counterparty}',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary(context),
                        ),
                      ),
                    ],
                  ],
                ),
              )
            else if (_smsCtrl.text.trim().isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  'No Rs. / PKR amount detected yet — check message format.',
                  style: TextStyle(fontSize: 12.5, color: negative),
                ),
              ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: (_parsed == null || _saving) ? null : _saveParsed,
                icon: const Icon(Icons.bolt_rounded, size: 18),
                label: const Text('1-Tap Log Detected Transaction'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

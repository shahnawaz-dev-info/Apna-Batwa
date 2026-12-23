import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/providers/student_settings_provider.dart';
import '../../../../core/services/quick_ledger_helper.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../data/local/app_database.dart';
import '../../../campus/presentation/providers/student_providers.dart';

class MessTrackerScreen extends ConsumerStatefulWidget {
  const MessTrackerScreen({super.key});

  @override
  ConsumerState<MessTrackerScreen> createState() => _MessTrackerScreenState();
}

class _MessTrackerScreenState extends ConsumerState<MessTrackerScreen> {
  DateTime _selectedDate = DateTime.now();

  String _dateId(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<void> _saveMealForDate({
    required DateTime date,
    required bool breakfast,
    required bool lunch,
    required bool dinner,
  }) async {
    final rates = ref.read(studentSettingsProvider);
    final totalRate = (breakfast ? rates.messBreakfastCents : 0) +
        (lunch ? rates.messLunchCents : 0) +
        (dinner ? rates.messDinnerCents : 0);

    final id = _dateId(date);
    final normalized = DateTime(date.year, date.month, date.day);
    await ref.read(databaseProvider).upsertMessMealLog(
          MessMealLogsCompanion(
            id: Value(id),
            mealDate: Value(normalized),
            breakfast: Value(breakfast),
            lunch: Value(lunch),
            dinner: Value(dinner),
            dailyRateCents: Value(totalRate),
            createdAt: Value(DateTime.now()),
          ),
        );
  }

  void _editMessRates() {
    final settings = ref.read(studentSettingsProvider);
    final bCtrl = TextEditingController(
      text: CurrencyFormatter.centsToInputString(settings.messBreakfastCents),
    );
    final lCtrl = TextEditingController(
      text: CurrencyFormatter.centsToInputString(settings.messLunchCents),
    );
    final dCtrl = TextEditingController(
      text: CurrencyFormatter.centsToInputString(settings.messDinnerCents),
    );

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Per-Meal Mess Rates (Rs.)'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: bCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Breakfast Rate (Rs.)'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: lCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Lunch Rate (Rs.)'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: dCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Dinner Rate (Rs.)'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(minimumSize: const Size(88, 42)),
            onPressed: () async {
              await ref.read(studentSettingsProvider.notifier).setMessRates(
                    breakfastCents: CurrencyFormatter.parseToCents(bCtrl.text),
                    lunchCents: CurrencyFormatter.parseToCents(lCtrl.text),
                    dinnerCents: CurrencyFormatter.parseToCents(dCtrl.text),
                  );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _logMessBillExpense(int amountCents, int mealsCount) async {
    if (amountCents <= 0) return;
    await QuickLedgerHelper.addQuickExpense(
      ref,
      amountCents: amountCents,
      categoryName: 'Hostel/Rent',
      note: 'Monthly Hostel Mess Bill ($mealsCount meals)',
      paymentMethod: 'Cash',
    );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${CurrencyFormatter.formatCents(amountCents)} Mess Bill added to Expenses!',
          ),
          backgroundColor: AppColors.positive(context),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final logsAsync = ref.watch(watchMessMealLogsProvider);
    final summary = ref.watch(currentMonthMessSummaryProvider);
    final rates = ref.watch(studentSettingsProvider);
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);

    final logs = logsAsync.maybeWhen(
      data: (l) => l,
      orElse: () => <MessMealLogTableData>[],
    );

    final selectedId = _dateId(_selectedDate);
    final selectedLog = logs.where((m) => m.id == selectedId).toList();
    final hasBreakfast = selectedLog.isNotEmpty ? selectedLog.first.breakfast : false;
    final hasLunch = selectedLog.isNotEmpty ? selectedLog.first.lunch : false;
    final hasDinner = selectedLog.isNotEmpty ? selectedLog.first.dinner : false;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hostel Mess & Tiffin'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: AppHeaderIconButton(
              icon: Icons.tune_rounded,
              tooltip: 'Edit Per-Meal Rates',
              onTap: _editMessRates,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
        children: [
          AppSurfaceCard(
            padding: const EdgeInsets.all(18),
            color: primary.withValues(alpha: AppColors.isDark(context) ? 0.14 : 0.08),
            borderColor: primary.withValues(alpha: 0.25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    AppIconBadge(
                      icon: Icons.restaurant_rounded,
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
                            'THIS MONTH ESTIMATED MESS BILL',
                            style: AppTypography.microLabel(primary),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            CurrencyFormatter.formatCents(summary.estimatedBillCents),
                            style: AppTypography.cardValue(
                              AppColors.textPrimary(context),
                              size: 24,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${summary.totalMealsCount} meals eaten · ${summary.loggedDaysCount} days',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: AppColors.textSecondary(context),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: summary.estimatedBillCents > 0
                          ? () => _logMessBillExpense(
                                summary.estimatedBillCents,
                                summary.totalMealsCount,
                              )
                          : null,
                      icon: const Icon(Icons.payments_outlined, size: 16),
                      label: const Text('Pay & Log Expense'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppGroupLabel('Log Meals · ${DateFormatters.formatDate(_selectedDate)}'),
              TextButton.icon(
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate,
                    firstDate: DateTime(2024),
                    lastDate: DateTime(2030),
                  );
                  if (picked != null) setState(() => _selectedDate = picked);
                },
                icon: const Icon(Icons.calendar_today_rounded, size: 15),
                label: const Text('Pick Date'),
              ),
            ],
          ),
          AppSurfaceCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile(
                  secondary: AppIconBadge(
                    icon: Icons.free_breakfast_outlined,
                    color: AppColors.warning(context),
                  ),
                  title: const Text('Breakfast (Nashta)'),
                  subtitle: Text(
                    'Rate: ${CurrencyFormatter.formatCents(rates.messBreakfastCents)}',
                  ),
                  value: hasBreakfast,
                  activeColor: positive,
                  onChanged: (v) => _saveMealForDate(
                    date: _selectedDate,
                    breakfast: v,
                    lunch: hasLunch,
                    dinner: hasDinner,
                  ),
                ),
                const Divider(indent: 68, endIndent: 16),
                SwitchListTile(
                  secondary: AppIconBadge(
                    icon: Icons.lunch_dining_outlined,
                    color: primary,
                  ),
                  title: const Text('Lunch (Dopahar)'),
                  subtitle: Text(
                    'Rate: ${CurrencyFormatter.formatCents(rates.messLunchCents)}',
                  ),
                  value: hasLunch,
                  activeColor: positive,
                  onChanged: (v) => _saveMealForDate(
                    date: _selectedDate,
                    breakfast: hasBreakfast,
                    lunch: v,
                    dinner: hasDinner,
                  ),
                ),
                const Divider(indent: 68, endIndent: 16),
                SwitchListTile(
                  secondary: AppIconBadge(
                    icon: Icons.dinner_dining_outlined,
                    color: positive,
                  ),
                  title: const Text('Dinner (Raat)'),
                  subtitle: Text(
                    'Rate: ${CurrencyFormatter.formatCents(rates.messDinnerCents)}',
                  ),
                  value: hasDinner,
                  activeColor: positive,
                  onChanged: (v) => _saveMealForDate(
                    date: _selectedDate,
                    breakfast: hasBreakfast,
                    lunch: hasLunch,
                    dinner: v,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const AppGroupLabel('Recent Daily Mess Logs'),
          if (logs.isEmpty)
            const AppSurfaceCard(
              child: AppEmptyState(
                icon: Icons.no_meals_rounded,
                title: 'No Meals Marked Yet',
                subtitle: 'Toggle Breakfast, Lunch, ya Dinner upar se taake roz ka accurate mess hisaab bane.',
              ),
            )
          else
            ...logs.take(15).map((log) {
              final tags = <String>[];
              if (log.breakfast) tags.add('B');
              if (log.lunch) tags.add('L');
              if (log.dinner) tags.add('D');
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AppSurfaceCard(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  onTap: () => setState(() => _selectedDate = log.mealDate),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              DateFormatters.formatDate(log.mealDate),
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              tags.isEmpty ? 'Mess Off (Skipped)' : 'Meals: ${tags.join(' · ')}',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        CurrencyFormatter.formatCents(log.dailyRateCents),
                        style: AppTypography.cardValue(
                          log.dailyRateCents > 0 ? positive : AppColors.textMuted(context),
                          size: 15,
                        ),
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

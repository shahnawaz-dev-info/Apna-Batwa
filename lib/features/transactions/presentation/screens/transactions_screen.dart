import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/localization/app_language.dart';
import '../../../../core/localization/app_translations.dart';
import '../../../../core/providers/navigation_providers.dart';
import '../../../../core/services/csv_export_service.dart';
import '../../../../core/services/pdf_export_service.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../core/widgets/fintech_bouncing_widget.dart';
import '../../../dashboard/presentation/providers/dashboard_providers.dart';
import '../../../expenses/domain/entities/expense_entry.dart';
import '../../../expenses/presentation/providers/expense_providers.dart';
import '../../../expenses/presentation/widgets/add_expense_modal.dart';
import '../../../income/domain/entities/income_entry.dart';
import '../../../income/presentation/providers/income_providers.dart';
import '../../../income/presentation/widgets/add_income_modal.dart';
import '../providers/transaction_filter_providers.dart';
import '../widgets/bank_receipt_modal.dart';
import '../widgets/transaction_filter_modal.dart';

class TransactionsScreen extends ConsumerStatefulWidget {
  const TransactionsScreen({super.key});

  @override
  ConsumerState<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends ConsumerState<TransactionsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 3,
      vsync: this,
      initialIndex: ref.read(transactionsSubTabProvider),
    );
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        ref.read(transactionsSubTabProvider.notifier).state = _tabController.index;
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<int>(transactionsSubTabProvider, (prev, next) {
      if (_tabController.index != next) {
        _tabController.animateTo(next);
        setState(() {});
      }
    });

    final isDark = AppColors.isDark(context);
    final primary = AppColors.primary(context);
    final tr = ref.watch(translationsProvider);
    final filterState = ref.watch(transactionFilterProvider);
    final filterNotifier = ref.read(transactionFilterProvider.notifier);
    final filteredTransactions = ref.watch(filteredTransactionsProvider);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Clean Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      tr('transactions_title'),
                      style: AppTypography.screenTitle(AppColors.textPrimary(context)),
                    ),
                  ),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      AppHeaderIconButton(
                        icon: Icons.tune_rounded,
                        tooltip: 'Filter',
                        iconColor: filterState.hasActiveFilters
                            ? primary
                            : AppColors.textPrimary(context),
                        onTap: () => TransactionFilterModal.show(context),
                      ),
                      if (filterState.hasActiveFilters)
                        Positioned(
                          right: 1,
                          top: 1,
                          child: Container(
                            width: 9,
                            height: 9,
                            decoration: BoxDecoration(
                              color: primary,
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.bg(context), width: 1.5),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 8),
                  PopupMenuButton<String>(
                    tooltip: tr('transactions_export_tooltip'),
                    color: AppColors.card(context),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadii.lg),
                      side: BorderSide(color: AppColors.border(context)),
                    ),
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: AppColors.card(context),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.07)
                              : AppColors.borderLight,
                        ),
                      ),
                      child: Icon(
                        Icons.ios_share_rounded,
                        size: 18,
                        color: AppColors.textPrimary(context),
                      ),
                    ),
                    onSelected: (value) async {
                      final list = filteredTransactions;
                      if (value == 'pdf') {
                        await PdfExportService.instance.exportTransactionsPdf(
                          transactions: list,
                          title: 'Filtered List',
                        );
                      } else if (value == 'csv') {
                        await CsvExportService.instance.exportTransactionsCsv(
                          transactions: list,
                        );
                      }
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: 'pdf',
                        child: Row(
                          children: [
                            Icon(Icons.picture_as_pdf_outlined, color: AppColors.negative(context), size: 20),
                            const SizedBox(width: 10),
                            Text(tr('transactions_export_pdf')),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        value: 'csv',
                        child: Row(
                          children: [
                            Icon(Icons.table_chart_outlined, color: AppColors.positive(context), size: 20),
                            const SizedBox(width: 10),
                            Text(tr('transactions_export_csv')),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Segmented Pill Switcher
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.elevated(context),
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                  border: Border.all(
                    color: isDark ? Colors.white.withValues(alpha: 0.05) : AppColors.borderLight,
                  ),
                ),
                child: Row(
                  children: [
                    _SegmentPill(
                      label: tr('transactions_tab_all'),
                      selected: _tabController.index == 0,
                      onTap: () => _tabController.animateTo(0),
                    ),
                    _SegmentPill(
                      label: tr('transactions_tab_income'),
                      selected: _tabController.index == 1,
                      onTap: () => _tabController.animateTo(1),
                    ),
                    _SegmentPill(
                      label: tr('transactions_tab_expenses'),
                      selected: _tabController.index == 2,
                      onTap: () => _tabController.animateTo(2),
                    ),
                  ],
                ),
              ),
            ),

            // Search Field
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
              child: TextField(
                onChanged: (val) => filterNotifier.setSearchQuery(val),
                style: TextStyle(fontSize: 14, color: AppColors.textPrimary(context)),
                decoration: InputDecoration(
                  hintText: tr('transactions_search_hint'),
                  prefixIcon: Icon(Icons.search_rounded, size: 20, color: AppColors.textMuted(context)),
                  suffixIcon: filterState.searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close_rounded, size: 18),
                          onPressed: () => filterNotifier.setSearchQuery(''),
                        )
                      : null,
                  filled: true,
                  fillColor: AppColors.card(context),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                    borderSide: BorderSide(color: AppColors.border(context)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                    borderSide: BorderSide(color: AppColors.border(context)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                    borderSide: BorderSide(color: primary, width: 1.5),
                  ),
                ),
              ),
            ),

            // Applied Filter Chips
            if (filterState.hasActiveFilters)
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    ActionChip(
                      label: Text(
                        tr('transactions_clear_all'),
                        style: TextStyle(
                          color: AppColors.negative(context),
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                      onPressed: () => filterNotifier.clearAll(),
                      avatar: Icon(Icons.close_rounded, size: 14, color: AppColors.negative(context)),
                      backgroundColor: AppColors.negative(context).withValues(alpha: 0.12),
                      side: BorderSide.none,
                    ),
                    const SizedBox(width: 6),
                    if (filterState.typeFilter != 'all')
                      Chip(
                        label: Text('Type: ${filterState.typeFilter.toUpperCase()}'),
                        onDeleted: () => filterNotifier.setTypeFilter('all'),
                      ),
                    for (final cat in filterState.selectedCategories) ...[
                      const SizedBox(width: 6),
                      Chip(
                        label: Text(
                          '${tr('transactions_filter_category')}: ${AppTranslations.translateCategory(cat, ref.watch(appLanguageProvider))}',
                        ),
                        onDeleted: () => filterNotifier.toggleCategory(cat),
                      ),
                    ],
                    if (filterState.dateRange != null) ...[
                      const SizedBox(width: 6),
                      Chip(
                        label: Text(
                          '${DateFormatters.formatShortDate(filterState.dateRange!.start)} – ${DateFormatters.formatShortDate(filterState.dateRange!.end)}',
                        ),
                        onDeleted: () => filterNotifier.setDateRange(null),
                      ),
                    ],
                    if (filterState.minAmountCents != null || filterState.maxAmountCents != null) ...[
                      const SizedBox(width: 6),
                      Chip(
                        label: Text(
                          '${filterState.minAmountCents != null ? CurrencyFormatter.formatCents(filterState.minAmountCents!) : '0'} – ${filterState.maxAmountCents != null ? CurrencyFormatter.formatCents(filterState.maxAmountCents!) : '∞'}',
                        ),
                        onDeleted: () => filterNotifier.setAmountRange(null, null),
                      ),
                    ],
                  ],
                ),
              ),

            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _AllTransactionsTab(isDark: isDark),
                  _IncomeTransactionsTab(isDark: isDark),
                  _ExpenseTransactionsTab(isDark: isDark),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 78),
        child: FloatingActionButton.extended(
          onPressed: () {
            if (_tabController.index == 1) {
              AddIncomeModal.show(context);
            } else if (_tabController.index == 2) {
              AddExpenseModal.show(context);
            } else {
              _showAddChoiceDialog(context, tr);
            }
          },
          icon: const Icon(Icons.add_rounded, size: 20),
          label: Text(
            tr('transactions_add_entry'),
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }

  void _showAddChoiceDialog(BuildContext context, String Function(String) tr) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppModalHeader(
                title: tr('transactions_choose_type'),
                icon: Icons.add_circle_outline_rounded,
                iconColor: AppColors.primary(ctx),
              ),
              const SizedBox(height: 16),
              AppSurfaceCard(
                padding: EdgeInsets.zero,
                elevated: true,
                child: Column(
                  children: [
                    ListTile(
                      leading: AppIconBadge(
                        icon: Icons.south_west_rounded,
                        color: AppColors.positive(ctx),
                        size: 40,
                        iconSize: 19,
                        circle: true,
                      ),
                      title: Text(tr('transactions_add_income_title')),
                      subtitle: Text(tr('transactions_add_income_sub')),
                      trailing: Icon(Icons.chevron_right_rounded, color: AppColors.textMuted(ctx)),
                      onTap: () {
                        Navigator.pop(ctx);
                        AddIncomeModal.show(context);
                      },
                    ),
                    const Divider(indent: 68, endIndent: 16),
                    ListTile(
                      leading: AppIconBadge(
                        icon: Icons.north_east_rounded,
                        color: AppColors.negative(ctx),
                        size: 40,
                        iconSize: 19,
                        circle: true,
                      ),
                      title: Text(tr('transactions_add_expense_title')),
                      subtitle: Text(tr('transactions_add_expense_sub')),
                      trailing: Icon(Icons.chevron_right_rounded, color: AppColors.textMuted(ctx)),
                      onTap: () {
                        Navigator.pop(ctx);
                        AddExpenseModal.show(context);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SegmentPill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SegmentPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    return Expanded(
      child: FintechBounce(
        onTap: onTap,
        scaleFactor: 0.96,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: selected
                ? (isDark ? AppColors.cardDark : Colors.white)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadii.pill),
            boxShadow: selected && !isDark ? AppColors.softShadow(context) : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected
                  ? AppColors.textPrimary(context)
                  : AppColors.textSecondary(context),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}

class _AllTransactionsTab extends ConsumerWidget {
  final bool isDark;
  const _AllTransactionsTab({required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recentTransactions = ref.watch(filteredTransactionsProvider);
    final tr = ref.watch(translationsProvider);

    if (recentTransactions.isEmpty) {
      return AppEmptyState(
        icon: Icons.receipt_long_outlined,
        title: tr('transactions_empty_all_title'),
        subtitle: tr('transactions_empty_all_sub'),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 160),
      itemCount: recentTransactions.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final item = recentTransactions[index];
        final color = item.isIncome ? AppColors.positive(context) : AppColors.negative(context);
        return AppSurfaceCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          showShadow: !isDark,
          onTap: () => BankReceiptModal.show(context, item),
          onLongPress: () {
            if (item.isIncome) {
              AddIncomeModal.show(context, existingEntry: item.rawEntity as IncomeEntryEntity);
            } else {
              AddExpenseModal.show(context, existingEntry: item.rawEntity as ExpenseEntryEntity);
            }
          },
          child: Row(
            children: [
              AppIconBadge(
                icon: item.isIncome ? Icons.south_west_rounded : Icons.north_east_rounded,
                color: color,
                size: 42,
                iconSize: 19,
                circle: true,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14.5,
                        color: AppColors.textPrimary(context),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${DateFormatters.formatDateTime(item.date)}${item.subtitle != null && item.subtitle!.isNotEmpty ? " · ${item.subtitle}" : ""}',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary(context),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${item.isIncome ? "+" : "−"}${CurrencyFormatter.formatCents(item.amountCents)}',
                    style: AppTypography.money(color, size: 14),
                  ),
                  const SizedBox(height: 2),
                  GestureDetector(
                    onTap: () async {
                      final confirmed = await _confirmDeleteDialog(context, tr);
                      if (confirmed == true) {
                        if (item.isIncome) {
                          await ref.read(incomeRepositoryProvider).deleteIncome(item.id);
                        } else {
                          await ref.read(expenseRepositoryProvider).deleteExpense(item.id);
                        }
                      }
                    },
                    child: Icon(
                      Icons.delete_outline_rounded,
                      size: 16,
                      color: AppColors.textMuted(context),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _IncomeTransactionsTab extends ConsumerWidget {
  final bool isDark;
  const _IncomeTransactionsTab({required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final incomeAsync = ref.watch(watchAllIncomeProvider);
    final tr = ref.watch(translationsProvider);
    final lang = ref.watch(appLanguageProvider);
    final positive = AppColors.positive(context);

    return incomeAsync.when(
      data: (incomes) {
        if (incomes.isEmpty) {
          return AppEmptyState(
            icon: Icons.south_west_rounded,
            accentColor: positive,
            title: tr('transactions_empty_income_title'),
            subtitle: tr('transactions_empty_income_sub'),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 160),
          itemCount: incomes.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final item = incomes[index];
            final title = AppTranslations.translateCategory(item.source, lang);
            return AppSurfaceCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              showShadow: !isDark,
              onTap: () => BankReceiptModal.show(
                context,
                CombinedTransactionItem(
                  id: item.id,
                  amountCents: item.amountCents,
                  title: title,
                  subtitle: item.note,
                  date: item.date,
                  createdAt: item.createdAt,
                  isIncome: true,
                  rawEntity: item,
                ),
              ),
              onLongPress: () => AddIncomeModal.show(context, existingEntry: item),
              child: Row(
                children: [
                  AppIconBadge(
                    icon: Icons.south_west_rounded,
                    color: positive,
                    size: 42,
                    iconSize: 19,
                    circle: true,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14.5,
                            color: AppColors.textPrimary(context),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${DateFormatters.formatDateTime(item.date)}${item.note != null && item.note!.isNotEmpty ? " · ${item.note}" : ""}',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary(context),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '+${CurrencyFormatter.formatCents(item.amountCents)}',
                        style: AppTypography.money(positive, size: 14),
                      ),
                      const SizedBox(height: 2),
                      GestureDetector(
                        onTap: () async {
                          final confirmed = await _confirmDeleteDialog(context, tr);
                          if (confirmed == true) {
                            await ref.read(incomeRepositoryProvider).deleteIncome(item.id);
                          }
                        },
                        child: Icon(
                          Icons.delete_outline_rounded,
                          size: 16,
                          color: AppColors.textMuted(context),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text('Error loading income: $err')),
    );
  }
}

class _ExpenseTransactionsTab extends ConsumerWidget {
  final bool isDark;
  const _ExpenseTransactionsTab({required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expenseAsync = ref.watch(watchAllExpensesProvider);
    final tr = ref.watch(translationsProvider);
    final lang = ref.watch(appLanguageProvider);
    final negative = AppColors.negative(context);

    return expenseAsync.when(
      data: (expenses) {
        if (expenses.isEmpty) {
          return AppEmptyState(
            icon: Icons.north_east_rounded,
            accentColor: negative,
            title: tr('transactions_empty_expense_title'),
            subtitle: tr('transactions_empty_expense_sub'),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 160),
          itemCount: expenses.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final item = expenses[index];
            final title = AppTranslations.translateCategory(item.categoryName, lang);
            final method = item.paymentMethod != null
                ? ' · ${AppTranslations.translatePaymentMethod(item.paymentMethod, lang)}'
                : '';
            return AppSurfaceCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              showShadow: !isDark,
              onTap: () => BankReceiptModal.show(
                context,
                CombinedTransactionItem(
                  id: item.id,
                  amountCents: item.amountCents,
                  title: title,
                  subtitle: item.note,
                  date: item.date,
                  createdAt: item.createdAt,
                  isIncome: false,
                  rawEntity: item,
                ),
              ),
              onLongPress: () => AddExpenseModal.show(context, existingEntry: item),
              child: Row(
                children: [
                  AppIconBadge(
                    icon: Icons.north_east_rounded,
                    color: negative,
                    size: 42,
                    iconSize: 19,
                    circle: true,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14.5,
                            color: AppColors.textPrimary(context),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${DateFormatters.formatDateTime(item.date)}$method${item.note != null && item.note!.isNotEmpty ? " · ${item.note}" : ""}',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary(context),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '−${CurrencyFormatter.formatCents(item.amountCents)}',
                        style: AppTypography.money(negative, size: 14),
                      ),
                      const SizedBox(height: 2),
                      GestureDetector(
                        onTap: () async {
                          final confirmed = await _confirmDeleteDialog(context, tr);
                          if (confirmed == true) {
                            await ref.read(expenseRepositoryProvider).deleteExpense(item.id);
                          }
                        },
                        child: Icon(
                          Icons.delete_outline_rounded,
                          size: 16,
                          color: AppColors.textMuted(context),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text('Error loading expenses: $err')),
    );
  }
}

Future<bool?> _confirmDeleteDialog(BuildContext context, String Function(String) tr) {
  return showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(tr('transactions_delete_title')),
      content: Text(tr('transactions_delete_msg')),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(tr('common_cancel')),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.negative(ctx),
            minimumSize: const Size(88, 42),
          ),
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(tr('common_delete')),
        ),
      ],
    ),
  );
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/localization/app_language.dart';
import '../../../../core/localization/app_translations.dart';
import '../../../../core/providers/dashboard_settings_provider.dart';
import '../../../../core/providers/navigation_providers.dart';
import '../../../../core/providers/student_settings_provider.dart';
import '../../../../core/providers/theme_providers.dart';
import '../../../../core/services/quick_ledger_helper.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../core/widgets/fintech_bouncing_widget.dart';
import '../../../../data/local/app_database.dart';
import '../../../budgets/presentation/providers/budget_providers.dart';
import '../../../budgets/presentation/screens/budget_management_screen.dart';
import '../../../campus/presentation/providers/student_providers.dart';
import '../../../campus/presentation/screens/academic_tasks_screen.dart';
import '../../../campus/presentation/screens/campus_hub_screen.dart';
import '../../../expenses/domain/entities/expense_entry.dart';
import '../../../expenses/presentation/providers/expense_providers.dart';
import '../../../expenses/presentation/widgets/add_expense_modal.dart';
import '../../../hostel/presentation/screens/mess_tracker_screen.dart';
import '../../../income/domain/entities/income_entry.dart';
import '../../../income/presentation/providers/income_providers.dart';
import '../../../income/presentation/widgets/add_income_modal.dart';
import '../../../khata/presentation/providers/khata_providers.dart';
import '../../../more/presentation/screens/settings/dashboard_settings_screen.dart';
import '../../../onboarding/presentation/widgets/whats_new_modal.dart';
import '../../../recurring/presentation/providers/recurring_providers.dart';
import '../../../recurring/presentation/screens/recurring_management_screen.dart';
import '../../../reports/presentation/screens/reports_screen.dart';
import '../../../savings/presentation/providers/savings_providers.dart';
import '../../../savings/presentation/screens/savings_goals_screen.dart';
import '../../../student_finance/presentation/screens/student_fees_screen.dart';
import '../../../student_finance/presentation/widgets/sms_parser_modal.dart';
import '../../../transactions/presentation/widgets/bank_receipt_modal.dart';
import '../providers/dashboard_providers.dart';
import 'virtual_card_screen.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(recurringAutoGeneratorProvider).checkAndGenerateDueTransactions();
      _checkWhatsNew();
    });
  }

  Future<void> _checkWhatsNew() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final hasSeenOnboarding = prefs.getBool('has_seen_onboarding') ?? false;
      if (!hasSeenOnboarding) return;

      final packageInfo = await PackageInfo.fromPlatform();
      final currentVersion = packageInfo.version.trim().isNotEmpty
          ? packageInfo.version.trim()
          : '1.2.0';
      final lastSeenVersion = prefs.getString('last_seen_version');

      if (lastSeenVersion == null || lastSeenVersion != currentVersion) {
        if (mounted) {
          await WhatsNewModal.show(
            context,
            version: currentVersion,
            onDismiss: () async {
              await prefs.setString('last_seen_version', currentVersion);
            },
          );
        }
      }
    } catch (_) {}
  }

  void _showLanguageDialog(
    BuildContext context,
    WidgetRef ref,
    AppLanguage currentLang,
    String Function(String) tr,
  ) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        final primary = AppColors.primary(ctx);
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppModalHeader(
                title: tr('more_app_language'),
                icon: Icons.translate_rounded,
                iconColor: primary,
              ),
              const SizedBox(height: 16),
              AppSurfaceCard(
                padding: EdgeInsets.zero,
                elevated: true,
                child: Column(
                  children: [
                    ListTile(
                      leading: AppIconBadge(
                        icon: Icons.language_rounded,
                        color: primary,
                        size: 36,
                        iconSize: 18,
                      ),
                      title: Text(tr('more_lang_english')),
                      trailing: currentLang == AppLanguage.english
                          ? Icon(Icons.check_circle_rounded, color: primary, size: 22)
                          : null,
                      onTap: () {
                        ref.read(appLanguageProvider.notifier).setLanguage(AppLanguage.english);
                        Navigator.pop(ctx);
                      },
                    ),
                    const Divider(indent: 64, endIndent: 16),
                    ListTile(
                      leading: AppIconBadge(
                        icon: Icons.text_fields_rounded,
                        color: AppColors.positive(ctx),
                        size: 36,
                        iconSize: 18,
                      ),
                      title: Text(tr('more_lang_roman_urdu')),
                      trailing: currentLang == AppLanguage.romanUrdu
                          ? Icon(Icons.check_circle_rounded, color: primary, size: 22)
                          : null,
                      onTap: () {
                        ref.read(appLanguageProvider.notifier).setLanguage(AppLanguage.romanUrdu);
                        Navigator.pop(ctx);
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

  void _showAllowanceOverrideDialog(BuildContext context, int currentCents) {
    final ctrl = TextEditingController(
      text: currentCents > 0 ? CurrencyFormatter.centsToInputString(currentCents) : '',
    );
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Monthly Pocket Budget Limit'),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Fixed Monthly Budget (Rs.)',
            hintText: 'Leave 0 to auto-use monthly Income',
            prefixText: 'Rs. ',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(minimumSize: const Size(88, 42)),
            onPressed: () async {
              final cents = CurrencyFormatter.parseToCents(ctrl.text);
              await ref
                  .read(studentSettingsProvider.notifier)
                  .setMonthlyAllowanceOverride(cents);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final tr = ref.watch(translationsProvider);
    final lang = ref.watch(appLanguageProvider);
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);
    final negative = AppColors.negative(context);
    final warning = AppColors.warning(context);

    final dashSettings = ref.watch(dashboardSettingsProvider);
    final currentBalanceCents = ref.watch(currentBalanceCentsProvider);
    final totalIncomeCents = ref.watch(totalIncomeCentsProvider);
    final totalExpensesCents = ref.watch(totalExpensesCentsProvider);
    final totalYouOweCents = ref.watch(totalYouOweCentsProvider);
    final totalOthersOweYouCents = ref.watch(totalOthersOweYouCentsProvider);
    final totalActiveSavingsCents = ref.watch(totalActiveSavingsCentsProvider);
    final recentTransactions = ref.watch(recentTransactionsProvider);
    final momTrend = ref.watch(momExpenseTrendProvider);
    final isHidden = ref.watch(isBalanceHiddenProvider);
    final safeToSpend = ref.watch(dailySafeToSpendProvider);
    final messSummary = ref.watch(currentMonthMessSummaryProvider);
    final unpaidFeesCents = ref.watch(totalUnpaidFeesCentsProvider);
    final upcomingTasks = ref.watch(watchAcademicTasksProvider).maybeWhen(
          data: (l) => l.where((t) => !t.isCompleted).toList(),
          orElse: () => <AcademicTaskTableData>[],
        );
    final studentSettings = ref.watch(studentSettingsProvider);

    final isCurrentRoute = ModalRoute.of(context)?.isCurrent ?? false;
    final isHomeTab = ref.watch(selectedMainTabProvider) == 0;
    final shouldInterceptExit = isCurrentRoute && isHomeTab;

    return PopScope(
      canPop: !shouldInterceptExit,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        if (!shouldInterceptExit) return;
        final shouldExit = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(tr('dashboard_exit_title')),
            content: Text(tr('dashboard_exit_message')),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(tr('common_cancel')),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: negative,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(88, 42),
                ),
                child: Text(tr('dashboard_exit_button')),
              ),
            ],
          ),
        );
        if (shouldExit == true) {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: RefreshIndicator(
            color: primary,
            onRefresh: () async {
              ref.invalidate(watchAllIncomeProvider);
              ref.invalidate(watchAllExpensesProvider);
              ref.invalidate(watchAllBorrowedRecordsProvider);
              ref.invalidate(watchAllLentRecordsProvider);
              ref.invalidate(watchBudgetsForSelectedMonthProvider);
              ref.invalidate(watchAllRecurringProvider);
              ref.invalidate(watchAllSavingsGoalsProvider);
              ref.invalidate(watchAllSavingsContributionsProvider);
              await Future.delayed(const Duration(milliseconds: 280));
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Minimal Top Header
                  Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.1)
                                : AppColors.borderLight,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(11),
                          child: Image.asset(
                            'assets/icon/app_icon.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tr(getTimeBasedGreetingKey(DateTime.now())),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textSecondary(context),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              tr('app_name'),
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.4,
                                color: AppColors.textPrimary(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      AppHeaderIconButton(
                        icon: Icons.pie_chart_outline_rounded,
                        tooltip: tr('tab_reports'),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const ReportsScreen()),
                        ),
                      ),
                      const SizedBox(width: 8),
                      AppHeaderIconButton(
                        icon: Icons.tune_rounded,
                        tooltip: tr('settings_dashboard_title'),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const DashboardSettingsScreen()),
                        ),
                      ),
                      const SizedBox(width: 8),
                      AppHeaderIconButton(
                        icon: Icons.translate_rounded,
                        tooltip: tr('more_app_language'),
                        onTap: () => _showLanguageDialog(context, ref, lang, tr),
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // 2. Hero Net Balance Block
                  Center(
                    child: Column(
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              tr('dashboard_total_balance').toUpperCase(),
                              style: AppTypography.microLabel(AppColors.textSecondary(context))
                                  .copyWith(letterSpacing: 1.0),
                            ),
                            const SizedBox(width: 6),
                            FintechBounce(
                              onTap: () => ref.read(isBalanceHiddenProvider.notifier).toggle(),
                              scaleFactor: 0.9,
                              child: Icon(
                                isHidden
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                size: 15,
                                color: AppColors.textSecondary(context),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 220),
                          child: Text(
                            isHidden
                                ? 'Rs. ••••••'
                                : CurrencyFormatter.formatCents(currentBalanceCents),
                            key: ValueKey('$isHidden-$currentBalanceCents'),
                            style: AppTypography.heroBalance(
                              !isHidden && currentBalanceCents < 0
                                  ? negative
                                  : AppColors.textPrimary(context),
                            ).copyWith(fontSize: 38),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        if (momTrend.hasPreviousMonthData && !isHidden) ...[
                          const SizedBox(height: 10),
                          AppStatusPill(
                            label:
                                '${momTrend.percentageChange.abs().toStringAsFixed(0)}% ${tr(momTrend.isExpenseIncreased ? 'dashboard_trend_higher' : 'dashboard_trend_lower')}',
                            color: momTrend.isExpenseIncreased ? negative : positive,
                            icon: momTrend.isExpenseIncreased
                                ? Icons.trending_up_rounded
                                : Icons.trending_down_rounded,
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // 3. Revolut Circular Quick Actions Row (including standalone My Card)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: AppQuickAction(
                          icon: Icons.add_rounded,
                          label: tr('dashboard_money_in'),
                          color: AppColors.solidPrimary(context),
                          filled: true,
                          onTap: () => AddIncomeModal.show(context),
                        ),
                      ),
                      Expanded(
                        child: AppQuickAction(
                          icon: Icons.remove_rounded,
                          label: tr('dashboard_expense'),
                          color: negative,
                          onTap: () => AddExpenseModal.show(context),
                        ),
                      ),
                      Expanded(
                        child: AppQuickAction(
                          icon: Icons.credit_card_rounded,
                          label: tr('card_quick_label'),
                          color: AppColors.textPrimary(context),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const VirtualCardScreen()),
                          ),
                        ),
                      ),
                      Expanded(
                        child: dashSettings.enableKhata
                            ? AppQuickAction(
                                icon: Icons.menu_book_rounded,
                                label: tr('tab_khata'),
                                color: AppColors.textPrimary(context),
                                onTap: () =>
                                    ref.read(selectedMainTabProvider.notifier).state = 2,
                              )
                            : AppQuickAction(
                                icon: Icons.pie_chart_rounded,
                                label: tr('tab_reports'),
                                color: AppColors.textPrimary(context),
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => const ReportsScreen()),
                                ),
                              ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  // 3b. Daily Safe-to-Spend Student Card
                  if (dashSettings.showSafeToSpend && dashSettings.enableStudentFinancePack) ...[
                    AppSurfaceCard(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      color: (safeToSpend.isOverDailyLimit ? negative : primary)
                          .withValues(alpha: isDark ? 0.14 : 0.08),
                      borderColor: (safeToSpend.isOverDailyLimit ? negative : primary)
                          .withValues(alpha: 0.24),
                      onTap: () => _showAllowanceOverrideDialog(
                        context,
                        studentSettings.monthlyAllowanceOverrideCents,
                      ),
                      child: Row(
                        children: [
                          AppIconBadge(
                            icon: Icons.today_rounded,
                            color: safeToSpend.isOverDailyLimit ? negative : positive,
                            size: 40,
                            iconSize: 20,
                            circle: true,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'AAJ KI SAFE-TO-SPEND LIMIT (${safeToSpend.remainingDaysInMonth}d LEFT)',
                                  style: AppTypography.microLabel(
                                    safeToSpend.isOverDailyLimit ? negative : primary,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  isHidden
                                      ? 'Rs. •••• / day'
                                      : '${CurrencyFormatter.formatCents(safeToSpend.todayRemainingCents)} left today (Daily cap: ${CurrencyFormatter.formatCents(safeToSpend.dailyLimitCents)})',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary(context),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.edit_outlined,
                            size: 16,
                            color: AppColors.textMuted(context),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],

                  // 3c. 1-Tap Student Quick Expense Chips + SMS Auto-Catch
                  if (dashSettings.showQuickChips && dashSettings.enableStudentFinancePack) ...[
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          ActionChip(
                            avatar: Icon(Icons.sms_outlined, size: 16, color: primary),
                            label: const Text('SMS Auto-Catch'),
                            onPressed: () => SmsParserModal.show(context),
                          ),
                          const SizedBox(width: 8),
                          ...[
                            ('Chai Rs.80', 8000, 'Snacks', Icons.local_cafe_outlined),
                            ('Notes Rs.150', 15000, 'Education', Icons.print_outlined),
                            ('Ride Rs.100', 10000, 'Transport', Icons.directions_bike_outlined),
                            ('Canteen Rs.200', 20000, 'Food', Icons.fastfood_outlined),
                          ].map(
                            (chip) => Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ActionChip(
                                avatar: Icon(chip.$4, size: 15, color: negative),
                                label: Text(chip.$1),
                                onPressed: () async {
                                  await QuickLedgerHelper.addQuickExpense(
                                    ref,
                                    amountCents: chip.$2,
                                    categoryName: chip.$3,
                                    note: 'Quick Tap: ${chip.$1}',
                                  );
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Logged ${chip.$1} (${chip.$3})'),
                                        backgroundColor: positive,
                                        duration: const Duration(seconds: 2),
                                      ),
                                    );
                                  }
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],

                  // 3d. Campus & Hostel Glance Strip
                  if (dashSettings.showCampusGlance && dashSettings.anyStudentPackEnabled) ...[
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          if (dashSettings.enableHostelPack)
                            Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: FintechBounce(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => const MessTrackerScreen()),
                                ),
                                child: AppStatusPill(
                                  icon: Icons.restaurant_rounded,
                                  label:
                                      'Mess: ${isHidden ? "••••" : CurrencyFormatter.formatCents(messSummary.estimatedBillCents)}',
                                  color: primary,
                                ),
                              ),
                            ),
                          if (dashSettings.enableCampusPack)
                            Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: FintechBounce(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => const AcademicTasksScreen()),
                                ),
                                child: AppStatusPill(
                                  icon: Icons.event_note_rounded,
                                  label: '${upcomingTasks.length} Upcoming Exams/Tasks',
                                  color: warning,
                                ),
                              ),
                            ),
                          if (dashSettings.enableStudentFinancePack)
                            Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: FintechBounce(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => const StudentFeesScreen()),
                                ),
                                child: AppStatusPill(
                                  icon: Icons.school_outlined,
                                  label:
                                      'Fees Due: ${isHidden ? "••••" : CurrencyFormatter.formatCents(unpaidFeesCents)}',
                                  color: unpaidFeesCents > 0 ? negative : positive,
                                ),
                              ),
                            ),
                          FintechBounce(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const CampusHubScreen()),
                            ),
                            child: AppStatusPill(
                              icon: Icons.apps_rounded,
                              label: 'All Campus Tools',
                              color: primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                  ],

                  // 4. Configurable Summary Cards
                  if (dashSettings.showIncomeExpenseCards) ...[
                    Row(
                      children: [
                        Expanded(
                          child: _buildMetricTile(
                            context,
                            title: tr('dashboard_money_in'),
                            amount: isHidden
                                ? 'Rs. ••••'
                                : CurrencyFormatter.formatCents(totalIncomeCents),
                            icon: Icons.south_west_rounded,
                            color: positive,
                            onTap: () {
                              ref.read(transactionsSubTabProvider.notifier).state = 1;
                              ref.read(selectedMainTabProvider.notifier).state = 1;
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildMetricTile(
                            context,
                            title: tr('dashboard_total_expenses'),
                            amount: isHidden
                                ? 'Rs. ••••'
                                : CurrencyFormatter.formatCents(totalExpensesCents),
                            icon: Icons.north_east_rounded,
                            color: negative,
                            onTap: () {
                              ref.read(transactionsSubTabProvider.notifier).state = 2;
                              ref.read(selectedMainTabProvider.notifier).state = 1;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],

                  if (dashSettings.enableKhata) ...[
                    Row(
                      children: [
                        Expanded(
                          child: _buildMetricTile(
                            context,
                            title: tr('dashboard_you_owe'),
                            amount: isHidden
                                ? 'Rs. ••••'
                                : CurrencyFormatter.formatCents(totalYouOweCents),
                            icon: Icons.handshake_outlined,
                            color: warning,
                            onTap: () {
                              ref.read(khataSubTabProvider.notifier).state = 0;
                              ref.read(selectedMainTabProvider.notifier).state = 2;
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildMetricTile(
                            context,
                            title: tr('dashboard_others_owe_you'),
                            amount: isHidden
                                ? 'Rs. ••••'
                                : CurrencyFormatter.formatCents(totalOthersOweYouCents),
                            icon: Icons.account_balance_wallet_outlined,
                            color: positive,
                            onTap: () {
                              ref.read(khataSubTabProvider.notifier).state = 1;
                              ref.read(selectedMainTabProvider.notifier).state = 2;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],

                  if (dashSettings.enableSavings) ...[
                    AppSurfaceCard(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      showShadow: !isDark,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const SavingsGoalsScreen()),
                      ),
                      child: Row(
                        children: [
                          AppIconBadge(
                            icon: Icons.savings_outlined,
                            color: primary,
                            size: 42,
                            iconSize: 20,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tr('dashboard_active_savings'),
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.textSecondary(context),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  isHidden
                                      ? 'Rs. ••••'
                                      : CurrencyFormatter.formatCents(totalActiveSavingsCents),
                                  style: AppTypography.cardValue(
                                    AppColors.textPrimary(context),
                                    size: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.chevron_right_rounded,
                            color: AppColors.textMuted(context),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],

                  // 5. Contextual Banners (Toggleable)
                  if (dashSettings.showBudgets) _buildBudgetMiniProgress(context, ref, lang, isDark),
                  if (dashSettings.showRecurring) _buildRecurringBanner(context, ref, lang, isDark),

                  // 6. Recent Transaction Section (Toggleable)
                  if (dashSettings.showRecentTransaction) ...[
                    const SizedBox(height: 10),
                    AppSectionHeader(
                      title: tr('dashboard_recent_transactions'),
                      actionLabel: tr('common_show_all'),
                      onActionTap: () => ref.read(selectedMainTabProvider.notifier).state = 1,
                    ),
                    if (recentTransactions.isEmpty)
                      AppSurfaceCard(
                        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
                        showShadow: !isDark,
                        child: AppEmptyState(
                          icon: Icons.receipt_long_outlined,
                          title: tr('dashboard_no_transactions'),
                          subtitle: tr('dashboard_no_transactions_sub'),
                        ),
                      )
                    else
                      AppSurfaceCard(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        showShadow: !isDark,
                        onTap: () => BankReceiptModal.show(context, recentTransactions.first),
                        onLongPress: () {
                          final item = recentTransactions.first;
                          if (item.isIncome) {
                            AddIncomeModal.show(
                              context,
                              existingEntry: item.rawEntity as IncomeEntryEntity,
                            );
                          } else {
                            AddExpenseModal.show(
                              context,
                              existingEntry: item.rawEntity as ExpenseEntryEntity,
                            );
                          }
                        },
                        child: _buildTransactionRow(context, recentTransactions.first, isHidden),
                      ),
                    const SizedBox(height: 18),
                  ],

                  // 7. Financial Tip Card (Toggleable)
                  if (dashSettings.showFinancialTips) _buildFinancialTipBanner(context, ref, lang, isDark),

                  const SizedBox(height: 18),
                  Center(
                    child: Text(
                      tr('app_powered_by'),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.3,
                        color: AppColors.textMuted(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMetricTile(
    BuildContext context, {
    required String title,
    required String amount,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    final isDark = AppColors.isDark(context);
    return AppSurfaceCard(
      padding: const EdgeInsets.all(15),
      showShadow: !isDark,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppIconBadge(icon: icon, color: color, size: 32, iconSize: 16, circle: true),
              const Spacer(),
              Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: AppColors.textMuted(context),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary(context),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 3),
          Text(
            amount,
            style: AppTypography.cardValue(AppColors.textPrimary(context), size: 16.5),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionRow(
    BuildContext context,
    CombinedTransactionItem item,
    bool isHidden,
  ) {
    final color = item.isIncome ? AppColors.positive(context) : AppColors.negative(context);
    return Row(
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
        const SizedBox(width: 10),
        Text(
          isHidden
              ? '••••'
              : '${item.isIncome ? "+" : "−"}${CurrencyFormatter.formatCents(item.amountCents)}',
          style: AppTypography.money(color, size: 14.5),
        ),
      ],
    );
  }

  Widget _buildBudgetMiniProgress(
    BuildContext context,
    WidgetRef ref,
    AppLanguage lang,
    bool isDark,
  ) {
    final budgetList = ref.watch(categoryBudgetProgressListProvider);
    if (budgetList.isEmpty) return const SizedBox.shrink();

    CategoryBudgetProgress? topBudget;
    for (final b in budgetList) {
      if (topBudget == null || b.percentage > topBudget.percentage) {
        topBudget = b;
      }
    }

    if (topBudget == null || topBudget.budget.monthlyLimitCents <= 0) {
      return const SizedBox.shrink();
    }

    final categoryName = AppTranslations.translateCategory(topBudget.budget.category, lang);
    final pct = topBudget.percentage;

    final Color progressColor;
    if (pct < 80) {
      progressColor = AppColors.positive(context);
    } else if (pct <= 100) {
      progressColor = AppColors.warning(context);
    } else {
      progressColor = AppColors.negative(context);
    }

    return AppSurfaceCard(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      showShadow: !isDark,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const BudgetManagementScreen()),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppIconBadge(
                icon: Icons.donut_large_rounded,
                color: progressColor,
                size: 32,
                iconSize: 16,
                circle: true,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '${AppTranslations.tr('dashboard_top_budget', lang)}: $categoryName',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary(context),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              AppStatusPill(
                label: '${pct.toStringAsFixed(0)}%',
                color: progressColor,
              ),
            ],
          ),
          const SizedBox(height: 12),
          AppProgressBar(progress: pct / 100, color: progressColor),
        ],
      ),
    );
  }

  Widget _buildRecurringBanner(
    BuildContext context,
    WidgetRef ref,
    AppLanguage lang,
    bool isDark,
  ) {
    final upcomingList = ref.watch(upcomingRecurringProvider);
    if (upcomingList.isEmpty) return const SizedBox.shrink();

    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final warning = AppColors.warning(context);

    return AppSurfaceCard(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      color: warning.withValues(alpha: isDark ? 0.10 : 0.08),
      borderColor: warning.withValues(alpha: isDark ? 0.25 : 0.22),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const RecurringManagementScreen()),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.schedule_rounded, size: 17, color: warning),
              const SizedBox(width: 8),
              Text(
                AppTranslations.tr('recurring_banner_title', lang),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: warning,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...upcomingList.take(2).map((item) {
            final itemDate = DateTime(
              item.nextDueDate.year,
              item.nextDueDate.month,
              item.nextDueDate.day,
            );
            final daysDiff = itemDate.difference(todayStart).inDays;

            final String dueText;
            if (daysDiff <= 0) {
              dueText = AppTranslations.tr('recurring_due_today', lang);
            } else if (daysDiff == 1) {
              dueText = AppTranslations.tr('recurring_due_tomorrow', lang);
            } else {
              dueText = lang == AppLanguage.romanUrdu
                  ? '$daysDiff din mein'
                  : 'in $daysDiff days';
            }

            return Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${item.name} · ${CurrencyFormatter.formatCents(item.amountCents)}',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary(context),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    dueText,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: warning,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildFinancialTipBanner(
    BuildContext context,
    WidgetRef ref,
    AppLanguage lang,
    bool isDark,
  ) {
    final tipIndex = ref.watch(financialTipIndexProvider);
    final tipKey = 'tip_${tipIndex + 1}';
    final primary = AppColors.primary(context);

    return AppSurfaceCard(
      padding: const EdgeInsets.all(15),
      showShadow: !isDark,
      onTap: () => ref.read(financialTipIndexProvider.notifier).state = (tipIndex + 1) % 6,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIconBadge(
            icon: Icons.lightbulb_outline_rounded,
            color: primary,
            size: 38,
            iconSize: 19,
            circle: true,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppTranslations.tr('dashboard_tip_title', lang),
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                    color: primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  AppTranslations.tr(tipKey, lang),
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: AppColors.textSecondary(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

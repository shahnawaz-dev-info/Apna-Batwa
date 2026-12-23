import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/localization/app_language.dart';
import '../../../../core/localization/app_translations.dart';
import '../../../../core/providers/dashboard_settings_provider.dart';
import '../../../../core/providers/navigation_providers.dart';
import '../../../../core/providers/theme_providers.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../core/widgets/fintech_bouncing_widget.dart';
import '../../../budgets/presentation/providers/budget_providers.dart';
import '../../../budgets/presentation/screens/budget_management_screen.dart';
import '../../../expenses/domain/entities/expense_entry.dart';
import '../../../expenses/presentation/providers/expense_providers.dart';
import '../../../expenses/presentation/widgets/add_expense_modal.dart';
import '../../../income/domain/entities/income_entry.dart';
import '../../../income/presentation/providers/income_providers.dart';
import '../../../income/presentation/widgets/add_income_modal.dart';
import '../../../khata/presentation/providers/khata_providers.dart';
import '../../../more/presentation/screens/settings/dashboard_settings_screen.dart';
import '../../../onboarding/presentation/widgets/whats_new_modal.dart';
import '../../../recurring/presentation/providers/recurring_providers.dart';
import '../../../recurring/presentation/screens/recurring_management_screen.dart';
import '../../../savings/presentation/providers/savings_providers.dart';
import '../../../savings/presentation/screens/savings_goals_screen.dart';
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
      isScrollControlled: true,
      builder: (ctx) {
        final primary = AppColors.primary(ctx);
        final positive = AppColors.positive(ctx);
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppModalHeader(
                  title: tr('more_app_language'),
                  subtitle: 'English & Roman Urdu',
                  icon: Icons.translate_rounded,
                  iconColor: primary,
                ),
                const SizedBox(height: 16),
                AppSurfaceCard(
                  padding: EdgeInsets.zero,
                  elevated: true,
                  child: Column(
                    children: List.generate(AppLanguage.values.length, (i) {
                      final langOption = AppLanguage.values[i];
                      final selected = currentLang == langOption;
                      return Column(
                        children: [
                          if (i > 0) const Divider(indent: 64, endIndent: 16),
                          ListTile(
                            leading: AppIconBadge(
                              icon: Icons.language_rounded,
                              color: langOption == AppLanguage.romanUrdu
                                  ? positive
                                  : primary,
                              size: 36,
                              iconSize: 18,
                            ),
                            title: Text(
                              langOption.nativeLabel,
                              style: TextStyle(
                                fontFamily: langOption.fontFamily,
                                fontFamilyFallback: langOption.fontFamilyFallback,
                                fontSize: 15,
                                height: 1.2,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Text(
                              langOption.subtitleLabel,
                              style: TextStyle(
                                fontFamily: langOption.fontFamily,
                                fontFamilyFallback: langOption.fontFamilyFallback,
                                fontSize: 11.5,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: selected
                                ? Icon(Icons.check_circle_rounded,
                                    color: primary, size: 22)
                                : null,
                            onTap: () {
                              ref
                                  .read(appLanguageProvider.notifier)
                                  .setLanguage(langOption);
                              Navigator.pop(ctx);
                            },
                          ),
                        ],
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
        );
      },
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

    final dashSettings = ref.watch(dashboardSettingsProvider);
    final activeBank = ref.watch(activeBankConfigProvider);
    final cardholderName = ref.watch(cardholderNameProvider);
    final currentBalanceCents = ref.watch(currentBalanceCentsProvider);
    final totalIncomeCents = ref.watch(totalIncomeCentsProvider);
    final totalExpensesCents = ref.watch(totalExpensesCentsProvider);
    final totalYouOweCents = ref.watch(totalYouOweCentsProvider);
    final totalOthersOweYouCents = ref.watch(totalOthersOweYouCentsProvider);
    final totalActiveSavingsCents = ref.watch(totalActiveSavingsCentsProvider);
    final recentTransactions = ref.watch(recentTransactionsProvider);
    final momTrend = ref.watch(momExpenseTrendProvider);
    final isHidden = ref.watch(isBalanceHiddenProvider);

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
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 92),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Minimal Top Header: Apna Batwa on top, greeting below
                  Row(
                    children: [
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.10)
                                : AppColors.borderLight,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(9),
                          child: Image.asset(
                            'assets/icon/app_icon.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              tr('app_name'),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.35,
                                height: 1.15,
                                color: AppColors.textPrimary(context),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              tr(getTimeBasedGreetingKey(DateTime.now())),
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w500,
                                height: 1.15,
                                color: AppColors.textSecondary(context),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      AppHeaderIconButton(
                        icon: Icons.tune_rounded,
                        tooltip: tr('settings_dashboard_title'),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const DashboardSettingsScreen()),
                        ),
                      ),
                      const SizedBox(width: 6),
                      AppHeaderIconButton(
                        icon: Icons.translate_rounded,
                        tooltip: tr('more_app_language'),
                        onTap: () => _showLanguageDialog(context, ref, lang, tr),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // 2. Interactive Sleek "My Card" Wallet Card
                  _buildWalletCard(
                    context,
                    ref,
                    activeBank: activeBank,
                    cardholderName: cardholderName,
                    currentBalanceCents: currentBalanceCents,
                    momTrend: momTrend,
                    isHidden: isHidden,
                    isDark: isDark,
                    tr: tr,
                  ),

                  const SizedBox(height: 10),

                  // 3. Strictly 2 Quick Action Buttons (Money In & Expense)
                  Row(
                    children: [
                      Expanded(
                        child: _buildDualActionButton(
                          context,
                          icon: Icons.add_rounded,
                          label: tr('dashboard_money_in'),
                          color: positive,
                          onTap: () => AddIncomeModal.show(context),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildDualActionButton(
                          context,
                          icon: Icons.remove_rounded,
                          label: tr('dashboard_expense'),
                          color: negative,
                          onTap: () => AddExpenseModal.show(context),
                        ),
                      ),
                    ],
                  ),

                  // 4. Compact Bento KPI Rows
                  if (dashSettings.showIncomeExpenseCards) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildCompactMetricTile(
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
                        const SizedBox(width: 8),
                        Expanded(
                          child: _buildCompactMetricTile(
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
                  ],

                  if (dashSettings.enableKhata || dashSettings.enableSavings) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        if (dashSettings.enableKhata) ...[
                          Expanded(
                            child: _buildMiniBentoTile(
                              context,
                              title: tr('dashboard_you_owe'),
                              amount: isHidden
                                  ? '••••'
                                  : CurrencyFormatter.formatCents(totalYouOweCents),
                              icon: Icons.handshake_outlined,
                              color: negative,
                              onTap: () {
                                ref.read(khataSubTabProvider.notifier).state = 0;
                                ref.read(selectedMainTabProvider.notifier).state = 2;
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _buildMiniBentoTile(
                              context,
                              title: tr('dashboard_others_owe_you'),
                              amount: isHidden
                                  ? '••••'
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
                        if (dashSettings.enableKhata && dashSettings.enableSavings)
                          const SizedBox(width: 8),
                        if (dashSettings.enableSavings)
                          Expanded(
                            child: _buildMiniBentoTile(
                              context,
                              title: tr('dashboard_active_savings'),
                              amount: isHidden
                                  ? '••••'
                                  : CurrencyFormatter.formatCents(totalActiveSavingsCents),
                              icon: Icons.savings_outlined,
                              color: primary,
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const SavingsGoalsScreen()),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],

                  // 5. Compact Budgets & Recurring Row
                  if (dashSettings.showBudgets || dashSettings.showRecurring)
                    _buildCompactContextRow(
                      context,
                      ref,
                      lang: lang,
                      isDark: isDark,
                      showBudgets: dashSettings.showBudgets,
                      showRecurring: dashSettings.showRecurring,
                    ),

                  // 6. Compact Recent Transaction Section
                  if (dashSettings.showRecentTransaction) ...[
                    const SizedBox(height: 10),
                    AppSectionHeader(
                      title: tr('dashboard_recent_transactions'),
                      actionLabel: tr('common_show_all'),
                      padding: const EdgeInsets.only(bottom: 6),
                      onActionTap: () => ref.read(selectedMainTabProvider.notifier).state = 1,
                    ),
                    if (recentTransactions.isEmpty)
                      AppSurfaceCard(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        showShadow: !isDark,
                        radius: AppRadii.lg,
                        onTap: () => AddExpenseModal.show(context),
                        child: Row(
                          children: [
                            AppIconBadge(
                              icon: Icons.receipt_long_outlined,
                              color: primary,
                              size: 32,
                              iconSize: 16,
                              circle: true,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                '${tr('dashboard_no_transactions')} · ${tr('dashboard_no_transactions_sub')}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary(context),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      AppSurfaceCard(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                        showShadow: !isDark,
                        radius: AppRadii.lg,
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
                  ],

                  // 7. Compact Single-Line Financial Tip Strip
                  if (dashSettings.showFinancialTips) ...[
                    const SizedBox(height: 8),
                    _buildFinancialTipBanner(context, ref, lang, isDark),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWalletCard(
    BuildContext context,
    WidgetRef ref, {
    required BankThemeConfig activeBank,
    required String cardholderName,
    required int currentBalanceCents,
    required MomExpenseTrendData momTrend,
    required bool isHidden,
    required bool isDark,
    required String Function(String) tr,
  }) {
    final positive = AppColors.positive(context);
    final negative = AppColors.negative(context);
    final trendColor = momTrend.isExpenseIncreased ? negative : positive;

    return FintechBounce(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const VirtualCardScreen()),
      ),
      scaleFactor: 0.985,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: activeBank.cardGradient,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withValues(alpha: isDark ? 0.14 : 0.08),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: activeBank.primaryColor.withValues(alpha: isDark ? 0.24 : 0.16),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                right: -18,
                bottom: -20,
                child: Icon(
                  activeBank.bankIcon,
                  size: 112,
                  color: Colors.white.withValues(alpha: 0.05),
                ),
              ),
              Positioned(
                left: -25,
                bottom: -35,
                child: Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        activeBank.accentColor.withValues(alpha: 0.18),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Card Brand & EMV Chip Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 26,
                              height: 26,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                activeBank.bankIcon,
                                color: Colors.white,
                                size: 14,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              activeBank.name.toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.1,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () => ref.read(isBalanceHiddenProvider.notifier).toggle(),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                child: Icon(
                                  isHidden
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  color: Colors.white.withValues(alpha: 0.80),
                                  size: 16,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Icon(
                              Icons.contactless_rounded,
                              color: Colors.white.withValues(alpha: 0.65),
                              size: 17,
                            ),
                            const SizedBox(width: 7),
                            Container(
                              width: 28,
                              height: 20,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                gradient: LinearGradient(
                                  colors: [
                                    activeBank.chipColor,
                                    const Color(0xFF059669),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                              ),
                              child: Center(
                                child: Container(
                                  width: 14,
                                  height: 9,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.black.withValues(alpha: 0.25),
                                      width: 0.7,
                                    ),
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Total Balance Hero Inside Card
                    Row(
                      children: [
                        Text(
                          tr('dashboard_total_balance').toUpperCase(),
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.65),
                            fontSize: 9.5,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.9,
                          ),
                        ),
                        if (momTrend.hasPreviousMonthData && !isHidden) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: trendColor.withValues(alpha: 0.22),
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  momTrend.isExpenseIncreased
                                      ? Icons.trending_up_rounded
                                      : Icons.trending_down_rounded,
                                  size: 11,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  '${momTrend.percentageChange.abs().toStringAsFixed(0)}%',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w700,
                                    fontFeatures: AppTypography.tabular,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: Text(
                        isHidden
                            ? 'Rs. ••••••'
                            : CurrencyFormatter.formatCents(currentBalanceCents),
                        key: ValueKey('$isHidden-$currentBalanceCents'),
                        textDirection: TextDirection.ltr,
                        style: AppTypography.heroBalance(Colors.white).copyWith(
                          fontSize: 27,
                          height: 1.15,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Bottom Card Number, Holder & My Card Badge
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            '••••  4921  ·  ${cardholderName.toUpperCase()}',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.72),
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.9,
                              fontFeatures: AppTypography.tabular,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                tr('card_quick_label'),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(width: 2),
                              const Icon(
                                Icons.chevron_right_rounded,
                                size: 13,
                                color: Colors.white,
                              ),
                            ],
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

  Widget _buildDualActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    final isDark = AppColors.isDark(context);
    return FintechBounce(
      onTap: onTap,
      scaleFactor: 0.97,
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: isDark ? 0.14 : 0.09),
          borderRadius: BorderRadius.circular(AppRadii.lg),
          border: Border.all(
            color: color.withValues(alpha: isDark ? 0.35 : 0.28),
            width: 1.1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.white, size: 15),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.2,
                  color: AppColors.textPrimary(context),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompactMetricTile(
    BuildContext context, {
    required String title,
    required String amount,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    final isDark = AppColors.isDark(context);
    return AppSurfaceCard(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
      radius: AppRadii.lg,
      showShadow: !isDark,
      onTap: onTap,
      child: Row(
        children: [
          AppIconBadge(icon: icon, color: color, size: 30, iconSize: 15, circle: true),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary(context),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 1),
                Text(
                  amount,
                  textDirection: TextDirection.ltr,
                  style: AppTypography.cardValue(AppColors.textPrimary(context), size: 14.5),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniBentoTile(
    BuildContext context, {
    required String title,
    required String amount,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    final isDark = AppColors.isDark(context);
    return AppSurfaceCard(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      radius: AppRadii.lg,
      showShadow: !isDark,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(icon, size: 12.5, color: color),
              const SizedBox(width: 3),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary(context),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            amount,
            textDirection: TextDirection.ltr,
            style: AppTypography.cardValue(AppColors.textPrimary(context), size: 13),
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
          size: 34,
          iconSize: 16,
          circle: true,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                item.title,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13.5,
                  color: AppColors.textPrimary(context),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                '${DateFormatters.formatDate(item.date)}${item.subtitle != null && item.subtitle!.isNotEmpty ? " · ${item.subtitle}" : ""}',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary(context),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          isHidden
              ? '••••'
              : '${item.isIncome ? "+" : "−"}${CurrencyFormatter.formatCents(item.amountCents)}',
          textDirection: TextDirection.ltr,
          style: AppTypography.money(color, size: 13.5),
        ),
      ],
    );
  }

  Widget _buildCompactContextRow(
    BuildContext context,
    WidgetRef ref, {
    required AppLanguage lang,
    required bool isDark,
    required bool showBudgets,
    required bool showRecurring,
  }) {
    CategoryBudgetProgress? topBudget;
    if (showBudgets) {
      final budgetList = ref.watch(categoryBudgetProgressListProvider);
      for (final b in budgetList) {
        if (b.budget.monthlyLimitCents > 0 &&
            (topBudget == null || b.percentage > topBudget.percentage)) {
          topBudget = b;
        }
      }
    }

    final upcomingList = showRecurring
        ? ref.watch(upcomingRecurringProvider)
        : <dynamic>[];

    if (topBudget == null && upcomingList.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          if (topBudget != null)
            Expanded(
              child: _buildBudgetCompactCard(context, topBudget, lang, isDark),
            ),
          if (topBudget != null && upcomingList.isNotEmpty) const SizedBox(width: 8),
          if (upcomingList.isNotEmpty)
            Expanded(
              child: _buildRecurringCompactCard(context, upcomingList.first, lang, isDark),
            ),
        ],
      ),
    );
  }

  Widget _buildBudgetCompactCard(
    BuildContext context,
    CategoryBudgetProgress topBudget,
    AppLanguage lang,
    bool isDark,
  ) {
    final categoryName = AppTranslations.translateCategory(topBudget.budget.category, lang);
    final pct = topBudget.percentage;
    final progressColor = pct < 80
        ? AppColors.positive(context)
        : AppColors.negative(context);

    return AppSurfaceCard(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
      radius: AppRadii.lg,
      showShadow: !isDark,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const BudgetManagementScreen()),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.donut_large_rounded, size: 13, color: progressColor),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  categoryName,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary(context),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                '${pct.toStringAsFixed(0)}%',
                textDirection: TextDirection.ltr,
                style: AppTypography.money(progressColor, size: 11),
              ),
            ],
          ),
          const SizedBox(height: 6),
          AppProgressBar(progress: pct / 100, color: progressColor, height: 5),
        ],
      ),
    );
  }

  Widget _buildRecurringCompactCard(
    BuildContext context,
    dynamic item,
    AppLanguage lang,
    bool isDark,
  ) {
    final negative = AppColors.negative(context);
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final itemDate = DateTime(
      item.nextDueDate.year,
      item.nextDueDate.month,
      item.nextDueDate.day,
    );
    final daysDiff = itemDate.difference(todayStart).inDays;
    final dueText = daysDiff <= 0
        ? AppTranslations.tr('recurring_due_today', lang)
        : (daysDiff == 1
            ? AppTranslations.tr('recurring_due_tomorrow', lang)
            : '${daysDiff}d');

    return AppSurfaceCard(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
      radius: AppRadii.lg,
      color: negative.withValues(alpha: isDark ? 0.10 : 0.06),
      borderColor: negative.withValues(alpha: 0.22),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const RecurringManagementScreen()),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.schedule_rounded, size: 13, color: negative),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  item.name,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary(context),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                dueText,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: negative,
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            CurrencyFormatter.formatCents(item.amountCents),
            textDirection: TextDirection.ltr,
            style: AppTypography.cardValue(AppColors.textPrimary(context), size: 13),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      radius: AppRadii.lg,
      showShadow: !isDark,
      onTap: () => ref.read(financialTipIndexProvider.notifier).state = (tipIndex + 1) % 6,
      child: Row(
        children: [
          Icon(Icons.lightbulb_outline_rounded, size: 16, color: primary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              AppTranslations.tr(tipKey, lang),
              style: TextStyle(
                fontSize: 11.5,
                color: AppColors.textSecondary(context),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/localization/app_language.dart';
import '../../../../core/localization/app_translations.dart';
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
import '../../../onboarding/presentation/widgets/whats_new_modal.dart';
import '../../../recurring/presentation/providers/recurring_providers.dart';
import '../../../recurring/presentation/screens/recurring_management_screen.dart';
import '../../../savings/presentation/providers/savings_providers.dart';
import '../../../savings/presentation/screens/savings_goals_screen.dart';
import '../../../transactions/presentation/widgets/bank_receipt_modal.dart';
import '../providers/dashboard_providers.dart';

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
                        color: AppColors.accentColor,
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

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final tr = ref.watch(translationsProvider);
    final lang = ref.watch(appLanguageProvider);
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);
    final negative = AppColors.negative(context);
    final warning = AppColors.warning(context);

    final currentBalanceCents = ref.watch(currentBalanceCentsProvider);
    final totalIncomeCents = ref.watch(totalIncomeCentsProvider);
    final totalExpensesCents = ref.watch(totalExpensesCentsProvider);
    final totalYouOweCents = ref.watch(totalYouOweCentsProvider);
    final totalOthersOweYouCents = ref.watch(totalOthersOweYouCentsProvider);
    final totalActiveSavingsCents = ref.watch(totalActiveSavingsCentsProvider);
    final recentTransactions = ref.watch(recentTransactionsProvider);
    final momTrend = ref.watch(momExpenseTrendProvider);
    final isHidden = ref.watch(isBalanceHiddenProvider);
    final cardholderName = ref.watch(cardholderNameProvider);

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
                  // 1. Minimal Revolut-style Top Header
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
                        icon: Icons.translate_rounded,
                        tooltip: tr('more_app_language'),
                        onTap: () => _showLanguageDialog(context, ref, lang, tr),
                      ),
                      const SizedBox(width: 8),
                      AppHeaderIconButton(
                        icon: isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                        tooltip: tr('dashboard_tooltip_theme'),
                        iconColor: isDark ? AppColors.warningAmber : primary,
                        onTap: () => ref.read(themeModeProvider.notifier).toggleTheme(context),
                      ),
                    ],
                  ),

                  const SizedBox(height: 26),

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

                  const SizedBox(height: 26),

                  // 3. Revolut Circular Quick Actions Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: AppQuickAction(
                          icon: Icons.add_rounded,
                          label: tr('dashboard_money_in'),
                          color: primary,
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
                          icon: Icons.menu_book_rounded,
                          label: tr('tab_khata'),
                          color: AppColors.textPrimary(context),
                          onTap: () => ref.read(selectedMainTabProvider.notifier).state = 2,
                        ),
                      ),
                      Expanded(
                        child: AppQuickAction(
                          icon: Icons.pie_chart_rounded,
                          label: tr('tab_reports'),
                          color: AppColors.textPrimary(context),
                          onTap: () => ref.read(selectedMainTabProvider.notifier).state = 3,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 26),

                  // 4. Minimalist Virtual Card
                  _buildVirtualCard(
                    context,
                    ref,
                    currentBalanceCents: currentBalanceCents,
                    cardholderName: cardholderName,
                    isHidden: isHidden,
                    tr: tr,
                  ),

                  const SizedBox(height: 22),

                  // 5. Cash Flow & Ledger Overview Grid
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

                  // Active Savings Full-Width Strip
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
                          color: AppColors.irisAccent,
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

                  const SizedBox(height: 16),

                  // 6. Contextual Banners (Budget, Upcoming Recurring)
                  _buildBudgetMiniProgress(context, ref, lang, isDark),
                  _buildRecurringBanner(context, ref, lang, isDark),

                  const SizedBox(height: 10),

                  // 7. Recent Transaction Section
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

                  // 8. Financial Tip Card
                  _buildFinancialTipBanner(context, ref, lang, isDark),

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

  Widget _buildVirtualCard(
    BuildContext context,
    WidgetRef ref, {
    required int currentBalanceCents,
    required String cardholderName,
    required bool isHidden,
    required String Function(String) tr,
  }) {
    final isDark = AppColors.isDark(context);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: isDark ? AppColors.balanceGradientDark : AppColors.balanceGradientLight,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.white.withValues(alpha: isDark ? 0.08 : 0.06),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: isDark ? 0.45 : 0.16),
            blurRadius: 28,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Subtle ambient glow
          Positioned(
            right: -40,
            top: -40,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primaryDark.withValues(alpha: 0.28),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: -30,
            bottom: -50,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.successGreen.withValues(alpha: 0.16),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: const Icon(
                            Icons.account_balance_wallet_rounded,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'APNA BATWA',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.4,
                              ),
                            ),
                            Text(
                              'SMART WALLET • PKR',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.55),
                                fontSize: 9.5,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.contactless_rounded,
                          color: Colors.white.withValues(alpha: 0.65),
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Container(
                          width: 34,
                          height: 24,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            gradient: const LinearGradient(
                              colors: [Color(0xFFE5C97B), Color(0xFFB8923E)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: Center(
                            child: Container(
                              width: 18,
                              height: 12,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.black.withValues(alpha: 0.25),
                                  width: 0.8,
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
                const SizedBox(height: 26),
                Text(
                  '••••  ••••  ••••  4921',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 15,
                    letterSpacing: 2.6,
                    fontWeight: FontWeight.w600,
                    fontFeatures: AppTypography.tabular,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    FintechBounce(
                      onTap: () => _showEditCardholderDialog(context, ref, cardholderName),
                      scaleFactor: 0.96,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'CARD HOLDER',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.45),
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.9,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                cardholderName.toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                  letterSpacing: 0.9,
                                ),
                              ),
                              const SizedBox(width: 5),
                              Icon(
                                Icons.edit_outlined,
                                size: 12,
                                color: Colors.white.withValues(alpha: 0.55),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'VALID THRU',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.45),
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.9,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '12/29',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.9),
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            fontFeatures: AppTypography.tabular,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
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

  void _showEditCardholderDialog(BuildContext context, WidgetRef ref, String currentName) {
    final controller = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Cardholder Name'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Cardholder Name',
            hintText: 'Enter your name',
          ),
          autofocus: true,
          textCapitalization: TextCapitalization.words,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(minimumSize: const Size(88, 42)),
            onPressed: () {
              final newName = controller.text.trim();
              if (newName.isNotEmpty) {
                ref.read(cardholderNameProvider.notifier).setName(newName);
              }
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}

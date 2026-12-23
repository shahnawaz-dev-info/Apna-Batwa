import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/localization/app_translations.dart';
import '../../../../../core/providers/dashboard_settings_provider.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../../core/utils/formatters.dart';
import '../../../../../core/widgets/design_system.dart';
import '../../../../dashboard/presentation/providers/dashboard_providers.dart';
import 'settings_widgets.dart';

class DashboardSettingsScreen extends ConsumerWidget {
  const DashboardSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = ref.watch(translationsProvider);
    final isDark = AppColors.isDark(context);
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);
    final settings = ref.watch(dashboardSettingsProvider);
    final notifier = ref.read(dashboardSettingsProvider.notifier);
    final calculatedBalanceCents = ref.watch(currentBalanceCentsProvider);

    final formulaParts = <String>['Income', '− Expenses'];
    if (settings.enableKhata) formulaParts.add('+ Khata');
    if (settings.enableSavings) formulaParts.add('− Savings');
    final activeFormula = formulaParts.join(' ');

    return Scaffold(
      appBar: AppBar(title: Text(tr('settings_dashboard_title'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
        children: [
          // Live Calculation Preview Card
          AppSurfaceCard(
            padding: const EdgeInsets.all(18),
            color: primary.withValues(alpha: isDark ? 0.12 : 0.08),
            borderColor: primary.withValues(alpha: isDark ? 0.28 : 0.20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    AppIconBadge(
                      icon: Icons.calculate_outlined,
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
                            tr('settings_dash_live_balance'),
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: primary,
                              letterSpacing: 0.3,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            CurrencyFormatter.formatCents(calculatedBalanceCents),
                            style: AppTypography.cardValue(
                              AppColors.textPrimary(context),
                              size: 22,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.card(context),
                    borderRadius: BorderRadius.circular(AppRadii.md),
                  ),
                  child: Text(
                    '${tr('settings_dash_formula')}: $activeFormula',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary(context),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          AppGroupLabel(tr('settings_dash_calc_group')),
          SettingsGroupCard(
            children: [
              SettingsToggleRow(
                icon: Icons.menu_book_rounded,
                iconColor: const Color(0xFFD97706),
                title: tr('tab_khata'),
                subtitle: tr('settings_dash_khata_sub'),
                value: settings.enableKhata,
                onChanged: notifier.setEnableKhata,
              ),
              SettingsToggleRow(
                icon: Icons.savings_outlined,
                iconColor: positive,
                title: tr('more_savings_title'),
                subtitle: tr('settings_dash_savings_sub'),
                value: settings.enableSavings,
                onChanged: notifier.setEnableSavings,
              ),
            ],
          ),

          const SizedBox(height: 24),

          AppGroupLabel(tr('settings_dash_widgets_group')),
          SettingsGroupCard(
            children: [
              SettingsToggleRow(
                icon: Icons.today_rounded,
                iconColor: positive,
                title: 'Daily Safe-to-Spend Card',
                subtitle: 'Show daily pocket allowance remaining this month',
                value: settings.showSafeToSpend,
                onChanged: notifier.setShowSafeToSpend,
              ),
              SettingsToggleRow(
                icon: Icons.bolt_rounded,
                iconColor: primary,
                title: '1-Tap Student Quick Chips',
                subtitle: 'Chai, Notes, Ride & SMS Parser quick actions on Home',
                value: settings.showQuickChips,
                onChanged: notifier.setShowQuickChips,
              ),
              SettingsToggleRow(
                icon: Icons.school_outlined,
                iconColor: const Color(0xFF0284C7),
                title: 'Campus & Hostel Glance',
                subtitle: 'Upcoming exams, unpaid fees & daily mess summary',
                value: settings.showCampusGlance,
                onChanged: notifier.setShowCampusGlance,
              ),
              SettingsToggleRow(
                icon: Icons.swap_vert_rounded,
                iconColor: primary,
                title: tr('settings_dash_income_expense'),
                subtitle: tr('settings_dash_income_expense_sub'),
                value: settings.showIncomeExpenseCards,
                onChanged: notifier.setShowIncomeExpenseCards,
              ),
              SettingsToggleRow(
                icon: Icons.donut_large_rounded,
                iconColor: const Color(0xFF0284C7),
                title: tr('more_budget_title'),
                subtitle: tr('settings_dash_budgets_sub'),
                value: settings.showBudgets,
                onChanged: notifier.setShowBudgets,
              ),
              SettingsToggleRow(
                icon: Icons.repeat_rounded,
                iconColor: const Color(0xFFE12D39),
                title: tr('more_recurring_title'),
                subtitle: tr('settings_dash_recurring_sub'),
                value: settings.showRecurring,
                onChanged: notifier.setShowRecurring,
              ),
              SettingsToggleRow(
                icon: Icons.receipt_long_rounded,
                iconColor: const Color(0xFF4F46E5),
                title: tr('dashboard_recent_transactions'),
                subtitle: tr('settings_dash_recent_sub'),
                value: settings.showRecentTransaction,
                onChanged: notifier.setShowRecentTransaction,
              ),
              SettingsToggleRow(
                icon: Icons.lightbulb_outline_rounded,
                iconColor: const Color(0xFF059669),
                title: tr('dashboard_tip_title'),
                subtitle: tr('settings_dash_tips_sub'),
                value: settings.showFinancialTips,
                onChanged: notifier.setShowFinancialTips,
              ),
            ],
          ),

          const SizedBox(height: 24),

          const AppGroupLabel('Student Super-App Packs'),
          SettingsGroupCard(
            children: [
              SettingsToggleRow(
                icon: Icons.school_rounded,
                iconColor: primary,
                title: 'Campus & Study Pack',
                subtitle: '75% Attendance, Timetable, CGPA, Exams, Pomodoro & Docs Vault',
                value: settings.enableCampusPack,
                onChanged: notifier.setEnableCampusPack,
              ),
              SettingsToggleRow(
                icon: Icons.apartment_rounded,
                iconColor: const Color(0xFFD97706),
                title: 'Hostel & Group Split Pack',
                subtitle: 'Roommate Split, Mess Bill, Meter Calc, Kameti & Borrowed Items',
                value: settings.enableHostelPack,
                onChanged: notifier.setEnableHostelPack,
              ),
              SettingsToggleRow(
                icon: Icons.account_balance_wallet_outlined,
                iconColor: positive,
                title: 'Student Finance Pack',
                subtitle: 'SMS Auto-Catch, Semester Fees, Trial Killer & Tuition Tracker',
                value: settings.enableStudentFinancePack,
                onChanged: notifier.setEnableStudentFinancePack,
              ),
            ],
          ),

          const SizedBox(height: 22),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: notifier.resetAll,
              icon: const Icon(Icons.restart_alt_rounded, size: 18),
              label: Text(tr('settings_dash_reset')),
            ),
          ),
        ],
      ),
    );
  }
}

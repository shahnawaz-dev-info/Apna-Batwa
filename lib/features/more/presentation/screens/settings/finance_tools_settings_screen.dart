import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/localization/app_translations.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../../core/widgets/design_system.dart';
import '../../../../budgets/presentation/providers/budget_providers.dart';
import '../../../../budgets/presentation/screens/budget_management_screen.dart';
import '../../../../recurring/presentation/providers/recurring_providers.dart';
import '../../../../recurring/presentation/screens/recurring_management_screen.dart';
import '../../../../savings/presentation/providers/savings_providers.dart';
import '../../../../savings/presentation/screens/savings_goals_screen.dart';
import '../../../../wishlist/presentation/providers/wishlist_providers.dart';
import '../../../../wishlist/presentation/screens/wishlist_screen.dart';
import 'settings_widgets.dart';

class FinanceToolsSettingsScreen extends ConsumerWidget {
  const FinanceToolsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = ref.watch(translationsProvider);
    final budgetsCount = ref.watch(categoryBudgetProgressListProvider).length;
    final savingsCount = ref.watch(goalWithProgressListProvider).length;
    final recurringCount = ref.watch(watchAllRecurringProvider).maybeWhen(
          data: (list) => list.where((e) => e.isActive).length,
          orElse: () => 0,
        );
    final wishlistCount = ref.watch(activeWishlistItemsProvider).length;

    return Scaffold(
      appBar: AppBar(title: Text(tr('more_section_financial_tools'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          AppGroupLabel(tr('settings_planning_group')),
          SettingsGroupCard(
            children: [
              SettingsDrillRow(
                icon: Icons.account_balance_wallet_outlined,
                iconColor: AppColors.primary(context),
                title: tr('more_budget_title'),
                subtitle: tr('more_budget_sub'),
                valueText: budgetsCount > 0 ? '$budgetsCount' : null,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const BudgetManagementScreen()),
                ),
              ),
              SettingsDrillRow(
                icon: Icons.savings_outlined,
                iconColor: AppColors.primary(context),
                title: tr('more_savings_title'),
                subtitle: tr('more_savings_sub'),
                valueText: savingsCount > 0 ? '$savingsCount' : null,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SavingsGoalsScreen()),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          AppGroupLabel(tr('settings_automation_group')),
          SettingsGroupCard(
            children: [
              SettingsDrillRow(
                icon: Icons.repeat_rounded,
                iconColor: const Color(0xFFEF4444),
                title: tr('more_recurring_title'),
                subtitle: tr('more_recurring_sub'),
                valueText: recurringCount > 0 ? '$recurringCount' : null,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RecurringManagementScreen()),
                ),
              ),
              SettingsDrillRow(
                icon: Icons.favorite_outline_rounded,
                iconColor: const Color(0xFFEF4444),
                title: tr('more_wishlist_title'),
                subtitle: tr('more_wishlist_sub'),
                valueText: wishlistCount > 0 ? '$wishlistCount' : null,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WishlistScreen()),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

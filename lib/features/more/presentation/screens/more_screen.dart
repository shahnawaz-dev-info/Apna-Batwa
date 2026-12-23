import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../../../core/localization/app_language.dart';
import '../../../../core/localization/app_translations.dart';
import '../../../../core/providers/dashboard_settings_provider.dart';
import '../../../../core/providers/theme_providers.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../core/widgets/fintech_bouncing_widget.dart';
import '../../../budgets/presentation/screens/budget_management_screen.dart';
import '../../../dashboard/presentation/screens/virtual_card_screen.dart';
import '../../../recurring/presentation/screens/recurring_management_screen.dart';
import '../../../reports/presentation/screens/reports_screen.dart';
import '../../../savings/presentation/screens/savings_goals_screen.dart';
import '../../../security/presentation/providers/security_providers.dart';
import '../../../security/presentation/screens/security_settings_screen.dart';
import '../../../wishlist/presentation/screens/wishlist_screen.dart';
import 'about_screen.dart';
import 'backup_restore_screen.dart';
import 'notification_settings_screen.dart';
import 'settings/about_support_settings_screen.dart';
import 'settings/appearance_settings_screen.dart';
import 'settings/dashboard_settings_screen.dart';
import 'settings/data_settings_screen.dart';
import 'settings/finance_tools_settings_screen.dart';
import 'settings/language_settings_screen.dart';
import 'settings/profile_wallet_settings_screen.dart';
import 'settings/settings_widgets.dart';

/// Mobile-style Settings hub with search and nested sub-pages.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

/// Backward-compatible alias for any external reference.
typedef MoreScreen = SettingsScreen;

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String _version = '1.2.0';

  @override
  void initState() {
    super.initState();
    _loadPackageInfo();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadPackageInfo() async {
    try {
      final info = await PackageInfo.fromPlatform();
      if (mounted && info.version.trim().isNotEmpty) {
        setState(() => _version = info.version.trim());
      }
    } catch (_) {}
  }

  String _themeLabel(ThemeMode mode, String Function(String) tr) {
    switch (mode) {
      case ThemeMode.light:
        return tr('more_theme_light');
      case ThemeMode.system:
        return tr('more_theme_system');
      case ThemeMode.dark:
        return tr('more_theme_dark');
    }
  }

  void _push(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  List<_SearchableSetting> _buildSearchIndex(String Function(String) tr) {
    final primary = AppColors.primary(context);
    return [
      _SearchableSetting(
        icon: Icons.person_outline_rounded,
        color: const Color(0xFF10B981),
        title: tr('settings_profile_title'),
        parent: tr('settings_title'),
        keywords: 'name profile wallet cardholder privacy currency pkr',
        onTap: () => _push(const ProfileWalletSettingsScreen()),
      ),
      _SearchableSetting(
        icon: Icons.credit_card_rounded,
        color: primary,
        title: tr('card_screen_title'),
        parent: tr('settings_profile_title'),
        keywords: 'virtual debit card number 4921 skin holder',
        onTap: () => _push(const VirtualCardScreen()),
      ),
      _SearchableSetting(
        icon: Icons.pie_chart_rounded,
        color: const Color(0xFF10B981),
        title: tr('tab_reports'),
        parent: tr('more_section_financial_tools'),
        keywords: 'reports analytics chart monthly summary pdf export',
        onTap: () => _push(const ReportsScreen()),
      ),
      _SearchableSetting(
        icon: Icons.tune_rounded,
        color: const Color(0xFF10B981),
        title: tr('settings_dashboard_title'),
        parent: tr('settings_app_group'),
        keywords: 'dashboard toggle enable disable khata savings budget calculation',
        onTap: () => _push(const DashboardSettingsScreen()),
      ),
      _SearchableSetting(
        icon: Icons.account_balance_wallet_outlined,
        color: const Color(0xFF10B981),
        title: tr('more_budget_title'),
        parent: tr('more_section_financial_tools'),
        keywords: 'budget limit monthly category kharch',
        onTap: () => _push(const BudgetManagementScreen()),
      ),
      _SearchableSetting(
        icon: Icons.savings_outlined,
        color: const Color(0xFF10B981),
        title: tr('more_savings_title'),
        parent: tr('more_section_financial_tools'),
        keywords: 'savings goal bachat target',
        onTap: () => _push(const SavingsGoalsScreen()),
      ),
      _SearchableSetting(
        icon: Icons.repeat_rounded,
        color: const Color(0xFFEF4444),
        title: tr('more_recurring_title'),
        parent: tr('more_section_financial_tools'),
        keywords: 'recurring auto repeat subscription bills',
        onTap: () => _push(const RecurringManagementScreen()),
      ),
      _SearchableSetting(
        icon: Icons.favorite_outline_rounded,
        color: const Color(0xFFEF4444),
        title: tr('more_wishlist_title'),
        parent: tr('more_section_financial_tools'),
        keywords: 'wishlist shopping purchase buy khareedari',
        onTap: () => _push(const WishlistScreen()),
      ),
      _SearchableSetting(
        icon: Icons.brightness_6_rounded,
        color: primary,
        title: tr('settings_appearance_title'),
        parent: tr('settings_app_group'),
        keywords: 'theme dark light system bank skin monochrome black white emerald coral',
        onTap: () => _push(const AppearanceSettingsScreen()),
      ),
      _SearchableSetting(
        icon: Icons.language_rounded,
        color: const Color(0xFF10B981),
        title: tr('settings_language_title'),
        parent: tr('settings_app_group'),
        keywords: 'language english urdu roman arabic punjabi nastaliq zaban',
        onTap: () => _push(const LanguageSettingsScreen()),
      ),
      _SearchableSetting(
        icon: Icons.notifications_active_rounded,
        color: const Color(0xFFEF4444),
        title: tr('more_notifications_title'),
        parent: tr('settings_app_group'),
        keywords: 'notifications alerts reminders khata budget',
        onTap: () => _push(const NotificationSettingsScreen()),
      ),
      _SearchableSetting(
        icon: Icons.shield_rounded,
        color: primary,
        title: tr('more_security_title'),
        parent: tr('settings_app_group'),
        keywords: 'security pin lock decoy privacy biometric fingerprint',
        onTap: () => _push(const SecuritySettingsScreen()),
      ),
      _SearchableSetting(
        icon: Icons.cloud_upload_rounded,
        color: primary,
        title: tr('more_backup_title'),
        parent: tr('settings_data_title'),
        keywords: 'backup restore json export import data storage',
        onTap: () => _push(const BackupRestoreScreen()),
      ),
      _SearchableSetting(
        icon: Icons.storage_rounded,
        color: const Color(0xFF10B981),
        title: tr('settings_data_title'),
        parent: tr('settings_data_info_group'),
        keywords: 'pdf csv export storage records sqlite offline',
        onTap: () => _push(const DataSettingsScreen()),
      ),
      _SearchableSetting(
        icon: Icons.info_rounded,
        color: const Color(0xFF10B981),
        title: tr('more_about_title'),
        parent: tr('settings_about_title'),
        keywords: 'about version developer info apna batwa',
        onTap: () => _push(const AboutScreen()),
      ),
      _SearchableSetting(
        icon: Icons.support_agent_rounded,
        color: primary,
        title: tr('settings_about_title'),
        parent: tr('settings_data_info_group'),
        keywords: 'support feedback contact share whats new email update install',
        onTap: () => _push(const AboutSupportSettingsScreen()),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final primary = AppColors.primary(context);
    final tr = ref.watch(translationsProvider);
    final themeMode = ref.watch(themeModeProvider);
    final activeBank = ref.watch(activeBankConfigProvider);
    final lang = ref.watch(appLanguageProvider);
    final cardholderName = ref.watch(cardholderNameProvider);
    final isPinEnabled = ref.watch(securityProvider).isPinSet;
    final dashSettings = ref.watch(dashboardSettingsProvider);

    final activeModulesCount = [
      dashSettings.enableKhata,
      dashSettings.enableSavings,
      dashSettings.showIncomeExpenseCards,
      dashSettings.showBudgets,
      dashSettings.showRecurring,
      dashSettings.showRecentTransaction,
      dashSettings.showFinancialTips,
    ].where((e) => e).length;

    final normalizedQuery = _query.trim().toLowerCase();
    final isSearching = normalizedQuery.isNotEmpty;
    final searchResults = isSearching
        ? _buildSearchIndex(tr).where((item) {
            return item.title.toLowerCase().contains(normalizedQuery) ||
                item.parent.toLowerCase().contains(normalizedQuery) ||
                item.keywords.contains(normalizedQuery);
          }).toList()
        : <_SearchableSetting>[];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 120),
          children: [
            Text(
              tr('settings_title'),
              style: AppTypography.screenTitle(AppColors.textPrimary(context))
                  .copyWith(fontSize: 28),
            ),
            const SizedBox(height: 14),

            // Search Bar
            TextField(
              controller: _searchController,
              onChanged: (val) => setState(() => _query = val),
              style: TextStyle(fontSize: 14.5, color: AppColors.textPrimary(context)),
              decoration: InputDecoration(
                hintText: tr('settings_search_hint'),
                prefixIcon: Icon(
                  Icons.search_rounded,
                  size: 20,
                  color: AppColors.textMuted(context),
                ),
                suffixIcon: isSearching
                    ? IconButton(
                        icon: const Icon(Icons.close_rounded, size: 18),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      )
                    : null,
                filled: true,
                fillColor: AppColors.card(context),
                contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadii.lg),
                  borderSide: BorderSide(color: AppColors.border(context)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadii.lg),
                  borderSide: BorderSide(color: AppColors.border(context)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadii.lg),
                  borderSide: BorderSide(color: primary, width: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 18),

            if (isSearching) ...[
              if (searchResults.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 36),
                  child: AppEmptyState(
                    icon: Icons.search_off_rounded,
                    title: tr('settings_no_results'),
                    subtitle: '"$_query"',
                  ),
                )
              else
                SettingsGroupCard(
                  children: searchResults
                      .map(
                        (item) => SettingsDrillRow(
                          icon: item.icon,
                          iconColor: item.color,
                          title: item.title,
                          subtitle: item.parent,
                          onTap: item.onTap,
                        ),
                      )
                      .toList(),
                ),
            ] else ...[
              // Profile & Wallet Header Card
              AppSurfaceCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                showShadow: !isDark,
                onTap: () => _push(const ProfileWalletSettingsScreen()),
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: AppColors.solidPrimary(context),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: primary.withValues(alpha: 0.22),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        cardholderName.isNotEmpty
                            ? cardholderName[0].toUpperCase()
                            : 'A',
                        style: TextStyle(
                          color: AppColors.onSolidPrimary(context),
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            cardholderName,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.3,
                              color: AppColors.textPrimary(context),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            tr('settings_profile_sub'),
                            style: TextStyle(
                              fontSize: 12.5,
                              color: AppColors.textSecondary(context),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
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

              const SizedBox(height: 22),

              // Group 1: Reports, Card & Financial Tools
              AppGroupLabel(tr('more_section_financial_tools')),
              SettingsGroupCard(
                children: [
                  SettingsDrillRow(
                    icon: Icons.pie_chart_rounded,
                    iconColor: const Color(0xFF10B981),
                    title: tr('tab_reports'),
                    subtitle: 'Charts, Category Breakdown & PDF Export',
                    onTap: () => _push(const ReportsScreen()),
                  ),
                  SettingsDrillRow(
                    icon: Icons.credit_card_rounded,
                    iconColor: primary,
                    title: tr('card_screen_title'),
                    subtitle: tr('card_settings_sub'),
                    valueText: activeBank.name,
                    onTap: () => _push(const VirtualCardScreen()),
                  ),
                  SettingsDrillRow(
                    icon: Icons.account_balance_wallet_rounded,
                    iconColor: const Color(0xFF10B981),
                    title: tr('more_section_financial_tools'),
                    subtitle: tr('settings_finance_tools_sub'),
                    onTap: () => _push(const FinanceToolsSettingsScreen()),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              // Group 2: App Settings (including Dashboard Modules + Bank Themes)
              AppGroupLabel(tr('settings_app_group')),
              SettingsGroupCard(
                children: [
                  SettingsDrillRow(
                    icon: Icons.tune_rounded,
                    iconColor: const Color(0xFF10B981),
                    title: tr('settings_dashboard_title'),
                    subtitle: tr('settings_dashboard_sub'),
                    valueText: '$activeModulesCount/7',
                    onTap: () => _push(const DashboardSettingsScreen()),
                  ),
                  SettingsDrillRow(
                    icon: Icons.brightness_6_rounded,
                    iconColor: primary,
                    title: tr('settings_appearance_title'),
                    subtitle: activeBank.name,
                    valueText: _themeLabel(themeMode, tr),
                    onTap: () => _push(const AppearanceSettingsScreen()),
                  ),
                  SettingsDrillRow(
                    icon: Icons.language_rounded,
                    iconColor: const Color(0xFF10B981),
                    title: tr('settings_language_title'),
                    valueText: lang.nativeLabel,
                    onTap: () => _push(const LanguageSettingsScreen()),
                  ),
                  SettingsDrillRow(
                    icon: Icons.notifications_active_rounded,
                    iconColor: const Color(0xFFEF4444),
                    title: tr('more_notifications_title'),
                    onTap: () => _push(const NotificationSettingsScreen()),
                  ),
                  SettingsDrillRow(
                    icon: Icons.shield_rounded,
                    iconColor: primary,
                    title: tr('more_security_title'),
                    valueText: isPinEnabled ? 'ON' : 'OFF',
                    onTap: () => _push(const SecuritySettingsScreen()),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              // Group 3: Data & Info
              AppGroupLabel(tr('settings_data_info_group')),
              SettingsGroupCard(
                children: [
                  SettingsDrillRow(
                    icon: Icons.storage_rounded,
                    iconColor: primary,
                    title: tr('settings_data_title'),
                    valueText: 'Offline',
                    onTap: () => _push(const DataSettingsScreen()),
                  ),
                  SettingsDrillRow(
                    icon: Icons.info_rounded,
                    iconColor: primary,
                    title: tr('settings_about_title'),
                    valueText: 'v$_version',
                    onTap: () => _push(const AboutSupportSettingsScreen()),
                  ),
                ],
              ),

              const SizedBox(height: 26),
              Center(
                child: FintechBounce(
                  onTap: () => _push(const AboutScreen()),
                  child: Column(
                    children: [
                      Text(
                        'Apna Batwa · v$_version',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary(context),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        tr('more_developer_credit'),
                        style: TextStyle(
                          fontSize: 11.5,
                          color: AppColors.textMuted(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SearchableSetting {
  final IconData icon;
  final Color color;
  final String title;
  final String parent;
  final String keywords;
  final VoidCallback onTap;

  const _SearchableSetting({
    required this.icon,
    required this.color,
    required this.title,
    required this.parent,
    required this.keywords,
    required this.onTap,
  });
}

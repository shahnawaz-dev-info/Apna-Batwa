import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/localization/app_translations.dart';
import '../../../../core/providers/notification_providers.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/design_system.dart';
import 'settings/settings_widgets.dart';

class NotificationSettingsScreen extends ConsumerWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = ref.watch(translationsProvider);
    final isDark = AppColors.isDark(context);
    final primary = AppColors.primary(context);
    final settingsAsync = ref.watch(notificationSettingsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(tr('notif_title'))),
      body: settingsAsync.when(
        data: (settings) => ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            AppSurfaceCard(
              padding: const EdgeInsets.all(15),
              color: primary.withValues(alpha: isDark ? 0.12 : 0.08),
              borderColor: primary.withValues(alpha: isDark ? 0.25 : 0.18),
              child: Row(
                children: [
                  AppIconBadge(
                    icon: Icons.shield_outlined,
                    color: primary,
                    size: 40,
                    iconSize: 20,
                    circle: true,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      tr('notif_offline_banner'),
                      style: TextStyle(
                        fontSize: 12.5,
                        height: 1.4,
                        color: AppColors.textPrimary(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            const AppGroupLabel('Alert Categories'),
            SettingsGroupCard(
              children: [
                SettingsToggleRow(
                  icon: Icons.pie_chart_outline_rounded,
                  iconColor: const Color(0xFFEF4444),
                  title: tr('notif_budget_warnings'),
                  subtitle: 'Notify at 90%+ or 100% of monthly budget limit',
                  value: settings.budgetAlerts,
                  onChanged: (val) async {
                    final granted = await NotificationService.instance
                        .requestPermissionWithExplanation(context);
                    if (granted) {
                      ref
                          .read(notificationSettingsProvider.notifier)
                          .toggleBudgetAlerts(val);
                    }
                  },
                ),
                SettingsToggleRow(
                  icon: Icons.menu_book_outlined,
                  iconColor: AppColors.primary(context),
                  title: tr('notif_khata_reminders'),
                  subtitle: 'Scheduled alerts for borrowed & lent due dates',
                  value: settings.khataReminders,
                  onChanged: (val) async {
                    final granted = await NotificationService.instance
                        .requestPermissionWithExplanation(context);
                    if (granted) {
                      ref
                          .read(notificationSettingsProvider.notifier)
                          .toggleKhataReminders(val);
                    }
                  },
                ),
                SettingsToggleRow(
                  icon: Icons.savings_outlined,
                  iconColor: const Color(0xFF10B981),
                  title: tr('notif_savings_reminders'),
                  subtitle: 'Remind 3 days before a savings target date',
                  value: settings.savingsReminders,
                  onChanged: (val) async {
                    final granted = await NotificationService.instance
                        .requestPermissionWithExplanation(context);
                    if (granted) {
                      ref
                          .read(notificationSettingsProvider.notifier)
                          .toggleSavingsReminders(val);
                    }
                  },
                ),
              ],
            ),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
      ),
    );
  }
}

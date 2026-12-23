import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/localization/app_translations.dart';
import '../../../../../core/services/csv_export_service.dart';
import '../../../../../core/services/pdf_export_service.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../../core/widgets/design_system.dart';
import '../../../../dashboard/presentation/providers/dashboard_providers.dart';
import '../../../../expenses/presentation/providers/expense_providers.dart';
import '../../../../income/presentation/providers/income_providers.dart';
import '../../../../khata/presentation/providers/khata_providers.dart';
import '../../../../reports/presentation/providers/reports_providers.dart';
import '../../../../savings/presentation/providers/savings_providers.dart';
import '../backup_restore_screen.dart';
import 'settings_widgets.dart';

class DataSettingsScreen extends ConsumerWidget {
  const DataSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = ref.watch(translationsProvider);
    final incomeCount = ref.watch(watchAllIncomeProvider).maybeWhen(
          data: (l) => l.length,
          orElse: () => 0,
        );
    final expenseCount = ref.watch(watchAllExpensesProvider).maybeWhen(
          data: (l) => l.length,
          orElse: () => 0,
        );
    final khataCount = ref.watch(watchAllBorrowedRecordsProvider).maybeWhen(
          data: (l) => l.length,
          orElse: () => 0,
        ) +
        ref.watch(watchAllLentRecordsProvider).maybeWhen(
          data: (l) => l.length,
          orElse: () => 0,
        );
    final goalsCount = ref.watch(goalWithProgressListProvider).length;

    return Scaffold(
      appBar: AppBar(title: Text(tr('settings_data_title'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          AppGroupLabel(tr('settings_backup_group')),
          SettingsGroupCard(
            children: [
              SettingsDrillRow(
                icon: Icons.cloud_upload_outlined,
                iconColor: AppColors.primary(context),
                title: tr('more_backup_title'),
                subtitle: tr('more_backup_sub'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const BackupRestoreScreen()),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          AppGroupLabel(tr('settings_export_group')),
          SettingsGroupCard(
            children: [
              SettingsDrillRow(
                icon: Icons.picture_as_pdf_outlined,
                iconColor: const Color(0xFFEF4444),
                title: tr('transactions_export_pdf'),
                subtitle: tr('settings_export_pdf_sub'),
                onTap: () async {
                  final list = ref.read(recentTransactionsProvider);
                  await PdfExportService.instance.exportTransactionsPdf(
                    transactions: list,
                    title: 'All Transactions',
                  );
                },
              ),
              SettingsDrillRow(
                icon: Icons.table_chart_outlined,
                iconColor: const Color(0xFF10B981),
                title: tr('transactions_export_csv'),
                subtitle: tr('settings_export_csv_sub'),
                onTap: () async {
                  final list = ref.read(recentTransactionsProvider);
                  await CsvExportService.instance.exportTransactionsCsv(
                    transactions: list,
                  );
                },
              ),
              SettingsDrillRow(
                icon: Icons.analytics_outlined,
                iconColor: AppColors.primary(context),
                title: tr('reports_export_tooltip'),
                subtitle: tr('settings_export_report_sub'),
                onTap: () async {
                  final range = ref.read(reportTimeRangeProvider);
                  final categoryReport = ref.read(categoryExpenseReportProvider);
                  final trendPoints = ref.read(incomeExpenseTrendProvider);
                  final summary = ref.read(khataSummaryProvider).maybeWhen(
                        data: (d) => d,
                        orElse: () => KhataSummaryData(
                          totalBorrowedCents: 0,
                          totalLentCents: 0,
                        ),
                      );
                  await PdfExportService.instance.exportReportsPdf(
                    range: range,
                    categoryReport: categoryReport,
                    trendPoints: trendPoints,
                    khataSummary: summary,
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 22),
          AppGroupLabel(tr('settings_storage_stats')),
          SettingsGroupCard(
            children: [
              SettingsInfoRow(
                icon: Icons.south_west_rounded,
                iconColor: const Color(0xFF10B981),
                title: 'Income Records',
                value: '$incomeCount',
              ),
              SettingsInfoRow(
                icon: Icons.north_east_rounded,
                iconColor: const Color(0xFFEF4444),
                title: 'Expense Records',
                value: '$expenseCount',
              ),
              SettingsInfoRow(
                icon: Icons.menu_book_outlined,
                iconColor: const Color(0xFFEF4444),
                title: 'Khata Entries',
                value: '$khataCount',
              ),
              SettingsInfoRow(
                icon: Icons.savings_outlined,
                iconColor: AppColors.primary(context),
                title: 'Savings Goals',
                value: '$goalsCount',
              ),
              SettingsInfoRow(
                icon: Icons.storage_rounded,
                iconColor: AppColors.primary(context),
                title: 'Storage Mode',
                value: 'Local Offline',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

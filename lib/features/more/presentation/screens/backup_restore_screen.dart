import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/localization/app_translations.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/services/backup_service.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/design_system.dart';

class BackupRestoreScreen extends ConsumerStatefulWidget {
  const BackupRestoreScreen({super.key});

  @override
  ConsumerState<BackupRestoreScreen> createState() =>
      _BackupRestoreScreenState();
}

class _BackupRestoreScreenState extends ConsumerState<BackupRestoreScreen> {
  bool _isLoading = false;

  Future<void> _handleCreateBackup() async {
    setState(() => _isLoading = true);
    final db = ref.read(databaseProvider);
    final result = await BackupService.instance.createBackup(db);
    setState(() => _isLoading = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result.message),
          backgroundColor: result.success
              ? AppColors.positive(context)
              : AppColors.negative(context),
        ),
      );
    }
  }

  Future<void> _handleRestoreBackup() async {
    final tr = ref.read(translationsProvider);

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('backup_restore_dialog_title')),
        content: Text(tr('backup_restore_dialog_msg')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(tr('common_cancel')),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.negative(ctx),
              minimumSize: const Size(96, 42),
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(tr('backup_erase_confirm_btn')),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    setState(() => _isLoading = true);
    final db = ref.read(databaseProvider);
    final result = await BackupService.instance.restoreBackup(db);
    setState(() => _isLoading = false);

    if (mounted) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(result.success ? 'Restore Complete' : 'Restore Failed'),
          content: Text(result.message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(tr('common_ok')),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final tr = ref.watch(translationsProvider);
    final isDark = AppColors.isDark(context);
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);
    final warning = AppColors.warning(context);

    return Scaffold(
      appBar: AppBar(title: Text(tr('backup_title'))),
      body: _isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 16),
                  Text(tr('backup_processing')),
                ],
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
              children: [
                AppSurfaceCard(
                  padding: const EdgeInsets.all(16),
                  color: primary.withValues(alpha: isDark ? 0.12 : 0.08),
                  borderColor: primary.withValues(alpha: isDark ? 0.25 : 0.18),
                  child: Row(
                    children: [
                      AppIconBadge(
                        icon: Icons.cloud_sync_outlined,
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
                              tr('backup_header_title'),
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary(context),
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Keep your financial data safe. Export backups to your device or cloud storage, and restore anytime.',
                              style: TextStyle(
                                fontSize: 12.5,
                                height: 1.4,
                                color: AppColors.textSecondary(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                AppSurfaceCard(
                  padding: const EdgeInsets.all(18),
                  showShadow: !isDark,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AppIconBadge(
                            icon: Icons.upload_file_rounded,
                            color: positive,
                            size: 38,
                            iconSize: 19,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              tr('backup_create_title'),
                              style: TextStyle(
                                fontSize: 16.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary(context),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Export all transactions, Khata records, budgets, and savings goals into a JSON file.',
                        style: TextStyle(
                          fontSize: 13.5,
                          height: 1.45,
                          color: AppColors.textSecondary(context),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: positive,
                            foregroundColor:
                                isDark ? AppColors.backgroundDark : Colors.white,
                          ),
                          icon: const Icon(Icons.share_rounded, size: 18),
                          label: Text(tr('backup_create_btn')),
                          onPressed: _handleCreateBackup,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                AppSurfaceCard(
                  padding: const EdgeInsets.all(18),
                  showShadow: !isDark,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AppIconBadge(
                            icon: Icons.download_for_offline_rounded,
                            color: warning,
                            size: 38,
                            iconSize: 19,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              tr('backup_restore_title'),
                              style: TextStyle(
                                fontSize: 16.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary(context),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Select an Apna Batwa JSON backup file to overwrite current app data with restored records.',
                        style: TextStyle(
                          fontSize: 13.5,
                          height: 1.45,
                          color: AppColors.textSecondary(context),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: warning,
                            side: BorderSide(color: warning.withValues(alpha: 0.6)),
                          ),
                          icon: const Icon(Icons.file_open_outlined, size: 18),
                          label: Text(tr('backup_restore_btn')),
                          onPressed: _handleRestoreBackup,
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

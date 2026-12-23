import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/localization/app_translations.dart';
import '../../../../core/providers/dashboard_settings_provider.dart';
import '../../../../core/providers/navigation_providers.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../core/widgets/fintech_bouncing_widget.dart';
import '../../../more/presentation/screens/settings/dashboard_settings_screen.dart';
import '../../domain/entities/borrowed_record.dart';
import '../providers/khata_providers.dart';
import '../widgets/add_borrowed_lent_modal.dart';
import 'khata_detail_screen.dart';
import 'manage_persons_screen.dart';

class KhataScreen extends ConsumerStatefulWidget {
  const KhataScreen({super.key});

  @override
  ConsumerState<KhataScreen> createState() => _KhataScreenState();
}

class _KhataScreenState extends ConsumerState<KhataScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: ref.read(khataSubTabProvider),
    );
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        ref.read(khataSubTabProvider.notifier).state = _tabController.index;
      }
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<int>(khataSubTabProvider, (prev, next) {
      if (_tabController.index != next) {
        _tabController.animateTo(next);
      }
    });

    final isDark = AppColors.isDark(context);
    final isBorrowedTab = _tabController.index == 0;
    final tr = ref.watch(translationsProvider);
    final accent = isBorrowedTab ? AppColors.warning(context) : AppColors.primary(context);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Clean Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      tr('khata_title'),
                      style: AppTypography.screenTitle(AppColors.textPrimary(context)),
                    ),
                  ),
                  AppHeaderIconButton(
                    icon: Icons.people_outline_rounded,
                    tooltip: tr('khata_manage_people'),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ManagePersonsScreen()),
                    ),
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
                    _KhataSegment(
                      label: tr('khata_tab_borrowed'),
                      selected: isBorrowedTab,
                      onTap: () => _tabController.animateTo(0),
                    ),
                    _KhataSegment(
                      label: tr('khata_tab_lent'),
                      selected: !isBorrowedTab,
                      onTap: () => _tabController.animateTo(1),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 8),

            if (!ref.watch(dashboardSettingsProvider).enableKhata)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
                child: AppSurfaceCard(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  color: AppColors.warning(context).withValues(alpha: 0.12),
                  borderColor: AppColors.warning(context).withValues(alpha: 0.25),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const DashboardSettingsScreen()),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 17,
                        color: AppColors.warning(context),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          tr('khata_excluded_notice'),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary(context),
                          ),
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: AppColors.warning(context),
                      ),
                    ],
                  ),
                ),
              ),

            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _BorrowedTab(isDark: isDark),
                  _LentTab(isDark: isDark),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 78),
        child: FloatingActionButton.extended(
          backgroundColor: accent,
          foregroundColor: Colors.white,
          onPressed: () => AddBorrowedLentModal.show(context, isBorrowed: isBorrowedTab),
          icon: const Icon(Icons.add_rounded, size: 20),
          label: Text(
            isBorrowedTab ? tr('khata_btn_borrowed') : tr('khata_btn_lent'),
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}

class _KhataSegment extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _KhataSegment({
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
          padding: const EdgeInsets.symmetric(vertical: 10),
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
              fontSize: 13.5,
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

class _BorrowedTab extends ConsumerWidget {
  final bool isDark;
  const _BorrowedTab({required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final borrowedAsync = ref.watch(watchAllBorrowedRecordsProvider);
    final tr = ref.watch(translationsProvider);
    final warning = AppColors.warning(context);
    final negative = AppColors.negative(context);

    return borrowedAsync.when(
      data: (records) {
        if (records.isEmpty) {
          return AppEmptyState(
            icon: Icons.handshake_outlined,
            accentColor: warning,
            title: tr('khata_empty_borrowed_title'),
            subtitle: tr('khata_empty_borrowed_sub'),
          );
        }

        final totalRemaining = records
            .where((r) => r.status != DebtStatus.fullyPaid)
            .fold<int>(0, (sum, r) => sum + r.remainingCents);

        return ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 160),
          children: [
            AppSurfaceCard(
              padding: const EdgeInsets.all(20),
              showShadow: !isDark,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tr('khata_total_you_owe').toUpperCase(),
                          style: AppTypography.microLabel(AppColors.textSecondary(context)),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          CurrencyFormatter.formatCents(totalRemaining),
                          style: AppTypography.heroBalance(negative).copyWith(fontSize: 28),
                        ),
                      ],
                    ),
                  ),
                  AppIconBadge(
                    icon: Icons.south_west_rounded,
                    color: warning,
                    size: 46,
                    iconSize: 22,
                    circle: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ...records.map((r) => _buildRecordCard(context, ref, r, true, isDark)),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('Error: $err')),
    );
  }
}

class _LentTab extends ConsumerWidget {
  final bool isDark;
  const _LentTab({required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lentAsync = ref.watch(watchAllLentRecordsProvider);
    final tr = ref.watch(translationsProvider);
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);

    return lentAsync.when(
      data: (records) {
        if (records.isEmpty) {
          return AppEmptyState(
            icon: Icons.savings_outlined,
            accentColor: primary,
            title: tr('khata_empty_lent_title'),
            subtitle: tr('khata_empty_lent_sub'),
          );
        }

        final totalRemaining = records
            .where((r) => r.status != DebtStatus.fullyPaid)
            .fold<int>(0, (sum, r) => sum + r.remainingCents);

        return ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 160),
          children: [
            AppSurfaceCard(
              padding: const EdgeInsets.all(20),
              showShadow: !isDark,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tr('khata_total_others_owe').toUpperCase(),
                          style: AppTypography.microLabel(AppColors.textSecondary(context)),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          CurrencyFormatter.formatCents(totalRemaining),
                          style: AppTypography.heroBalance(positive).copyWith(fontSize: 28),
                        ),
                      ],
                    ),
                  ),
                  AppIconBadge(
                    icon: Icons.north_east_rounded,
                    color: positive,
                    size: 46,
                    iconSize: 22,
                    circle: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ...records.map((r) => _buildRecordCard(context, ref, r, false, isDark)),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('Error: $err')),
    );
  }
}

Widget _buildRecordCard(
  BuildContext context,
  WidgetRef ref,
  dynamic record,
  bool isBorrowed,
  bool isDark,
) {
  final tr = ref.watch(translationsProvider);
  final String personName = record.personName;
  final int totalCents = record.totalAmountCents;
  final int paidCents = record.paidAmountCents;
  final int remainingCents = record.remainingCents;
  final DebtStatus status = record.status;
  final DateTime date = record.date;

  final isPaid = remainingCents <= 0 || status == DebtStatus.fullyPaid;
  final statusColor = isPaid
      ? AppColors.positive(context)
      : (status == DebtStatus.partiallyPaid
          ? AppColors.primary(context)
          : AppColors.warning(context));
  final statusLabel = isPaid
      ? tr('khata_status_fully_paid')
      : (status == DebtStatus.partiallyPaid
          ? tr('khata_status_partially_paid')
          : tr('khata_status_pending'));

  final avatarColor = isBorrowed ? AppColors.warning(context) : AppColors.primary(context);
  final progress = totalCents > 0 ? (paidCents / totalCents).clamp(0.0, 1.0) : 0.0;

  return AppSurfaceCard(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(15),
    showShadow: !isDark,
    onTap: () => Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => KhataDetailScreen(
          recordType: isBorrowed ? 'borrowed' : 'lent',
          recordId: record.id,
        ),
      ),
    ),
    child: Column(
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: avatarColor.withValues(alpha: isDark ? 0.16 : 0.12),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                personName.isNotEmpty ? personName[0].toUpperCase() : '?',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: avatarColor,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    personName,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15.5,
                      letterSpacing: -0.2,
                      color: AppColors.textPrimary(context),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Flexible(
                        child: AppStatusPill(label: statusLabel, color: statusColor),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        DateFormatters.formatDate(date),
                        style: TextStyle(
                          fontSize: 11.5,
                          color: AppColors.textMuted(context),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  CurrencyFormatter.formatCents(remainingCents),
                  style: AppTypography.money(
                    isBorrowed ? AppColors.negative(context) : AppColors.positive(context),
                    size: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  tr('khata_remaining'),
                  style: TextStyle(
                    fontSize: 10.5,
                    color: AppColors.textMuted(context),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),
        AppProgressBar(progress: progress, color: statusColor, height: 5),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${tr('khata_paid')}: ${CurrencyFormatter.formatCents(paidCents)}',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary(context),
                fontFeatures: AppTypography.tabular,
              ),
            ),
            Text(
              '${tr('khata_total')}: ${CurrencyFormatter.formatCents(totalCents)}',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary(context),
                fontFeatures: AppTypography.tabular,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

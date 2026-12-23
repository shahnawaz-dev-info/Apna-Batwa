import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/dashboard_settings_provider.dart';
import '../../../../core/providers/student_settings_provider.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../data/local/app_database.dart';
import '../../../dashboard/presentation/screens/virtual_card_screen.dart';
import '../../../hostel/presentation/screens/bill_split_screen.dart';
import '../../../hostel/presentation/screens/borrowed_items_screen.dart';
import '../../../hostel/presentation/screens/kameti_screen.dart';
import '../../../hostel/presentation/screens/mess_tracker_screen.dart';
import '../../../more/presentation/screens/settings/dashboard_settings_screen.dart';
import '../../../reports/presentation/screens/reports_screen.dart';
import '../../../student_finance/presentation/screens/student_fees_screen.dart';
import '../../../student_finance/presentation/screens/tuition_tracker_screen.dart';
import '../../../student_finance/presentation/widgets/sms_parser_modal.dart';
import '../../../wishlist/presentation/screens/wishlist_screen.dart';
import '../providers/student_providers.dart';
import 'academic_tasks_screen.dart';
import 'attendance_timetable_screen.dart';
import 'cgpa_calculator_screen.dart';
import 'document_vault_screen.dart';
import 'student_discounts_screen.dart';
import 'study_habits_screen.dart';
import 'study_timer_screen.dart';

class CampusHubScreen extends ConsumerWidget {
  const CampusHubScreen({super.key});

  void _push(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = AppColors.isDark(context);
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);
    final warning = AppColors.warning(context);
    final settings = ref.watch(dashboardSettingsProvider);
    final safeToSpend = ref.watch(dailySafeToSpendProvider);
    final messSummary = ref.watch(currentMonthMessSummaryProvider);
    final unpaidFeesCents = ref.watch(totalUnpaidFeesCentsProvider);
    final tasks = ref.watch(watchAcademicTasksProvider).maybeWhen(
          data: (l) => l.where((t) => !t.isCompleted).toList(),
          orElse: () => <AcademicTaskTableData>[],
        );
    final studentStats = ref.watch(studentSettingsProvider);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 120),
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Campus & Hostel Hub',
                        style: AppTypography.screenTitle(
                          AppColors.textPrimary(context),
                        ).copyWith(fontSize: 25),
                      ),
                      Text(
                        'Ek app mein student ki har zaroorat',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppColors.textSecondary(context),
                        ),
                      ),
                    ],
                  ),
                ),
                AppHeaderIconButton(
                  icon: Icons.pie_chart_outline_rounded,
                  tooltip: 'Reports & Parent PDF',
                  onTap: () => _push(context, const ReportsScreen()),
                ),
                const SizedBox(width: 8),
                AppHeaderIconButton(
                  icon: Icons.tune_rounded,
                  tooltip: 'Toggle Student Packs',
                  onTap: () => _push(context, const DashboardSettingsScreen()),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Snapshot Pills Row
            Row(
              children: [
                Expanded(
                  child: _MiniStatCard(
                    label: 'Daily Safe Limit',
                    value: CurrencyFormatter.formatCents(safeToSpend.dailyLimitCents),
                    color: safeToSpend.isOverDailyLimit ? AppColors.negative(context) : positive,
                    icon: Icons.today_rounded,
                    onTap: () => _push(context, const ReportsScreen()),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _MiniStatCard(
                    label: 'Mess Bill (${messSummary.totalMealsCount} meals)',
                    value: CurrencyFormatter.formatCents(messSummary.estimatedBillCents),
                    color: primary,
                    icon: Icons.restaurant_rounded,
                    onTap: () => _push(context, const MessTrackerScreen()),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _MiniStatCard(
                    label: 'Pending Exams/Tasks',
                    value: '${tasks.length} Upcoming',
                    color: warning,
                    icon: Icons.timer_outlined,
                    onTap: () => _push(context, const AcademicTasksScreen()),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _MiniStatCard(
                    label: 'Unpaid Fees / Focus',
                    value: unpaidFeesCents > 0
                        ? CurrencyFormatter.formatCents(unpaidFeesCents)
                        : '${studentStats.pomodoroSessions} Study Sessions',
                    color: unpaidFeesCents > 0 ? AppColors.negative(context) : positive,
                    icon: unpaidFeesCents > 0
                        ? Icons.school_outlined
                        : Icons.local_fire_department_rounded,
                    onTap: () => _push(
                      context,
                      unpaidFeesCents > 0
                          ? const StudentFeesScreen()
                          : const StudyTimerScreen(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),

            if (settings.enableCampusPack) ...[
              const AppGroupLabel('University, Study & Vault'),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.45,
                children: [
                  _HubTile(
                    icon: Icons.fact_check_outlined,
                    color: positive,
                    title: '75% Attendance',
                    subtitle: 'Present / Skip Guard',
                    onTap: () => _push(
                      context,
                      const AttendanceTimetableScreen(initialTab: 0),
                    ),
                  ),
                  _HubTile(
                    icon: Icons.calendar_view_week_rounded,
                    color: primary,
                    title: 'Class Timetable',
                    subtitle: 'Weekly Lectures & Rooms',
                    onTap: () => _push(
                      context,
                      const AttendanceTimetableScreen(initialTab: 1),
                    ),
                  ),
                  _HubTile(
                    icon: Icons.calculate_outlined,
                    color: const Color(0xFF0284C7),
                    title: 'CGPA Simulator',
                    subtitle: 'SGPA & Target Calculator',
                    onTap: () => _push(context, const CgpaCalculatorScreen()),
                  ),
                  _HubTile(
                    icon: Icons.event_note_rounded,
                    color: warning,
                    title: 'Exams & Tasks',
                    subtitle: 'Countdown & Deadlines',
                    onTap: () => _push(context, const AcademicTasksScreen()),
                  ),
                  _HubTile(
                    icon: Icons.hourglass_bottom_rounded,
                    color: primary,
                    title: 'Study Pomodoro',
                    subtitle: '25m / 50m Focus Timer',
                    onTap: () => _push(context, const StudyTimerScreen()),
                  ),
                  _HubTile(
                    icon: Icons.self_improvement_rounded,
                    color: positive,
                    title: 'Habits & Namaz',
                    subtitle: 'Daily Routine Streaks',
                    onTap: () => _push(context, const StudyHabitsScreen()),
                  ),
                  _HubTile(
                    icon: Icons.folder_special_outlined,
                    color: const Color(0xFF4F46E5),
                    title: 'Docs & ID Vault',
                    subtitle: 'ID Card, Slips & Receipts',
                    onTap: () => _push(context, const DocumentVaultScreen()),
                  ),
                  _HubTile(
                    icon: Icons.verified_outlined,
                    color: const Color(0xFF059669),
                    title: 'Student Perks',
                    subtitle: 'GitHub, Notion & Discounts',
                    onTap: () => _push(context, const StudentDiscountsScreen()),
                  ),
                ],
              ),
              const SizedBox(height: 22),
            ],

            if (settings.enableHostelPack) ...[
              const AppGroupLabel('Hostel, Mess & Group Split'),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.45,
                children: [
                  _HubTile(
                    icon: Icons.call_split_rounded,
                    color: primary,
                    title: 'Bill Split & Meter',
                    subtitle: 'Splitwise + Khata + Trips',
                    onTap: () => _push(context, const BillSplitScreen()),
                  ),
                  _HubTile(
                    icon: Icons.restaurant_rounded,
                    color: warning,
                    title: 'Hostel Mess',
                    subtitle: 'Eat/Skip & Auto Bill',
                    onTap: () => _push(context, const MessTrackerScreen()),
                  ),
                  _HubTile(
                    icon: Icons.loop_rounded,
                    color: positive,
                    title: 'Kameti / BC',
                    subtitle: 'Monthly Committee',
                    onTap: () => _push(context, const KametiScreen()),
                  ),
                  _HubTile(
                    icon: Icons.devices_other_rounded,
                    color: const Color(0xFF0284C7),
                    title: 'Kis Ko Kya Diya',
                    subtitle: 'Charger, Book, Keys',
                    onTap: () => _push(context, const BorrowedItemsScreen()),
                  ),
                  _HubTile(
                    icon: Icons.shopping_basket_outlined,
                    color: AppColors.negative(context),
                    title: 'Hostel Ration',
                    subtitle: 'Monthly Groceries List',
                    onTap: () => _push(context, const WishlistScreen()),
                  ),
                  _HubTile(
                    icon: Icons.emergency_outlined,
                    color: AppColors.negative(context),
                    title: 'Student & Card ID',
                    subtitle: 'Virtual Card + Blood Info',
                    onTap: () => _push(context, const VirtualCardScreen()),
                  ),
                ],
              ),
              const SizedBox(height: 22),
            ],

            if (settings.enableStudentFinancePack) ...[
              const AppGroupLabel('Student Finance & Coaching'),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.45,
                children: [
                  _HubTile(
                    icon: Icons.sms_outlined,
                    color: primary,
                    title: 'SMS Auto-Catch',
                    subtitle: 'JazzCash/EasyPaisa/Bank',
                    onTap: () => SmsParserModal.show(context),
                  ),
                  _HubTile(
                    icon: Icons.school_outlined,
                    color: warning,
                    title: 'Fees & Trial Killer',
                    subtitle: 'Semester + Subscriptions',
                    onTap: () => _push(context, const StudentFeesScreen()),
                  ),
                  _HubTile(
                    icon: Icons.cast_for_education_rounded,
                    color: positive,
                    title: 'Tuition & Freelance',
                    subtitle: 'Classes + USD Payouts',
                    onTap: () => _push(context, const TuitionTrackerScreen()),
                  ),
                  _HubTile(
                    icon: Icons.family_restroom_rounded,
                    color: const Color(0xFF059669),
                    title: 'Coach & Parent PDF',
                    subtitle: 'Streaks & Monthly Hisaab',
                    onTap: () => _push(context, const ReportsScreen()),
                  ),
                ],
              ),
            ],

            if (!settings.anyStudentPackEnabled)
              AppSurfaceCard(
                showShadow: !isDark,
                child: AppEmptyState(
                  icon: Icons.tune_rounded,
                  title: 'Student Packs Disabled',
                  subtitle: 'Campus, Hostel ya Student Finance packs Settings mein ja kar ON karein.',
                  actionLabel: 'Open Pack Settings',
                  onAction: () => _push(context, const DashboardSettingsScreen()),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _MiniStatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  const _MiniStatCard({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppSurfaceCard(
      padding: const EdgeInsets.all(13),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppIconBadge(
                icon: icon,
                color: color,
                size: 28,
                iconSize: 15,
                circle: true,
              ),
              const Spacer(),
              Icon(
                Icons.chevron_right_rounded,
                size: 16,
                color: AppColors.textMuted(context),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary(context),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: AppTypography.cardValue(AppColors.textPrimary(context), size: 15),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _HubTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _HubTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppSurfaceCard(
      padding: const EdgeInsets.all(14),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppIconBadge(icon: icon, color: color, size: 36, iconSize: 18),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 13,
                color: AppColors.textMuted(context),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary(context),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

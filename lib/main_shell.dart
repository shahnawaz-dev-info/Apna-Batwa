import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/localization/app_translations.dart';
import 'core/providers/dashboard_settings_provider.dart';
import 'core/providers/navigation_providers.dart';
import 'core/theme/colors.dart';
import 'core/widgets/fintech_bouncing_widget.dart';
import 'core/widgets/pwa_prompt_banner.dart';
import 'features/campus/presentation/screens/campus_hub_screen.dart';
import 'features/dashboard/presentation/screens/dashboard_screen.dart';
import 'features/khata/presentation/screens/khata_screen.dart';
import 'features/more/presentation/screens/more_screen.dart';
import 'features/reports/presentation/screens/reports_screen.dart';
import 'features/transactions/presentation/screens/transactions_screen.dart';

class MainShell extends ConsumerWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(selectedMainTabProvider);
    final isDark = AppColors.isDark(context);
    final tr = ref.watch(translationsProvider);
    final primary = AppColors.primary(context);
    final dashSettings = ref.watch(dashboardSettingsProvider);
    final showCampusTab = dashSettings.anyStudentPackEnabled;

    final screens = [
      const DashboardScreen(),
      const TransactionsScreen(),
      const KhataScreen(),
      if (showCampusTab) const CampusHubScreen() else const ReportsScreen(),
      const SettingsScreen(),
    ];

    final tabs = [
      _TabItem(
        icon: Icons.home_rounded,
        unselectedIcon: Icons.home_outlined,
        label: tr('tab_home'),
      ),
      _TabItem(
        icon: Icons.swap_horiz_rounded,
        unselectedIcon: Icons.swap_horiz_rounded,
        label: tr('tab_transactions'),
      ),
      _TabItem(
        icon: Icons.menu_book_rounded,
        unselectedIcon: Icons.menu_book_outlined,
        label: tr('tab_khata'),
      ),
      if (showCampusTab)
        const _TabItem(
          icon: Icons.school_rounded,
          unselectedIcon: Icons.school_outlined,
          label: 'Campus',
        )
      else
        _TabItem(
          icon: Icons.pie_chart_rounded,
          unselectedIcon: Icons.pie_chart_outline_rounded,
          label: tr('tab_reports'),
        ),
      _TabItem(
        icon: Icons.settings_rounded,
        unselectedIcon: Icons.settings_outlined,
        label: tr('tab_settings'),
      ),
    ];

    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          IndexedStack(
            index: currentIndex,
            children: screens,
          ),
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: PwaPromptBanner(),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(14, 0, 14, 10),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              height: 66,
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF131720).withValues(alpha: 0.86)
                    : Colors.white.withValues(alpha: 0.90),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.08)
                      : AppColors.borderLight,
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.42 : 0.08),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Row(
                children: List.generate(tabs.length, (index) {
                  final isSelected = currentIndex == index;
                  final tab = tabs[index];

                  return Expanded(
                    child: FintechBounce(
                      scaleFactor: 0.90,
                      onTap: () {
                        if (currentIndex != index) {
                          HapticFeedback.lightImpact();
                          ref.read(selectedMainTabProvider.notifier).state = index;
                        }
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOutCubic,
                        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? primary.withValues(alpha: isDark ? 0.16 : 0.10)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AnimatedScale(
                              scale: isSelected ? 1.06 : 1.0,
                              duration: const Duration(milliseconds: 200),
                              curve: Curves.easeOutBack,
                              child: Icon(
                                isSelected ? tab.icon : tab.unselectedIcon,
                                color: isSelected
                                    ? primary
                                    : AppColors.textMuted(context),
                                size: 22,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              tab.label,
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                letterSpacing: isSelected ? -0.1 : 0,
                                color: isSelected
                                    ? primary
                                    : AppColors.textMuted(context),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TabItem {
  final IconData icon;
  final IconData unselectedIcon;
  final String label;

  const _TabItem({
    required this.icon,
    required this.unselectedIcon,
    required this.label,
  });
}

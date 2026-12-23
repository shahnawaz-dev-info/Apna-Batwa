import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/localization/app_translations.dart';
import '../../../../../core/providers/theme_providers.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../../core/widgets/design_system.dart';
import '../../../../../core/widgets/fintech_bouncing_widget.dart';
import 'settings_widgets.dart';

class AppearanceSettingsScreen extends ConsumerWidget {
  const AppearanceSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = ref.watch(translationsProvider);
    final currentMode = ref.watch(themeModeProvider);
    final isHidden = ref.watch(isBalanceHiddenProvider);
    final primary = AppColors.primary(context);

    final options = [
      (
        ThemeMode.dark,
        tr('more_theme_dark'),
        tr('settings_theme_dark_sub'),
        Icons.dark_mode_rounded,
        const Color(0xFF334155),
      ),
      (
        ThemeMode.light,
        tr('more_theme_light'),
        tr('settings_theme_light_sub'),
        Icons.light_mode_rounded,
        const Color(0xFFF59E0B),
      ),
      (
        ThemeMode.system,
        tr('more_theme_system'),
        tr('settings_theme_system_sub'),
        Icons.brightness_auto_rounded,
        const Color(0xFF2563EB),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(tr('settings_appearance_title'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          AppGroupLabel(tr('more_theme_mode')),
          SettingsGroupCard(
            children: options.map((opt) {
              final selected = opt.$1 == currentMode;
              return FintechBounce(
                scaleFactor: 0.99,
                onTap: () => ref.read(themeModeProvider.notifier).setThemeMode(opt.$1),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                  child: Row(
                    children: [
                      SettingsSquareIcon(icon: opt.$4, color: opt.$5),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              opt.$2,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary(context),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              opt.$3,
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        selected
                            ? Icons.check_circle_rounded
                            : Icons.radio_button_unchecked_rounded,
                        color: selected ? primary : AppColors.textMuted(context),
                        size: 22,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 22),
          AppGroupLabel(tr('settings_display_options')),
          SettingsGroupCard(
            children: [
              SettingsToggleRow(
                icon: Icons.visibility_off_outlined,
                iconColor: AppColors.irisAccent,
                title: tr('settings_hide_balances'),
                subtitle: tr('settings_hide_balances_sub'),
                value: isHidden,
                onChanged: (val) =>
                    ref.read(isBalanceHiddenProvider.notifier).setHidden(val),
              ),
            ],
          ),
          const SizedBox(height: 22),
          AppGroupLabel(tr('settings_preview_label')),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: AppColors.isDark(context)
                  ? AppColors.balanceGradientDark
                  : AppColors.balanceGradientLight,
              borderRadius: BorderRadius.circular(AppRadii.xl),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'APNA BATWA',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.65),
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      isHidden ? 'Rs. ••••••' : 'Rs. 42,500.00',
                      style: AppTypography.cardValue(Colors.white, size: 22),
                    ),
                  ],
                ),
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.credit_card_rounded, color: Colors.white, size: 19),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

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
    final activeBank = ref.watch(activeBankConfigProvider);
    final selectedPreset = ref.watch(bankThemePresetProvider);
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
        const Color(0xFF00875A),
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
          const SizedBox(height: 24),

          // Pakistani Bank Themes & App Skins
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppGroupLabel(tr('settings_bank_themes_title')),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  activeBank.name,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: primary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 96,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: BankThemeConfig.allBanks.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, idx) {
                final bank = BankThemeConfig.allBanks[idx];
                final isSelected = selectedPreset == bank.preset;
                return FintechBounce(
                  scaleFactor: 0.94,
                  onTap: () => ref.read(bankThemePresetProvider.notifier).setPreset(bank.preset),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 142,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: bank.cardGradient,
                      borderRadius: BorderRadius.circular(AppRadii.lg),
                      border: Border.all(
                        color: isSelected
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.10),
                        width: isSelected ? 2 : 1,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: bank.primaryColor.withValues(alpha: 0.35),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : null,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(bank.bankIcon, color: Colors.white, size: 19),
                            if (isSelected)
                              const Icon(
                                Icons.check_circle_rounded,
                                color: Colors.white,
                                size: 17,
                              ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              bank.name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              bank.subtitle,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.72),
                                fontSize: 9.5,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 24),
          AppGroupLabel(tr('settings_display_options')),
          SettingsGroupCard(
            children: [
              SettingsToggleRow(
                icon: Icons.visibility_off_outlined,
                iconColor: primary,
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
              gradient: activeBank.cardGradient,
              borderRadius: BorderRadius.circular(AppRadii.xl),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.10),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      activeBank.name.toUpperCase(),
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.70),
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
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(activeBank.bankIcon, color: Colors.white, size: 20),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

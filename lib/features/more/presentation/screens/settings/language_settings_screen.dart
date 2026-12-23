import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/localization/app_language.dart';
import '../../../../../core/localization/app_translations.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../../core/widgets/design_system.dart';
import '../../../../../core/widgets/fintech_bouncing_widget.dart';
import 'settings_widgets.dart';

class LanguageSettingsScreen extends ConsumerWidget {
  const LanguageSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = ref.watch(translationsProvider);
    final currentLang = ref.watch(appLanguageProvider);
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);
    final badgeColors = [primary, positive];

    return Scaffold(
      appBar: AppBar(title: Text(tr('settings_language_title'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          AppSurfaceCard(
            padding: const EdgeInsets.all(14),
            color: primary.withValues(alpha: AppColors.isDark(context) ? 0.12 : 0.08),
            borderColor: primary.withValues(alpha: 0.25),
            child: Row(
              children: [
                AppIconBadge(
                  icon: Icons.translate_rounded,
                  color: primary,
                  circle: true,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    currentLang == AppLanguage.romanUrdu
                        ? 'English aur Roman Urdu — dono offline dastiyab hain.'
                        : 'English & Roman Urdu — instant offline switching across all screens.',
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.45,
                      color: AppColors.textPrimary(context),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          AppGroupLabel(tr('more_app_language')),
          SettingsGroupCard(
            children: List.generate(AppLanguage.values.length, (i) {
              final lang = AppLanguage.values[i];
              final selected = lang == currentLang;
              final iconColor = badgeColors[i % badgeColors.length];
              return FintechBounce(
                scaleFactor: 0.99,
                onTap: () => ref.read(appLanguageProvider.notifier).setLanguage(lang),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  child: Row(
                    children: [
                      SettingsSquareIcon(
                        icon: Icons.language_rounded,
                        color: iconColor,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              lang.nativeLabel,
                              style: TextStyle(
                                fontSize: 15,
                                fontFamily: lang.fontFamily,
                                fontFamilyFallback: lang.fontFamilyFallback,
                                fontWeight: FontWeight.w700,
                                height: 1.25,
                                color: AppColors.textPrimary(context),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              lang.subtitleLabel,
                              style: TextStyle(
                                fontSize: 12,
                                fontFamily: lang.fontFamily,
                                fontFamilyFallback: lang.fontFamilyFallback,
                                height: 1.3,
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
            }),
          ),
          const SizedBox(height: 22),
          AppGroupLabel(tr('settings_region_group')),
          SettingsGroupCard(
            children: [
              SettingsInfoRow(
                icon: Icons.payments_outlined,
                iconColor: positive,
                title: 'Currency',
                value: 'PKR (${AppConstants.currencySymbol})',
              ),
              SettingsInfoRow(
                icon: Icons.public_rounded,
                iconColor: primary,
                title: 'Region Format',
                value: AppConstants.defaultLocale,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

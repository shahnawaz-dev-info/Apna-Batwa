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

    final languages = [
      (
        AppLanguage.english,
        tr('more_lang_english'),
        'Use English across all screens & reports',
        Icons.language_rounded,
        const Color(0xFF2563EB),
      ),
      (
        AppLanguage.romanUrdu,
        tr('more_lang_roman_urdu'),
        'Poore app mein asaan Roman Urdu istemaal karein',
        Icons.translate_rounded,
        const Color(0xFF059669),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(tr('settings_language_title'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          AppGroupLabel(tr('more_app_language')),
          SettingsGroupCard(
            children: languages.map((lang) {
              final selected = lang.$1 == currentLang;
              return FintechBounce(
                scaleFactor: 0.99,
                onTap: () => ref.read(appLanguageProvider.notifier).setLanguage(lang.$1),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  child: Row(
                    children: [
                      SettingsSquareIcon(icon: lang.$4, color: lang.$5),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              lang.$2,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary(context),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              lang.$3,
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
          AppGroupLabel(tr('settings_region_group')),
          const SettingsGroupCard(
            children: [
              SettingsInfoRow(
                icon: Icons.payments_outlined,
                iconColor: Color(0xFF0D9488),
                title: 'Currency',
                value: 'PKR (${AppConstants.currencySymbol})',
              ),
              SettingsInfoRow(
                icon: Icons.public_rounded,
                iconColor: Color(0xFF4F46E5),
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

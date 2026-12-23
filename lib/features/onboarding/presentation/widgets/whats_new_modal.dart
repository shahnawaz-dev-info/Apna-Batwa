import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/localization/app_translations.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/design_system.dart';

class WhatsNewModal extends ConsumerWidget {
  final String version;
  final VoidCallback onDismiss;

  const WhatsNewModal({
    super.key,
    required this.version,
    required this.onDismiss,
  });

  static Future<void> show(
    BuildContext context, {
    required String version,
    required VoidCallback onDismiss,
  }) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => WhatsNewModal(version: version, onDismiss: onDismiss),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = ref.watch(translationsProvider);
    final isDark = AppColors.isDark(context);
    final primary = AppColors.primary(context);

    final highlights = [
      (
        Icons.palette_outlined,
        primary,
        'Apna Batwa · Monochrome + 2 Colors',
        'Crisp White & Pitch Black interface accented solely with Emerald (#10B981) and Coral (#EF4444) plus custom wallet logo.',
      ),
      (
        Icons.account_balance_wallet_rounded,
        AppColors.positive(context),
        'Pure, Effortless Personal Finance',
        'Zero clutter: fast Income & Expense tracking, clear Monthly Budgets, Savings Goals, and recurring bills.',
      ),
      (
        Icons.menu_book_rounded,
        AppColors.negative(context),
        'Smart Khata & Instant Reports',
        'Track Borrowed & Lent balances effortlessly and view interactive charts with PDF & CSV exports.',
      ),
      (
        Icons.translate_rounded,
        primary,
        'English & Roman Urdu',
        'Switch seamlessly offline between clean English and conversational Roman Urdu with crisp PlusJakartaSans typography.',
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadii.xxl)),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.08) : AppColors.borderLight,
        ),
      ),
      padding: const EdgeInsets.fromLTRB(22, 14, 22, 24),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: isDark ? Colors.white24 : Colors.black12,
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),
              ),
            ),
            const SizedBox(height: 18),
            AppModalHeader(
              title: "${tr('whats_new_title')} $version",
              subtitle: tr('whats_new_subtitle'),
              icon: Icons.stars_rounded,
              iconColor: primary,
              onClose: () {
                Navigator.pop(context);
                onDismiss();
              },
            ),
            const SizedBox(height: 18),
            Flexible(
              child: AppSurfaceCard(
                elevated: true,
                padding: const EdgeInsets.all(14),
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: highlights.length,
                  separatorBuilder: (_, __) => const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Divider(height: 1),
                  ),
                  itemBuilder: (context, index) {
                    final item = highlights[index];
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppIconBadge(
                          icon: item.$1,
                          color: item.$2,
                          size: 38,
                          iconSize: 19,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.$3,
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                  color: AppColors.textPrimary(context),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.$4,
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
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  onDismiss();
                },
                child: Text(tr('whats_new_got_it')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

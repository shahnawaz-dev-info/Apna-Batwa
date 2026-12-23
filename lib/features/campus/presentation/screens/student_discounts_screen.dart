import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/student_settings_provider.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../core/widgets/fintech_bouncing_widget.dart';

class _StudentPerk {
  final String id;
  final String title;
  final String provider;
  final String savingsTag;
  final String description;
  final String howToClaim;
  final IconData icon;

  const _StudentPerk({
    required this.id,
    required this.title,
    required this.provider,
    required this.savingsTag,
    required this.description,
    required this.howToClaim,
    required this.icon,
  });
}

class StudentDiscountsScreen extends ConsumerWidget {
  const StudentDiscountsScreen({super.key});

  static const List<_StudentPerk> _perks = [
    _StudentPerk(
      id: 'github_pack',
      title: 'GitHub Student Developer Pack',
      provider: 'GitHub Education',
      savingsTag: 'Free (\$100k+ perks)',
      description: 'Free Copilot Pro, Canva Pro credits, Namecheap domain, DigitalOcean \$200 credits, and MongoDB Atlas.',
      howToClaim: 'Apply at education.github.com with your university .edu.pk email or student ID photo.',
      icon: Icons.code_rounded,
    ),
    _StudentPerk(
      id: 'jetbrains',
      title: 'JetBrains All IDEs Pro',
      provider: 'IntelliJ · PyCharm · WebStorm',
      savingsTag: '100% Free / year',
      description: 'Full professional versions of IntelliJ IDEA, PyCharm, WebStorm, CLion, and DataGrip.',
      howToClaim: 'Register at jetbrains.com/community/education using your university email.',
      icon: Icons.terminal_rounded,
    ),
    _StudentPerk(
      id: 'notion_plus',
      title: 'Notion Plus Education Plan',
      provider: 'Notion',
      savingsTag: 'Free Unlimited Blocks',
      description: 'Organize class notes, semester roadmap, thesis wiki, and group projects with unlimited file uploads.',
      howToClaim: 'Upgrade in Notion Settings > Upgrade using an accredited university email.',
      icon: Icons.article_outlined,
    ),
    _StudentPerk(
      id: 'figma_edu',
      title: 'Figma Education Pro',
      provider: 'Figma',
      savingsTag: '100% Free',
      description: 'Unlimited FigJam boards, team libraries, and Dev Mode for CS/Design projects.',
      howToClaim: 'Verify status at figma.com/education.',
      icon: Icons.design_services_outlined,
    ),
    _StudentPerk(
      id: 'microsoft_365',
      title: 'Microsoft Office 365 & OneDrive',
      provider: 'Microsoft Education',
      savingsTag: 'Free (1TB Cloud)',
      description: 'Word, Excel, PowerPoint, and 1 TB OneDrive storage for assignments and thesis slides.',
      howToClaim: 'Sign in with your .edu.pk email at microsoft.com/education.',
      icon: Icons.cloud_done_outlined,
    ),
    _StudentPerk(
      id: 'spotify_student',
      title: 'Spotify Premium Student',
      provider: 'Spotify Pakistan',
      savingsTag: '50% OFF',
      description: 'Ad-free music and offline study playlists at half the monthly rate.',
      howToClaim: 'Verify university enrollment via SheerID on spotify.com/pk/student.',
      icon: Icons.headphones_rounded,
    ),
    _StudentPerk(
      id: 'travel_card',
      title: 'Metro / Speedo / Daewoo Student Fare',
      provider: 'Local Transit & Coaches',
      savingsTag: 'Up to 30% OFF',
      description: 'Carry original University ID card at terminal counters for subsidized student passes.',
      howToClaim: 'Show original University ID + CNIC at station help desk or bus terminal.',
      icon: Icons.directions_bus_rounded,
    ),
    _StudentPerk(
      id: 'urdu_bazaar',
      title: 'HEC Digital Library & Book Banks',
      provider: 'Campus Library / Book Societies',
      savingsTag: 'Free Textbooks & Journals',
      description: 'Download IEEE, Springer, and Elsevier papers free on campus Wi-Fi, plus borrow senior notes before buying new books.',
      howToClaim: 'Access via campus portal VPN or senior student book exchange.',
      icon: Icons.menu_book_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(studentSettingsProvider);
    final claimedIds = settings.claimedDiscountIds;
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Perks & Discounts'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
        children: [
          AppSurfaceCard(
            padding: const EdgeInsets.all(18),
            color: primary.withValues(alpha: AppColors.isDark(context) ? 0.14 : 0.08),
            borderColor: primary.withValues(alpha: 0.25),
            child: Row(
              children: [
                AppIconBadge(
                  icon: Icons.verified_outlined,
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
                        '${claimedIds.length} of ${_perks.length} Perks Claimed',
                        style: AppTypography.sectionTitle(AppColors.textPrimary(context)),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Apni .edu.pk email ya University Card se hazaron rupay bachayein.',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppColors.textSecondary(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          ..._perks.map((perk) {
            final isClaimed = claimedIds.contains(perk.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: AppSurfaceCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        AppIconBadge(
                          icon: perk.icon,
                          color: isClaimed ? positive : primary,
                          size: 42,
                          iconSize: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                perk.title,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary(context),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                perk.provider,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary(context),
                                ),
                              ),
                            ],
                          ),
                        ),
                        AppStatusPill(
                          label: perk.savingsTag,
                          color: positive,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      perk.description,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.4,
                        color: AppColors.textSecondary(context),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.elevated(context),
                        borderRadius: BorderRadius.circular(AppRadii.md),
                      ),
                      child: Text(
                        'How to Claim: ${perk.howToClaim}',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary(context),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: FintechBounce(
                        onTap: () => ref
                            .read(studentSettingsProvider.notifier)
                            .toggleDiscountClaimed(perk.id),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isClaimed
                                ? positive.withValues(alpha: 0.14)
                                : primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(AppRadii.pill),
                            border: Border.all(
                              color: isClaimed ? positive : primary,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                isClaimed
                                    ? Icons.check_circle_rounded
                                    : Icons.radio_button_unchecked_rounded,
                                size: 16,
                                color: isClaimed ? positive : primary,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                isClaimed ? 'Claimed' : 'Mark Claimed',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: isClaimed ? positive : primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

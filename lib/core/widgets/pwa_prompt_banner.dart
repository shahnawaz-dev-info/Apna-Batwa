import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../localization/app_translations.dart';
import '../services/pwa_service.dart';
import '../theme/colors.dart';
import 'design_system.dart';
import 'fintech_bouncing_widget.dart';

/// Floating top notification banner on Web/PWA for direct app installation & instant updates.
class PwaPromptBanner extends ConsumerStatefulWidget {
  const PwaPromptBanner({super.key});

  @override
  ConsumerState<PwaPromptBanner> createState() => _PwaPromptBannerState();
}

class _PwaPromptBannerState extends ConsumerState<PwaPromptBanner> {
  bool _dismissedInstall = false;
  bool _dismissedUpdate = false;

  void _showIosInstallGuide(BuildContext context, String Function(String) tr) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        final primary = AppColors.primary(ctx);
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppModalHeader(
                title: tr('pwa_install_title'),
                subtitle: tr('pwa_ios_subtitle'),
                icon: Icons.install_mobile_rounded,
                iconColor: primary,
              ),
              const SizedBox(height: 16),
              AppSurfaceCard(
                elevated: true,
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _IosStep(
                      step: '1',
                      icon: Icons.ios_share_rounded,
                      text: tr('pwa_ios_step1'),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Divider(height: 1),
                    ),
                    _IosStep(
                      step: '2',
                      icon: Icons.add_box_outlined,
                      text: tr('pwa_ios_step2'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: Text(tr('common_ok')),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) return const SizedBox.shrink();

    final tr = ref.watch(translationsProvider);
    final isDark = AppColors.isDark(context);
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);

    return ValueListenableBuilder<PwaState>(
      valueListenable: PwaService.instance.stateNotifier,
      builder: (context, pwa, _) {
        final showUpdate = pwa.updateAvailable && !_dismissedUpdate;
        final showInstall = !showUpdate &&
            !pwa.isInstalled &&
            (pwa.canInstall || pwa.canShowIosHint) &&
            !_dismissedInstall;

        if (!showUpdate && !showInstall) {
          return const SizedBox.shrink();
        }

        final isUpdate = showUpdate;
        final accent = isUpdate ? positive : primary;

        return SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.card(context),
                  borderRadius: BorderRadius.circular(AppRadii.xl),
                  border: Border.all(
                    color: accent.withValues(alpha: isDark ? 0.35 : 0.28),
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.5 : 0.14),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    if (isUpdate)
                      AppIconBadge(
                        icon: Icons.system_update_rounded,
                        color: positive,
                        size: 40,
                        iconSize: 20,
                        circle: true,
                      )
                    else
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          'assets/icon/app_icon.png',
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                        ),
                      ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isUpdate
                                ? (pwa.latestVersion.isNotEmpty
                                    ? '${tr('pwa_update_title')} (${pwa.latestVersion})'
                                    : tr('pwa_update_title'))
                                : tr('pwa_install_title'),
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary(context),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            isUpdate
                                ? tr('pwa_update_sub')
                                : tr('pwa_install_sub'),
                            style: TextStyle(
                              fontSize: 11.5,
                              color: AppColors.textSecondary(context),
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    FintechBounce(
                      scaleFactor: 0.94,
                      onTap: () async {
                        if (isUpdate) {
                          await PwaService.instance.applyUpdate();
                        } else if (pwa.canInstall) {
                          await PwaService.instance.promptInstall();
                        } else if (pwa.canShowIosHint) {
                          _showIosInstallGuide(context, tr);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: accent,
                          borderRadius: BorderRadius.circular(AppRadii.pill),
                        ),
                        child: Text(
                          isUpdate ? tr('pwa_update_btn') : tr('pwa_install_btn'),
                          style: TextStyle(
                            color: isUpdate && isDark
                                ? AppColors.backgroundDark
                                : Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                      icon: Icon(
                        Icons.close_rounded,
                        size: 17,
                        color: AppColors.textMuted(context),
                      ),
                      onPressed: () {
                        setState(() {
                          if (isUpdate) {
                            _dismissedUpdate = true;
                          } else {
                            _dismissedInstall = true;
                          }
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _IosStep extends StatelessWidget {
  final String step;
  final IconData icon;
  final String text;

  const _IosStep({
    required this.step,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final primary = AppColors.primary(context);
    return Row(
      children: [
        Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(
            color: primary.withValues(alpha: 0.14),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            step,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: primary,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Icon(icon, size: 20, color: primary),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary(context),
            ),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../core/localization/app_translations.dart';
import '../../../../../core/services/pwa_service.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../../core/widgets/design_system.dart';
import '../../../../onboarding/presentation/widgets/whats_new_modal.dart';
import '../about_screen.dart';
import 'settings_widgets.dart';

class AboutSupportSettingsScreen extends ConsumerStatefulWidget {
  const AboutSupportSettingsScreen({super.key});

  @override
  ConsumerState<AboutSupportSettingsScreen> createState() =>
      _AboutSupportSettingsScreenState();
}

class _AboutSupportSettingsScreenState
    extends ConsumerState<AboutSupportSettingsScreen> {
  String _version = '1.2.0';
  bool _checkingUpdate = false;

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      if (mounted && info.version.trim().isNotEmpty) {
        setState(() => _version = info.version.trim());
      }
    } catch (_) {}
  }

  Future<void> _shareApp(String message) async {
    try {
      await Share.share(message);
    } catch (_) {
      await Clipboard.setData(ClipboardData(text: message));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(ref.read(translationsProvider)('pwa_copied_msg')),
          ),
        );
      }
    }
  }

  Future<void> _handleCheckForUpdates() async {
    if (_checkingUpdate) return;
    setState(() => _checkingUpdate = true);
    final found = await PwaService.instance.checkForUpdate();
    if (mounted) {
      setState(() => _checkingUpdate = false);
      final tr = ref.read(translationsProvider);
      if (found || PwaService.instance.stateNotifier.value.updateAvailable) {
        await PwaService.instance.applyUpdate();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(tr('pwa_up_to_date'))),
        );
      }
    }
  }

  Future<void> _launchContactEmail(String noEmailMsg) async {
    final Uri emailUri = Uri.parse(
        'mailto:info.shahnawaz99@gmail.com?subject=Apna%20Batwa%20Feedback');
    try {
      final launched =
          await launchUrl(emailUri, mode: LaunchMode.externalApplication);
      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(noEmailMsg),
            backgroundColor: AppColors.negative(context),
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(noEmailMsg),
            backgroundColor: AppColors.negative(context),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final tr = ref.watch(translationsProvider);
    final positive = AppColors.positive(context);

    return Scaffold(
      appBar: AppBar(title: Text(tr('settings_about_title'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          if (kIsWeb) ...[
            ValueListenableBuilder<PwaState>(
              valueListenable: PwaService.instance.stateNotifier,
              builder: (context, pwa, _) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppGroupLabel(tr('pwa_app_updates_group')),
                    SettingsGroupCard(
                      children: [
                        if (pwa.canInstall && !pwa.isInstalled)
                          SettingsDrillRow(
                            icon: Icons.install_mobile_rounded,
                            iconColor: AppColors.primary(context),
                            title: tr('pwa_install_title'),
                            subtitle: tr('pwa_install_sub'),
                            onTap: () => PwaService.instance.promptInstall(),
                          ),
                        SettingsDrillRow(
                          icon: pwa.updateAvailable
                              ? Icons.system_update_rounded
                              : Icons.refresh_rounded,
                          iconColor: pwa.updateAvailable
                              ? positive
                              : AppColors.primary(context),
                          title: pwa.updateAvailable
                              ? tr('pwa_update_title')
                              : tr('pwa_check_updates'),
                          subtitle: pwa.updateAvailable
                              ? tr('pwa_update_sub')
                              : (_checkingUpdate
                                  ? tr('pwa_checking')
                                  : tr('pwa_check_updates_sub')),
                          valueText: pwa.updateAvailable
                              ? tr('pwa_update_btn')
                              : (pwa.isInstalled ? 'Installed' : null),
                          onTap: pwa.updateAvailable
                              ? () => PwaService.instance.applyUpdate()
                              : _handleCheckForUpdates,
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                  ],
                );
              },
            ),
          ],
          AppGroupLabel(tr('settings_app_info_group')),
          SettingsGroupCard(
            children: [
              SettingsDrillRow(
                icon: Icons.info_outline_rounded,
                iconColor: AppColors.primary(context),
                title: tr('more_about_title'),
                subtitle: tr('more_about_sub'),
                valueText: 'v$_version',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AboutScreen()),
                ),
              ),
              SettingsDrillRow(
                icon: Icons.auto_awesome_rounded,
                iconColor: AppColors.primary(context),
                title: '${tr('whats_new_title').trim()} $_version',
                subtitle: tr('settings_whats_new_sub'),
                onTap: () => WhatsNewModal.show(
                  context,
                  version: _version,
                  onDismiss: () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          AppGroupLabel(tr('settings_support_group')),
          SettingsGroupCard(
            children: [
              SettingsDrillRow(
                icon: Icons.ios_share_rounded,
                iconColor: const Color(0xFF10B981),
                title: tr('more_share_title'),
                subtitle: tr('more_share_sub'),
                onTap: () => _shareApp(tr('more_share_message')),
              ),
              SettingsDrillRow(
                icon: Icons.mail_outline_rounded,
                iconColor: const Color(0xFFEF4444),
                title: tr('more_contact_title'),
                subtitle: tr('more_contact_sub'),
                onTap: () => _launchContactEmail(tr('more_no_email_app')),
              ),
            ],
          ),
          const SizedBox(height: 28),
          Center(
            child: Column(
              children: [
                Text(
                  '${tr('more_version')} $_version',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary(context),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tr('more_developer_credit'),
                  style: TextStyle(
                    fontSize: 11.5,
                    color: AppColors.textMuted(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

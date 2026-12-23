import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/localization/app_translations.dart';
import '../../../../../core/providers/theme_providers.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../../core/widgets/design_system.dart';
import '../../../../dashboard/presentation/screens/virtual_card_screen.dart';
import 'settings_widgets.dart';

class ProfileWalletSettingsScreen extends ConsumerStatefulWidget {
  const ProfileWalletSettingsScreen({super.key});

  @override
  ConsumerState<ProfileWalletSettingsScreen> createState() =>
      _ProfileWalletSettingsScreenState();
}

class _ProfileWalletSettingsScreenState
    extends ConsumerState<ProfileWalletSettingsScreen> {
  late TextEditingController _nameController;
  bool _saved = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: ref.read(cardholderNameProvider),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _saveName() async {
    final trimmed = _nameController.text.trim();
    if (trimmed.isEmpty) return;
    await ref.read(cardholderNameProvider.notifier).setName(trimmed);
    setState(() => _saved = true);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(ref.read(translationsProvider)('settings_name_saved')),
        ),
      );
    }
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _saved = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final tr = ref.watch(translationsProvider);
    final isHidden = ref.watch(isBalanceHiddenProvider);
    final cardholderName = ref.watch(cardholderNameProvider);
    final primary = AppColors.primary(context);

    return Scaffold(
      appBar: AppBar(title: Text(tr('settings_profile_title'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          Center(
            child: Column(
              children: [
                Container(
                  width: 78,
                  height: 78,
                  decoration: BoxDecoration(
                    color: AppColors.solidPrimary(context),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: primary.withValues(alpha: 0.22),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    cardholderName.isNotEmpty
                        ? cardholderName[0].toUpperCase()
                        : 'A',
                    style: TextStyle(
                      color: AppColors.onSolidPrimary(context),
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  cardholderName,
                  style: AppTypography.sectionTitle(AppColors.textPrimary(context))
                      .copyWith(fontSize: 19),
                ),
                const SizedBox(height: 4),
                Text(
                  tr('settings_wallet_subtitle'),
                  style: TextStyle(
                    fontSize: 12.5,
                    color: AppColors.textSecondary(context),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),

          AppGroupLabel(tr('settings_cardholder_label')),
          AppSurfaceCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    labelText: tr('settings_display_name'),
                    prefixIcon: const Icon(Icons.person_outline_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: _saveName,
                  icon: Icon(_saved ? Icons.check_rounded : Icons.save_outlined, size: 18),
                  label: Text(_saved ? tr('settings_saved') : tr('settings_save_changes')),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),
          AppGroupLabel(tr('settings_privacy_section')),
          SettingsGroupCard(
            children: [
              SettingsToggleRow(
                icon: Icons.visibility_off_outlined,
                iconColor: AppColors.primary(context),
                title: tr('settings_hide_balances'),
                subtitle: tr('settings_hide_balances_sub'),
                value: isHidden,
                onChanged: (val) =>
                    ref.read(isBalanceHiddenProvider.notifier).setHidden(val),
              ),
              SettingsDrillRow(
                icon: Icons.credit_card_rounded,
                iconColor: const Color(0xFF10B981),
                title: tr('card_screen_title'),
                subtitle: tr('card_settings_sub'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const VirtualCardScreen()),
                ),
              ),
              const SettingsInfoRow(
                icon: Icons.payments_outlined,
                iconColor: Color(0xFF10B981),
                title: 'Currency',
                value: 'PKR (Rs.)',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

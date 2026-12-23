import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/localization/app_translations.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../more/presentation/screens/settings/settings_widgets.dart';
import '../providers/security_providers.dart';
import '../widgets/pin_setup_modal.dart';

class SecuritySettingsScreen extends ConsumerStatefulWidget {
  const SecuritySettingsScreen({super.key});

  @override
  ConsumerState<SecuritySettingsScreen> createState() =>
      _SecuritySettingsScreenState();
}

class _SecuritySettingsScreenState extends ConsumerState<SecuritySettingsScreen> {
  void _openSetPinModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => const PinSetupModal(),
    );
  }

  Future<void> _verifyCurrentPinThen(VoidCallback onSuccess) async {
    final tr = ref.read(translationsProvider);
    final controller = TextEditingController();
    String? errorText;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: Text(tr('sec_enter_current_pin')),
            content: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 4,
              autofocus: true,
              decoration: InputDecoration(
                hintText: '4-digit PIN',
                errorText: errorText,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(tr('common_cancel')),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(minimumSize: const Size(92, 42)),
                onPressed: () async {
                  final valid = await ref
                      .read(securityProvider.notifier)
                      .verifyAndUnlock(controller.text);
                  if (valid) {
                    if (ctx.mounted) Navigator.pop(ctx);
                    onSuccess();
                  } else {
                    setDialogState(() {
                      errorText = 'Incorrect PIN';
                    });
                  }
                },
                child: Text(ref.read(translationsProvider)('common_confirm')),
              ),
            ],
          );
        },
      ),
    );
  }

  void _onChangePin() {
    _verifyCurrentPinThen(() => _openSetPinModal());
  }

  void _onRemovePin() {
    _verifyCurrentPinThen(() async {
      await ref.read(securityProvider.notifier).removePin();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(ref.read(translationsProvider)('sec_pin_removed'))),
        );
      }
    });
  }

  void _showAutoLockPicker(String currentDuration) {
    final options = ['Immediately', 'After 1 minute', 'After 5 minutes', 'Never'];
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
                title: ref.read(translationsProvider)('sec_auto_lock'),
                icon: Icons.timer_outlined,
                iconColor: primary,
              ),
              const SizedBox(height: 16),
              SettingsGroupCard(
                children: options.map((opt) {
                  final selected = opt == currentDuration;
                  return ListTile(
                    title: Text(
                      opt,
                      style: TextStyle(
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                        color: AppColors.textPrimary(ctx),
                      ),
                    ),
                    trailing: Icon(
                      selected
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked_rounded,
                      color: selected ? primary : AppColors.textMuted(ctx),
                    ),
                    onTap: () {
                      ref.read(securityProvider.notifier).setAutoLockDuration(opt);
                      Navigator.pop(ctx);
                    },
                  );
                }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }

  void _onConfigureDecoyPin() {
    final controller = TextEditingController();
    String? errorText;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: const Text('Set Friend Decoy PIN'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Jab koi dost aap se phone maange to yeh secondary 4-digit PIN daal kar unlock karein — balances automatically hide (Rs. ••••••) ho jayen ge.',
                  style: TextStyle(fontSize: 12.5, height: 1.4),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  obscureText: true,
                  maxLength: 4,
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: '4-digit Decoy PIN',
                    errorText: errorText,
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(ref.read(translationsProvider)('common_cancel')),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(minimumSize: const Size(92, 42)),
                onPressed: () async {
                  final pin = controller.text.trim();
                  if (pin.length != 4 || int.tryParse(pin) == null) {
                    setDialogState(() => errorText = 'Enter 4 digits');
                    return;
                  }
                  await ref.read(securityProvider.notifier).setDecoyPin(pin);
                  if (ctx.mounted) Navigator.pop(ctx);
                  if (mounted) {
                    ScaffoldMessenger.of(this.context).showSnackBar(
                      const SnackBar(content: Text('Friend Decoy PIN enabled!')),
                    );
                  }
                },
                child: const Text('Save PIN'),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tr = ref.watch(translationsProvider);
    final isDark = AppColors.isDark(context);
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);
    final negative = AppColors.negative(context);
    final secState = ref.watch(securityProvider);

    return Scaffold(
      appBar: AppBar(title: Text(tr('sec_title'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          // Status Banner
          AppSurfaceCard(
            padding: const EdgeInsets.all(16),
            color: (secState.isPinSet ? positive : primary)
                .withValues(alpha: isDark ? 0.12 : 0.08),
            borderColor: (secState.isPinSet ? positive : primary)
                .withValues(alpha: isDark ? 0.25 : 0.18),
            child: Row(
              children: [
                AppIconBadge(
                  icon: Icons.shield_outlined,
                  color: secState.isPinSet ? positive : primary,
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
                        secState.isPinSet
                            ? tr('sec_status_enabled')
                            : tr('sec_status_disabled'),
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary(context),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        secState.isPinSet
                            ? 'Apna Batwa requires authentication to access your data.'
                            : 'Set a 4-digit PIN to prevent unauthorized access.',
                        style: TextStyle(
                          fontSize: 12.5,
                          height: 1.35,
                          color: AppColors.textSecondary(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),

          const AppGroupLabel('PIN Security'),
          SettingsGroupCard(
            children: [
              if (!secState.isPinSet)
                SettingsDrillRow(
                  icon: Icons.pin_rounded,
                  iconColor: AppColors.primary(context),
                  title: tr('sec_set_pin'),
                  subtitle: tr('sec_create_pin_sub'),
                  onTap: _openSetPinModal,
                )
              else ...[
                SettingsDrillRow(
                  icon: Icons.edit_rounded,
                  iconColor: AppColors.primary(context),
                  title: tr('sec_change_pin'),
                  onTap: _onChangePin,
                ),
                SettingsDrillRow(
                  icon: Icons.delete_outline_rounded,
                  iconColor: negative,
                  title: tr('sec_remove_pin'),
                  onTap: _onRemovePin,
                ),
              ],
            ],
          ),

          if (secState.isPinSet) ...[
            const SizedBox(height: 22),
            const AppGroupLabel('Biometrics, Decoy & Auto-Lock'),
            SettingsGroupCard(
              children: [
                SettingsToggleRow(
                  icon: Icons.fingerprint_rounded,
                  iconColor: const Color(0xFF10B981),
                  title: tr('sec_biometrics'),
                  subtitle: secState.isBiometricSupported
                      ? 'Use Fingerprint or Face ID'
                      : 'Biometrics not available on this device',
                  value: secState.isBiometricEnabled,
                  onChanged: (val) async {
                    if (!secState.isBiometricSupported) return;
                    await ref
                        .read(securityProvider.notifier)
                        .setBiometricEnabled(val);
                  },
                ),
                SettingsDrillRow(
                  icon: Icons.visibility_off_outlined,
                  iconColor: primary,
                  title: 'Friend Privacy / Decoy PIN',
                  subtitle: secState.isDecoyPinSet
                      ? 'Active · Unlocks with balances hidden'
                      : 'Optional 2nd PIN when friends use your phone',
                  valueText: secState.isDecoyPinSet ? 'SET' : 'OFF',
                  onTap: _onConfigureDecoyPin,
                ),
                if (secState.isDecoyPinSet)
                  SettingsDrillRow(
                    icon: Icons.no_encryption_outlined,
                    iconColor: negative,
                    title: 'Remove Decoy PIN',
                    onTap: () => ref.read(securityProvider.notifier).removeDecoyPin(),
                  ),
                SettingsDrillRow(
                  icon: Icons.timer_outlined,
                  iconColor: AppColors.primary(context),
                  title: tr('sec_auto_lock'),
                  valueText: secState.autoLockDuration,
                  onTap: () => _showAutoLockPicker(secState.autoLockDuration),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

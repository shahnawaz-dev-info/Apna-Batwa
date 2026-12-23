import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/localization/app_translations.dart';
import '../../../../core/providers/student_settings_provider.dart';
import '../../../../core/providers/theme_providers.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../core/widgets/fintech_bouncing_widget.dart';
import '../../../more/presentation/screens/settings/appearance_settings_screen.dart';
import '../../../more/presentation/screens/settings/settings_widgets.dart';
import '../providers/dashboard_providers.dart';

class VirtualCardScreen extends ConsumerWidget {
  const VirtualCardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tr = ref.watch(translationsProvider);
    final isDark = AppColors.isDark(context);
    final activeBank = ref.watch(activeBankConfigProvider);
    final currentBalanceCents = ref.watch(currentBalanceCentsProvider);
    final isHidden = ref.watch(isBalanceHiddenProvider);
    final cardholderName = ref.watch(cardholderNameProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(tr('card_screen_title')),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: AppHeaderIconButton(
              icon: Icons.palette_outlined,
              tooltip: tr('settings_bank_themes_title'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AppearanceSettingsScreen()),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
        children: [
          // Full Standalone Virtual Debit Card
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: activeBank.cardGradient,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withValues(alpha: isDark ? 0.12 : 0.08),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: activeBank.primaryColor.withValues(alpha: isDark ? 0.25 : 0.22),
                  blurRadius: 28,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -24,
                  bottom: -24,
                  child: Icon(
                    activeBank.bankIcon,
                    size: 160,
                    color: Colors.white.withValues(alpha: 0.06),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 34,
                                height: 34,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  activeBank.bankIcon,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    activeBank.name.toUpperCase(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1.2,
                                    ),
                                  ),
                                  Text(
                                    activeBank.subtitle,
                                    style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.65),
                                      fontSize: 10,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.contactless_rounded,
                                color: Colors.white.withValues(alpha: 0.72),
                                size: 22,
                              ),
                              const SizedBox(width: 10),
                              Container(
                                width: 36,
                                height: 26,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  gradient: LinearGradient(
                                    colors: [
                                      activeBank.chipColor,
                                      const Color(0xFFB8923E),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: Center(
                                  child: Container(
                                    width: 18,
                                    height: 12,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.black.withValues(alpha: 0.25),
                                        width: 0.8,
                                      ),
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Row(
                        children: [
                          Text(
                            tr('dashboard_total_balance').toUpperCase(),
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.65),
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1.0,
                            ),
                          ),
                          const SizedBox(width: 8),
                          FintechBounce(
                            onTap: () => ref.read(isBalanceHiddenProvider.notifier).toggle(),
                            scaleFactor: 0.92,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(AppRadii.pill),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    isHidden
                                        ? Icons.visibility_off_rounded
                                        : Icons.visibility_rounded,
                                    size: 12,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    isHidden ? 'Show' : 'Hide',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        isHidden
                            ? 'Rs. ••••••••'
                            : CurrencyFormatter.formatCents(currentBalanceCents),
                        style: AppTypography.heroBalance(
                          !isHidden && currentBalanceCents < 0
                              ? const Color(0xFFFF8A80)
                              : Colors.white,
                        ).copyWith(fontSize: 28),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        '••••  ••••  ••••  4921',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 15,
                          letterSpacing: 2.5,
                          fontWeight: FontWeight.w600,
                          fontFeatures: AppTypography.tabular,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          FintechBounce(
                            onTap: () => _showEditCardholderDialog(
                              context,
                              ref,
                              cardholderName,
                            ),
                            scaleFactor: 0.96,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'CARD HOLDER',
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.50),
                                    fontSize: 9,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.9,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      cardholderName.toUpperCase(),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                        letterSpacing: 0.9,
                                      ),
                                    ),
                                    const SizedBox(width: 5),
                                    Icon(
                                      Icons.edit_outlined,
                                      size: 12,
                                      color: Colors.white.withValues(alpha: 0.60),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    'VALID THRU',
                                    style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.50),
                                      fontSize: 9,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.9,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    '12/29',
                                    style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.92),
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      fontFeatures: AppTypography.tabular,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text(
                                  'DEBIT',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.9,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 26),

          // Live Card Skin Selector
          AppGroupLabel(tr('settings_bank_themes_title')),
          SizedBox(
            height: 88,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: BankThemeConfig.allBanks.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, idx) {
                final bank = BankThemeConfig.allBanks[idx];
                final isSelected = ref.watch(bankThemePresetProvider) == bank.preset;
                return FintechBounce(
                  scaleFactor: 0.94,
                  onTap: () => ref.read(bankThemePresetProvider.notifier).setPreset(bank.preset),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 132,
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
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(bank.bankIcon, color: Colors.white, size: 18),
                            if (isSelected)
                              const Icon(Icons.check_circle_rounded, color: Colors.white, size: 16),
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
                                fontSize: 12.5,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              bank.subtitle,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.7),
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

          AppGroupLabel(tr('card_controls_group')),
          SettingsGroupCard(
            children: [
              SettingsToggleRow(
                icon: Icons.visibility_off_outlined,
                iconColor: const Color(0xFF4F46E5),
                title: tr('settings_hide_balances'),
                subtitle: tr('settings_hide_balances_sub'),
                value: isHidden,
                onChanged: (val) =>
                    ref.read(isBalanceHiddenProvider.notifier).setHidden(val),
              ),
              SettingsDrillRow(
                icon: Icons.badge_outlined,
                iconColor: const Color(0xFF059669),
                title: tr('card_edit_holder'),
                valueText: cardholderName,
                onTap: () => _showEditCardholderDialog(context, ref, cardholderName),
              ),
              SettingsDrillRow(
                icon: Icons.palette_outlined,
                iconColor: const Color(0xFFD97706),
                title: tr('settings_appearance_title'),
                valueText: activeBank.name,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AppearanceSettingsScreen()),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),
          _EmergencyStudentCardSection(),
        ],
      ),
    );
  }

  void _showEditCardholderDialog(
    BuildContext context,
    WidgetRef ref,
    String currentName,
  ) {
    final controller = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Cardholder Name'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Cardholder Name',
            hintText: 'Enter your name',
          ),
          autofocus: true,
          textCapitalization: TextCapitalization.words,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(minimumSize: const Size(88, 42)),
            onPressed: () {
              final newName = controller.text.trim();
              if (newName.isNotEmpty) {
                ref.read(cardholderNameProvider.notifier).setName(newName);
              }
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}

class _EmergencyStudentCardSection extends ConsumerWidget {
  void _showEditEmergencyModal(BuildContext context, WidgetRef ref, StudentSettingsState st) {
    final uniCtrl = TextEditingController(text: st.universityName);
    final rollCtrl = TextEditingController(text: st.rollNumber);
    final roomCtrl = TextEditingController(text: st.hostelRoom);
    final eNameCtrl = TextEditingController(text: st.emergencyContactName);
    final ePhoneCtrl = TextEditingController(text: st.emergencyContactPhone);
    String blood = st.bloodGroup.isEmpty ? 'O+' : st.bloodGroup;
    const bloodTypes = ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            4,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppModalHeader(
                  title: 'Emergency Hostelite & Student ID',
                  subtitle: 'Saved offline with your Virtual Card',
                  icon: Icons.emergency_outlined,
                  iconColor: AppColors.negative(ctx),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: uniCtrl,
                  decoration: const InputDecoration(labelText: 'University / College'),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: rollCtrl,
                        decoration: const InputDecoration(labelText: 'Roll Number / ID'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: bloodTypes.contains(blood) ? blood : 'O+',
                        decoration: const InputDecoration(labelText: 'Blood Group'),
                        items: bloodTypes
                            .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setModalState(() => blood = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: roomCtrl,
                  decoration: const InputDecoration(labelText: 'Hostel & Room No.'),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: eNameCtrl,
                        decoration: const InputDecoration(labelText: 'Parent / Warden Name'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: ePhoneCtrl,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(labelText: 'Emergency Phone'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      await ref.read(studentSettingsProvider.notifier).updateEmergencyProfile(
                            universityName: uniCtrl.text.trim(),
                            rollNumber: rollCtrl.text.trim(),
                            bloodGroup: blood,
                            hostelRoom: roomCtrl.text.trim(),
                            emergencyContactName: eNameCtrl.text.trim(),
                            emergencyContactPhone: ePhoneCtrl.text.trim(),
                          );
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                    child: const Text('Save Emergency ID'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final st = ref.watch(studentSettingsProvider);
    final negative = AppColors.negative(context);
    final hasInfo = st.universityName.isNotEmpty ||
        st.rollNumber.isNotEmpty ||
        st.hostelRoom.isNotEmpty ||
        st.emergencyContactPhone.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSectionHeader(
          title: 'Emergency Hostelite & ID Info',
          actionLabel: 'Edit',
          onActionTap: () => _showEditEmergencyModal(context, ref, st),
        ),
        AppSurfaceCard(
          padding: const EdgeInsets.all(16),
          borderColor: negative.withValues(alpha: 0.25),
          child: hasInfo
              ? Column(
                  children: [
                    _InfoLine('University', st.universityName.isEmpty ? '-' : st.universityName),
                    _InfoLine('Roll / Reg ID', st.rollNumber.isEmpty ? '-' : st.rollNumber),
                    _InfoLine('Blood Group', st.bloodGroup),
                    _InfoLine('Hostel Room', st.hostelRoom.isEmpty ? '-' : st.hostelRoom),
                    _InfoLine(
                      'Emergency Call',
                      st.emergencyContactPhone.isEmpty
                          ? '-'
                          : '${st.emergencyContactName} (${st.emergencyContactPhone})',
                    ),
                  ],
                )
              : Row(
                  children: [
                    AppIconBadge(
                      icon: Icons.medical_services_outlined,
                      color: negative,
                      circle: true,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Tap Edit to add University ID, Blood Group, Hostel Room & Emergency Contact.',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppColors.textSecondary(context),
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}

class _InfoLine extends StatelessWidget {
  final String label;
  final String value;
  const _InfoLine(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary(context)),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

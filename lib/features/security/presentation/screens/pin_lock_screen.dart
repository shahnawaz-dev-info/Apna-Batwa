import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/localization/app_translations.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/fintech_bouncing_widget.dart';
import '../providers/security_providers.dart';

class PinLockScreen extends ConsumerStatefulWidget {
  const PinLockScreen({super.key});

  @override
  ConsumerState<PinLockScreen> createState() => _PinLockScreenState();
}

class _PinLockScreenState extends ConsumerState<PinLockScreen> {
  String _enteredPin = '';
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _tryBiometricUnlock();
    });
  }

  Future<void> _tryBiometricUnlock() async {
    final secState = ref.read(securityProvider);
    if (secState.isBiometricEnabled && secState.isBiometricSupported) {
      await ref.read(securityProvider.notifier).unlockWithBiometrics();
    }
  }

  void _onDigitPressed(String digit) {
    if (_enteredPin.length >= 4) return;
    HapticFeedback.selectionClick();
    setState(() {
      _errorMessage = null;
      _enteredPin += digit;
    });

    if (_enteredPin.length == 4) {
      _verifyPin();
    }
  }

  void _onBackspace() {
    if (_enteredPin.isEmpty) return;
    HapticFeedback.lightImpact();
    setState(() {
      _errorMessage = null;
      _enteredPin = _enteredPin.substring(0, _enteredPin.length - 1);
    });
  }

  Future<void> _verifyPin() async {
    final success = await ref.read(securityProvider.notifier).verifyAndUnlock(_enteredPin);
    if (!success) {
      HapticFeedback.heavyImpact();
      setState(() {
        _errorMessage = 'Incorrect PIN. Try again.';
        _enteredPin = '';
      });
    }
  }

  void _showForgotPinDialog() {
    final tr = ref.read(translationsProvider);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('pin_reset_title')),
        content: Text(tr('pin_reset_msg')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(tr('common_cancel')),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.negative(ctx),
              minimumSize: const Size(100, 42),
            ),
            onPressed: () async {
              Navigator.pop(ctx);
              await ref.read(securityProvider.notifier).removePin();
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(tr('pin_removed_snackbar'))),
                );
              }
            },
            child: Text(tr('pin_reset_unlock_btn')),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tr = ref.watch(translationsProvider);
    final isDark = AppColors.isDark(context);
    final primary = AppColors.primary(context);
    final negative = AppColors.negative(context);
    final secState = ref.watch(securityProvider);

    return Scaffold(
      backgroundColor: AppColors.bg(context),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.1)
                        : AppColors.borderLight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: primary.withValues(alpha: 0.2),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(19),
                  child: Image.asset('assets/icon/app_icon.png', fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Apna Batwa',
                style: AppTypography.screenTitle(AppColors.textPrimary(context)),
              ),
              const SizedBox(height: 6),
              Text(
                tr('sec_enter_pin_prompt'),
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary(context),
                ),
              ),
              const SizedBox(height: 28),

              // PIN Dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (index) {
                  final filled = index < _enteredPin.length;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    curve: Curves.easeOutBack,
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    width: filled ? 16 : 14,
                    height: filled ? 16 : 14,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _errorMessage != null
                          ? negative
                          : (filled ? primary : Colors.transparent),
                      border: Border.all(
                        color: _errorMessage != null
                            ? negative
                            : (filled ? primary : AppColors.textMuted(context)),
                        width: 2,
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 22,
                child: _errorMessage != null
                    ? Text(
                        _errorMessage!,
                        style: TextStyle(
                          color: negative,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                    : null,
              ),
              const Spacer(),

              // Numeric Keypad
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 12,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 1.35,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                ),
                itemBuilder: (context, index) {
                  if (index == 9) {
                    if (secState.isBiometricEnabled && secState.isBiometricSupported) {
                      return Center(
                        child: FintechBounce(
                          onTap: _tryBiometricUnlock,
                          scaleFactor: 0.9,
                          child: Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: primary.withValues(alpha: 0.12),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.fingerprint_rounded, size: 30, color: primary),
                          ),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  } else if (index == 10) {
                    return _buildKeypadButton('0', isDark);
                  } else if (index == 11) {
                    return Center(
                      child: FintechBounce(
                        onTap: _onBackspace,
                        scaleFactor: 0.9,
                        child: SizedBox(
                          width: 64,
                          height: 64,
                          child: Icon(
                            Icons.backspace_outlined,
                            size: 23,
                            color: AppColors.textSecondary(context),
                          ),
                        ),
                      ),
                    );
                  } else {
                    return _buildKeypadButton('${index + 1}', isDark);
                  }
                },
              ),
              const SizedBox(height: 18),
              TextButton(
                onPressed: _showForgotPinDialog,
                child: Text(
                  tr('sec_forgot_pin'),
                  style: TextStyle(
                    color: AppColors.textSecondary(context),
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildKeypadButton(String number, bool isDark) {
    return Center(
      child: FintechBounce(
        onTap: () => _onDigitPressed(number),
        scaleFactor: 0.9,
        child: Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(
            color: AppColors.card(context),
            shape: BoxShape.circle,
            border: Border.all(
              color: isDark ? Colors.white.withValues(alpha: 0.06) : AppColors.borderLight,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            number,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary(context),
              fontFeatures: AppTypography.tabular,
            ),
          ),
        ),
      ),
    );
  }
}

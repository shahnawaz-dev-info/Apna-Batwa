import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/theme_providers.dart';
import '../../../../core/services/security_service.dart';

class SecurityState {
  final bool isLocked;
  final bool isPinSet;
  final bool isDecoyPinSet;
  final bool isDecoyMode;
  final bool isBiometricSupported;
  final bool isBiometricEnabled;
  final String autoLockDuration;
  final DateTime? pausedAt;

  const SecurityState({
    this.isLocked = false,
    this.isPinSet = false,
    this.isDecoyPinSet = false,
    this.isDecoyMode = false,
    this.isBiometricSupported = false,
    this.isBiometricEnabled = false,
    this.autoLockDuration = 'After 1 minute',
    this.pausedAt,
  });

  SecurityState copyWith({
    bool? isLocked,
    bool? isPinSet,
    bool? isDecoyPinSet,
    bool? isDecoyMode,
    bool? isBiometricSupported,
    bool? isBiometricEnabled,
    String? autoLockDuration,
    DateTime? pausedAt,
  }) {
    return SecurityState(
      isLocked: isLocked ?? this.isLocked,
      isPinSet: isPinSet ?? this.isPinSet,
      isDecoyPinSet: isDecoyPinSet ?? this.isDecoyPinSet,
      isDecoyMode: isDecoyMode ?? this.isDecoyMode,
      isBiometricSupported: isBiometricSupported ?? this.isBiometricSupported,
      isBiometricEnabled: isBiometricEnabled ?? this.isBiometricEnabled,
      autoLockDuration: autoLockDuration ?? this.autoLockDuration,
      pausedAt: pausedAt ?? this.pausedAt,
    );
  }
}

class SecurityNotifier extends StateNotifier<SecurityState> {
  final Ref _ref;
  SecurityNotifier(this._ref) : super(const SecurityState()) {
    init();
  }

  final _service = SecurityService.instance;

  Future<void> init() async {
    final pinSet = await _service.isPinSet();
    final decoySet = await _service.isDecoyPinSet();
    final bioSupported = await _service.canCheckBiometrics();
    final bioEnabled = await _service.isBiometricEnabled();
    final autoLock = await _service.getAutoLockDuration();

    state = state.copyWith(
      isPinSet: pinSet,
      isDecoyPinSet: decoySet,
      isBiometricSupported: bioSupported,
      isBiometricEnabled: bioEnabled,
      autoLockDuration: autoLock,
      isLocked: pinSet, // Require lock screen on launch if PIN is set
    );
  }

  Future<bool> verifyAndUnlock(String pin) async {
    final valid = await _service.verifyPin(pin);
    if (valid) {
      state = state.copyWith(isLocked: false, isDecoyMode: false);
      return true;
    }
    final validDecoy = await _service.verifyDecoyPin(pin);
    if (validDecoy) {
      await _ref.read(isBalanceHiddenProvider.notifier).setHidden(true);
      state = state.copyWith(isLocked: false, isDecoyMode: true);
      return true;
    }
    return false;
  }

  Future<bool> unlockWithBiometrics() async {
    if (!state.isBiometricEnabled || !state.isBiometricSupported) return false;
    final success = await _service.authenticateWithBiometrics();
    if (success) {
      state = state.copyWith(isLocked: false, isDecoyMode: false);
      return true;
    }
    return false;
  }

  Future<void> setPin(String pin) async {
    await _service.setPin(pin);
    await init();
  }

  Future<void> setDecoyPin(String pin) async {
    await _service.setDecoyPin(pin);
    state = state.copyWith(isDecoyPinSet: true);
  }

  Future<void> removeDecoyPin() async {
    await _service.removeDecoyPin();
    state = state.copyWith(isDecoyPinSet: false, isDecoyMode: false);
  }

  Future<void> removePin() async {
    await _service.removePin();
    state = state.copyWith(
      isLocked: false,
      isDecoyPinSet: false,
      isDecoyMode: false,
    );
    await init();
  }

  Future<void> setBiometricEnabled(bool enabled) async {
    await _service.setBiometricEnabled(enabled);
    state = state.copyWith(isBiometricEnabled: enabled);
  }

  Future<void> setAutoLockDuration(String duration) async {
    await _service.setAutoLockDuration(duration);
    state = state.copyWith(autoLockDuration: duration);
  }

  void handleAppLifecycle(AppLifecycleState lifecycle) {
    if (!state.isPinSet) return;

    if (lifecycle == AppLifecycleState.paused || lifecycle == AppLifecycleState.inactive) {
      if (state.pausedAt == null) {
        state = state.copyWith(pausedAt: DateTime.now());
      }
    } else if (lifecycle == AppLifecycleState.resumed) {
      final paused = state.pausedAt;
      state = state.copyWith(pausedAt: null);

      if (paused != null && !state.isLocked) {
        final elapsedSeconds = DateTime.now().difference(paused).inSeconds;
        bool shouldLock = false;

        switch (state.autoLockDuration) {
          case 'Immediately':
            shouldLock = true;
            break;
          case 'After 1 minute':
            shouldLock = elapsedSeconds >= 60;
            break;
          case 'After 5 minutes':
            shouldLock = elapsedSeconds >= 300;
            break;
          case 'Never':
            shouldLock = false;
            break;
        }

        if (shouldLock) {
          state = state.copyWith(isLocked: true);
        }
      }
    }
  }
}

final securityProvider = StateNotifierProvider<SecurityNotifier, SecurityState>((ref) {
  return SecurityNotifier(ref);
});

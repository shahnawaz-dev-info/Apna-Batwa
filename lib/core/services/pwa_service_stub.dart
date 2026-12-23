import 'package:flutter/foundation.dart';

class PwaState {
  final bool canInstall;
  final bool canShowIosHint;
  final bool isInstalled;
  final bool updateAvailable;
  final String latestVersion;

  const PwaState({
    this.canInstall = false,
    this.canShowIosHint = false,
    this.isInstalled = false,
    this.updateAvailable = false,
    this.latestVersion = '',
  });

  PwaState copyWith({
    bool? canInstall,
    bool? canShowIosHint,
    bool? isInstalled,
    bool? updateAvailable,
    String? latestVersion,
  }) {
    return PwaState(
      canInstall: canInstall ?? this.canInstall,
      canShowIosHint: canShowIosHint ?? this.canShowIosHint,
      isInstalled: isInstalled ?? this.isInstalled,
      updateAvailable: updateAvailable ?? this.updateAvailable,
      latestVersion: latestVersion ?? this.latestVersion,
    );
  }
}

class PwaService {
  PwaService._();
  static final PwaService instance = PwaService._();

  final ValueNotifier<PwaState> stateNotifier = ValueNotifier(const PwaState());

  Future<String> promptInstall() async => 'unavailable';
  Future<bool> checkForUpdate() async => false;
  Future<void> applyUpdate() async {}
}

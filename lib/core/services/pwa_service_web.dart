import 'dart:convert';
import 'dart:js_interop';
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

@JS('apnaBatwaPwa.getStateJson')
external JSString? _getStateJson();

@JS('apnaBatwaPwa.promptInstall')
external JSPromise<JSString>? _promptInstall();

@JS('apnaBatwaPwa.checkForUpdate')
external JSPromise<JSBoolean>? _checkForUpdate();

@JS('apnaBatwaPwa.applyUpdate')
external JSPromise<JSAny?>? _applyUpdate();

@JS('addEventListener')
external void _addWindowEventListener(JSString type, JSFunction listener);

class PwaService {
  PwaService._() {
    _init();
  }

  static final PwaService instance = PwaService._();

  final ValueNotifier<PwaState> stateNotifier = ValueNotifier(const PwaState());

  void _init() {
    _syncState();
    try {
      _addWindowEventListener(
        'apnabatwa-pwa-state'.toJS,
        ((JSAny? _) => _syncState()).toJS,
      );
    } catch (_) {}
  }

  void _syncState() {
    try {
      final jsStr = _getStateJson();
      if (jsStr == null) return;
      final map = jsonDecode(jsStr.toDart) as Map<String, dynamic>;
      stateNotifier.value = PwaState(
        canInstall: map['canInstall'] == true,
        canShowIosHint: map['canShowIosHint'] == true,
        isInstalled: map['isInstalled'] == true,
        updateAvailable: map['updateAvailable'] == true,
        latestVersion: (map['latestVersion'] as String?) ?? '',
      );
    } catch (_) {}
  }

  Future<String> promptInstall() async {
    try {
      final promise = _promptInstall();
      if (promise == null) return 'unavailable';
      final result = (await promise.toDart).toDart;
      _syncState();
      return result;
    } catch (_) {
      return 'unavailable';
    }
  }

  Future<bool> checkForUpdate() async {
    try {
      final promise = _checkForUpdate();
      if (promise == null) return false;
      final found = (await promise.toDart).toDart;
      _syncState();
      return found;
    } catch (_) {
      return false;
    }
  }

  Future<void> applyUpdate() async {
    try {
      final promise = _applyUpdate();
      if (promise == null) return;
      await promise.toDart;
    } catch (_) {}
  }
}

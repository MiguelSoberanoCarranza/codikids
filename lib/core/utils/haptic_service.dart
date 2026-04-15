import 'package:flutter/services.dart';

/// Haptic Service
///
/// Provides tactile feedback for children using the app.
/// Haptic feedback reinforces button presses and important actions,
/// making the experience more engaging for young users.

class HapticService {
  static final HapticService _instance = HapticService._internal();
  factory HapticService() => _instance;
  HapticService._internal();

  bool _isEnabled = true;

  bool get isEnabled => _isEnabled;

  void toggle() {
    _isEnabled = !_isEnabled;
  }

  /// Light feedback for button presses
  Future<void> lightFeedback() async {
    if (!_isEnabled) return;
    await HapticFeedback.lightImpact();
  }

  /// Medium feedback for command execution
  Future<void> mediumFeedback() async {
    if (!_isEnabled) return;
    await HapticFeedback.mediumImpact();
  }

  /// Heavy feedback for errors or important events
  Future<void> heavyFeedback() async {
    if (!_isEnabled) return;
    await HapticFeedback.heavyImpact();
  }

  /// Success feedback for completing a level
  Future<void> successFeedback() async {
    if (!_isEnabled) return;
    await HapticFeedback.vibrate();
  }

  /// Selection feedback for UI element selection
  Future<void> selectionFeedback() async {
    if (!_isEnabled) return;
    await HapticFeedback.selectionClick();
  }
}

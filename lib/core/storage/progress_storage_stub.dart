import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Progress Storage Stub for Mobile/Desktop
/// Uses SharedPreferences for local storage

class ProgressStorage extends ChangeNotifier {
  static final ProgressStorage _instance = ProgressStorage._internal();
  factory ProgressStorage() => _instance;
  ProgressStorage._internal();

  static const String _completedLevelsKey = 'codikids_completed_levels';
  static const String _starsKey = 'codikids_level_stars';
  static const String _totalCommandsKey = 'codikids_total_commands';

  SharedPreferences? _prefs;
  bool _initialized = false;
  Future<void>? _initFuture;

  Future<void> initialize() async {
    if (_initialized) return;
    return _initFuture ??= _doInitialize();
  }

  Future<void> _doInitialize() async {
    _prefs = await SharedPreferences.getInstance();
    _initialized = true;
  }

  Future<void> saveLevelProgress(String levelId, int stars) async {
    await initialize();
    final currentStars = getStarsForLevel(levelId);
    if (stars > currentStars) {
      final allStars = Map<String, int>.from(_getAllStars());
      allStars[levelId] = stars;
      await _saveString(_starsKey, _encodeStars(allStars));
    }
    final completedLevels = getCompletedLevels();
    if (!completedLevels.contains(levelId)) {
      completedLevels.add(levelId);
      await _saveStringList(_completedLevelsKey, completedLevels);
    }
    notifyListeners();
  }

  int getStarsForLevel(String levelId) {
    final allStars = _getAllStars();
    return allStars[levelId] ?? 0;
  }

  bool isLevelCompleted(String levelId) {
    final completedLevels = getCompletedLevels();
    return completedLevels.contains(levelId);
  }

  List<String> getCompletedLevels() {
    return _prefs?.getStringList(_completedLevelsKey) ?? [];
  }

  int getTotalStars() {
    final allStars = _getAllStars();
    return allStars.values.fold(0, (sum, stars) => sum + stars);
  }

  int getTotalCommands() {
    return _prefs?.getInt(_totalCommandsKey) ?? 0;
  }

  Future<void> addCommands(int count) async {
    await initialize();
    final current = getTotalCommands();
    await _saveInt(_totalCommandsKey, current + count);
    notifyListeners();
  }

  Map<String, int> _getAllStars() {
    String encoded = _prefs?.getString(_starsKey) ?? '';
    return _decodeStars(encoded);
  }

  String _encodeStars(Map<String, int> stars) {
    return stars.entries.map((e) => '${e.key}:${e.value}').join(',');
  }

  Map<String, int> _decodeStars(String encoded) {
    if (encoded.isEmpty) return {};
    final result = <String, int>{};
    for (final pair in encoded.split(',')) {
      final parts = pair.split(':');
      if (parts.length == 2) {
        result[parts[0]] = int.tryParse(parts[1]) ?? 0;
      }
    }
    return result;
  }

  Future<void> _saveString(String key, String value) async {
    await _prefs?.setString(key, value);
  }

  Future<void> _saveInt(String key, int value) async {
    await _prefs?.setInt(key, value);
  }

  Future<void> _saveStringList(String key, List<String> value) async {
    await _prefs?.setStringList(key, value);
  }

  Future<void> resetProgress() async {
    await initialize();
    await _prefs!.remove(_completedLevelsKey);
    await _prefs!.remove(_starsKey);
    await _prefs!.remove(_totalCommandsKey);
  }
}

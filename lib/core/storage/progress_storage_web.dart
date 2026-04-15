import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'dart:html' as html show window;

/// Progress Storage for Web
/// Uses localStorage for web platform

class ProgressStorage extends ChangeNotifier {
  static final ProgressStorage _instance = ProgressStorage._internal();
  factory ProgressStorage() => _instance;
  ProgressStorage._internal();

  static const String _completedLevelsKey = 'codikids_completed_levels';
  static const String _starsKey = 'codikids_level_stars';
  static const String _totalCommandsKey = 'codikids_total_commands';

  Future<void> initialize() async {
    // No initialization needed for web localStorage
  }

  Future<void> saveLevelProgress(String levelId, int stars) async {
    final currentStars = getStarsForLevel(levelId);
    if (stars > currentStars) {
      final allStars = Map<String, int>.from(_getAllStars());
      allStars[levelId] = stars;
      _saveString(_starsKey, _encodeStars(allStars));
    }
    final completedLevels = getCompletedLevels();
    if (!completedLevels.contains(levelId)) {
      completedLevels.add(levelId);
      _saveStringList(_completedLevelsKey, completedLevels);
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
    final data = html.window.localStorage[_completedLevelsKey];
    if (data == null) return [];
    return List<String>.from(json.decode(data));
  }

  int getTotalStars() {
    final allStars = _getAllStars();
    return allStars.values.fold(0, (sum, stars) => sum + stars);
  }

  int getTotalCommands() {
    final data = html.window.localStorage[_totalCommandsKey];
    if (data == null) return 0;
    return int.tryParse(data) ?? 0;
  }

  Future<void> addCommands(int count) async {
    final current = getTotalCommands();
    _saveInt(_totalCommandsKey, current + count);
    notifyListeners();
  }

  Map<String, int> _getAllStars() {
    String encoded = html.window.localStorage[_starsKey] ?? '';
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

  void _saveString(String key, String value) {
    html.window.localStorage[key] = value;
  }

  void _saveInt(String key, int value) {
    html.window.localStorage[key] = value.toString();
  }

  void _saveStringList(String key, List<String> value) {
    html.window.localStorage[key] = json.encode(value);
  }

  Future<void> resetProgress() async {
    html.window.localStorage.remove(_completedLevelsKey);
    html.window.localStorage.remove(_starsKey);
    html.window.localStorage.remove(_totalCommandsKey);
  }
}

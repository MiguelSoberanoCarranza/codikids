import 'package:audioplayers/audioplayers.dart';
import '../constants/app_constants.dart';

/// Audio Service
///
/// Provides sound feedback for children to reinforce actions.
/// Sound cues help children understand when their commands execute
/// and provide positive reinforcement for success.

class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  final AudioPlayer _player = AudioPlayer();
  final Map<String, AudioPlayer> _soundCache = {};
  bool _isInitialized = false;
  bool _isMuted = false;

  bool get isMuted => _isMuted;

  Future<void> initialize() async {
    if (_isInitialized) return;

    // Pre-load commonly used sounds
    for (final soundPath in [
      AppConstants.soundMove,
      AppConstants.soundTurn,
      AppConstants.soundSuccess,
      AppConstants.soundError,
      AppConstants.soundButtonTap,
    ]) {
      final player = AudioPlayer();
      _soundCache[soundPath] = player;
    }

    _isInitialized = true;
  }

  void toggleMute() {
    _isMuted = !_isMuted;
  }

  Future<void> playMove() async {
    await _playSound(AppConstants.soundMove);
  }

  Future<void> playTurn() async {
    await _playSound(AppConstants.soundTurn);
  }

  Future<void> playSuccess() async {
    await _playSound(AppConstants.soundSuccess);
  }

  Future<void> playError() async {
    await _playSound(AppConstants.soundError);
  }

  Future<void> playButtonTap() async {
    await _playSound(AppConstants.soundButtonTap, volume: 0.5);
  }

  Future<void> _playSound(String soundPath, {double volume = 1.0}) async {
    if (_isMuted) return;

    try {
      final player = _soundCache[soundPath];
      if (player != null) {
        await player.setVolume(volume);
        await player.play(AssetSource(soundPath));
      }
    } catch (_) {
      // Silently fail - audio is enhancement, not critical
      // Catches PlatformException, StateError, and other audio errors
    }
  }

  void dispose() {
    for (final player in _soundCache.values) {
      player.dispose();
    }
    _soundCache.clear();
    _player.dispose();
  }
}

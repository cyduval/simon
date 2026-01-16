import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AudioService {
  static final AudioService instance = AudioService._internal();
  AudioService._internal();

  final Map<int, AudioPlayer> _colorPlayers = {};
  AudioPlayer? _successPlayer;
  AudioPlayer? _failPlayer;
  bool _soundEnabled = true;

  bool get soundEnabled => _soundEnabled;

  Future<void> init() async {
    // Charger les préférences
    final prefs = await SharedPreferences.getInstance();
    _soundEnabled = prefs.getBool('soundEnabled') ?? true;

    // Configurer les players pour une meilleure réactivité
    for (int i = 0; i < 10; i++) {
      _colorPlayers[i] = AudioPlayer();
      await _colorPlayers[i]!.setPlayerMode(PlayerMode.lowLatency);
    }
    _successPlayer = AudioPlayer();
    await _successPlayer!.setPlayerMode(PlayerMode.lowLatency);
    _failPlayer = AudioPlayer();
    await _failPlayer!.setPlayerMode(PlayerMode.lowLatency);
  }

  Future<void> setSoundEnabled(bool enabled) async {
    _soundEnabled = enabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('soundEnabled', enabled);
  }

  Future<void> playColorSound(int colorIndex) async {
    if (colorIndex < 0 || colorIndex >= 10) return;
    
    // Retour haptique
    HapticFeedback.lightImpact();
    
    // Jouer le son si activé
    if (_soundEnabled) {
      final player = _colorPlayers[colorIndex];
      if (player != null) {
        await player.stop();
        await player.play(AssetSource('sounds/tone_$colorIndex.wav'));
      }
    }
  }

  Future<void> playSuccess() async {
    HapticFeedback.mediumImpact();
    
    if (_soundEnabled && _successPlayer != null) {
      await _successPlayer!.stop();
      await _successPlayer!.play(AssetSource('sounds/success.wav'));
    }
  }

  Future<void> playFail() async {
    HapticFeedback.heavyImpact();
    
    if (_soundEnabled && _failPlayer != null) {
      await _failPlayer!.stop();
      await _failPlayer!.play(AssetSource('sounds/fail.wav'));
    }
  }

  void dispose() {
    for (final player in _colorPlayers.values) {
      player.dispose();
    }
    _successPlayer?.dispose();
    _failPlayer?.dispose();
  }
}
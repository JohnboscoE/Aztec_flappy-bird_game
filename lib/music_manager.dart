import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

class MusicManager {
  static final AudioPlayer _player = AudioPlayer();
  static bool _isPlaying = false;

  /// Call this after a user gesture on web (e.g., button press)
  static Future<void> playBackgroundMusic() async {
    if (_isPlaying) return; // Prevent multiple plays

    await _player.setReleaseMode(ReleaseMode.loop);

    try {
      if (kIsWeb) {
        // Try OGG first
        await _player.play(AssetSource("assets/music/flappy_music.ogg"));
      } else {
        // Mobile/Desktop prefers MP3
        await _player.play(AssetSource("assets/music/flappy_music.mp3"));
      }

      _isPlaying = true;
    } catch (e) {
      debugPrint("Music playback failed: $e");
    }
  }

  static Future<void> stopMusic() async {
    await _player.stop();
    _isPlaying = false;
  }

  static Future<void> pauseMusic() async {
    if (_isPlaying) {
      await _player.pause();
      _isPlaying = false;
    }
  }

  static Future<void> resumeMusic() async {
    if (!_isPlaying) {
      await _player.resume();
      _isPlaying = true;
    }
  }
}

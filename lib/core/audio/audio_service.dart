import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AudioCue {
  correct,
  wrong,
  ambience,
}

final audioServiceProvider = Provider<AudioService>((ref) => AudioService());

class AudioService {
  AudioService() : _player = AudioPlayer();

  final AudioPlayer _player;
  bool _initialized = false;

  Future<void> play(AudioCue cue) async {
    try {
      final assetPath = switch (cue) {
        AudioCue.correct => 'audio/correct.mp3',
        AudioCue.wrong => 'audio/wrong.mp3',
        AudioCue.ambience => 'audio/ambience.mp3',
      };

      await _player.play(AssetSource(assetPath));
    } catch (e) {
      // Audio playback failed silently - UI should not be affected
    }
  }

  Future<void> stopAmbience() async {
    try {
      await _player.stop();
    } catch (_) {}
  }

  void dispose() {
    _player.dispose();
  }
}

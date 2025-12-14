import 'package:just_audio/just_audio.dart';
import '../../data/models/audio_file_model.dart';

class AudioPlayerService {
  final AudioPlayer _audioPlayer = AudioPlayer();

  AudioPlayer get player => _audioPlayer;

  Stream<Duration> get positionStream => _audioPlayer.positionStream;
  Stream<Duration?> get durationStream => _audioPlayer.durationStream;
  Stream<PlayerState> get playerStateStream => _audioPlayer.playerStateStream;
  Stream<double> get speedStream => _audioPlayer.speedStream;
  Stream<double> get volumeStream => _audioPlayer.volumeStream;

  Future<void> setAudioSource(AudioFileModel audioFile) async {
    try {
      await _audioPlayer.setFilePath(audioFile.path);
    } catch (e) {
      throw Exception('Failed to load audio file: ${e.toString()}');
    }
  }

  Future<void> play() async {
    try {
      await _audioPlayer.play();
    } catch (e) {
      throw Exception('Failed to play: ${e.toString()}');
    }
  }

  Future<void> pause() async {
    try {
      await _audioPlayer.pause();
    } catch (e) {
      throw Exception('Failed to pause: ${e.toString()}');
    }
  }

  Future<void> stop() async {
    try {
      await _audioPlayer.stop();
    } catch (e) {
      throw Exception('Failed to stop: ${e.toString()}');
    }
  }

  Future<void> seek(Duration position) async {
    try {
      await _audioPlayer.seek(position);
    } catch (e) {
      throw Exception('Failed to seek: ${e.toString()}');
    }
  }

  Future<void> setSpeed(double speed) async {
    try {
      await _audioPlayer.setSpeed(speed);
    } catch (e) {
      throw Exception('Failed to set speed: ${e.toString()}');
    }
  }

  Future<void> setVolume(double volume) async {
    try {
      await _audioPlayer.setVolume(volume.clamp(0.0, 1.0));
    } catch (e) {
      throw Exception('Failed to set volume: ${e.toString()}');
    }
  }

  Future<Duration?> getDuration() async {
    return _audioPlayer.duration;
  }

  Duration get position => _audioPlayer.position;
  double get speed => _audioPlayer.speed;
  double get volume => _audioPlayer.volume;
  bool get playing => _audioPlayer.playing;

  Future<void> dispose() async {
    await _audioPlayer.dispose();
  }
}


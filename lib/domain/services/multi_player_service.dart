import '../../data/models/audio_file_model.dart';
import 'audio_player_service.dart';

class PlayerState {
  final AudioPlayerService service;
  final AudioFileModel audioFile;
  final String id;

  PlayerState({
    required this.service,
    required this.audioFile,
    required this.id,
  });
}

class MultiPlayerService {
  final Map<String, PlayerState> _players = {};

  Map<String, PlayerState> get players => Map.unmodifiable(_players);

  Future<String> addPlayer(AudioFileModel audioFile) async {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final service = AudioPlayerService();
    
    try {
      await service.setAudioSource(audioFile);
      final playerState = PlayerState(
        service: service,
        audioFile: audioFile,
        id: id,
      );
      _players[id] = playerState;
      return id;
    } catch (e) {
      await service.dispose();
      throw Exception('Failed to add player: ${e.toString()}');
    }
  }

  Future<void> removePlayer(String id) async {
    final playerState = _players[id];
    if (playerState != null) {
      await playerState.service.dispose();
      _players.remove(id);
    }
  }

  Future<void> playPlayer(String id) async {
    final playerState = _players[id];
    if (playerState != null) {
      await playerState.service.play();
    }
  }

  Future<void> pausePlayer(String id) async {
    final playerState = _players[id];
    if (playerState != null) {
      await playerState.service.pause();
    }
  }

  Future<void> stopPlayer(String id) async {
    final playerState = _players[id];
    if (playerState != null) {
      await playerState.service.stop();
    }
  }

  Future<void> setPlayerVolume(String id, double volume) async {
    final playerState = _players[id];
    if (playerState != null) {
      await playerState.service.setVolume(volume);
    }
  }

  Future<void> disposeAll() async {
    for (final playerState in _players.values) {
      await playerState.service.dispose();
    }
    _players.clear();
  }
}


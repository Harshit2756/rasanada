import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/audio_file_model.dart';
import '../../../data/services/multi_player_service.dart';

class PlayerStateModel {
  final String id;
  final AudioFileModel audioFile;
  final bool isPlaying;
  final double volume;
  final Duration position;
  final Duration duration;

  PlayerStateModel({
    required this.id,
    required this.audioFile,
    this.isPlaying = false,
    this.volume = 1.0,
    Duration? position,
    Duration? duration,
  })  : position = position ?? const Duration(seconds: 0),
        duration = duration ?? const Duration(seconds: 0);

  PlayerStateModel copyWith({
    String? id,
    AudioFileModel? audioFile,
    bool? isPlaying,
    double? volume,
    Duration? position,
    Duration? duration,
  }) {
    return PlayerStateModel(
      id: id ?? this.id,
      audioFile: audioFile ?? this.audioFile,
      isPlaying: isPlaying ?? this.isPlaying,
      volume: volume ?? this.volume,
      position: position ?? this.position,
      duration: duration ?? this.duration,
    );
  }
}

class MultiPlayerNotifier extends Notifier<Map<String, PlayerStateModel>> {
  MultiPlayerService? _service;

  @override
  Map<String, PlayerStateModel> build() {
    _service = MultiPlayerService();
    ref.onDispose(() {
      _service?.disposeAll();
    });
    return {};
  }

  Future<void> addPlayer(AudioFileModel audioFile) async {
    try {
      final id = await _service!.addPlayer(audioFile);
      state = {
        ...state,
        id: PlayerStateModel(
          id: id,
          audioFile: audioFile,
        ),
      };
    } catch (e) {
      // Handle error
    }
  }

  Future<void> removePlayer(String id) async {
    await _service!.removePlayer(id);
    final newState = Map<String, PlayerStateModel>.from(state);
    newState.remove(id);
    state = newState;
  }

  Future<void> togglePlayer(String id) async {
    final playerState = state[id];
    if (playerState != null) {
      if (playerState.isPlaying) {
        await _service!.pausePlayer(id);
      } else {
        await _service!.playPlayer(id);
      }
      state = {
        ...state,
        id: playerState.copyWith(isPlaying: !playerState.isPlaying),
      };
    }
  }

  Future<void> setPlayerVolume(String id, double volume) async {
    await _service!.setPlayerVolume(id, volume);
    final playerState = state[id];
    if (playerState != null) {
      state = {
        ...state,
        id: playerState.copyWith(volume: volume),
      };
    }
  }

  Future<void> stopPlayer(String id) async {
    await _service!.stopPlayer(id);
    final playerState = state[id];
    if (playerState != null) {
      state = {
        ...state,
        id: playerState.copyWith(isPlaying: false),
      };
    }
  }
}

final multiPlayerProvider =
    NotifierProvider<MultiPlayerNotifier, Map<String, PlayerStateModel>>(
  () => MultiPlayerNotifier(),
);


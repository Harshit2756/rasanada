import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import '../../../data/models/playback_state_model.dart';
import '../../../data/models/audio_file_model.dart';
import '../../../data/services/audio_player_service.dart';
import 'dart:async';

// Service provider
final audioPlayerServiceProvider = Provider<AudioPlayerService>((ref) {
  final service = AudioPlayerService();
  ref.onDispose(() {
    service.dispose();
  });
  return service;
});

// Notifier
class AudioPlayerNotifier extends Notifier<PlaybackState> {
  AudioPlayerService? _service;
  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<Duration?>? _durationSubscription;
  StreamSubscription<PlayerState>? _playerStateSubscription;

  @override
  PlaybackState build() {
    _service = ref.read(audioPlayerServiceProvider);
    _setupListeners();
    return PlaybackState.initial();
  }

  void _setupListeners() {
    _positionSubscription = _service!.positionStream.listen((position) {
      state = state.copyWith(position: position);
    });

    _durationSubscription = _service!.durationStream.listen((duration) {
      if (duration != null) {
        state = state.copyWith(duration: duration);
      }
    });

    _playerStateSubscription = _service!.playerStateStream.listen((playerState) {
      PlaybackStatus status;
      if (playerState.processingState == ProcessingState.loading) {
        status = PlaybackStatus.loading;
      } else if (playerState.playing) {
        status = PlaybackStatus.playing;
      } else if (playerState.processingState == ProcessingState.ready) {
        status = PlaybackStatus.paused;
      } else {
        status = PlaybackStatus.stopped;
      }
      state = state.copyWith(status: status);
    });
  }

  Future<void> loadAudio(AudioFileModel audioFile) async {
    try {
      state = state.copyWith(
        status: PlaybackStatus.loading,
        errorMessage: null,
      );
      await _service!.setAudioSource(audioFile);
      final duration = await _service!.getDuration();
      state = state.copyWith(
        currentFile: audioFile,
        duration: duration ?? Duration.zero,
        status: PlaybackStatus.paused,
      );
    } catch (e) {
      state = state.copyWith(
        status: PlaybackStatus.error,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> play() async {
    try {
      await _service!.play();
    } catch (e) {
      state = state.copyWith(
        status: PlaybackStatus.error,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> pause() async {
    try {
      await _service!.pause();
    } catch (e) {
      state = state.copyWith(
        status: PlaybackStatus.error,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> stop() async {
    try {
      await _service!.stop();
      state = state.copyWith(
        status: PlaybackStatus.stopped,
        position: Duration.zero,
      );
    } catch (e) {
      state = state.copyWith(
        status: PlaybackStatus.error,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> seek(Duration position) async {
    try {
      await _service!.seek(position);
      state = state.copyWith(position: position);
    } catch (e) {
      state = state.copyWith(
        status: PlaybackStatus.error,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> setSpeed(double speed) async {
    try {
      await _service!.setSpeed(speed);
      state = state.copyWith(speed: speed);
    } catch (e) {
      state = state.copyWith(
        status: PlaybackStatus.error,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> setVolume(double volume) async {
    try {
      await _service!.setVolume(volume);
      state = state.copyWith(volume: volume);
    } catch (e) {
      state = state.copyWith(
        status: PlaybackStatus.error,
        errorMessage: e.toString(),
      );
    }
  }

  void setQueue(List<AudioFileModel> queue, int currentIndex) {
    state = state.copyWith(
      queue: queue,
      currentIndex: currentIndex,
    );
  }

  Future<void> next() async {
    if (state.hasNext && state.nextFile != null) {
      final nextIndex = state.currentIndex + 1;
      await loadAudio(state.nextFile!);
      state = state.copyWith(currentIndex: nextIndex);
    }
  }

  Future<void> previous() async {
    if (state.hasPrevious && state.previousFile != null) {
      final prevIndex = state.currentIndex - 1;
      await loadAudio(state.previousFile!);
      state = state.copyWith(currentIndex: prevIndex);
    }
  }

  void dispose() {
    _positionSubscription?.cancel();
    _durationSubscription?.cancel();
    _playerStateSubscription?.cancel();
  }
}

// Provider
final audioPlayerProvider = NotifierProvider<AudioPlayerNotifier, PlaybackState>(
  () => AudioPlayerNotifier(),
);


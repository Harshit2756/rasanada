import 'audio_file_model.dart';

enum PlaybackStatus { stopped, playing, paused, loading, error }

class PlaybackState {
  final AudioFileModel? currentFile;
  final PlaybackStatus status;
  final Duration position;
  final Duration duration;
  final double speed;
  final double volume;
  final String? errorMessage;
  final int currentIndex;
  final List<AudioFileModel> queue;

  const PlaybackState({
    this.currentFile,
    this.status = PlaybackStatus.stopped,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.speed = 1.0,
    this.volume = 1.0,
    this.errorMessage,
    this.currentIndex = -1,
    this.queue = const [],
  });

  bool get isPlaying => status == PlaybackStatus.playing;
  bool get isPaused => status == PlaybackStatus.paused;
  bool get isStopped => status == PlaybackStatus.stopped;
  bool get isLoading => status == PlaybackStatus.loading;
  bool get hasError => status == PlaybackStatus.error;

  double get progress {
    if (duration.inMilliseconds == 0) return 0.0;
    return position.inMilliseconds / duration.inMilliseconds;
  }

  Duration get remaining => duration - position;

  bool get hasNext => currentIndex >= 0 && currentIndex < queue.length - 1;
  bool get hasPrevious => currentIndex > 0;

  AudioFileModel? get nextFile {
    if (!hasNext) return null;
    return queue[currentIndex + 1];
  }

  AudioFileModel? get previousFile {
    if (!hasPrevious) return null;
    return queue[currentIndex - 1];
  }

  PlaybackState copyWith({
    AudioFileModel? currentFile,
    PlaybackStatus? status,
    Duration? position,
    Duration? duration,
    double? speed,
    double? volume,
    String? errorMessage,
    int? currentIndex,
    List<AudioFileModel>? queue,
  }) {
    return PlaybackState(
      currentFile: currentFile ?? this.currentFile,
      status: status ?? this.status,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      speed: speed ?? this.speed,
      volume: volume ?? this.volume,
      errorMessage: errorMessage ?? this.errorMessage,
      currentIndex: currentIndex ?? this.currentIndex,
      queue: queue ?? this.queue,
    );
  }

  static PlaybackState initial() {
    return const PlaybackState();
  }
}

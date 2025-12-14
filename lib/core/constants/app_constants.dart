class AppConstants {
  // Audio file extensions
  static const List<String> supportedAudioFormats = ['mp3', 'wav', 'aac', 'm4a', 'flac', 'ogg', 'wma'];

  // Playback speed presets
  static const List<double> speedPresets = [0.25, 0.5, 0.75, 1.0, 1.25, 1.5, 2.0];

  // Speed limits
  static const double minSpeed = 0.25;
  static const double maxSpeed = 16.0;

  // Default values
  static const double defaultVolume = 1.0;
  static const double defaultSpeed = 1.0;

  // UI constants
  static const Duration progressUpdateInterval = Duration(milliseconds: 100);
  static const Duration seekDebounceDuration = Duration(milliseconds: 300);
}

---
name: ""
overview: ""
todos: []
---

---

name: Audio Player App with MVVM

overview: Build a Flutter audio player app with Riverpod and MVVM architecture supporting single/multiple file playback, playlist management, playback controls, progress tracking, custom speed control, background playback, audio visualization, metadata extraction, playlist persistence, and loop/repeat functionality.

todos:

  - id: setup-packages

content: Add required packages to pubspec.yaml (just_audio, file_picker, path_provider, permission_handler, rxdart)

status: completed

  - id: configure-android-permissions

content: Configure Android permissions in AndroidManifest.xml (READ_EXTERNAL_STORAGE, WRITE_EXTERNAL_STORAGE for Android < 13, READ_MEDIA_AUDIO for Android 13+), update minSdk to 21+ in build.gradle.kts, add queries for file access

status: completed

note: AndroidManifest.xml updated with permissions and queries. Note: build.gradle.kts minSdk update was rejected by user - may need manual update to 21+

dependencies:

      - setup-packages
  - id: configure-ios-permissions

content: Add iOS permissions to Info.plist (NSMicrophoneUsageDescription, NSPhotoLibraryUsageDescription if needed), configure background modes for audio playback

status: completed

dependencies:

      - setup-packages
  - id: configure-windows-permissions

content: Configure Windows permissions in runner/main.cpp if needed, ensure file access capabilities

status: pending

dependencies:

      - setup-packages
  - id: create-folder-structure

content: Create MVVM folder structure (core, data, domain, presentation) with all subdirectories

status: completed

  - id: create-models

content: "Create data models: AudioFileModel, PlaylistModel, PlaybackStateModel"

status: completed

dependencies:

      - create-folder-structure
  - id: create-repository

content: Implement AudioRepository for file operations and metadata extraction

status: completed

dependencies:

      - create-models
  - id: implement-audio-service

content: Create AudioPlayerService wrapping just_audio for single file playback

status: completed

dependencies:

      - create-repository
  - id: create-multi-player-service

content: Create MultiPlayerService to manage multiple simultaneous AudioPlayer instances

status: completed

dependencies:

      - implement-audio-service
  - id: create-riverpod-providers

content: "Set up Riverpod 3.x providers using NotifierProvider pattern: audioPlayerProvider (NotifierProvider<AudioPlayerNotifier, PlaybackState>), playlistProvider (NotifierProvider<PlaylistNotifier, List<AudioFile>>), multiPlayerProvider (NotifierProvider<MultiPlayerNotifier, Map<String, PlayerState>>), filePickerProvider (AsyncNotifierProvider<FilePickerNotifier, List<AudioFile>>), audioPlayerServiceProvider (Provider<AudioPlayerService>)"

status: completed

dependencies:

      - create-multi-player-service
  - id: implement-audio-player-notifier

content: "Create AudioPlayerNotifier extends Notifier<PlaybackState> with build() method returning initial state, and methods: play(), pause(), stop(), seek(), setSpeed(), next(), previous()"

status: completed

dependencies:

      - create-riverpod-providers
  - id: implement-playlist-notifier

content: "Create PlaylistNotifier extends Notifier<List<AudioFile>> with methods: addFile(), removeFile(), reorderFiles(), clearPlaylist()"

status: completed

dependencies:

      - create-riverpod-providers
  - id: implement-multi-player-notifier

content: "Create MultiPlayerNotifier extends Notifier<Map<String, PlayerState>> with methods: addPlayer(), removePlayer(), togglePlayer(), setVolume()"

status: completed

dependencies:

      - create-riverpod-providers
  - id: implement-file-picker-notifier

content: "Create FilePickerNotifier extends AsyncNotifier<List<AudioFile>> with build() method for async file loading, and method: pickFiles()"

status: completed

dependencies:

      - create-riverpod-providers
  - id: build-ui-components

content: "Create UI widgets: playback_controls.dart (using ref.watch/ref.read), progress_slider.dart (with StreamBuilder for position), speed_control.dart (dropdown + custom input)"

status: completed

dependencies:

      - implement-audio-player-notifier
      - implement-playlist-notifier
  - id: implement-player-screen

content: Build AudioPlayerScreen using ConsumerWidget, ref.watch(audioPlayerProvider), ref.read(audioPlayerProvider.notifier) for controls, with progress tracking and speed control

status: completed

dependencies:

      - build-ui-components
  - id: implement-playlist

content: Create PlaylistScreen with ConsumerWidget, ref.watch(playlistProvider), drag-and-drop reordering, add/remove functionality

status: completed

dependencies:

      - implement-player-screen
  - id: implement-multi-player-ui

content: Create MultiPlayerScreen with list of active players, individual controls per player using ref.watch(multiPlayerProvider), volume sliders

status: completed

dependencies:

      - implement-multi-player-notifier
      - implement-playlist
  - id: integrate-file-picker

content: Implement file picker integration in FilePickerScreen using ref.watch(filePickerProvider), handle async loading states, validate audio files

status: completed

dependencies:

      - implement-file-picker-notifier
      - implement-multi-player-ui
  - id: add-permissions

content: Implement runtime permission requests using permission_handler, handle Android 13+ READ_MEDIA_AUDIO vs older READ_EXTERNAL_STORAGE, request permissions on app start with user-friendly dialogs, handle permission denied states gracefully

status: pending

dependencies:

      - integrate-file-picker
      - configure-android-permissions
      - configure-ios-permissions
  - id: update-main-dart

content: Update main.dart to use ProviderScope widget wrapping MaterialApp for Riverpod 3.x

status: completed

dependencies:

      - add-permissions
  - id: polish-and-test

content: Add error handling with AsyncValue, loading states, UI polish, test all features including simultaneous playback

status: in_progress

dependencies:

      - update-main-dart

note: Core functionality implemented. Error handling and AsyncValue patterns are in place. Testing and final polish needed.

  - id: implement-runtime-permissions

content: Implement runtime permission requests on app start using permission_helper, show user-friendly dialogs, handle permission denied states with option to open settings, integrate with file picker flow

status: pending

dependencies:

      - add-permissions

      - update-main-dart

  - id: implement-background-audio

content: Add background audio playback support using audio_service package, implement media notification controls, handle audio focus, support lock screen controls

status: pending

dependencies:

      - implement-audio-service

      - implement-audio-player-notifier

note: Requires audio_service package. Need to configure Android foreground service and iOS background modes.

  - id: implement-metadata-extraction

content: Add audio metadata extraction using flutter_media_metadata or similar package, extract title, artist, album, artwork, duration from audio files, update AudioFileModel with extracted metadata

status: pending

dependencies:

      - create-models

      - create-repository

note: Consider using flutter_media_metadata or just_audio's built-in metadata support.

  - id: implement-playlist-persistence

content: Implement playlist persistence using shared_preferences or hive, save playlists to local storage, load playlists on app start, add save/load functionality to PlaylistNotifier

status: pending

dependencies:

      - implement-playlist-notifier

      - create-models

note: Use shared_preferences for simple storage or hive for more complex data structures.

  - id: implement-audio-visualization

content: Add audio visualization using audioplayers visualization or custom FFT analysis, create visualization widget with waveform or spectrum display, integrate with audio player screen

status: pending

dependencies:

      - implement-audio-service

      - build-ui-components

note: May require additional packages like flutter_fft or use just_audio's built-in visualization if available.

  - id: implement-loop-feature

content: Add loop/repeat functionality to both single audio player and multi-player, add loop modes (none, single, all), update PlaybackState model with loop mode, add loop toggle UI controls

status: pending

dependencies:

      - implement-audio-player-notifier

      - implement-multi-player-notifier

      - build-ui-components

note: Loop modes: none (default), single (repeat current), all (repeat playlist/queue).

---

# Audio Player App - Complete Implementation Plan

## Overview

Build a feature-rich audio player app using Flutter with Riverpod state management and MVVM architecture. The app will support single file playback, simultaneous multi-file playback, playlist management, advanced playback controls, background audio playback, audio visualization, metadata extraction, playlist persistence, and loop/repeat functionality.

## Architecture

### Folder Structure

```
lib/
├── main.dart
├── core/
│   ├── constants/
│   │   └── app_constants.dart
│   ├── theme/
│   │   └── app_theme.dart
│   └── utils/
│       ├── audio_utils.dart
│       └── permission_helper.dart
├── data/
│   ├── models/
│   │   ├── audio_file_model.dart
│   │   ├── playlist_model.dart
│   │   └── playback_state_model.dart
│   └── repositories/
│       └── audio_repository.dart
├── domain/
│   ├── services/
│   │   ├── audio_player_service.dart
│   │   ├── playlist_service.dart
│   │   └── multi_player_service.dart
│   └── providers/
│       ├── audio_player_provider.dart (contains AudioPlayerNotifier + notifierProvider)
│       ├── playlist_provider.dart (contains PlaylistNotifier + notifierProvider)
│       ├── multi_player_provider.dart (contains MultiPlayerNotifier + notifierProvider)
│       └── file_picker_provider.dart (contains FilePickerNotifier + asyncNotifierProvider)
└── presentation/
    ├── features/
    │   ├── audio_player/
    │   │   └── view/
    │   │       ├── audio_player_screen.dart (ConsumerWidget using ref.watch/ref.read)
    │   │       └── widgets/
    │   │           ├── playback_controls.dart
    │   │           ├── progress_slider.dart
    │   │           └── speed_control.dart
    │   ├── playlist/
    │   │   └── view/
    │   │       ├── playlist_screen.dart (ConsumerWidget)
    │   │       └── widgets/
    │   │           └── playlist_item.dart
    │   ├── file_picker/
    │   │   └── view/
    │   │       └── file_picker_screen.dart (ConsumerWidget with AsyncValue handling)
    │   └── multi_player/
    │       └── view/
    │           ├── multi_player_screen.dart
    │           └── widgets/
    │               └── player_control_tile.dart
    └── shared/
        └── widgets/
            └── audio_file_tile.dart
```

## Required Packages

Add to `pubspec.yaml`:

**Core Packages:**

- `just_audio: ^0.10.5` - Advanced audio player with better control
- `file_picker: ^10.3.7` - File selection from device (latest stable)
- `path_provider: ^2.1.5` - File path utilities
- `permission_handler: ^12.0.1` - Storage permissions (latest stable)
- `rxdart: ^0.28.0` - Reactive extensions (for audio streams)
- `path: ^1.9.1` - Path manipulation utilities

**Additional Packages (for new features):**

- `audio_service: ^0.18.11` - Background audio playback and media controls
- `shared_preferences: ^2.2.3` - Playlist persistence (or `hive: ^2.2.3` for more complex storage)
- `flutter_media_metadata: ^1.0.0` - Audio metadata extraction (or use just_audio's built-in support)

**Note:** Check latest versions at pub.dev before implementation. Versions listed are compatible with Flutter 3.10.4+.

## Platform Requirements

- **Android:** minSdk 21+ (Android 5.0+), targetSdk 34 (Android 14)
- **iOS:** iOS 12.0+ (iPhone 5s and later)
- **Windows:** Windows 10+ (1903 or later)
- **macOS:** macOS 10.14+ (Mojave or later)
- **Linux:** Any modern Linux distribution

## Implementation Details

### 1. Data Layer

**Models:**

- `AudioFileModel`: Represents an audio file with metadata (path, title, duration, etc.)
- `PlaylistModel`: Contains list of audio files and playback order
- `PlaybackStateModel`: Current playback state (playing, paused, stopped, position, speed)

**Repository:**

- `AudioRepository`: Handles file operations, metadata extraction, and file validation

### 2. Domain Layer

**Services:**

- `AudioPlayerService`: Wraps `just_audio` player, handles single file playback
- `PlaylistService`: Manages playlist operations (add, remove, reorder)
- `MultiPlayerService`: Manages multiple simultaneous audio players

**Providers (Riverpod 3.x - Latest Patterns):**

- `audioPlayerProvider`: `notifierProvider` using `Notifier<PlaybackState>` for single player state
- `playlistProvider`: `notifierProvider` using `Notifier<List<AudioFile>>` for playlist management
- `multiPlayerProvider`: `notifierProvider` using `Notifier<Map<String, AudioPlayer>>` for simultaneous playback
- `audioPlayerServiceProvider`: `Provider<AudioPlayerService>` for service instance (singleton)
- Use `Notifier` class instead of `StateNotifier` (Riverpod 3.x pattern)
- Use `notifierProvider` instead of `StateNotifierProvider`
- For async operations, use `AsyncNotifier` with `asyncNotifierProvider`

### 3. Presentation Layer

**ViewModels (Using Riverpod 3.x Notifiers):**

- `AudioPlayerNotifier`: Extends `Notifier<PlaybackState>` - manages playback state, controls, progress, speed
- `PlaylistNotifier`: Extends `Notifier<List<AudioFile>>` - handles playlist operations and navigation
- `MultiPlayerNotifier`: Extends `Notifier<Map<String, PlayerState>>` - manages multiple simultaneous players
- `FilePickerNotifier`: Extends `AsyncNotifier<List<AudioFile>>` - manages file selection and validation (async)

**Views:**

- `AudioPlayerScreen`: Main player UI with controls, progress, speed selector
- `PlaylistScreen`: List of audio files with add/remove/reorder
- `FilePickerScreen`: File selection interface

### 4. Key Features Implementation

**Single File Playback:**

- Use `just_audio` AudioPlayer instance
- Play/pause/stop controls
- Next/previous navigation within playlist
- Progress slider with seek functionality
- Position and duration display

**Speed Control:**

- Preset speeds: 0.25x, 0.5x, 0.75x, 1.0x, 1.25x, 1.5x, 2.0x
- Custom speed input (0.25x - 16.0x range)
- Speed selector widget with dropdown and custom input field

**Multiple Simultaneous Playback:**

- Maintain multiple `AudioPlayer` instances
- Each player has independent controls (play/pause/volume)
- Track active players in `MultiPlayerService`
- UI shows list of active players with individual controls

**Playlist Management:**

- Add files via file picker
- Remove files from playlist
- Reorder files (drag and drop)
- Save/load playlists 

**Progress Tracking:**

- Real-time position updates using `StreamBuilder`
- Progress bar with seek capability
- Time remaining display
- Auto-update every 100ms

**Loop/Repeat Functionality:**

- Loop modes: None, Single (repeat current track), All (repeat playlist)
- Loop toggle in audio player controls
- Loop support for multi-player (each player can have independent loop setting)
- Visual indicator for active loop mode

**Background Audio Playback:**

- Continue playback when app is in background
- Media notification controls (play, pause, next, previous)
- Lock screen controls
- Audio focus management
- Foreground service for Android

**Audio Metadata Extraction:**

- Extract title, artist, album, genre from audio files
- Extract album artwork/cover art
- Display metadata in player UI
- Cache metadata for better performance

**Playlist Persistence:**

- Save playlists to local storage
- Load playlists on app startup
- Export/import playlist functionality
- Multiple playlist support

**Audio Visualization:**

- Real-time waveform visualization
- Spectrum analyzer (optional)
- Visual feedback during playback
- Customizable visualization styles

### 5. UI Components

**Playback Controls:**

- Previous/Play-Pause/Next buttons
- Large play/pause button in center
- line progress indicator

**Progress Slider:**

- Custom slider with time labels
- Seek on drag
- Smooth updates

**Speed Control:**

- Dropdown for preset speeds
- Text field for custom speed
- Validation (0.25x - 16.0x)

**Multi-Player View:**

- List of active players
- Individual play/pause/stop buttons
- Volume sliders per player
- Remove player option

### 6. Permissions & File Handling

- Request storage permissions on app start
- Validate selected files (audio format check)
- Handle file path resolution
- Error handling for missing/corrupted files

### 7. State Management Flow (Riverpod 3.x)

```
User Action → ConsumerWidget → ref.read(provider.notifier).method()
                ↓
            Notifier updates state
                ↓
            ref.watch(provider) triggers rebuild
                ↓
            UI Rebuild (ConsumerWidget)
```

**Key Patterns:**

- `ConsumerWidget` for widgets that need to watch providers
- `ref.watch(provider)` to read state and rebuild on changes
- `ref.read(provider.notifier)` to call methods on Notifier
- `ref.listen(provider, callback)` for side effects
- `AsyncValue` for handling async states (loading, data, error)

## Implementation Order

1. Setup packages and folder structure
2. **Configure platform-specific permissions and settings (Android, iOS, Windows)**
3. Create models and repository
4. Implement AudioPlayerService (single file)
5. Create Riverpod 3.x providers (using Notifier/AsyncNotifier pattern)
6. Build AudioPlayerNotifier (extends Notifier)
7. Create UI components (controls, progress, speed)
8. Implement playlist functionality
9. Add multi-player support
10. Integrate file picker
11. Add permissions handling (runtime permission requests)
12. Polish UI and error handling

## Platform-Specific Configurations

### Android Configuration

**1. Update `android/app/build.gradle.kts`:**

```kotlin
android {
    defaultConfig {
        minSdk = 21  // Required for just_audio and file_picker
        targetSdk = 34  // Latest Android version
        // ... other config
    }
}
```

**2. Update `android/app/src/main/AndroidManifest.xml`:**

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <!-- Permissions for Android 12 and below -->
    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" 
                     android:maxSdkVersion="32" />
    <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" 
                     android:maxSdkVersion="32" />
    
    <!-- Permission for Android 13+ -->
    <uses-permission android:name="android.permission.READ_MEDIA_AUDIO" />
    
    <!-- Internet permission (if needed for metadata) -->
    <uses-permission android:name="android.permission.INTERNET" />
    
    <!-- Audio focus for background playback -->
    <uses-permission android:name="android.permission.WAKE_LOCK" />
    
    <application
        android:requestLegacyExternalStorage="true"
        android:usesCleartextTraffic="true">
        
        <!-- Queries for file access (Android 11+) -->
        <queries>
            <intent>
                <action android:name="android.intent.action.VIEW" />
                <data android:mimeType="audio/*" />
            </intent>
            <intent>
                <action android:name="android.intent.action.PICK" />
                <data android:mimeType="audio/*" />
            </intent>
        </queries>
        
        <!-- ... rest of application config -->
    </application>
</manifest>
```

**3. Update `android/build.gradle.kts` (if needed):**

```kotlin
buildscript {
    ext.kotlin_version = '1.9.0'  // Ensure compatible Kotlin version
    // ... other config
}
```

### iOS Configuration

**Update `ios/Runner/Info.plist`:**

```xml
<key>NSMicrophoneUsageDescription</key>
<string>This app needs access to microphone for audio recording features (if applicable)</string>

<key>NSPhotoLibraryUsageDescription</key>
<string>This app needs access to photo library to select audio files</string>

<!-- Background audio playback -->
<key>UIBackgroundModes</key>
<array>
    <string>audio</string>
</array>

<!-- Required for file access -->
<key>LSSupportsOpeningDocumentsInPlace</key>
<true/>
<key>UIFileSharingEnabled</key>
<true/>
```

**Update `ios/Podfile` (if needed):**

```ruby
platform :ios, '12.0'  # Minimum iOS version for packages
```

### Windows Configuration

**Update `windows/runner/main.cpp` (if needed):**

- Windows typically doesn't require special permissions for file access
- Ensure app has file system access capabilities

**Update `windows/runner/Runner.rc` (if needed):**

- Add file association for audio files if needed

### Package-Specific Requirements

**just_audio:**

- Android: minSdk 21+, requires audio focus permissions
- iOS: iOS 12.0+, requires background audio mode
- Windows: No special requirements

**file_picker:**

- Android: minSdk 21+, requires storage permissions (varies by Android version)
- iOS: iOS 12.0+, requires photo library permission
- Windows: No special requirements

**permission_handler:**

- Android: Requires specific permissions in AndroidManifest.xml
- iOS: Requires usage descriptions in Info.plist
- Windows: No special requirements

**path_provider:**

- All platforms: Works out of the box, no special configuration needed

## Testing Checklist

**Android Testing:**

- [ ] Test on Android 11 (API 30) - Scoped storage
- [ ] Test on Android 12 (API 31) - Legacy storage
- [ ] Test on Android 13+ (API 33+) - READ_MEDIA_AUDIO permission
- [ ] Test file picker with different audio formats
- [ ] Test background audio playback
- [ ] Test multiple simultaneous players

**iOS Testing:**

- [ ] Test on iOS 12.0+
- [ ] Test file picker with Files app
- [ ] Test background audio playback
- [ ] Test permission dialogs

**Windows Testing:**

- [ ] Test file picker
- [ ] Test audio playback
- [ ] Test multiple simultaneous players

## Technical Considerations

- Use `just_audio` for better control over playback
- Implement proper disposal of audio players
- Handle background playback using `audio_service` package
- Use `StreamBuilder` for real-time position updates
- Implement proper error handling and user feedback
- Add loading states for file operations
- Optimize memory usage for multiple players
- Handle platform-specific permission requests (Android 13+ uses different permissions)
- Test on multiple Android versions (especially permission changes in Android 11, 12, 13+)
- Request permissions on app start with clear explanations
- Implement loop logic in both single and multi-player modes
- Cache extracted metadata to avoid repeated file reads
- Use efficient storage solution for playlist persistence (shared_preferences for simple, hive for complex)
- Optimize audio visualization to avoid performance issues
- Handle audio focus properly for background playback
- Implement foreground service for Android background playback
- Configure iOS background modes correctly for audio playback
- Request permissions on app start with clear explanations
- Implement loop logic in both single and multi-player modes
- Cache extracted metadata to avoid repeated file reads
- Use efficient storage solution for playlist persistence (shared_preferences for simple, hive for complex)
- Optimize audio visualization to avoid performance issues
- Handle audio focus properly for background playback

## Riverpod 3.x Provider Patterns

**Modern Provider Types:**

- `Provider<T>`: For simple values/services (e.g., `AudioPlayerService`)
- `notifierProvider`: For state management using `Notifier<T>` class
- `asyncNotifierProvider`: For async state using `AsyncNotifier<T>` class
- `FutureProvider<T>`: For one-time async operations
- `StreamProvider<T>`: For stream-based data

**Example Implementation Pattern:**

```dart
// Notifier class (replaces StateNotifier)
class AudioPlayerNotifier extends Notifier<PlaybackState> {
  @override
  PlaybackState build() => PlaybackState.initial();
  
  void play() { /* update state */ }
  void pause() { /* update state */ }
}

// Provider (replaces StateNotifierProvider)
final audioPlayerProvider = NotifierProvider<AudioPlayerNotifier, PlaybackState>(
  () => AudioPlayerNotifier(),
);
```

**Usage in Widgets:**

```dart
// Watch state
final state = ref.watch(audioPlayerProvider);

// Read notifier to call methods
ref.read(audioPlayerProvider.notifier).play();

// Listen to changes
ref.listen(audioPlayerProvider, (previous, next) { /* handle change */ });
```
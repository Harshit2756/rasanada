lib/
├── core/                           # Shared utilities (no feature logic)
│   ├── theme/                      # App colors/styles
│   ├── constants/                  # Strings, API keys, assets
│   ├── utils/                      # format_duration.dart, validators.dart
│   └── widgets/                    # Global components (CustomButton, etc.)
│
├── data/                           # Global Data Layer (Infrastructure)
│   ├── models/                     # Shared models (AudioTrack, Playlist)
│   ├── datasources/                # Local DB (Isar), File System access
│   ├── repositories/               # Implementation of data fetching/saving
│   └── services/                   # Global Audio Service (audio_service/just_audio)
│
├── features/                       # The "Business" Features
│   ├── playlist/                   # Playlist Management
│   │   ├── providers/              # PlaylistNotifier (Riverpod)
│   │   ├── views/                  # PlaylistScreen, CreatePlaylistScreen
│   │   ├── widgets/                # PlaylistCard, ReorderableList
│   │   └── models/                 # Feature-specific logic (Optional)
│   │
│   ├── player_single/              # Main UI for one track
│   │   ├── providers/              # SinglePlayerNotifier
│   │   ├── views/                  # ExpandedPlayerView
│   │   └── widgets/                # ProgressBar, PlayPauseButton, SpeedSlider
│   │
│   ├── player_multi/               # Multiple Simultaneous Playback
│   │   ├── providers/              # MultiPlayerNotifier (List of players)
│   │   ├── views/                  # MixerScreen
│   │   └── widgets/                # IndividualPlayerTile, VolumeMixer
│   │
│   └── metadata_editor/            # (Optional) Feature to edit tags
│
├── main.dart                       # Initialization (AudioService/ProviderScope)
└── app.dart                        # MaterialApp & Router configuration
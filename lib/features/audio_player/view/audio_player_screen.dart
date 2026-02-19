import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rasanada/features/audio_player/viewmodel/audio_player_provider.dart';
import 'widgets/playback_controls.dart';
import 'widgets/progress_slider.dart';
import 'widgets/speed_control.dart';

class AudioPlayerScreen extends ConsumerWidget {
  const AudioPlayerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playbackState = ref.watch(audioPlayerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Audio Player'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Current file info
            if (playbackState.currentFile != null) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        playbackState.currentFile!.displayName,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      if (playbackState.currentFile!.artist != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          playbackState.currentFile!.artist!,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],

            // Progress slider
            const ProgressSlider(),
            const SizedBox(height: 32),

            // Playback controls
            const PlaybackControls(),
            const SizedBox(height: 32),

            // Speed control
            const SpeedControl(),

            // Error message
            if (playbackState.hasError && playbackState.errorMessage != null) ...[
              const SizedBox(height: 16),
              Card(
                color: Colors.red.shade100,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    playbackState.errorMessage!,
                    style: TextStyle(color: Colors.red.shade900),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}


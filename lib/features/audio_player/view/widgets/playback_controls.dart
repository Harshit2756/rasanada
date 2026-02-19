import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rasanada/features/audio_player/viewmodel/audio_player_provider.dart';

class PlaybackControls extends ConsumerWidget {
  const PlaybackControls({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playbackState = ref.watch(audioPlayerProvider);
    final notifier = ref.read(audioPlayerProvider.notifier);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Previous button
        IconButton(
          icon: const Icon(Icons.skip_previous, size: 32),
          onPressed: playbackState.hasPrevious
              ? () => notifier.previous()
              : null,
          tooltip: 'Previous',
        ),
        const SizedBox(width: 16),
        // Play/Pause button
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Theme.of(context).colorScheme.primary,
          ),
          child: IconButton(
            icon: Icon(
              playbackState.isPlaying ? Icons.pause : Icons.play_arrow,
              size: 48,
              color: Colors.white,
            ),
            onPressed: () {
              if (playbackState.isPlaying) {
                notifier.pause();
              } else {
                notifier.play();
              }
            },
            tooltip: playbackState.isPlaying ? 'Pause' : 'Play',
          ),
        ),
        const SizedBox(width: 16),
        // Next button
        IconButton(
          icon: const Icon(Icons.skip_next, size: 32),
          onPressed: playbackState.hasNext ? () => notifier.next() : null,
          tooltip: 'Next',
        ),
      ],
    );
  }
}


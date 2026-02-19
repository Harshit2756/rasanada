import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rasanada/features/audio_player/viewmodel/audio_player_provider.dart';
import 'package:rasanada/features/playlist/viewmodel/playlist_provider.dart';

import 'widgets/playlist_item.dart';

class PlaylistScreen extends ConsumerWidget {
  const PlaylistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playlist = ref.watch(playlistProvider);
    final playlistNotifier = ref.read(playlistProvider.notifier);
    final audioPlayerNotifier = ref.read(audioPlayerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Playlist'),
        actions: [
          if (playlist.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear_all),
              onPressed: () {
                playlistNotifier.clearPlaylist();
              },
              tooltip: 'Clear Playlist',
            ),
        ],
      ),
      body: playlist.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.music_note,
                    size: 64,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No audio files in playlist',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Add files using the file picker',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey.shade500,
                        ),
                  ),
                ],
              ),
            )
          : ReorderableListView.builder(
              itemCount: playlist.length,
              onReorder: (oldIndex, newIndex) {
                playlistNotifier.reorderFiles(oldIndex, newIndex);
              },
              itemBuilder: (context, index) {
                final audioFile = playlist[index];
                return PlaylistItem(
                  key: ValueKey(audioFile.id),
                  audioFile: audioFile,
                  index: index,
                  onTap: () async {
                    await audioPlayerNotifier.loadAudio(audioFile);
                    audioPlayerNotifier.setQueue(playlist, index);
                    if (context.mounted) {
                      Navigator.of(context).pop();
                    }
                  },
                  onRemove: () {
                    playlistNotifier.removeFile(audioFile);
                  },
                );
              },
            ),
    );
  }
}


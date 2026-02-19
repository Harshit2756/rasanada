import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rasanada/features/file_picker/viewmodel/file_picker_provider.dart';
import 'package:rasanada/features/multi_player/viewmodel/multi_player_provider.dart';
import 'widgets/player_control_tile.dart';

class MultiPlayerScreen extends ConsumerWidget {
  const MultiPlayerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final multiPlayerState = ref.watch(multiPlayerProvider);
    final multiPlayerNotifier = ref.read(multiPlayerProvider.notifier);
    final filePickerNotifier = ref.read(filePickerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Multi Player')),
      body: multiPlayerState.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.queue_music, size: 64, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  Text('No active players', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey.shade600)),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: () async {
                      await filePickerNotifier.pickFiles();
                      final files = ref.read(filePickerProvider).value ?? [];
                      for (final file in files) {
                        await multiPlayerNotifier.addPlayer(file);
                      }
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add Player'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: multiPlayerState.length,
              itemBuilder: (context, index) {
                final entry = multiPlayerState.entries.elementAt(index);
                final playerState = entry.value;
                return PlayerControlTile(
                  playerState: playerState,
                  onToggle: () => multiPlayerNotifier.togglePlayer(playerState.id),
                  onStop: () => multiPlayerNotifier.stopPlayer(playerState.id),
                  onVolumeChanged: (volume) => multiPlayerNotifier.setPlayerVolume(playerState.id, volume),
                  onRemove: () => multiPlayerNotifier.removePlayer(playerState.id),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await filePickerNotifier.pickFiles();
          final files = ref.read(filePickerProvider).value ?? [];
          for (final file in files) {
            await multiPlayerNotifier.addPlayer(file);
          }
        },
        tooltip: 'Add Player',
        child: const Icon(Icons.add),
      ),
    );
  }
}

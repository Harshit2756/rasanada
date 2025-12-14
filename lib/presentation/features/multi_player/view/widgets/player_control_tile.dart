import 'package:flutter/material.dart';
import '../../../../../domain/providers/multi_player_provider.dart';

class PlayerControlTile extends StatelessWidget {
  final PlayerStateModel playerState;
  final VoidCallback onToggle;
  final VoidCallback onStop;
  final ValueChanged<double> onVolumeChanged;
  final VoidCallback onRemove;

  const PlayerControlTile({
    super.key,
    required this.playerState,
    required this.onToggle,
    required this.onStop,
    required this.onVolumeChanged,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    playerState.audioFile.displayName,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: onRemove,
                  tooltip: 'Remove',
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(playerState.isPlaying ? Icons.pause : Icons.play_arrow),
                  onPressed: onToggle,
                  tooltip: playerState.isPlaying ? 'Pause' : 'Play',
                ),
                IconButton(
                  icon: const Icon(Icons.stop),
                  onPressed: onStop,
                  tooltip: 'Stop',
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.volume_up, size: 20),
                Expanded(
                  child: Slider(
                    value: playerState.volume,
                    min: 0.0,
                    max: 1.0,
                    onChanged: onVolumeChanged,
                  ),
                ),
                Text('${(playerState.volume * 100).toInt()}%'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


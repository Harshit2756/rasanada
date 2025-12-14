import 'package:flutter/material.dart';
import '../../../../../data/models/audio_file_model.dart';
import '../../../../../core/utils/audio_utils.dart';

class PlaylistItem extends StatelessWidget {
  final AudioFileModel audioFile;
  final int index;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  const PlaylistItem({
    super.key,
    required this.audioFile,
    required this.index,
    required this.onTap,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        child: Text('${index + 1}'),
      ),
      title: Text(audioFile.displayName),
      subtitle: audioFile.artist != null
          ? Text(audioFile.artist!)
          : audioFile.duration != null
              ? Text(AudioUtils.formatDuration(audioFile.duration!))
              : null,
      trailing: IconButton(
        icon: const Icon(Icons.delete),
        onPressed: onRemove,
        tooltip: 'Remove',
      ),
      onTap: onTap,
    );
  }
}


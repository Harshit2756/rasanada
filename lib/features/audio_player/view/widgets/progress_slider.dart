import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rasanada/features/audio_player/viewmodel/audio_player_provider.dart';

import '../../../../core/utils/audio_utils.dart';

class ProgressSlider extends ConsumerStatefulWidget {
  const ProgressSlider({super.key});

  @override
  ConsumerState<ProgressSlider> createState() => _ProgressSliderState();
}

class _ProgressSliderState extends ConsumerState<ProgressSlider> {
  bool _isDragging = false;
  double? _dragValue;

  @override
  Widget build(BuildContext context) {
    final playbackState = ref.watch(audioPlayerProvider);
    final notifier = ref.read(audioPlayerProvider.notifier);

    final position = _isDragging && _dragValue != null
        ? Duration(milliseconds: (_dragValue! * playbackState.duration.inMilliseconds).round())
        : playbackState.position;

    final maxDuration = playbackState.duration.inMilliseconds;
    final currentPosition = position.inMilliseconds;

    return Column(
      children: [
        Slider(
          value: maxDuration > 0 ? currentPosition / maxDuration : 0.0,
          onChanged: (value) {
            setState(() {
              _isDragging = true;
              _dragValue = value;
            });
          },
          onChangeEnd: (value) {
            final seekPosition = Duration(
              milliseconds: (value * maxDuration).round(),
            );
            notifier.seek(seekPosition);
            setState(() {
              _isDragging = false;
              _dragValue = null;
            });
          },
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AudioUtils.formatDuration(position),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              Text(
                AudioUtils.formatDuration(playbackState.duration),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ],
    );
  }
}


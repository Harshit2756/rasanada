import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rasanada/features/audio_player/viewmodel/audio_player_provider.dart';

import '../../../../core/constants/app_constants.dart';

class SpeedControl extends ConsumerStatefulWidget {
  const SpeedControl({super.key});

  @override
  ConsumerState<SpeedControl> createState() => _SpeedControlState();
}

class _SpeedControlState extends ConsumerState<SpeedControl> {
  final TextEditingController _customSpeedController = TextEditingController();
  bool _showCustomInput = false;

  @override
  void dispose() {
    _customSpeedController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final playbackState = ref.watch(audioPlayerProvider);
    final notifier = ref.read(audioPlayerProvider.notifier);
    final currentSpeed = playbackState.speed;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text('Playback Speed: '),
            DropdownButton<double>(
              value: AppConstants.speedPresets.contains(currentSpeed)
                  ? currentSpeed
                  : null,
              items: AppConstants.speedPresets.map((speed) {
                return DropdownMenuItem<double>(
                  value: speed,
                  child: Text('${speed}x'),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  notifier.setSpeed(value);
                  setState(() {
                    _showCustomInput = false;
                  });
                }
              },
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _showCustomInput = !_showCustomInput;
                  if (_showCustomInput) {
                    _customSpeedController.text = currentSpeed.toString();
                  }
                });
              },
              child: Text(_showCustomInput ? 'Preset' : 'Custom'),
            ),
          ],
        ),
        if (_showCustomInput) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              SizedBox(
                width: 100,
                child: TextField(
                  controller: _customSpeedController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Speed',
                    hintText: '1.0',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {
                  final value = double.tryParse(_customSpeedController.text);
                  if (value != null &&
                      value >= AppConstants.minSpeed &&
                      value <= AppConstants.maxSpeed) {
                    notifier.setSpeed(value);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Speed must be between ${AppConstants.minSpeed}x and ${AppConstants.maxSpeed}x',
                        ),
                      ),
                    );
                  }
                },
                child: const Text('Set'),
              ),
            ],
          ),
        ],
      ],
    );
  }
}


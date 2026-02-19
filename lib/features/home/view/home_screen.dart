import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rasanada/features/playlist/viewmodel/playlist_provider.dart';

import '../../../data/repositories/audio_repository.dart';
import '../../audio_player/view/audio_player_screen.dart';
import '../../file_picker/view/file_picker_screen.dart';
import '../../multi_player/view/multi_player_screen.dart';
import '../../playlist/view/playlist_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [AudioPlayerScreen(), PlaylistScreen(), FilePickerScreen(), MultiPlayerScreen()];

  final List<String> _titles = const ['Audio Player', 'Playlist', 'File Picker', 'Multi Player'];

  void _onTap(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  void initState() {
    super.initState();
    _autoLoadAudio();
  }

  Future<void> _autoLoadAudio() async {
    final repo = AudioRepository();
    try {
      final files = await repo.scanDeviceForAudio();
      if (files.isNotEmpty) {
        ref.read(playlistProvider.notifier).addFiles(files);
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_currentIndex])),
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: SafeArea(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 10, offset: const Offset(0, 4))],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: _onTap,
              type: BottomNavigationBarType.fixed,
              showSelectedLabels: true,
              showUnselectedLabels: false,
              selectedItemColor: Theme.of(context).colorScheme.primary,
              unselectedItemColor: Theme.of(context).hintColor,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.play_circle_outline), label: 'Player'),
                BottomNavigationBarItem(icon: Icon(Icons.queue_music), label: 'Playlist'),
                BottomNavigationBarItem(icon: Icon(Icons.folder_open), label: 'Files'),
                BottomNavigationBarItem(icon: Icon(Icons.layers), label: 'Multi'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

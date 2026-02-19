import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/audio_file_model.dart';

class PlaylistNotifier extends Notifier<List<AudioFileModel>> {
  @override
  List<AudioFileModel> build() {
    return [];
  }

  void addFile(AudioFileModel audioFile) {
    if (!state.contains(audioFile)) {
      state = [...state, audioFile];
    }
  }

  void addFiles(List<AudioFileModel> audioFiles) {
    final newFiles = audioFiles.where((file) => !state.contains(file)).toList();
    state = [...state, ...newFiles];
  }

  void removeFile(AudioFileModel audioFile) {
    state = state.where((file) => file.id != audioFile.id).toList();
  }

  void removeFileById(String id) {
    state = state.where((file) => file.id != id).toList();
  }

  void reorderFiles(int oldIndex, int newIndex) {
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }
    final newList = List<AudioFileModel>.from(state);
    final item = newList.removeAt(oldIndex);
    newList.insert(newIndex, item);
    state = newList;
  }

  void clearPlaylist() {
    state = [];
  }

  void updateFile(AudioFileModel audioFile) {
    state = state.map((file) {
      if (file.id == audioFile.id) {
        return audioFile;
      }
      return file;
    }).toList();
  }
}

final playlistProvider = NotifierProvider<PlaylistNotifier, List<AudioFileModel>>(
  () => PlaylistNotifier(),
);


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import '../../../data/models/audio_file_model.dart';
import '../../../data/repositories/audio_repository.dart';
import '../../../core/constants/app_constants.dart';

class FilePickerNotifier extends AsyncNotifier<List<AudioFileModel>> {
  final AudioRepository _repository = AudioRepository();

  @override
  Future<List<AudioFileModel>> build() async {
    return [];
  }

  Future<void> pickFiles() async {
    state = const AsyncValue.loading();
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: AppConstants.supportedAudioFormats,
        allowMultiple: true,
      );

      if (result != null && result.files.isNotEmpty) {
        final filePaths = result.files
            .where((file) => file.path != null)
            .map((file) => file.path!)
            .toList();

        final audioFiles = await _repository.getAudioFilesFromPaths(filePaths);
        state = AsyncValue.data(audioFiles);
      } else {
        state = const AsyncValue.data([]);
      }
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  void clearSelection() {
    state = const AsyncValue.data([]);
  }
}

final filePickerProvider =
    AsyncNotifierProvider<FilePickerNotifier, List<AudioFileModel>>(
  () => FilePickerNotifier(),
);


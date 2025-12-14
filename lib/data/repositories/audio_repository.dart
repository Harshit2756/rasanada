import 'dart:io';
import '../models/audio_file_model.dart';
import '../../core/utils/audio_utils.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

class AudioRepository {
  Future<List<AudioFileModel>> getAudioFilesFromPaths(
    List<String> filePaths,
  ) async {
    final audioFiles = <AudioFileModel>[];

    for (final filePath in filePaths) {
      if (AudioUtils.isAudioFile(filePath)) {
        final file = File(filePath);
        if (await file.exists()) {
          final stat = await file.stat();
          final audioFile = AudioFileModel(
            id: path.basename(filePath),
            path: filePath,
            title: AudioUtils.getFileName(filePath),
            fileSize: stat.size,
            dateAdded: stat.modified,
          );
          audioFiles.add(audioFile);
        }
      }
    }

    return audioFiles;
  }

  Future<bool> validateAudioFile(String filePath) async {
    if (!AudioUtils.isAudioFile(filePath)) {
      return false;
    }
    final file = File(filePath);
    return await file.exists();
  }

  Future<String?> getAppDocumentsDirectory() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      return directory.path;
    } catch (e) {
      return null;
    }
  }

  Future<String?> getAppCacheDirectory() async {
    try {
      final directory = await getTemporaryDirectory();
      return directory.path;
    } catch (e) {
      return null;
    }
  }
}


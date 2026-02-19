import 'dart:io';

import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../core/utils/audio_utils.dart';
import '../models/audio_file_model.dart';

class AudioRepository {
  Future<List<AudioFileModel>> getAudioFilesFromPaths(List<String> filePaths) async {
    final audioFiles = <AudioFileModel>[];

    for (final filePath in filePaths) {
      if (AudioUtils.isAudioFile(filePath)) {
        final file = File(filePath);
        if (await file.exists()) {
          final stat = await file.stat();
          final audioFile = AudioFileModel(id: path.basename(filePath), path: filePath, title: AudioUtils.getFileName(filePath), fileSize: stat.size, dateAdded: stat.modified);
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

  /// Scans common device directories for audio files.
  ///
  /// This attempts to request storage permission on Android and then searches
  /// a set of common roots. The scan is conservative (limits directories
  /// visited and files inspected) to avoid long blocking operations.
  Future<List<AudioFileModel>> scanDeviceForAudio({int fileLimit = 1000}) async {
    final found = <AudioFileModel>[];

    // Request permission where necessary
    try {
      if (Platform.isAndroid) {
        final status = await Permission.storage.request();
        if (!status.isGranted) {
          return found;
        }
      }
    } catch (_) {}

    // Determine candidate roots
    final roots = <String>{};
    if (Platform.isAndroid) {
      roots.add('/storage/emulated/0');
      roots.add('/sdcard');
    }

    final appDoc = await getApplicationDocumentsDirectory();
    roots.add(appDoc.path);
    final appTemp = await getTemporaryDirectory();
    roots.add(appTemp.path);

    final visited = <String>{};
    final queue = <Directory>[];

    for (final r in roots) {
      try {
        final d = Directory(r);
        if (await d.exists()) queue.add(d);
      } catch (_) {}
    }

    while (queue.isNotEmpty && found.length < fileLimit) {
      final dir = queue.removeAt(0);
      if (visited.contains(dir.path)) continue;
      visited.add(dir.path);

      // skip common heavy/system folders
      final lower = dir.path.toLowerCase();
      if (lower.contains('/android') || lower.contains('/.')) continue;

      try {
        await for (final entry in dir.list(recursive: false, followLinks: false)) {
          if (found.length >= fileLimit) break;
          try {
            if (entry is File) {
              final p = entry.path;
              if (AudioUtils.isAudioFile(p)) {
                final stat = await entry.stat();
                final audioFile = AudioFileModel(id: path.basename(p), path: p, title: AudioUtils.getFileName(p), fileSize: stat.size, dateAdded: stat.modified);
                found.add(audioFile);
              }
            } else if (entry is Directory) {
              // Avoid entering Android/data and too deep hidden dirs
              final name = entry.path.toLowerCase();
              if (name.contains('/android/data') || name.contains('/android/obb')) continue;
              queue.add(entry);
            }
          } catch (_) {
            // ignore file access errors
          }
        }
      } catch (_) {
        // ignore directory access errors
      }
    }

    return found;
  }
}

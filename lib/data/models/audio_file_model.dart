class AudioFileModel {
  final String id;
  final String path;
  final String? title;
  final String? artist;
  final String? album;
  final Duration? duration;
  final int? fileSize;
  final DateTime? dateAdded;

  AudioFileModel({required this.id, required this.path, this.title, this.artist, this.album, this.duration, this.fileSize, this.dateAdded});

  String get displayName => title ?? path.split('/').last.split('\\').last;

  AudioFileModel copyWith({String? id, String? path, String? title, String? artist, String? album, Duration? duration, int? fileSize, DateTime? dateAdded}) {
    return AudioFileModel(
      id: id ?? this.id,
      path: path ?? this.path,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      album: album ?? this.album,
      duration: duration ?? this.duration,
      fileSize: fileSize ?? this.fileSize,
      dateAdded: dateAdded ?? this.dateAdded,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'path': path, 'title': title, 'artist': artist, 'album': album, 'duration': duration?.inMilliseconds, 'fileSize': fileSize, 'dateAdded': dateAdded?.toIso8601String()};
  }

  factory AudioFileModel.fromJson(Map<String, dynamic> json) {
    return AudioFileModel(
      id: json['id'] as String,
      path: json['path'] as String,
      title: json['title'] as String?,
      artist: json['artist'] as String?,
      album: json['album'] as String?,
      duration: json['duration'] != null ? Duration(milliseconds: json['duration'] as int) : null,
      fileSize: json['fileSize'] as int?,
      dateAdded: json['dateAdded'] != null ? DateTime.parse(json['dateAdded'] as String) : null,
    );
  }
}

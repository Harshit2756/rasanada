import 'audio_file_model.dart';

class PlaylistModel {
  final String id;
  final String name;
  final List<AudioFileModel> audioFiles;
  final DateTime createdAt;
  final DateTime? updatedAt;

  PlaylistModel({required this.id, required this.name, required this.audioFiles, required this.createdAt, this.updatedAt});

  int get itemCount => audioFiles.length;

  PlaylistModel copyWith({String? id, String? name, List<AudioFileModel>? audioFiles, DateTime? createdAt, DateTime? updatedAt}) {
    return PlaylistModel(id: id ?? this.id, name: name ?? this.name, audioFiles: audioFiles ?? this.audioFiles, createdAt: createdAt ?? this.createdAt, updatedAt: updatedAt ?? this.updatedAt);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'audioFiles': audioFiles.map((file) => file.toJson()).toList(), 'createdAt': createdAt.toIso8601String(), 'updatedAt': updatedAt?.toIso8601String()};
  }

  factory PlaylistModel.fromJson(Map<String, dynamic> json) {
    return PlaylistModel(
      id: json['id'] as String,
      name: json['name'] as String,
      audioFiles: (json['audioFiles'] as List).map((file) => AudioFileModel.fromJson(file as Map<String, dynamic>)).toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt'] as String) : null,
    );
  }
}

import 'package:hive/hive.dart';
import '../../domain/entities/note.dart';

part 'note_model.g.dart';

@HiveType(typeId: 0)
class NoteModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final DateTime createdDate;

  @HiveField(4)
  final String userId;

  @HiveField(5)
  final bool isSynced;
  @HiveField(6)
  final bool isPinned;

  @HiveField(7)
  final bool isArchived;

  @HiveField(8)
  final int colorValue;

  NoteModel({
    required this.id,
    required this.title,
    required this.description,
    required this.createdDate,
    required this.userId,
    required this.isSynced,
    this.isPinned = false,
    this.isArchived = false,
    this.colorValue = 0xFFFFFFFF,
  });

  /// Convert Model → Entity
  Note toEntity() {
    return Note(
      id: id,
      title: title,
      description: description,
      createdDate: createdDate,
      userId: userId,
      isSynced: isSynced,
      isPinned: isPinned,
      isArchived: isArchived,
      colorValue: colorValue,
    );
  }

  /// Convert Entity → Model
  factory NoteModel.fromEntity(Note note) {
    return NoteModel(
      id: note.id,
      title: note.title,
      description: note.description,
      createdDate: note.createdDate,
      userId: note.userId,
      isSynced: note.isSynced,
      isPinned: note.isPinned,
      isArchived: note.isArchived,
      colorValue: note.colorValue,
    );
  }
}

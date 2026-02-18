import 'package:equatable/equatable.dart';

class Note extends Equatable {
  final String id;
  final String title;
  final String description;
  final DateTime createdDate;
  final String userId;
  final bool isSynced;
  final bool isPinned;
  final bool isArchived;
  final int colorValue;

  const Note({
    required this.id,
    required this.title,
    required this.description,
    required this.createdDate,
    required this.userId,
    this.isSynced = false,
    this.isPinned = false,
    this.isArchived = false,
    this.colorValue = 0xFFFFFFFF,
  });

  Note copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? createdDate,
    String? userId,
    bool? isSynced,
    bool? isPinned,
    bool? isArchived,
    int? colorValue,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      createdDate: createdDate ?? this.createdDate,
      userId: userId ?? this.userId,
      isSynced: isSynced ?? this.isSynced,
      isPinned: isPinned ?? this.isPinned,
      isArchived: isArchived ?? this.isArchived,
      colorValue: colorValue ?? this.colorValue,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    createdDate,
    userId,
    isSynced,
    isPinned,
    isArchived,
    colorValue,
  ];
}

import 'package:equatable/equatable.dart';
import '../../domain/entities/note.dart';

abstract class NoteEvent extends Equatable {
  const NoteEvent();

  @override
  List<Object?> get props => [];
}

class LoadNotes extends NoteEvent {
  final String userId;
  final bool isAdmin;

  const LoadNotes({required this.userId, required this.isAdmin});

  @override
  List<Object?> get props => [userId, isAdmin];
}

class AddNoteEvent extends NoteEvent {
  final Note note;

  const AddNoteEvent(this.note);

  @override
  List<Object?> get props => [note];
}

class UpdateNoteEvent extends NoteEvent {
  final Note note;

  const UpdateNoteEvent(this.note);

  @override
  List<Object?> get props => [note];
}

class DeleteNoteEvent extends NoteEvent {
  final String id;

  const DeleteNoteEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class SyncNotesEvent extends NoteEvent {}

class TogglePin extends NoteEvent {
  final Note note;
  const TogglePin(this.note);
}

class ToggleArchive extends NoteEvent {
  final Note note;
  const ToggleArchive(this.note);
}

class SearchNotes extends NoteEvent {
  final String query;
  const SearchNotes(this.query);
}

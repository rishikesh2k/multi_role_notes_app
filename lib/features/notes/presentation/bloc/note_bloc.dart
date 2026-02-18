import 'package:flutter_bloc/flutter_bloc.dart';
import 'note_event.dart';
import 'note_state.dart';

import '../../domain/usecases/get_notes.dart';
import '../../domain/usecases/add_note.dart';
import '../../domain/usecases/update_note.dart';
import '../../domain/usecases/delete_note.dart';
import '../../domain/usecases/sync_notes.dart';
import '../../domain/entities/note.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState> {
  final GetNotes getNotes;
  final AddNote addNote;
  final UpdateNote updateNote;
  final DeleteNote deleteNote;
  final SyncNotes syncNotes;

  NoteBloc({
    required this.getNotes,
    required this.addNote,
    required this.updateNote,
    required this.deleteNote,
    required this.syncNotes,
  }) : super(NoteInitial()) {
    on<LoadNotes>(_onLoadNotes);
    on<AddNoteEvent>(_onAddNote);
    on<UpdateNoteEvent>(_onUpdateNote);
    on<DeleteNoteEvent>(_onDeleteNote);
    on<SyncNotesEvent>(_onSyncNotes);
    on<TogglePin>(_onTogglePin);
    on<ToggleArchive>(_onToggleArchive);
    on<SearchNotes>(_onSearchNotes);
  }
  Future<void> _onLoadNotes(LoadNotes event, Emitter<NoteState> emit) async {
    emit(NoteLoading());

    try {
      final allNotes = await getNotes();

      final filtered = event.isAdmin
          ? allNotes
          : allNotes.where((note) => note.userId == event.userId).toList();

      emit(NoteLoaded(notes: filtered));
    } catch (e) {
      emit(const NoteError("Failed to load notes"));
    }
  }

  Future<void> _onAddNote(AddNoteEvent event, Emitter<NoteState> emit) async {
    await addNote(event.note);
    add(LoadNotes(userId: event.note.userId, isAdmin: false));
  }

  Future<void> _onUpdateNote(
    UpdateNoteEvent event,
    Emitter<NoteState> emit,
  ) async {
    await updateNote(event.note);
    add(LoadNotes(userId: event.note.userId, isAdmin: false));
  }

  Future<void> _onDeleteNote(
    DeleteNoteEvent event,
    Emitter<NoteState> emit,
  ) async {
    await deleteNote(event.id);

    if (state is NoteLoaded) {
      final current = (state as NoteLoaded).notes;
      final updated = current.where((note) => note.id != event.id).toList();

      emit(NoteLoaded(notes: updated));
    }
  }

  Future<void> _onSyncNotes(
    SyncNotesEvent event,
    Emitter<NoteState> emit,
  ) async {
    if (state is NoteLoaded) {
      final currentState = state as NoteLoaded;

      emit(NoteLoading());

      final success = await syncNotes();

      final updatedNotes = await getNotes();

      emit(
        NoteLoaded(
          notes: updatedNotes,
          syncSuccess: success,
          syncAttempted: true,
        ),
      );
    }
  }

  Future<void> _onTogglePin(TogglePin event, Emitter<NoteState> emit) async {
    final updated = event.note.copyWith(isPinned: !event.note.isPinned);
    await updateNote(updated);
    add(LoadNotes(userId: event.note.userId, isAdmin: false));
  }

  Future<void> _onToggleArchive(
    ToggleArchive event,
    Emitter<NoteState> emit,
  ) async {
    final updated = event.note.copyWith(isArchived: !event.note.isArchived);
    await updateNote(updated);
    add(LoadNotes(userId: event.note.userId, isAdmin: false));
  }

  Future<void> _onSearchNotes(
    SearchNotes event,
    Emitter<NoteState> emit,
  ) async {
    if (state is NoteLoaded) {
      final currentState = state as NoteLoaded;

      final filtered = currentState.notes.where((note) {
        final query = event.query.toLowerCase();
        return note.title.toLowerCase().contains(query) ||
            note.description.toLowerCase().contains(query);
      }).toList();

      emit(NoteLoaded(notes: filtered));
    }
  }
}

import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';
import '../datasources/note_local_datasource.dart';
import '../models/note_model.dart';

class NoteRepositoryImpl implements NoteRepository {
  final NoteLocalDataSource localDataSource;

  NoteRepositoryImpl(this.localDataSource);

  @override
  Future<List<Note>> getNotes() async {
    final models = await localDataSource.getNotes();
    return models.map((e) => e.toEntity()).toList();
  }

  @override
  Future<void> addNote(Note note) async {
    final model = NoteModel.fromEntity(note);
    await localDataSource.addNote(model);
  }

  @override
  Future<void> updateNote(Note note) async {
    final model = NoteModel.fromEntity(note);
    await localDataSource.updateNote(model);
  }

  @override
  Future<void> deleteNote(String id) async {
    await localDataSource.deleteNote(id);
  }

  @override
  Future<bool> syncNotes() async {
    try {
      final models = await localDataSource.getNotes();

      await Future.delayed(const Duration(seconds: 2));

      final success = DateTime.now().millisecond % 10 < 7;

      if (success) {
        final updated = models
            .map(
              (note) => NoteModel(
                id: note.id,
                title: note.title,
                description: note.description,
                createdDate: note.createdDate,
                userId: note.userId,
                isSynced: true,
              ),
            )
            .toList();

        await localDataSource.updateAll(updated);
      }

      return success;
    } catch (_) {
      return false;
    }
  }
}

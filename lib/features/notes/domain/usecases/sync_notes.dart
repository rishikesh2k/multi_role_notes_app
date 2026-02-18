import '../repositories/note_repository.dart';

class SyncNotes {
  final NoteRepository repository;

  SyncNotes(this.repository);

  Future<bool> call() async {
    return await repository.syncNotes();
  }
}

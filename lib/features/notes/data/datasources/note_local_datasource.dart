import 'package:hive/hive.dart';
import '../models/note_model.dart';

abstract class NoteLocalDataSource {
  Future<List<NoteModel>> getNotes();
  Future<void> addNote(NoteModel note);
  Future<void> updateNote(NoteModel note);
  Future<void> deleteNote(String id);
  Future<void> updateAll(List<NoteModel> notes);
}

class NoteLocalDataSourceImpl implements NoteLocalDataSource {
  final Box<NoteModel> box;

  NoteLocalDataSourceImpl(this.box);

  @override
  Future<List<NoteModel>> getNotes() async {
    return box.values.toList();
  }

  @override
  Future<void> addNote(NoteModel note) async {
    await box.put(note.id, note);
  }

  @override
  Future<void> updateNote(NoteModel note) async {
    await box.put(note.id, note);
  }

  @override
  Future<void> deleteNote(String id) async {
    await box.delete(id);
  }

  @override
  Future<void> updateAll(List<NoteModel> notes) async {
    for (var note in notes) {
      await box.put(note.id, note);
    }
  }
}

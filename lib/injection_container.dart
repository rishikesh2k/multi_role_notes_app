import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:multi_role_notes_app/core/theme/theme_cubit.dart';

import 'features/notes/data/datasources/note_local_datasource.dart';
import 'features/notes/data/repositories/note_repository_impl.dart';
import 'features/notes/domain/usecases/add_note.dart';
import 'features/notes/domain/usecases/delete_note.dart';
import 'features/notes/domain/usecases/get_notes.dart';
import 'features/notes/domain/usecases/update_note.dart';
import 'features/notes/domain/usecases/sync_notes.dart';
import 'features/notes/presentation/bloc/note_bloc.dart';
import 'features/notes/data/models/note_model.dart';

import 'features/auth/data/datasources/auth_local_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

class InjectionContainer {
  late final NoteBloc noteBloc;
  late final AuthBloc authBloc;
  late final ThemeCubit themeCubit;

  Future<void> init() async {
    /// Initialize Hive
    await Hive.initFlutter();

    /// Register Adapters
    Hive.registerAdapter(NoteModelAdapter());

    /// Open Boxes
    final noteBox = await Hive.openBox<NoteModel>('notes_box');
    final authBox = await Hive.openBox('auth_box');
    final themeBox = await Hive.openBox('theme_box');
    themeCubit = ThemeCubit(themeBox);

    /// DataSources
    final noteLocalDataSource = NoteLocalDataSourceImpl(noteBox);

    final authLocalDataSource = AuthLocalDataSourceImpl(authBox);

    /// Repositories
    final noteRepository = NoteRepositoryImpl(noteLocalDataSource);

    final authRepository = AuthRepositoryImpl(authLocalDataSource);

    /// UseCases
    final getNotes = GetNotes(noteRepository);
    final addNote = AddNote(noteRepository);
    final updateNote = UpdateNote(noteRepository);
    final deleteNote = DeleteNote(noteRepository);
    final syncNotes = SyncNotes(noteRepository);

    /// Blocs
    noteBloc = NoteBloc(
      getNotes: getNotes,
      addNote: addNote,
      updateNote: updateNote,
      deleteNote: deleteNote,
      syncNotes: syncNotes,
    );

    authBloc = AuthBloc(authRepository);
  }
}

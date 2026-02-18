import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multi_role_notes_app/core/theme/theme_cubit.dart';
import 'package:multi_role_notes_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:multi_role_notes_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:multi_role_notes_app/features/notes/presentation/pages/add_edit_note_page.dart';

import '../../../auth/domain/entities/user_role.dart';
import '../bloc/note_bloc.dart';
import '../bloc/note_event.dart';
import '../bloc/note_state.dart';
import '../../domain/entities/note.dart';
import '../widgets/note_tile.dart';

class DashboardPage extends StatefulWidget {
  final UserRole role;
  final String username;

  const DashboardPage({
    super.key,
    required this.role,
    required this.username,
  });

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late final String currentUserId;

  @override
  void initState() {
    super.initState();
    currentUserId = widget.username;

    context.read<NoteBloc>().add(
      LoadNotes(userId: currentUserId, isAdmin: widget.role == UserRole.admin),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isAdmin = widget.role == UserRole.admin;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        title: Text(
          isAdmin ? "Admin Dashboard" : "User Dashboard",
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(30),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: colorScheme.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                'Logged in as: ${widget.username}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: "Sync Notes",
            onPressed: () {
              context.read<NoteBloc>().add(SyncNotesEvent());
            },
          ),
          IconButton(
            icon: Icon(
              context.watch<ThemeCubit>().state == ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            tooltip: "Toggle Theme",
            onPressed: () {
              context.read<ThemeCubit>().toggleTheme();
            },
          ),

          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
            onPressed: () {
              context.read<AuthBloc>().add(LogoutEvent());
            },
          ),
        ],
      ),
      floatingActionButton: isAdmin
          ? null
          : FloatingActionButton(
              elevation: 8,
              backgroundColor: colorScheme.primary,
              foregroundColor: colorScheme.onPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AddNotePage(currentUserId: currentUserId),
                  ),
                );
              },
              child: const Icon(Icons.add_rounded),
            ),

      body: BlocConsumer<NoteBloc, NoteState>(
        listener: (context, state) {
          if (state is NoteLoaded && state.syncAttempted) {
            final message = state.syncSuccess
                ? "Sync Successful"
                : "Sync Failed";

            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(message)));
          }
        },
        builder: (context, state) {
          if (state is NoteLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is NoteLoaded) {
            if (state.notes.isEmpty) {
              return Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: colorScheme.outlineVariant),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.note_alt_outlined,
                        size: 72,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        "No notes available",
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        isAdmin
                            ? 'No notes found in the workspace yet.'
                            : 'Create your first note to get started.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              );
            }

            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: colorScheme.outlineVariant),
                    ),
                    child: Text(
                      '${state.notes.length} notes • ${isAdmin ? 'Admin view' : 'Personal view'}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.notes.length,
                      itemBuilder: (context, index) {
                        final note = state.notes[index];

                        return NoteTile(
                          note: note,
                          isAdmin: isAdmin,
                          onDelete: () {
                            context.read<NoteBloc>().add(DeleteNoteEvent(note.id));
                          },
                          onEdit: isAdmin
                              ? null
                              : () => _showEditNoteDialog(context, note),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  void _showEditNoteDialog(BuildContext context, Note note) {
    final titleController = TextEditingController(text: note.title);
    final descController = TextEditingController(text: note.description);
    final colorScheme = Theme.of(context).colorScheme;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text(
          "Edit Note",
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  textInputAction: TextInputAction.next,
                  maxLength: 60,
                  decoration: const InputDecoration(
                    labelText: "Title",
                    hintText: "Update note title",
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descController,
                  minLines: 4,
                  maxLines: 8,
                  maxLength: 800,
                  decoration: const InputDecoration(
                    alignLabelWithHint: true,
                    labelText: "Description",
                    hintText: "Update note description",
                  ),
                ),
              ],
            ),
          ),
        ),
        backgroundColor: colorScheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              final updatedNote = note.copyWith(
                title: titleController.text,
                description: descController.text,
                isSynced: false,
              );

              context.read<NoteBloc>().add(UpdateNoteEvent(updatedNote));
              Navigator.pop(context);
            },
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }
}

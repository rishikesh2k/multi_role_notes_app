import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/note.dart';
import '../bloc/note_bloc.dart';
import '../bloc/note_event.dart';

class AddNotePage extends StatefulWidget {
  final String currentUserId;

  const AddNotePage({super.key, required this.currentUserId});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descController;

  int selectedColor = 0xFFFFFFFF;

  final List<int> colorOptions = const [
    0xFFFFFFFF,
    0xFFFEF3C7,
    0xFFD1FAE5,
    0xFFDBEAFE,
    0xFFFEE2E2,
    0xFFF3E8FF,
    0xFFFFF1F0,
    0xFFE0F2FE,
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _descController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final selectedNoteColor = Color(selectedColor);
    final noteTextColor = ThemeData.estimateBrightnessForColor(selectedNoteColor) ==
            Brightness.dark
        ? Colors.white
        : Colors.black87;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Note'),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                colorScheme.primary.withValues(alpha: 0.08),
                Theme.of(context).scaffoldBackgroundColor,
              ],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Card(
                    color: selectedNoteColor,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Note details',
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: noteTextColor,
                                  ),
                            ),
                            const SizedBox(height: 14),
                            TextFormField(
                              controller: _titleController,
                              textInputAction: TextInputAction.next,
                              maxLength: 60,
                              style: TextStyle(color: noteTextColor),
                              decoration: InputDecoration(
                                labelText: 'Title',
                                hintText: 'Enter note title',
                                labelStyle: TextStyle(
                                  color: noteTextColor.withValues(alpha: 0.9),
                                ),
                                hintStyle: TextStyle(
                                  color: noteTextColor.withValues(alpha: 0.55),
                                ),
                                fillColor: Colors.white.withValues(alpha: 0.42),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Title cannot be empty';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _descController,
                              minLines: 6,
                              maxLines: 10,
                              maxLength: 800,
                              style: TextStyle(color: noteTextColor),
                              decoration: InputDecoration(
                                alignLabelWithHint: true,
                                labelText: 'Description',
                                hintText: 'Write your thoughts here...',
                                labelStyle: TextStyle(
                                  color: noteTextColor.withValues(alpha: 0.9),
                                ),
                                hintStyle: TextStyle(
                                  color: noteTextColor.withValues(alpha: 0.55),
                                ),
                                fillColor: Colors.white.withValues(alpha: 0.42),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Description cannot be empty';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Color',
                            style: Theme.of(context).textTheme.titleSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: colorOptions.map((color) {
                              final isSelected = selectedColor == color;
                              return GestureDetector(
                                onTap: () {
                                  setState(() => selectedColor = color);
                                  HapticFeedback.selectionClick();
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color: Color(color),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: isSelected
                                          ? colorScheme.primary
                                          : colorScheme.outlineVariant,
                                      width: isSelected ? 2.4 : 1.2,
                                    ),
                                  ),
                                  child: isSelected
                                      ? Icon(
                                          Icons.check_rounded,
                                          size: 18,
                                          color: colorScheme.primary,
                                        )
                                      : null,
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                       Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                          
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: colorScheme.primary.withValues(alpha: 0.15),
                                blurRadius: 16,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: ElevatedButton.icon(
                            onPressed: () => Navigator.pop(context),
                            
                            icon: const Icon(Icons.cancel_rounded),
                            label: const Text('Cancel'),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                colorScheme.primary,
                                colorScheme.secondary,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: colorScheme.primary.withValues(alpha: 0.35),
                                blurRadius: 16,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: ElevatedButton.icon(
                            onPressed: _saveNote,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              shadowColor: Colors.transparent,
                            ),
                            icon: const Icon(Icons.save_rounded),
                            label: const Text('Save Note'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _saveNote() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) return;

    final note = Note(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      description: _descController.text.trim(),
      createdDate: DateTime.now(),
      userId: widget.currentUserId,
      isSynced: false,
      colorValue: selectedColor,
    );

    context.read<NoteBloc>().add(AddNoteEvent(note));
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Note saved successfully')),
    );
  }
}

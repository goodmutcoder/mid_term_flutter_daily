import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/animated_button.dart';

class TaskFormScreen extends StatefulWidget {
  final Task? editTask;

  const TaskFormScreen({super.key, this.editTask});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _title;
  late final TextEditingController _category;
  late final TextEditingController _notes;

  Priority _priority = Priority.medium;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.editTask?.title ?? '');
    _category = TextEditingController(text: widget.editTask?.category ?? '');
    _notes = TextEditingController(text: widget.editTask?.notes ?? '');
    _priority = widget.editTask?.priority ?? Priority.medium;
  }

  @override
  void dispose() {
    _title.dispose();
    _category.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now();
    final task = Task(
      id: widget.editTask?.id ?? now.millisecondsSinceEpoch.toString(),
      title: _title.text.trim(),
      category: _category.text.trim(),
      notes: _notes.text.trim(),
      priority: _priority,
      createdAt: widget.editTask?.createdAt ?? now,
      completed: widget.editTask?.completed ?? false,
    );

    Navigator.pop(context, task);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.editTask != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Task' : 'Add Task'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
              validator: (v) {
                final value = v?.trim() ?? '';
                if (value.isEmpty) return 'Title is required';
                if (value.length < 3) return 'Title must be at least 3 characters';
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _category,
              decoration: const InputDecoration(
                labelText: 'Category',
                hintText: 'School, Work, Personal...',
                border: OutlineInputBorder(),
              ),
              validator: (v) {
                final value = v?.trim() ?? '';
                if (value.isEmpty) return 'Category is required';
                return null;
              },
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<Priority>(
              value: _priority,
              decoration: const InputDecoration(
                labelText: 'Priority',
                border: OutlineInputBorder(),
              ),
              items: Priority.values
                  .map((p) => DropdownMenuItem(value: p, child: Text(p.name)))
                  .toList(),
              onChanged: (p) => setState(() => _priority = p ?? Priority.medium),
              validator: (p) => p == null ? 'Priority is required' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _notes,
              decoration: const InputDecoration(
                labelText: 'Notes',
                border: OutlineInputBorder(),
              ),
              minLines: 2,
              maxLines: 4,
              validator: (v) {
                final value = v?.trim() ?? '';
                if (value.isNotEmpty && value.length < 5) {
                  return 'Notes must be 5+ chars or leave blank';
                }
                return null;
              },
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: AnimatedPressButton(
                    onPressed: () => Navigator.pop(context),
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AnimatedPressButton(
                    onPressed: _save,
                    child: FilledButton(
                      onPressed: _save,
                      child: Text(isEdit ? 'Save' : 'Add'),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../models/task.dart';
import 'priority_selection_screen.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _remarkController = TextEditingController();
  Priority _selectedPriority = Priority.medium;
  bool _hasChanges = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _remarkController.dispose();
    super.dispose();
  }

  // Navigate to priority selection and get result
  Future<void> _selectPriority() async {
    final Priority? selected = await Navigator.push<Priority>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            PrioritySelectionScreen(currentPriority: _selectedPriority),
      ),
    );

    if (selected != null) {
      setState(() {
        _selectedPriority = selected;
        _hasChanges = true;
      });
    }
  }

  void _saveTask() {
    if (_formKey.currentState!.validate()) {
      final task = Task(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        remark: _remarkController.text.trim(),
        priority: _selectedPriority,
      );

      // Return the task to the previous screen
      Navigator.pop(context, task);
    }
  }

  // Handle back button with confirmation if changes were made
  Future<bool> _onWillPop() async {
    if (!_hasChanges &&
        _titleController.text.isEmpty &&
        _descriptionController.text.isEmpty) {
      return true;
    }

    final shouldLeave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Discard changes?'),
        content: const Text(
          'You have unsaved changes. Are you sure you want to leave?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Stay'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Discard'),
          ),
        ],
      ),
    );

    return shouldLeave ?? false;
  }

  @override
  Widget build(BuildContext context) {
    // Use PopScope (Flutter 3.16+) instead of WillPopScope
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldPop = await _onWillPop();
        if (shouldPop && context.mounted) {
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Add New Task'),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          actions: [
            TextButton(onPressed: _saveTask, child: const Text('Save')),
          ],
        ),
        body: Form(
          key: _formKey,
          onChanged: () => setState(() => _hasChanges = true),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              // Title field
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Task Title',
                  hintText: 'Enter task title',
                  prefixIcon: Icon(Icons.title),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Description field
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'Enter task description',
                  prefixIcon: Icon(Icons.description),
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 20),

              // Remark field
              TextFormField(
                controller: _remarkController,
                decoration: const InputDecoration(
                  labelText: 'Remark',
                  hintText: 'Optional remark for this task',
                  prefixIcon: Icon(Icons.note),
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 20),

              // Priority selector (navigates to selection screen)
              Card(
                child: ListTile(
                  leading: Icon(
                    _selectedPriority.icon,
                    color: _selectedPriority.color,
                  ),
                  title: const Text('Priority'),
                  subtitle: Text(
                    _selectedPriority.label,
                    style: TextStyle(color: _selectedPriority.color),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _selectPriority,
                ),
              ),
              const SizedBox(height: 32),

              // Info card
              Card(
                color: Colors.blue.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue.shade700),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'When you save, this task will be returned to the previous screen using Navigator.pop()',
                          style: TextStyle(color: Colors.blue.shade700),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Save button
              FilledButton.icon(
                onPressed: _saveTask,
                icon: const Icon(Icons.save),
                label: const Text('Save Task'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

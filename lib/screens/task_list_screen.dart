import 'package:flutter/material.dart';
import '../models/task.dart';
import 'add_task_screen.dart';
import 'priority_selection_screen.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final List<Task> _tasks = [];
  Priority? _filterPriority;

  // Navigate to add task and AWAIT the result
  Future<void> _addTask() async {
    // Push returns Future<Task?> - we await the result
    final Task? newTask = await Navigator.push<Task>(
      context,
      MaterialPageRoute(builder: (context) => const AddTaskScreen()),
    );

    // If user returned a task (didn't cancel), add it
    if (newTask != null) {
      setState(() {
        _tasks.add(newTask);
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Task "${newTask.title}" added!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }

  // Navigate to priority selection and get result
  Future<void> _selectFilter() async {
    final Priority? selected = await Navigator.push<Priority>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            PrioritySelectionScreen(currentPriority: _filterPriority),
      ),
    );

    // Update filter if user made a selection
    if (selected != null) {
      setState(() {
        _filterPriority = selected;
      });
    }
  }

  // Show confirmation dialog and get result
  Future<bool> _confirmDelete(Task task) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Task?'),
        content: Text('Are you sure you want to delete "${task.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    return confirmed ?? false;
  }

  void _deleteTask(Task task) async {
    final shouldDelete = await _confirmDelete(task);
    if (shouldDelete) {
      setState(() {
        _tasks.remove(task);
      });
    }
  }

  void _toggleTask(Task task) {
    setState(() {
      task.isCompleted = !task.isCompleted;
    });
  }

  List<Task> get _filteredTasks {
    if (_filterPriority == null) return _tasks;
    return _tasks.where((t) => t.priority == _filterPriority).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Manager'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          // Filter button
          IconButton(
            icon: Badge(
              isLabelVisible: _filterPriority != null,
              child: const Icon(Icons.filter_list),
            ),
            onPressed: _selectFilter,
            tooltip: 'Filter by priority',
          ),
          if (_filterPriority != null)
            IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () => setState(() => _filterPriority = null),
              tooltip: 'Clear filter',
            ),
        ],
      ),
      body: _filteredTasks.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.task_alt, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    _filterPriority != null
                        ? 'No ${_filterPriority!.label} priority tasks'
                        : 'No tasks yet',
                    style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap + to add a new task',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _filteredTasks.length,
              itemBuilder: (context, index) {
                final task = _filteredTasks[index];
                return _buildTaskCard(task);
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addTask,
        icon: const Icon(Icons.add),
        label: const Text('Add Task'),
      ),
    );
  }

  Widget _buildTaskCard(Task task) {
    return Dismissible(
      key: Key(task.id),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) => _confirmDelete(task),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: ListTile(
          leading: Checkbox(
            value: task.isCompleted,
            onChanged: (_) => _toggleTask(task),
          ),
          title: Text(
            task.title,
            style: TextStyle(
              decoration: task.isCompleted ? TextDecoration.lineThrough : null,
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                task.description,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (task.remark.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text(
                    'Remark: ${task.remark}',
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
          ),
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: task.priority.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(task.priority.icon, size: 16, color: task.priority.color),
                const SizedBox(width: 4),
                Text(
                  task.priority.label,
                  style: TextStyle(color: task.priority.color, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

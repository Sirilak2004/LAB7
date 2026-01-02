import 'package:flutter/material.dart';
import '../models/task.dart';

class PrioritySelectionScreen extends StatelessWidget {
  final Priority? currentPriority;

  const PrioritySelectionScreen({
    super.key,
    this.currentPriority,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Priority'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: Colors.purple.shade50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Choose a priority level',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  'Your selection will be returned to the previous screen',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),

          // Priority options
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: Priority.values.length,
              itemBuilder: (context, index) {
                final priority = Priority.values[index];
                final isSelected = priority == currentPriority;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: isSelected
                        ? BorderSide(color: priority.color, width: 2)
                        : BorderSide.none,
                  ),
                  child: InkWell(
                    onTap: () {
                      // Return the selected priority
                      Navigator.pop(context, priority);
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: priority.color.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              priority.icon,
                              color: priority.color,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  priority.label,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: priority.color,
                                  ),
                                ),
                                Text(
                                  _getPriorityDescription(priority),
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (isSelected)
                            Icon(
                              Icons.check_circle,
                              color: priority.color,
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _getPriorityDescription(Priority priority) {
    switch (priority) {
      case Priority.low:
        return 'Can be done anytime, no rush';
      case Priority.medium:
        return 'Should be done soon';
      case Priority.high:
        return 'Important, needs attention';
      case Priority.urgent:
        return 'Critical, do it now!';
    }
  }
}
import 'package:flutter/material.dart';

enum Priority {
  low('Low', Colors.green, Icons.arrow_downward),
  medium('Medium', Colors.orange, Icons.remove),
  high('High', Colors.red, Icons.arrow_upward),
  urgent('Urgent', Colors.purple, Icons.priority_high);

  final String label;
  final Color color;
  final IconData icon;

  const Priority(this.label, this.color, this.icon);
}

class Task {
  final String id;
  final String title;
  final String description;
  final String remark;
  final Priority priority;
  final DateTime createdAt;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.description,
    this.remark = '',
    required this.priority,
    DateTime? createdAt,
    this.isCompleted = false,
  }) : createdAt = createdAt ?? DateTime.now();

  Task copyWith({
    String? title,
    String? description,
    String? remark,
    Priority? priority,
    bool? isCompleted,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      remark: remark ?? this.remark,
      priority: priority ?? this.priority,
      createdAt: createdAt,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

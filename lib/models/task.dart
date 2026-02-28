enum Priority { low, medium, high }

class Task {
  final String id;
  final String title;
  final String category;
  final Priority priority;
  final String notes;
  final DateTime createdAt;
  final bool completed;

  Task({
    required this.id,
    required this.title,
    required this.category,
    required this.priority,
    required this.notes,
    required this.createdAt,
    this.completed = false,
  });

  Task copyWith({
    String? title,
    String? category,
    Priority? priority,
    String? notes,
    bool? completed,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      notes: notes ?? this.notes,
      createdAt: createdAt,
      completed: completed ?? this.completed,
    );
  }
}
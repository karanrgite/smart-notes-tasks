import 'package:equatable/equatable.dart';

/// Core business entity representing a Task
/// This is a pure Dart class with no framework dependencies
/// Immutable and uses value-based equality via Equatable
class Task extends Equatable {
  /// Unique identifier (UUID v4)
  final String id;

  /// Task title (required, 1-100 characters)
  final String title;

  /// Detailed task description (required, 1-500 characters)
  final String description;

  /// Priority level: 'High', 'Medium', or 'Low'
  final String priority;

  /// Task deadline for sorting and notifications
  final DateTime dueDate;

  /// Optional file path to attached image
  final String? imagePath;

  /// Creation timestamp for tracking
  final DateTime createdAt;

  /// Constructor with required and optional parameters
  const Task({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.dueDate,
    this.imagePath,
    required this.createdAt,
  });

  /// Properties used for equality comparison
  /// Two tasks are equal if all these properties match
  @override
  List<Object?> get props => [
    id,
    title,
    description,
    priority,
    dueDate,
    imagePath,
    createdAt,
  ];

  /// Creates a copy of Task with updated fields
  /// Used for immutable updates
  Task copyWith({
    String? id,
    String? title,
    String? description,
    String? priority,
    DateTime? dueDate,
    String? imagePath,
    DateTime? createdAt,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      dueDate: dueDate ?? this.dueDate,
      imagePath: imagePath ?? this.imagePath,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// String representation for debugging
  @override
  String toString() {
    return 'Task(id: $id, title: $title, priority: $priority, dueDate: $dueDate)';
  }
}

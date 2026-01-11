import 'package:hive/hive.dart';
import '../../Domain/Entities/Task.dart';

part 'TaskModel.g.dart';

/// Data model for Task with Hive serialization
/// Extends domain entity and adds persistence annotations
/// TypeAdapter is generated via build_runner
@HiveType(typeId: 0)
class TaskModel extends Task {
  @HiveField(0)
  @override
  final String id;

  @HiveField(1)
  @override
  final String title;

  @HiveField(2)
  @override
  final String description;

  @HiveField(3)
  @override
  final String priority;

  @HiveField(4)
  @override
  final DateTime dueDate;

  @HiveField(5)
  @override
  final String? imagePath;

  @HiveField(6)
  @override
  final DateTime createdAt;

  /// Constructor matching parent Task entity
  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.dueDate,
    this.imagePath,
    required this.createdAt,
  }) : super(
    id: id,
    title: title,
    description: description,
    priority: priority,
    dueDate: dueDate,
    imagePath: imagePath,
    createdAt: createdAt,
  );

  /// Converts domain Task entity to data TaskModel
  /// Used when persisting data
  factory TaskModel.fromEntity(Task task) {
    return TaskModel(
      id: task.id,
      title: task.title,
      description: task.description,
      priority: task.priority,
      dueDate: task.dueDate,
      imagePath: task.imagePath,
      createdAt: task.createdAt,
    );
  }

  /// Converts data TaskModel to domain Task entity
  /// Used when retrieving data
  Task toEntity() {
    return Task(
      id: id,
      title: title,
      description: description,
      priority: priority,
      dueDate: dueDate,
      imagePath: imagePath,
      createdAt: createdAt,
    );
  }

  /// Creates TaskModel from JSON (for future API integration)
  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      priority: json['priority'] as String,
      dueDate: DateTime.parse(json['dueDate'] as String),
      imagePath: json['imagePath'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  /// Converts TaskModel to JSON (for future API integration)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'priority': priority,
      'dueDate': dueDate.toIso8601String(),
      'imagePath': imagePath,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

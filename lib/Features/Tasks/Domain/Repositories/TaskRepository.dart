import '../Entities/Task.dart';

/// Abstract repository defining task data operations
/// This is a contract that data layer must implement
/// Follows Dependency Inversion Principle from SOLID
abstract class TaskRepository {
  /// Retrieves all tasks from storage
  /// Returns empty list if no tasks exist
  ///
  /// Throws [Exception] if storage operation fails
  Future<List<Task>> getAllTasks();

  /// Adds new task to storage
  ///
  /// Parameters:
  ///   - [task]: Task entity to be persisted
  ///
  /// Throws [Exception] if task.id already exists or storage fails
  Future<void> addTask(Task task);

  /// Updates existing task in storage
  ///
  /// Parameters:
  ///   - [task]: Task entity with updated values
  ///
  /// Throws [Exception] if task.id doesn't exist or storage fails
  Future<void> updateTask(Task task);

  /// Deletes task from storage
  ///
  /// Parameters:
  ///   - [id]: Unique identifier of task to delete
  ///
  /// Throws [Exception] if id doesn't exist or storage fails
  Future<void> deleteTask(String id);
}

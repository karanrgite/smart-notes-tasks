import 'package:hive/hive.dart';
import '../Models/TaskModel.dart';
import '../../../../Core/Constants/AppConstants.dart';

/// Local data source for task operations using Hive
/// Handles all database CRUD operations
/// Singleton pattern ensures single box instance
class TaskLocalDataSource {
  /// Private constructor for singleton pattern
  TaskLocalDataSource._();

  /// Singleton instance
  static final TaskLocalDataSource instance = TaskLocalDataSource._();

  /// Factory constructor returns singleton
  factory TaskLocalDataSource() => instance;

  /// Hive box instance (lazy loaded)
  Box<TaskModel>? _taskBox;

  /// Gets or opens Hive box for tasks
  /// Opens box only once and reuses for all operations
  Future<Box<TaskModel>> _getBox() async {
    _taskBox ??= await Hive.openBox<TaskModel>(AppConstants.tasksBoxName);
    return _taskBox!;
  }

  /// Retrieves all tasks from storage
  /// Returns list of TaskModel objects
  ///
  /// Throws [HiveError] if box cannot be opened
  Future<List<TaskModel>> getAllTasks() async {
    try {
      final box = await _getBox();
      return box.values.toList();
    } catch (e) {
      throw Exception('Failed to get tasks: $e');
    }
  }

  /// Adds new task to storage
  /// Uses task.id as key for fast lookups
  ///
  /// Parameters:
  ///   - [task]: TaskModel to persist
  ///
  /// Throws [HiveError] if write operation fails
  Future<void> addTask(TaskModel task) async {
    try {
      final box = await _getBox();
      await box.put(task.id, task);
    } catch (e) {
      throw Exception('Failed to add task: $e');
    }
  }

  /// Updates existing task in storage
  /// Uses put operation (upsert behavior)
  ///
  /// Parameters:
  ///   - [task]: TaskModel with updated values
  ///
  /// Throws [HiveError] if write operation fails
  Future<void> updateTask(TaskModel task) async {
    try {
      final box = await _getBox();
      await box.put(task.id, task);
    } catch (e) {
      throw Exception('Failed to update task: $e');
    }
  }

  /// Deletes task from storage by ID
  ///
  /// Parameters:
  ///   - [id]: Task identifier
  ///
  /// Throws [HiveError] if delete operation fails
  Future<void> deleteTask(String id) async {
    try {
      final box = await _getBox();
      await box.delete(id);
    } catch (e) {
      throw Exception('Failed to delete task: $e');
    }
  }

  /// Closes Hive box connection
  /// Should be called when app terminates
  Future<void> closeBox() async {
    await _taskBox?.close();
    _taskBox = null;
  }

  /// Clears all tasks from storage
  /// Used for testing or data reset
  Future<void> clearAllTasks() async {
    try {
      final box = await _getBox();
      await box.clear();
    } catch (e) {
      throw Exception('Failed to clear tasks: $e');
    }
  }
}

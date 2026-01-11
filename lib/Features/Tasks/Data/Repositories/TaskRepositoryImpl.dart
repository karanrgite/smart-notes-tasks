import '../../Domain/Entities/Task.dart';
import '../../Domain/Repositories/TaskRepository.dart';
import '../DataSources/TaskLocalDataSource.dart';
import '../Models/TaskModel.dart';

/// Concrete implementation of TaskRepository
/// Bridges domain and data layers
/// Converts between Task entities and TaskModel data models
class TaskRepositoryImpl implements TaskRepository {
  /// Data source dependency
  final TaskLocalDataSource _localDataSource;

  /// Constructor with dependency injection
  TaskRepositoryImpl(this._localDataSource);

  @override
  Future<List<Task>> getAllTasks() async {
    try {
      final taskModels = await _localDataSource.getAllTasks();
      // Convert data models to domain entities
      return taskModels.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw Exception('Repository: Failed to get tasks - $e');
    }
  }

  @override
  Future<void> addTask(Task task) async {
    try {
      // Convert domain entity to data model
      final taskModel = TaskModel.fromEntity(task);
      await _localDataSource.addTask(taskModel);
    } catch (e) {
      throw Exception('Repository: Failed to add task - $e');
    }
  }

  @override
  Future<void> updateTask(Task task) async {
    try {
      // Convert domain entity to data model
      final taskModel = TaskModel.fromEntity(task);
      await _localDataSource.updateTask(taskModel);
    } catch (e) {
      throw Exception('Repository: Failed to update task - $e');
    }
  }

  @override
  Future<void> deleteTask(String id) async {
    try {
      await _localDataSource.deleteTask(id);
    } catch (e) {
      throw Exception('Repository: Failed to delete task - $e');
    }
  }
}

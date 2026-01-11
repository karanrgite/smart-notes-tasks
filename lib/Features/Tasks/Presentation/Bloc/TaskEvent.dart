import 'package:equatable/equatable.dart';
import '../../Domain/Entities/Task.dart';

/// Base class for all Task-related events
/// Events represent user actions or system triggers
abstract class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List<Object> get props => [];
}

/// Event to load all tasks from storage
/// Triggered on app start, after add/update/delete, or on refresh
class LoadTasksEvent extends TaskEvent {
  const LoadTasksEvent();
}

/// Event to add new task
/// Contains the task entity to be persisted
class AddTaskEvent extends TaskEvent {
  final Task task;

  const AddTaskEvent(this.task);

  @override
  List<Object> get props => [task];
}

/// Event to update existing task
/// Contains the task entity with modified values
class UpdateTaskEvent extends TaskEvent {
  final Task task;

  const UpdateTaskEvent(this.task);

  @override
  List<Object> get props => [task];
}

/// Event to delete task by ID
/// Contains only the task identifier
class DeleteTaskEvent extends TaskEvent {
  final String taskId;

  const DeleteTaskEvent(this.taskId);

  @override
  List<Object> get props => [taskId];
}

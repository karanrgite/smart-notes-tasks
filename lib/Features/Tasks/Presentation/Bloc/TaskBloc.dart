import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Domain/Repositories/TaskRepository.dart';
import '../../../../Core/Constants/AppConstants.dart';
import 'TaskEvent.dart';
import 'TaskState.dart';

/// BLoC for managing task state and business logic
/// Handles events and emits corresponding states
/// Implements sorting logic as per requirements
class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository _repository;

  /// Constructor with repository dependency injection
  /// Initial state is TaskInitialState
  TaskBloc(this._repository) : super(const TaskInitialState()) {
    // Register event handlers
    on<LoadTasksEvent>(_onLoadTasks);
    on<AddTaskEvent>(_onAddTask);
    on<UpdateTaskEvent>(_onUpdateTask);
    on<DeleteTaskEvent>(_onDeleteTask);
  }

  /// Handles LoadTasksEvent
  /// Fetches all tasks, sorts them, and emits TaskLoadedState
  Future<void> _onLoadTasks(
      LoadTasksEvent event,
      Emitter<TaskState> emit,
      ) async {
    try {
      // Emit loading state
      emit(const TaskLoadingState());

      // Fetch tasks from repository
      final tasks = await _repository.getAllTasks();

      // Sort tasks by priority (High to Low), then by due date (earliest first)
      tasks.sort((a, b) {
        // Compare by priority first
        final priorityComparison = _getPriorityValue(b.priority)
            .compareTo(_getPriorityValue(a.priority));

        if (priorityComparison != 0) {
          return priorityComparison;
        }

        // If same priority, sort by due date (ascending)
        return a.dueDate.compareTo(b.dueDate);
      });

      // Emit loaded state with sorted tasks
      emit(TaskLoadedState(tasks));
    } catch (e) {
      // Emit error state if operation fails
      emit(TaskErrorState('Failed to load tasks: ${e.toString()}'));
    }
  }

  /// Handles AddTaskEvent
  /// Adds task to repository and reloads task list
  Future<void> _onAddTask(
      AddTaskEvent event,
      Emitter<TaskState> emit,
      ) async {
    try {
      // Add task to storage
      await _repository.addTask(event.task);

      // Reload tasks to reflect changes
      add(const LoadTasksEvent());
    } catch (e) {
      emit(TaskErrorState('Failed to add task: ${e.toString()}'));
    }
  }

  /// Handles UpdateTaskEvent
  /// Updates task in repository and reloads task list
  Future<void> _onUpdateTask(
      UpdateTaskEvent event,
      Emitter<TaskState> emit,
      ) async {
    try {
      // Update task in storage
      await _repository.updateTask(event.task);

      // Reload tasks to reflect changes
      add(const LoadTasksEvent());
    } catch (e) {
      emit(TaskErrorState('Failed to update task: ${e.toString()}'));
    }
  }

  /// Handles DeleteTaskEvent
  /// Deletes task from repository and reloads task list
  Future<void> _onDeleteTask(
      DeleteTaskEvent event,
      Emitter<TaskState> emit,
      ) async {
    try {
      // Delete task from storage
      await _repository.deleteTask(event.taskId);

      // Reload tasks to reflect changes
      add(const LoadTasksEvent());
    } catch (e) {
      emit(TaskErrorState('Failed to delete task: ${e.toString()}'));
    }
  }

  /// Converts priority string to numeric value for sorting
  /// High = 3, Medium = 2, Low = 1
  int _getPriorityValue(String priority) {
    switch (priority) {
      case AppConstants.priorityHigh:
        return 3;
      case AppConstants.priorityMedium:
        return 2;
      case AppConstants.priorityLow:
        return 1;
      default:
        return 0;
    }
  }
}

import 'package:equatable/equatable.dart';
import '../../Domain/Entities/Task.dart';

/// Base class for all Task-related states
/// States represent the current condition of the UI
abstract class TaskState extends Equatable {
  const TaskState();

  @override
  List<Object> get props => [];
}

/// Initial state when BLoC is created
/// No data loaded yet
class TaskInitialState extends TaskState {
  const TaskInitialState();
}

/// Loading state when data fetch is in progress
/// UI should show loading indicator
class TaskLoadingState extends TaskState {
  const TaskLoadingState();
}

/// Loaded state when tasks are successfully retrieved
/// Contains sorted list of tasks
class TaskLoadedState extends TaskState {
  final List<Task> tasks;

  const TaskLoadedState(this.tasks);

  @override
  List<Object> get props => [tasks];

  /// Convenience getter for empty state
  bool get isEmpty => tasks.isEmpty;

  /// Convenience getter for non-empty state
  bool get isNotEmpty => tasks.isNotEmpty;
}

/// Error state when an operation fails
/// Contains error message to display
class TaskErrorState extends TaskState {
  final String message;

  const TaskErrorState(this.message);

  @override
  List<Object> get props => [message];
}

/// Success state for operations like add/update/delete
/// Optional message for user feedback
class TaskOperationSuccessState extends TaskState {
  final String message;

  const TaskOperationSuccessState(this.message);

  @override
  List<Object> get props => [message];
}

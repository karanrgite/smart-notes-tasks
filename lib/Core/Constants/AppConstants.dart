class AppConstants {
  static const String appName = 'Smart Notes & Tasks';

  // Routes
  static const String homeRoute = '/home';
  static const String addTaskRoute = '/add-task';
  static const String detailRoute = '/task-detail';

  static const String priorityLow = 'Low';
  static const String priorityMedium = 'Medium';
  static const String priorityHigh = 'High';

  static const List<String> priorities = [
    priorityLow,
    priorityMedium,
    priorityHigh,
  ];

  static const String tasksBoxName = 'tasks_box';
}

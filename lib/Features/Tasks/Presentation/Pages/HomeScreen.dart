import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../Bloc/TaskBloc.dart';
import '../Bloc/TaskEvent.dart';
import '../Bloc/TaskState.dart';
import '../Widgets/TaskCard.dart';
import '../../../../Core/Constants/AppConstants.dart';
import '../../../../Core/Utils/ResponsiveHelper.dart';

/// Home screen displaying list of all tasks
/// Responsive layout: List view on mobile, Grid on tablet/desktop
/// Uses BlocBuilder to reactively update UI based on state
class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppConstants.appName,
          style: TextStyle(
            fontSize: ResponsiveHelper.getResponsiveFontSize(context, 20),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<TaskBloc>().add(const LoadTasksEvent());
            },
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: BlocBuilder<TaskBloc, TaskState>(
        builder: (context, state) {
          // Loading state
          if (state is TaskLoadingState) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // Loaded state
          else if (state is TaskLoadedState) {
            // Empty state
            if (state.isEmpty) {
              return _buildEmptyState(context);
            }

            // Responsive layout
            return LayoutBuilder(
              builder: (context, constraints) {
                // Desktop: Grid layout with sidebar potential
                if (ResponsiveHelper.isDesktop(context)) {
                  return _buildDesktopLayout(context, state.tasks);
                }

                // Tablet: 2-column grid
                else if (ResponsiveHelper.isTablet(context)) {
                  return _buildTabletLayout(context, state.tasks);
                }

                // Mobile: List view
                return _buildMobileLayout(context, state.tasks);
              },
            );
          }

          // Error state
          else if (state is TaskErrorState) {
            return _buildErrorState(context, state.message);
          }

          // Initial or unknown state
          return const SizedBox.shrink();
        },
      ),

      // Responsive FAB
      floatingActionButton: _buildResponsiveFAB(context),
    );
  }

  /// Mobile layout - List view
  Widget _buildMobileLayout(BuildContext context, List tasks) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<TaskBloc>().add(const LoadTasksEvent());
      },
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return TaskCard(task: tasks[index]);
        },
      ),
    );
  }

  /// Tablet layout - 2 column grid
  Widget _buildTabletLayout(BuildContext context, List tasks) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<TaskBloc>().add(const LoadTasksEvent());
      },
      child: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 3.0,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return TaskCard(task: tasks[index]);
        },
      ),
    );
  }

  /// Desktop layout - 3 column grid with centered content
  Widget _buildDesktopLayout(BuildContext context, List tasks) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1400),
        padding: const EdgeInsets.all(24),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: ResponsiveHelper.getGridColumns(context),
            childAspectRatio: 3.5,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
          ),
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            return TaskCard(task: tasks[index]);
          },
        ),
      ),
    );
  }

  /// Responsive Floating Action Button
  Widget _buildResponsiveFAB(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);

    if (isMobile) {
      return FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(AppConstants.addTaskRoute);
        },
        child: const Icon(Icons.add),
      );
    } else {
      return FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).pushNamed(AppConstants.addTaskRoute);
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Task'),
      );
    }
  }

  /// Builds empty state widget (responsive)
  Widget _buildEmptyState(BuildContext context) {
    final iconSize = ResponsiveHelper.getResponsiveValue<double>(
      context: context,
      mobile: 80,
      tablet: 100,
      desktop: 120,
    );

    return Center(
      child: Padding(
        padding: ResponsiveHelper.getResponsivePadding(context),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.task_outlined,
              size: iconSize,
              color: Colors.grey[300],
            ),
            const SizedBox(height: 16),
            Text(
              'No Tasks Yet',
              style: TextStyle(
                fontSize: ResponsiveHelper.getResponsiveFontSize(context, 20),
                fontWeight: FontWeight.w600,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              ResponsiveHelper.isMobile(context)
                  ? 'Tap + to create your first task'
                  : 'Click "Add Task" to create your first task',
              style: TextStyle(
                fontSize: ResponsiveHelper.getResponsiveFontSize(context, 14),
                color: Colors.grey[500],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  /// Builds error state widget (responsive)
  Widget _buildErrorState(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: ResponsiveHelper.getResponsivePadding(context),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: ResponsiveHelper.getResponsiveValue<double>(
                context: context,
                mobile: 60,
                tablet: 80,
                desktop: 100,
              ),
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              'Oops! Something went wrong',
              style: TextStyle(
                fontSize: ResponsiveHelper.getResponsiveFontSize(context, 18),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: TextStyle(
                fontSize: ResponsiveHelper.getResponsiveFontSize(context, 14),
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                context.read<TaskBloc>().add(const LoadTasksEvent());
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }
}

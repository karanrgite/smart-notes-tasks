import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Domain/Entities/Task.dart';
import '../Bloc/TaskBloc.dart';
import '../Bloc/TaskEvent.dart';
import '../../../../Core/Utils/DateFormatter.dart';
import '../../../../Core/Utils/ResponsiveHelper.dart';
import '../Widgets/PriorityChip.dart';
import 'AddEditTaskScreen.dart';

/// Task detail screen with responsive layout
/// Mobile: Full screen, Desktop: Dialog-style centered view
class TaskDetailScreen extends StatelessWidget {
  final Task task;

  const TaskDetailScreen({Key? key, required this.task}) : super(key: key);

  void _deleteTask(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Task'),
        content: const Text('Are you sure you want to delete this task?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<TaskBloc>().add(DeleteTaskEvent(task.id));
              Navigator.pop(dialogContext); // Close dialog
              Navigator.pop(context); // Close detail screen
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveHelper.isDesktop(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => AddEditTaskScreen(task: task),
                ),
              );
            },
            tooltip: 'Edit Task',
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _deleteTask(context),
            tooltip: 'Delete Task',
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Desktop: Centered card-style layout
          if (isDesktop) {
            return Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 900),
                margin: const EdgeInsets.all(32),
                child: Card(
                  elevation: 4,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(32),
                    child: _buildContent(context),
                  ),
                ),
              ),
            );
          }

          // Mobile/Tablet: Full screen scrollable
          return SingleChildScrollView(
            padding: ResponsiveHelper.getResponsivePadding(context),
            child: _buildContent(context),
          );
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image (if available)
        if (task.imagePath != null && task.imagePath!.isNotEmpty)
          _buildImage(context),

        SizedBox(height: isMobile ? 16 : 24),

        // Title
        Text(
          task.title,
          style: TextStyle(
            fontSize: ResponsiveHelper.getResponsiveFontSize(context, 24),
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: isMobile ? 12 : 16),

        // Description
        Text(
          task.description,
          style: TextStyle(
            fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
            color: Colors.grey[700],
            height: 1.6,
          ),
        ),
        SizedBox(height: isMobile ? 24 : 32),

        // Metadata section
        _buildMetadataSection(context),
      ],
    );
  }

  Widget _buildImage(BuildContext context) {
    final imageHeight = ResponsiveHelper.getResponsiveValue<double>(
      context: context,
      mobile: 200,
      tablet: 300,
      desktop: 400,
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: kIsWeb
          ? Image.network(
        task.imagePath!,
        width: double.infinity,
        height: imageHeight,
        fit: BoxFit.cover,
      )
          : Image.file(
        File(task.imagePath!),
        width: double.infinity,
        height: imageHeight,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildMetadataSection(BuildContext context) {
    final isDesktop = ResponsiveHelper.isDesktop(context);

    if (isDesktop) {
      // Desktop: Two-column layout
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMetadataRow(
                  context,
                  Icons.flag,
                  'Priority',
                  task.priority,
                  isChip: true,
                ),
                const SizedBox(height: 16),
                _buildMetadataRow(
                  context,
                  Icons.calendar_today,
                  'Due Date',
                  DateFormatter.formatDate(task.dueDate),
                ),
              ],
            ),
          ),
          const SizedBox(width: 32),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMetadataRow(
                  context,
                  Icons.access_time,
                  'Created At',
                  DateFormatter.formatDateTime(task.createdAt),
                ),
              ],
            ),
          ),
        ],
      );
    } else {
      // Mobile: Single column
      return Column(
        children: [
          _buildMetadataRow(
            context,
            Icons.flag,
            'Priority',
            task.priority,
            isChip: true,
          ),
          const SizedBox(height: 16),
          _buildMetadataRow(
            context,
            Icons.calendar_today,
            'Due Date',
            DateFormatter.formatDate(task.dueDate),
          ),
          const SizedBox(height: 16),
          _buildMetadataRow(
            context,
            Icons.access_time,
            'Created At',
            DateFormatter.formatDateTime(task.createdAt),
          ),
        ],
      );
    }
  }

  Widget _buildMetadataRow(
      BuildContext context,
      IconData icon,
      String label,
      String value, {
        bool isChip = false,
      }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          color: Theme.of(context).primaryColor,
          size: ResponsiveHelper.isMobile(context) ? 20 : 24,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: ResponsiveHelper.getResponsiveFontSize(context, 14),
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              isChip
                  ? PriorityChip(priority: value)
                  : Text(
                value,
                style: TextStyle(
                  fontSize: ResponsiveHelper.getResponsiveFontSize(
                    context,
                    16,
                  ),
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

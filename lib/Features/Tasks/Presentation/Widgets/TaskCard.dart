import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../../Domain/Entities/Task.dart';
import '../../../../Core/Utils/DateFormatter.dart';
import '../../../../Core/Utils/ResponsiveHelper.dart';
import '../../../../Core/Constants/AppConstants.dart';
import 'PriorityChip.dart';

/// Reusable card widget for displaying task preview
/// Responsive layout adapts to mobile, tablet, and desktop
/// Shows image, title, description, priority, and due date
class TaskCard extends StatelessWidget {
  final Task task;

  const TaskCard({
    Key? key,
    required this.task,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final isDesktop = ResponsiveHelper.isDesktop(context);

    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.isMobile(context) ? 16 : 8,
        vertical: 8,
      ),
      child: InkWell(
        onTap: () {
          Navigator.of(context).pushNamed(
            AppConstants.detailRoute,
            arguments: task,
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(isMobile ? 12 : 16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Desktop: horizontal layout with larger image
              if (isDesktop && constraints.maxWidth > 600) {
                return _buildDesktopLayout(context);
              }
              // Mobile/Tablet: compact layout
              return _buildMobileLayout(context);
            },
          ),
        ),
      ),
    );
  }

  /// Mobile and tablet layout (compact)
  Widget _buildMobileLayout(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image thumbnail (if available)
          if (task.imagePath != null && task.imagePath!.isNotEmpty)
            _buildImageThumbnail(context, size: isMobile ? 60 : 80),

          // Task content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title
                Text(
                  task.title,
                  style: TextStyle(
                    fontSize: ResponsiveHelper.getResponsiveFontSize(context, 16),
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: isMobile ? 4 : 6),

                // Description
                Flexible(
                  child: Text(
                    task.description,
                    style: TextStyle(
                      fontSize: ResponsiveHelper.getResponsiveFontSize(context, 14),
                      color: Colors.grey[600],
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(height: isMobile ? 6 : 8),

                // Priority and Due Date
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    PriorityChip(priority: task.priority),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.calendar_today,
                          size: ResponsiveHelper.isMobile(context) ? 12 : 14,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          DateFormatter.formatDate(task.dueDate),
                          style: TextStyle(
                            fontSize: ResponsiveHelper.getResponsiveFontSize(context, 11),
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Desktop layout (expanded with more info)
  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Larger image thumbnail for desktop
        if (task.imagePath != null && task.imagePath!.isNotEmpty)
          _buildImageThumbnail(context, size: 120),

        // Task content with more details
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Title
              Text(
                task.title,
                style: TextStyle(
                  fontSize: ResponsiveHelper.getResponsiveFontSize(context, 18),
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),

              // Description
              Text(
                task.description,
                style: TextStyle(
                  fontSize: ResponsiveHelper.getResponsiveFontSize(context, 15),
                  color: Colors.grey[600],
                  height: 1.5,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),

              // Metadata row
              Wrap(
                spacing: 16,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  PriorityChip(priority: task.priority),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 16,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Due: ${DateFormatter.formatDate(task.dueDate)}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 16,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Created: ${DateFormatter.formatDate(task.createdAt)}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),

        // Action icon for desktop
        const SizedBox(width: 16),
        Icon(
          Icons.arrow_forward_ios,
          size: 20,
          color: Colors.grey[400],
        ),
      ],
    );
  }

  /// Builds responsive image thumbnail
  Widget _buildImageThumbnail(BuildContext context, {required double size}) {
    return Padding(
      padding: EdgeInsets.only(
        right: ResponsiveHelper.isMobile(context) ? 12 : 16,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: kIsWeb
            ? Image.network(
          task.imagePath!,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return _buildImagePlaceholder(size);
          },
        )
            : Image.file(
          File(task.imagePath!),
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return _buildImagePlaceholder(size);
          },
        ),
      ),
    );
  }

  /// Placeholder for failed image loads
  Widget _buildImagePlaceholder(double size) {
    return Container(
      width: size,
      height: size,
      color: Colors.grey[300],
      child: Icon(
        Icons.image_not_supported,
        color: Colors.grey[600],
        size: size * 0.4,
      ),
    );
  }
}

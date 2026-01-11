import 'package:flutter/material.dart';
import '../../../../Core/Constants/AppConstants.dart';
import '../../../../Core/Utils/ResponsiveHelper.dart';

/// Reusable widget for displaying priority level
/// Color-coded chip: Red (High), Orange (Medium), Green (Low)
/// Responsive sizing for different screen sizes
class PriorityChip extends StatelessWidget {
  final String priority;
  final double? fontSize;

  const PriorityChip({
    Key? key,
    required this.priority,
    this.fontSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Get color based on priority
    final color = _getPriorityColor(priority);

    // Responsive font size
    final responsiveFontSize = fontSize ??
        ResponsiveHelper.getResponsiveValue<double>(
          context: context,
          mobile: 11,
          tablet: 12,
          desktop: 13,
        );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.isMobile(context) ? 8 : 12,
        vertical: ResponsiveHelper.isMobile(context) ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Text(
        priority,
        style: TextStyle(
          fontSize: responsiveFontSize,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  /// Returns color based on priority level
  Color _getPriorityColor(String priority) {
    switch (priority) {
      case AppConstants.priorityHigh:
        return Colors.red;
      case AppConstants.priorityMedium:
        return Colors.orange;
      case AppConstants.priorityLow:
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}

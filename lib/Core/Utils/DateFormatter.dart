import 'package:intl/intl.dart';

/// Utility class for formatting date and time
/// Provides consistent date display across the application
class DateFormatter {
  // Prevent instantiation
  DateFormatter._();

  /// Formats date as "Jan 09, 2026"
  ///
  /// Example:
  /// ```dart
  /// DateTime date = DateTime(2026, 1, 9);
  /// String formatted = DateFormatter.formatDate(date);
  /// print(formatted); // Output: Jan 09, 2026
  /// ```
  static String formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy').format(date);
  }

  /// Formats date with time as "Jan 09, 2026 08:30 PM"
  ///
  /// Example:
  /// ```dart
  /// DateTime date = DateTime(2026, 1, 9, 20, 30);
  /// String formatted = DateFormatter.formatDateTime(date);
  /// print(formatted); // Output: Jan 09, 2026 08:30 PM
  /// ```
  static String formatDateTime(DateTime date) {
    return DateFormat('MMM dd, yyyy hh:mm a').format(date);
  }

  /// Formats time only as "08:30 PM"
  static String formatTime(DateTime date) {
    return DateFormat('hh:mm a').format(date);
  }

  /// Gets relative time like "Today", "Yesterday", "2 days ago"
  static String getRelativeDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dateToCheck = DateTime(date.year, date.month, date.day);

    if (dateToCheck == today) {
      return 'Today';
    } else if (dateToCheck == yesterday) {
      return 'Yesterday';
    } else if (dateToCheck.isAfter(today)) {
      final difference = dateToCheck.difference(today).inDays;
      return 'In $difference ${difference == 1 ? 'day' : 'days'}';
    } else {
      final difference = today.difference(dateToCheck).inDays;
      return '$difference ${difference == 1 ? 'day' : 'days'} ago';
    }
  }
}

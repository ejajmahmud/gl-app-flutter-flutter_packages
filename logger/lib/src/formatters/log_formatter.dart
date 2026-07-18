import '../log_event.dart';

/// Base interface for formatting log events into strings
///
/// Implement this to create custom log formatters for different output styles.
/// (JSON, pretty-printed, CSV, etc.)
///
/// Example:
/// ```dart
/// class CustomFormatter implements LogFormatter {
///   @override
///   String format(LogEvent event) {
///     return '\${event.level}: \${event.message}';
///   }
/// }
/// ```
abstract class LogFormatter {
  /// Convert a log event to a formatted string
  String format(LogEvent event);
}

import '../log_event.dart';

/// Base interface for filtering log events
///
/// Implement this to create custom filters that determine which events should be logged.
/// Filters are applied before events reach outputs
///
/// Example:
/// ```dart
/// class ProductionFilter implements LogFilter {
///   @override
///   bool shouldLog(LogEvent event) {
///     return event.level.value >= LogLevel.warning.value;
///   }
/// }
/// ```
abstract class LogFilter {
  /// Determine if a log event should be processed.
  /// Return true to log, false to skip
  bool shouldLog(LogEvent event);
}

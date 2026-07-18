import 'log_level.dart';

/// Single log event with all context information
///
/// Created when a log method is called and passed to all configured outputs.
/// Contains timestamp, level, logger name, message, and optional error/stacktrace
class LogEvent {
  final DateTime time;
  final LogLevel level;
  final String loggerName;
  final String message;
  final Object? error;
  final StackTrace? stackTrace;

  LogEvent({
    required this.time,
    required this.level,
    required this.loggerName,
    required this.message,
    this.error,
    this.stackTrace,
  });
}

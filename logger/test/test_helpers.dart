import 'package:euhfs_logger/logger.dart';

/// Helper to create a test log event quickly
LogEvent createTestEvent({
  DateTime? time,
  LogLevel level = LogLevel.info,
  String loggerName = 'TestLogger',
  String message = 'Test message',
  Object? error,
  StackTrace? stackTrace,
}) {
  return LogEvent(
    time: time ?? DateTime.now(),
    level: level,
    loggerName: loggerName,
    message: message,
    error: error,
    stackTrace: stackTrace,
  );
}

/// Helper to create a logger with test defaults
Logger createTestLogger({String name = 'TestLogger'}) {
  return Logger(name);
}

import 'dart:convert';
import '../log_event.dart';
import '../time_formatters/time_formatter.dart';
import 'log_formatter.dart';

/// Formats log events into pretty-printed JSON with indentation
///
/// Produces human-readable JSON output with 2-space indentation.
/// Includes timestamp, level, logger name, message, and error details if present.
/// Useful for development and debugging
///
/// Example:
/// ```dart
/// final formatter = JSONPrettyFormatter(timeFormat: TimeFormatPreset.isoStandard);
/// Logger.configure(outputs: [ConsoleOutput(formatter: formatter)]);
/// ```
///
/// Example output:
/// ```json
/// {
///   "time": "2026-03-21 14:30:45",
///   "level": "INFO",
///   "logger": "MyLogger",
///   "message": "User logged in",
///   "error": null,
///   "stackTrace": null
/// }
/// ```
class JSONPrettyFormatter implements LogFormatter {
  /// Formatter for converting timestamps to strings
  final TimeFormatter timeFormatter;

  /// Create a JSON pretty formatter with an optional predefined time format preset.
  /// Defaults to [TimeFormatPreset.isoStandard] if not specified
  JSONPrettyFormatter({TimeFormatPreset timeFormat = TimeFormatPreset.isoStandard})
    : timeFormatter = TimeFormatter(timeFormat: timeFormat);

  /// Format a log event into indented JSON
  @override
  String format(LogEvent event) {
    final timestamp = timeFormatter.formatTime(event.time);

    return JsonEncoder.withIndent('  ').convert({
      'time': timestamp,
      'level': event.level.name,
      'logger': event.loggerName,
      'message': event.message.toString(),
      'error': event.error?.toString(),
      'stackTrace': event.stackTrace?.toString().split('\n'),
    });
  }
}

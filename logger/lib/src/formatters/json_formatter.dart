import 'dart:convert';
import '../log_event.dart';
import '../time_formatters/time_formatter.dart';
import 'log_formatter.dart';

/// Formats log events into compact JSON on a single line
///
/// Produces machine-readable JSON output without indentation.
/// Includes timestamp, level, logger name, message, and error details if present.
/// Ideal for production logging and log aggregation services
///
/// Example:
/// ```dart
/// final formatter = JSONFormatter(timeFormat: TimeFormatPreset.isoStandard);
/// Logger.configure(outputs: [FileOutput(path: 'logs/app.log', formatter: formatter)]);
/// ```
///
/// Example output:
/// ```json
/// {"time":"2026-03-21 14:30:45","level":"INFO","logger":"MyLogger","message":"User logged in","error":null,"stackTrace":null}
/// ```
class JSONFormatter implements LogFormatter {
  /// Formatter for converting timestamps to strings
  final TimeFormatter timeFormatter;

  /// Create a JSON formatter with an optional predefined time format preset.
  /// Defaults to [TimeFormatPreset.isoStandard] if not specified
  JSONFormatter({TimeFormatPreset timeFormat = TimeFormatPreset.isoStandard})
    : timeFormatter = TimeFormatter(timeFormat: timeFormat);

  /// Format a log event into a compact single line JSON
  @override
  String format(LogEvent event) {
    final timestamp = timeFormatter.formatTime(event.time);

    return JsonEncoder().convert({
      'time': timestamp,
      'level': event.level.name,
      'logger': event.loggerName,
      'message': event.message.toString(),
      'error': event.error?.toString(),
      'stackTrace': event.stackTrace?.toString(),
    });
  }
}

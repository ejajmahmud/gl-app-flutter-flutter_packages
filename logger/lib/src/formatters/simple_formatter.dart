import '../log_event.dart';
import '../time_formatters/time_formatter.dart';
import 'log_formatter.dart';

/// Formats log events into simple, readable text output
///
/// Produces single-line logs with timestamp, level, logger name, and message.
/// Example output: `[2026-03-21 14:30:45] INFO: [MyLogger] User logged in`
///
/// Example:
/// ```dart
/// final formatter = SimpleFormatter(timeFormat: TimeFormatPreset.isoStandard);
/// Logger.configure(outputs: [ConsoleOutput(formatter: formatter)]);
/// ```
class SimpleFormatter implements LogFormatter {
  /// Formatter for converting timestamps to strings
  final TimeFormatter timeFormatter;

  /// Create a simple formatter with an optional predefined time format preset.
  /// Defaults to [TimeFormatPreset.isoStandard] if not specified
  SimpleFormatter({TimeFormatPreset timeFormat = TimeFormatPreset.isoStandard})
    : timeFormatter = TimeFormatter(timeFormat: timeFormat);

  @override
  format(LogEvent event) {
    final timestamp = timeFormatter.formatTime(event.time);

    return '[$timestamp] ${event.level.name.toUpperCase()} [${event.loggerName}]: ${event.message}';
  }
}

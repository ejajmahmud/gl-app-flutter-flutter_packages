import '../log_event.dart';
import '../time_formatters/time_formatter.dart';
import 'log_formatter.dart';

/// Formats log events into a compact single-line output with all details inline
///
/// Produces space-efficient logs with timestamp, level, logger name, message, and errors.
/// All information on one line with pipe separators for easy parsing.
///
/// Example:
/// ```dart
/// final formatter = CompactSingleLineFormatter(timeFormat: TimeFormatPreset.timeShort);
/// Logger.configure(outputs: [FileOutput(path: 'logs/app.log', formatter: formatter)]);
/// ```
///
/// Example output: `[14:30:45] ERROR [MyLogger] Connection failed | ERROR: SocketException | STACKTRACE: main at main.dart:42 | ...`
class CompactSingleLineFormatter implements LogFormatter {
  /// Formatter for converting timestamps to strings
  final TimeFormatter timeFormatter;

  /// Create a compact single-line formatter with an optional predefined time format preset.
  /// Defaults to [TimeFormatPreset.isoStandard] if not specified
  CompactSingleLineFormatter({TimeFormatPreset timeFormat = TimeFormatPreset.isoStandard})
    : timeFormatter = TimeFormatter(timeFormat: timeFormat);

  /// Format a log event into a compact single line string.
  /// Includes error and stacktrace inline if present
  @override
  String format(LogEvent event) {
    final timestamp = timeFormatter.formatTime(event.time);
    final buffer = StringBuffer();
    buffer.write('[$timestamp]');
    buffer.write(' ${event.level.name.toUpperCase()}');
    buffer.write(' [${event.loggerName}] ');
    buffer.write(event.message);

    if (event.error != null) {
      buffer.write(' | ERROR: ${event.error}');
    }

    if (event.stackTrace != null) {
      final trace = event.stackTrace.toString().replaceAll('\n', ' | ');
      buffer.write(' | STACKTRACE: $trace');
    }

    return buffer.toString();
  }
}

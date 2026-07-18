import '../log_event.dart';
import '../log_level.dart';
import '../time_formatters/time_formatter.dart';
import 'log_formatter.dart';

/// Formats log events with color codes and emojis for pretty console output
///
/// Produces colorized, emoji-decorated logs for enhanced readability in development.
/// Uses ANSI color codes and level-specific emojis.
///
/// Example:
/// ```dart
/// final formatter = ConsolePrettyFormatter(timeFormat: TimeFormatPreset.isoStandard);
/// Logger.configure(outputs: [ConsoleOutput(formatter: formatter)]);
/// ```
///
/// Example output: `[2026-03-21 14:30:45] 🐛 DEBUG [App]: Connection established`
class ConsolePrettyFormatter implements LogFormatter {
  /// Formatter for converting timestamps to strings
  final TimeFormatter timeFormatter;

  /// Create a console pretty formatter with an optional predefined time format preset.
  /// Defaults to [TimeFormatPreset.isoStandard] if not specified
  ConsolePrettyFormatter({TimeFormatPreset timeFormat = TimeFormatPreset.isoStandard})
    : timeFormatter = TimeFormatter(timeFormat: timeFormat);

  /// Format a log event with colors and emojis for console output
  @override
  String format(LogEvent event) {
    final timestamp = timeFormatter.formatTime(event.time);
    final emoji = _emoji(event.level);
    final msg = '[$timestamp] $emoji ${event.level.name.toUpperCase()} [${event.loggerName}]: ${event.message}';
    final color = _color(event.level);
    return '$color$msg\x1b[0m';
  }

  /// Colors associated with the log level for prettier logs
  String _color(LogLevel level) {
    switch (level) {
      case LogLevel.verbose:
        return '\x1B[90m';
      case LogLevel.debug:
        return '\x1B[36m';
      case LogLevel.info:
        return '\x1B[34m';
      case LogLevel.warning:
        return '\x1B[33m';
      case LogLevel.error:
        return '\x1B[31m';
      case LogLevel.fatal:
        return '\x1B[35m\x1B[1m';
    }
  }

  /// Emojis associated with the log level because why not
  String _emoji(LogLevel level) {
    switch (level) {
      case LogLevel.verbose:
        return '🌪️';
      case LogLevel.debug:
        return '🐛';
      case LogLevel.info:
        return 'ℹ️';
      case LogLevel.warning:
        return '⚠️';
      case LogLevel.error:
        return '❌';
      case LogLevel.fatal:
        return '💣';
    }
  }
}

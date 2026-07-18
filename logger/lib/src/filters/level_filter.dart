import '../log_event.dart';
import '../log_level.dart';
import '../logger.dart';
import 'log_filter.dart';

/// Filters log events based on their severity level
///
/// Only logs events at or above the specified level.
/// Can use a global level or override with a custom level.
/// Example: with INFO level, logs INFO, WARNING, ERROR, and FATAL but skips VERBOSE and DEBUG
///
/// Example:
/// ```dart
/// final filter = LevelFilter(getGlobalLevel: () => LogLevel.warning);
/// Logger.configure(filters: [filter]);
/// ```
class LevelFilter implements LogFilter {
  /// Optional override level that takes precedence over global level.
  /// If null, uses the level from getGlobalLevel()
  LogLevel? overrideLevel;

  /// Function to retrieve the current global log level.
  /// Defaults to Logger.globalLevel if not specified
  final LogLevel Function() getGlobalLevel;

  /// Create a level filter with optional custom level getter.
  /// Defaults to using Logger.globalLevel if not specified
  LevelFilter({LogLevel Function()? getGlobalLevel}) : getGlobalLevel = getGlobalLevel ?? (() => Logger.globalLevel);

  /// Check if an event meets the minimum log level
  @override
  bool shouldLog(LogEvent event) {
    final effectiveLevel = overrideLevel ?? getGlobalLevel();
    return event.level.value >= effectiveLevel.value;
  }
}

import 'filters/level_filter.dart';
import 'log_event.dart';
import 'log_level.dart';
import 'outputs/console_output.dart';
import 'outputs/log_output.dart';
import 'time_formatters/time_formatter.dart';

/// Simple logger for debugging and monitoring inspired by the logger package:
/// https://pub.dev/packages/logger
///
/// Features:
/// - 5 log levels: verbose, debug, info, warning, error, fatal
/// - Named loggers for easy filtering: `Logger('Network').info('Request')`
/// - Global + per-logger level control
/// - Console and file output support
///
/// Basic usage:
/// ```dart
/// Logger.globalLevel = kDebugMode ? LogLevel.verbose : LogLevel.warning;
/// final logger = Logger('App');
/// logger.info('App started');
/// logger.error('Failed to load', stackTrace);
/// ```
///
/// Named loggers (cached):
/// ```dart
/// Logger.get('Network').debug('Request sent');
/// Logger.get('Network').warning('Timeout');
/// ```
class Logger {
  /// Cached named logger instances
  static final Map<String, Logger> _loggers = {};

  /// Get or create a named logger.
  /// Returns the same instance for the same name
  static Logger get(String name) => _loggers.putIfAbsent(name, () => Logger(name));

  /// Global default level for all loggers
  static LogLevel globalLevel = LogLevel.verbose;

  /// Configure global outputs for all loggers
  static void configure({required List<LogOutput> outputs}) {
    globalOutputs.clear();
    globalOutputs.addAll(outputs);
  }

  /// Set global time format preset for all loggers.
  static void globalTimeFormatter(TimeFormatPreset timeFormat) {
    TimeFormatter.setFormat(timeFormat);
  }

  /// Name/label for this logger (e.g., 'Authentication', 'Network', 'Database').
  /// Appears in every log message for easy identification
  final String name;

  final LevelFilter _filter;
  static final List<LogOutput> globalOutputs = [];
  final List<LogOutput> _outputs;

  Logger(this.name, {outputs})
    : _filter = LevelFilter(),
      _outputs = outputs ?? (globalOutputs.isNotEmpty ? List.from(globalOutputs) : [ConsoleOutput()]);

  /// Internal log method
  Future<void> _log(LogLevel level, dynamic message, {Object? error, StackTrace? stackTrace}) async {
    final event = LogEvent(
      time: DateTime.now(),
      level: level,
      loggerName: name,
      message: message.toString(),
      error: error,
      stackTrace: stackTrace,
    );

    // Check if the current level should be logged
    if (!_filter.shouldLog(event)) return;

    for (final output in _outputs) {
      await output.output(event);
    }
  }

  // Logging methods

  /// Helper method to make sure not to miss any parameter in actual methods
  Future<void> _logAtLevel(LogLevel level, dynamic message, {Object? error, StackTrace? stackTrace}) =>
      _log(level, message, error: error, stackTrace: stackTrace);

  /// Verbose diagnostic info (most detailed)
  Future<void> verbose(dynamic message, {Object? error, StackTrace? stackTrace}) =>
      _logAtLevel(LogLevel.verbose, message, error: error, stackTrace: stackTrace);

  /// Debug messages (development only)
  Future<void> debug(dynamic message, {Object? error, StackTrace? stackTrace}) =>
      _logAtLevel(LogLevel.debug, message, error: error, stackTrace: stackTrace);

  /// General info messages
  Future<void> info(dynamic message, {Object? error, StackTrace? stackTrace}) =>
      _logAtLevel(LogLevel.info, message, error: error, stackTrace: stackTrace);

  /// Warnings that are unexpected but recoverable
  Future<void> warning(dynamic message, {Object? error, StackTrace? stackTrace}) =>
      _logAtLevel(LogLevel.warning, message, error: error, stackTrace: stackTrace);

  /// Errors with optional stacktrace
  Future<void> error(dynamic message, {Object? error, StackTrace? stackTrace}) =>
      _logAtLevel(LogLevel.error, message, error: error, stackTrace: stackTrace);

  /// Fatal errors
  Future<void> fatal(dynamic message, {Object? error, StackTrace? stackTrace}) =>
      _logAtLevel(LogLevel.fatal, message, error: error, stackTrace: stackTrace);

  /// Set the minimum level for this logger only
  ///
  /// Example:
  /// ```dart
  /// Logger.get('Logger').setLevel(LogLevel.fatal);
  /// ```
  void setLevel(LogLevel level) => _filter.overrideLevel = level;

  /// Reset to global level
  ///
  /// Example:
  /// ```dart
  /// Logger.get('Logger').clearLevel();
  /// ```
  void clearLevel() => _filter.overrideLevel = null;
}

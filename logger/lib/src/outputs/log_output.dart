import '../log_event.dart';

/// Base class for all log outputs
///
/// Implement this to create custom outputs (file, network, database, etc).
/// Each output receives LogEvent and decides what to do with it
abstract class LogOutput {
  /// Process a log event
  ///
  /// Called for every log message that passes the level filter.
  /// Implementations should handle their own async operations
  Future<void> output(LogEvent event);
}

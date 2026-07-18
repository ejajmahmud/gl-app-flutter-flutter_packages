import 'package:euhfs_logger/src/formatters/simple_formatter.dart';

import '../formatters/log_formatter.dart';
import '../log_event.dart';
import 'log_output.dart';

/// Writes logs to console output
///
/// Default output if no other outputs are configured.
/// Prints formatted message along with error and stacktrace if present
///
/// Example:
/// ```dart
/// Logger.configure(outputs: [ConsoleOutput()]);
/// ```
class ConsoleOutput implements LogOutput {
  /// Formatter to convert LogEvent to string
  final LogFormatter formatter;

  /// Create console output with optional custom formatter.
  /// Falls back to SimpleFormatter if not specified
  ConsoleOutput({LogFormatter? formatter}) : formatter = formatter ?? SimpleFormatter();

  @override
  Future<void> output(LogEvent event) async {
    print(formatter.format(event));

    if (event.error != null) print('ERROR: ${event.error}');
    if (event.stackTrace != null) print('STACKTRACE:\n${event.stackTrace}');
  }
}

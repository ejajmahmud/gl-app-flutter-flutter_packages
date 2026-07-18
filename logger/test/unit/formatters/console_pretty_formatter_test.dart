import 'package:flutter_test/flutter_test.dart';
import 'package:euhfs_logger/logger.dart';

void main() {
  group('ConsolePrettyFormatter', () {
    late ConsolePrettyFormatter formatter;

    setUp(() {
      formatter = ConsolePrettyFormatter(timeFormat: TimeFormatPreset.isoTime);
    });

    test('includes emoji for each log level', () {
      final events = {
        LogLevel.verbose: '🌪️',
        LogLevel.debug: '🐛',
        LogLevel.info: 'ℹ️',
        LogLevel.warning: '⚠️',
        LogLevel.error: '❌',
        LogLevel.fatal: '💣',
      };

      for (final entry in events.entries) {
        final event = LogEvent(time: DateTime.now(), level: entry.key, loggerName: 'TestLogger', message: 'Test');

        final result = formatter.format(event);
        expect(result, contains(entry.value));
      }
    });

    test('includes ANSI color codes', () {
      final event = LogEvent(
        time: DateTime.now(),
        level: LogLevel.info,
        loggerName: 'TestLogger',
        message: 'Test message',
      );

      final result = formatter.format(event);

      expect(result, contains('\x1B['));
      expect(result, contains('\x1b[0m'));
    });

    test('formats with timestamp and level', () {
      final event = LogEvent(
        time: DateTime(2026, 3, 21, 14, 30, 45),
        level: LogLevel.warning,
        loggerName: 'TestLogger',
        message: 'Warning message',
      );

      final result = formatter.format(event);

      expect(result, contains('WARNING'));
      expect(result, contains('Warning message'));
    });
  });
}

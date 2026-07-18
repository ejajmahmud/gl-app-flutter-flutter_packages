import 'package:flutter_test/flutter_test.dart';
import 'package:euhfs_logger/logger.dart';

void main() {
  group('SimpleFormatter', () {
    late SimpleFormatter formatter;

    setUp(() {
      formatter = SimpleFormatter(timeFormat: TimeFormatPreset.isoStandard);
    });

    test('formats log event with correct structure', () {
      final event = LogEvent(
        time: DateTime(2026, 3, 21, 14, 30, 45),
        level: LogLevel.info,
        loggerName: 'TestLogger',
        message: 'Test message',
      );

      final result = formatter.format(event);

      expect(result, contains('[2026-03-21 14:30:45]'));
      expect(result, contains('INFO'));
      expect(result, contains('TestLogger'));
      expect(result, contains('Test message'));
    });

    test('uppercases log level', () {
      final event = LogEvent(
        time: DateTime(2026, 3, 21, 14, 30, 45),
        level: LogLevel.debug,
        loggerName: 'TestLogger',
        message: 'Debug message',
      );

      final result = formatter.format(event);

      expect(result, contains('DEBUG'));
    });

    test('handles all log levels', () {
      final levels = [
        LogLevel.verbose,
        LogLevel.debug,
        LogLevel.info,
        LogLevel.warning,
        LogLevel.error,
        LogLevel.fatal,
      ];

      for (final level in levels) {
        final event = LogEvent(time: DateTime.now(), level: level, loggerName: 'TestLogger', message: 'Test');

        final result = formatter.format(event);
        expect(result, contains(level.name.toUpperCase()));
      }
    });
  });
}

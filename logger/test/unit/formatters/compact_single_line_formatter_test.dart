import 'package:flutter_test/flutter_test.dart';
import 'package:euhfs_logger/logger.dart';

void main() {
  group('CompactSingleLineFormatter', () {
    late CompactSingleLineFormatter formatter;

    setUp(() {
      formatter = CompactSingleLineFormatter(timeFormat: TimeFormatPreset.isoTime);
    });

    test('formats log event on single line', () {
      final event = LogEvent(
        time: DateTime(2026, 3, 21, 14, 30, 45),
        level: LogLevel.info,
        loggerName: 'TestLogger',
        message: 'Test message',
      );

      final result = formatter.format(event);

      expect(result.contains('\n'), false);
      expect(result, contains('[14:30:45]'));
      expect(result, contains('INFO'));
      expect(result, contains('TestLogger'));
      expect(result, contains('Test message'));
    });

    test('includes error information when present', () {
      final event = LogEvent(
        time: DateTime.now(),
        level: LogLevel.error,
        loggerName: 'TestLogger',
        message: 'Error occurred',
        error: Exception('Test error'),
      );

      final result = formatter.format(event);

      expect(result, contains('ERROR:'));
      expect(result, contains('Exception'));
    });

    test('includes stacktrace on single line with pipe separators', () {
      final event = LogEvent(
        time: DateTime.now(),
        level: LogLevel.error,
        loggerName: 'TestLogger',
        message: 'Error occurred',
        stackTrace: StackTrace.current,
      );

      final result = formatter.format(event);

      expect(result, contains('STACKTRACE:'));
      expect(result.contains('\n'), false);
    });
  });
}

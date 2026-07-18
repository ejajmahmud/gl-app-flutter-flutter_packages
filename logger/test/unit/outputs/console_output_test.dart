import 'package:flutter_test/flutter_test.dart';
import 'package:euhfs_logger/logger.dart';

void main() {
  group('ConsoleOutput', () {
    test('creates with default formatter', () {
      final output = ConsoleOutput();
      expect(output.formatter, isNotNull);
    });

    test('creates with custom formatter', () {
      final customFormatter = SimpleFormatter();
      final output = ConsoleOutput(formatter: customFormatter);
      expect(output.formatter, equals(customFormatter));
    });

    test('outputs log event without errors', () async {
      final output = ConsoleOutput(formatter: SimpleFormatter());
      final event = LogEvent(time: DateTime.now(), level: LogLevel.info, loggerName: 'Test', message: 'Test message');

      expect(() => output.output(event), returnsNormally);
    });

    test('handles events with errors', () async {
      final output = ConsoleOutput(formatter: SimpleFormatter());
      final event = LogEvent(
        time: DateTime.now(),
        level: LogLevel.error,
        loggerName: 'Test',
        message: 'Error message',
        error: Exception('Test error'),
      );

      expect(() => output.output(event), returnsNormally);
    });

    test('handles events with stacktraces', () async {
      final output = ConsoleOutput(formatter: SimpleFormatter());
      final event = LogEvent(
        time: DateTime.now(),
        level: LogLevel.error,
        loggerName: 'Test',
        message: 'Error message',
        stackTrace: StackTrace.current,
      );

      expect(() => output.output(event), returnsNormally);
    });
  });
}

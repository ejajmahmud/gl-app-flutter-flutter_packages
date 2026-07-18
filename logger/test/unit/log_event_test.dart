import 'package:flutter_test/flutter_test.dart';
import 'package:euhfs_logger/logger.dart';

void main() {
  group('LogEvent', () {
    test('creates event with required fields', () {
      final time = DateTime.now();
      final event = LogEvent(time: time, level: LogLevel.info, loggerName: 'TestLogger', message: 'Test message');

      expect(event.time, equals(time));
      expect(event.level, equals(LogLevel.info));
      expect(event.loggerName, equals('TestLogger'));
      expect(event.message, equals('Test message'));
      expect(event.error, isNull);
      expect(event.stackTrace, isNull);
    });

    test('creates event with error', () {
      final error = Exception('Test error');
      final event = LogEvent(
        time: DateTime.now(),
        level: LogLevel.error,
        loggerName: 'TestLogger',
        message: 'Error occurred',
        error: error,
      );

      expect(event.error, equals(error));
    });

    test('creates event with stacktrace', () {
      final stackTrace = StackTrace.current;
      final event = LogEvent(
        time: DateTime.now(),
        level: LogLevel.error,
        loggerName: 'TestLogger',
        message: 'Error occurred',
        stackTrace: stackTrace,
      );

      expect(event.stackTrace, equals(stackTrace));
    });

    test('creates event with all fields', () {
      final time = DateTime.now();
      final error = Exception('Test error');
      final stackTrace = StackTrace.current;

      final event = LogEvent(
        time: time,
        level: LogLevel.fatal,
        loggerName: 'TestLogger',
        message: 'Fatal error',
        error: error,
        stackTrace: stackTrace,
      );

      expect(event.time, equals(time));
      expect(event.level, equals(LogLevel.fatal));
      expect(event.loggerName, equals('TestLogger'));
      expect(event.message, equals('Fatal error'));
      expect(event.error, equals(error));
      expect(event.stackTrace, equals(stackTrace));
    });
  });
}

import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:euhfs_logger/logger.dart';

void main() {
  group('JSONFormatter', () {
    late JSONFormatter formatter;

    setUp(() {
      formatter = JSONFormatter(timeFormat: TimeFormatPreset.isoStandard);
    });

    test('formats log event as valid JSON', () {
      final event = LogEvent(
        time: DateTime(2026, 3, 21, 14, 30, 45),
        level: LogLevel.info,
        loggerName: 'TestLogger',
        message: 'Test message',
      );

      final result = formatter.format(event);
      final json = jsonDecode(result);

      expect(json, isA<Map>());
      expect(json['level'], 'info');
      expect(json['logger'], 'TestLogger');
      expect(json['message'], 'Test message');
    });

    test('includes error in JSON when present', () {
      final event = LogEvent(
        time: DateTime.now(),
        level: LogLevel.error,
        loggerName: 'TestLogger',
        message: 'Error occurred',
        error: Exception('Test error'),
      );

      final result = formatter.format(event);
      final json = jsonDecode(result);

      expect(json['error'], isNotNull);
      expect(json['error'], contains('Exception'));
    });

    test('includes stacktrace in JSON when present', () {
      final event = LogEvent(
        time: DateTime.now(),
        level: LogLevel.error,
        loggerName: 'TestLogger',
        message: 'Error occurred',
        stackTrace: StackTrace.current,
      );

      final result = formatter.format(event);
      final json = jsonDecode(result);

      expect(json['stackTrace'], isNotNull);
    });

    test('produces single-line JSON output', () {
      final event = LogEvent(
        time: DateTime.now(),
        level: LogLevel.info,
        loggerName: 'TestLogger',
        message: 'Test message',
      );

      final result = formatter.format(event);

      expect(result.contains('\n'), false);
    });
  });
}

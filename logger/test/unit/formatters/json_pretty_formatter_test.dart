import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:euhfs_logger/logger.dart';

void main() {
  group('JSONPrettyFormatter', () {
    late JSONPrettyFormatter formatter;

    setUp(() {
      formatter = JSONPrettyFormatter(timeFormat: TimeFormatPreset.isoStandard);
    });

    test('formats log event as indented JSON', () {
      final event = LogEvent(
        time: DateTime(2026, 3, 21, 14, 30, 45),
        level: LogLevel.info,
        loggerName: 'TestLogger',
        message: 'Test message',
      );

      final result = formatter.format(event);
      final json = jsonDecode(result);

      expect(json['level'], 'info');
      expect(json['message'], 'Test message');
    });

    test('produces indented JSON output', () {
      final event = LogEvent(
        time: DateTime.now(),
        level: LogLevel.info,
        loggerName: 'TestLogger',
        message: 'Test message',
      );

      final result = formatter.format(event);

      expect(result.contains('  '), true);
    });

    test('includes all required fields', () {
      final event = LogEvent(
        time: DateTime.now(),
        level: LogLevel.warning,
        loggerName: 'TestLogger',
        message: 'Warning message',
      );

      final result = formatter.format(event);
      final json = jsonDecode(result);

      expect(json.containsKey('time'), true);
      expect(json.containsKey('level'), true);
      expect(json.containsKey('logger'), true);
      expect(json.containsKey('message'), true);
      expect(json.containsKey('error'), true);
      expect(json.containsKey('stackTrace'), true);
    });
  });
}

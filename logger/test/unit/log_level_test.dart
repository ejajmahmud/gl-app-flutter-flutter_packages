import 'package:flutter_test/flutter_test.dart';
import 'package:euhfs_logger/logger.dart';

void main() {
  group('LogLevel', () {
    test('verbose has lowest value', () {
      expect(LogLevel.verbose.value, lessThan(LogLevel.debug.value));
    });

    test('fatal has highest value', () {
      expect(LogLevel.fatal.value, greaterThan(LogLevel.error.value));
    });

    test('levels are ordered by severity', () {
      expect(LogLevel.verbose.value, lessThan(LogLevel.debug.value));
      expect(LogLevel.debug.value, lessThan(LogLevel.info.value));
      expect(LogLevel.info.value, lessThan(LogLevel.warning.value));
      expect(LogLevel.warning.value, lessThan(LogLevel.error.value));
      expect(LogLevel.error.value, lessThan(LogLevel.fatal.value));
    });

    test('all levels have unique values', () {
      final levels = [
        LogLevel.verbose,
        LogLevel.debug,
        LogLevel.info,
        LogLevel.warning,
        LogLevel.error,
        LogLevel.fatal,
      ];

      final values = levels.map((l) => l.value).toList();
      expect(values.length, equals(values.toSet().length));
    });

    test('level names are lowercase', () {
      expect(LogLevel.verbose.name, equals('verbose'));
      expect(LogLevel.debug.name, equals('debug'));
      expect(LogLevel.info.name, equals('info'));
      expect(LogLevel.warning.name, equals('warning'));
      expect(LogLevel.error.name, equals('error'));
      expect(LogLevel.fatal.name, equals('fatal'));
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:euhfs_logger/logger.dart';

void main() {
  group('LevelFilter', () {
    test('logs events at or above the minimum level', () {
      final filter = LevelFilter(getGlobalLevel: () => LogLevel.info);

      expect(
        filter.shouldLog(LogEvent(time: DateTime.now(), level: LogLevel.info, loggerName: 'Test', message: 'Info')),
        true,
      );

      expect(
        filter.shouldLog(
          LogEvent(time: DateTime.now(), level: LogLevel.warning, loggerName: 'Test', message: 'Warning'),
        ),
        true,
      );
    });

    test('filters out events below the minimum level', () {
      final filter = LevelFilter(getGlobalLevel: () => LogLevel.warning);

      expect(
        filter.shouldLog(LogEvent(time: DateTime.now(), level: LogLevel.debug, loggerName: 'Test', message: 'Debug')),
        false,
      );

      expect(
        filter.shouldLog(LogEvent(time: DateTime.now(), level: LogLevel.info, loggerName: 'Test', message: 'Info')),
        false,
      );
    });

    test('uses override level when set', () {
      final filter = LevelFilter(getGlobalLevel: () => LogLevel.info)..overrideLevel = LogLevel.error;

      expect(
        filter.shouldLog(
          LogEvent(time: DateTime.now(), level: LogLevel.warning, loggerName: 'Test', message: 'Warning'),
        ),
        false,
      );

      expect(
        filter.shouldLog(LogEvent(time: DateTime.now(), level: LogLevel.error, loggerName: 'Test', message: 'Error')),
        true,
      );
    });

    test('handles all log levels correctly', () {
      final filter = LevelFilter(getGlobalLevel: () => LogLevel.verbose);

      final levels = [
        LogLevel.verbose,
        LogLevel.debug,
        LogLevel.info,
        LogLevel.warning,
        LogLevel.error,
        LogLevel.fatal,
      ];

      for (final level in levels) {
        expect(
          filter.shouldLog(LogEvent(time: DateTime.now(), level: level, loggerName: 'Test', message: 'Test')),
          true,
        );
      }
    });
  });
}

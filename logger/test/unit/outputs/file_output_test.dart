import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:euhfs_logger/logger.dart';

void main() {
  group('FileOutput', () {
    late Directory testDir;
    late String testPath;

    setUp(() {
      testDir = Directory.systemTemp.createTempSync('euhfs_logger_test_');
      testPath = '${testDir.path}/test.log';
    });

    tearDown(() async {
      testDir.deleteSync(recursive: true);
    });

    test('creates log file', () async {
      final output = FileOutput(path: testPath, formatter: SimpleFormatter());

      final event = LogEvent(time: DateTime.now(), level: LogLevel.info, loggerName: 'Test', message: 'Test message');

      await output.output(event);

      final file = File(testPath);
      expect(await file.exists(), true);
    });

    test('writes log message to file', () async {
      final output = FileOutput(path: testPath, formatter: SimpleFormatter());

      final event = LogEvent(time: DateTime.now(), level: LogLevel.info, loggerName: 'Test', message: 'Test message');

      await output.output(event);

      final file = File(testPath);
      final content = await file.readAsString();
      expect(content, contains('Test message'));
    });

    test('rotates files when max size exceeded', () async {
      final output = FileOutput(path: testPath, formatter: SimpleFormatter(), maxFileSize: 100, maxRotatedFiles: 3);

      for (int i = 0; i < 5; i++) {
        final event = LogEvent(
          time: DateTime.now(),
          level: LogLevel.info,
          loggerName: 'Test',
          message: 'Test message $i with some extra text to exceed file size',
        );

        await output.output(event);
      }

      final mainFile = File(testPath);
      expect(await mainFile.exists(), true);

      // Check that rotated files were created
      final rotatedFile1 = File('$testPath.1');
      expect(await rotatedFile1.exists(), true);
    });

    test('creates directory if it does not exist', () async {
      final nestedPath = '${testDir.path}/nested/logs/test.log';
      final output = FileOutput(path: nestedPath, formatter: SimpleFormatter());

      final event = LogEvent(time: DateTime.now(), level: LogLevel.info, loggerName: 'Test', message: 'Test message');

      await output.output(event);

      final file = File(nestedPath);
      expect(await file.exists(), true);
    });

    test('appends to existing file', () async {
      final output = FileOutput(path: testPath, formatter: SimpleFormatter());

      final event1 = LogEvent(time: DateTime.now(), level: LogLevel.info, loggerName: 'Test', message: 'First message');

      final event2 = LogEvent(
        time: DateTime.now(),
        level: LogLevel.info,
        loggerName: 'Test',
        message: 'Second message',
      );

      await output.output(event1);
      await output.output(event2);

      final file = File(testPath);
      final content = await file.readAsString();
      expect(content, contains('First message'));
      expect(content, contains('Second message'));
    });

    test('closes without errors', () async {
      final output = FileOutput(path: testPath, formatter: SimpleFormatter());

      expect(() => output.close(), returnsNormally);
    });

    test('ignores output after close', () async {
      final output = FileOutput(path: testPath, formatter: SimpleFormatter());

      await output.close();

      final event = LogEvent(
        time: DateTime.now(),
        level: LogLevel.info,
        loggerName: 'Test',
        message: 'This should not be logged',
      );

      await output.output(event);

      final file = File(testPath);
      expect(await file.exists(), false);
    });
  });
}

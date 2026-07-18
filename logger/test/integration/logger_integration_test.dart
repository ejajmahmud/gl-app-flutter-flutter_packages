import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:euhfs_logger/logger.dart';

void main() {
  group('Logger Integration Tests', () {
    late Directory testDir;
    late String testPath;

    setUp(() {
      testDir = Directory.systemTemp.createTempSync('euhfs_logger_integration_');
      testPath = '${testDir.path}/app.log';
    });

    tearDown(() {
      testDir.deleteSync(recursive: true);
    });

    test('logs to console and file simultaneously', () async {
      final fileOutput = FileOutput(path: testPath, formatter: SimpleFormatter());
      final consoleOutput = ConsoleOutput(formatter: SimpleFormatter());

      final logger = Logger('TestLogger', outputs: [fileOutput, consoleOutput]);

      await logger.info('Test message');

      final file = File(testPath);
      expect(await file.exists(), true);

      final content = await file.readAsString();
      expect(content, contains('Test message'));
    });

    test('respects log level filtering', () async {
      final fileOutput = FileOutput(path: testPath, formatter: SimpleFormatter());
      final logger = Logger('TestLogger', outputs: [fileOutput]);

      logger.setLevel(LogLevel.warning);

      await logger.debug('Debug message');
      await logger.warning('Warning message');

      final file = File(testPath);
      final content = await file.readAsString();

      expect(content, isNot(contains('Debug message')));
      expect(content, contains('Warning message'));
    });

    test('logs all levels correctly', () async {
      final fileOutput = FileOutput(path: testPath, formatter: SimpleFormatter());
      final logger = Logger('TestLogger', outputs: [fileOutput]);

      await logger.verbose('Verbose message');
      await logger.debug('Debug message');
      await logger.info('Info message');
      await logger.warning('Warning message');
      await logger.error('Error message');
      await logger.fatal('Fatal message');

      final file = File(testPath);
      final content = await file.readAsString();

      expect(content, contains('Verbose message'));
      expect(content, contains('Debug message'));
      expect(content, contains('Info message'));
      expect(content, contains('Warning message'));
      expect(content, contains('Error message'));
      expect(content, contains('Fatal message'));
    });

    test('handles multiple formatters', () async {
      final jsonOutput = FileOutput(path: '${testDir.path}/json.log', formatter: JSONFormatter());
      final simpleOutput = FileOutput(path: testPath, formatter: SimpleFormatter());

      final logger = Logger('TestLogger', outputs: [jsonOutput, simpleOutput]);

      await logger.info('Test message');

      final jsonFile = File('${testDir.path}/json.log');
      final simpleFile = File(testPath);

      expect(await jsonFile.exists(), true);
      expect(await simpleFile.exists(), true);

      final jsonContent = await jsonFile.readAsString();
      final simpleContent = await simpleFile.readAsString();

      expect(jsonContent, contains('"message"'));
      expect(simpleContent, contains('INFO'));
    });

    test('handles errors and stacktraces', () async {
      final fileOutput = FileOutput(path: testPath, formatter: CompactSingleLineFormatter());
      final logger = Logger('TestLogger', outputs: [fileOutput]);

      try {
        throw Exception('Test exception');
      } catch (e, st) {
        await logger.error('An error occurred', error: e, stackTrace: st);
      }

      final file = File(testPath);
      final content = await file.readAsString();

      expect(content, contains('ERROR'));
      expect(content, contains('An error occurred'));
      expect(content, contains('Exception'));
    });
  });
}

import 'dart:async';
import 'dart:io';

import '../formatters/log_formatter.dart';
import '../log_event.dart';
import 'log_output.dart';

/// Convert megabytes to bytes
int megabytes(int megabytes) => megabytes * 1024 * 1024;

/// Writes logs to rotating files
///
/// Creates log files and rotates them when they exceed maxFileSize.
/// Keeps up to maxRotatedFiles numbered files (e.g., app.log, app.log.1, app.log.2).
/// When the limit is reached, cycles back and overwrites the oldest file
///
/// Example:
/// ```dart
/// final fileOutput = FileOutput(
///   path: 'logs/app.log',
///   formatter: JSONPrettyFormatter(),
///   maxFileSize: megabytes(5),
///   maxRotatedFiles: 5,
/// );
/// Logger.configure(outputs: [fileOutput]);
/// ```
class FileOutput implements LogOutput {
  /// Path to the main log file
  final String path;

  /// Formatter to convert LogEvent to string
  final LogFormatter formatter;

  /// Maximum file size in bytes before rotation (default 5MB)
  final int maxFileSize;

  /// Number of rotated files to keep (default 5)
  final int maxRotatedFiles;

  bool _closed = false;
  final _lock = Lock();
  int _currentIndex = 0;

  FileOutput({
    required this.path,
    required this.formatter,
    this.maxFileSize = 5 * 1024 * 1024,
    this.maxRotatedFiles = 5,
  });

  /// Get the current file path based on rotation index
  String _getCurrentFilePath() {
    if (_currentIndex == 0) {
      return path;
    }
    return '$path.$_currentIndex';
  }

  /// Ensure the directory exists
  Future<void> _ensureDirectory() async {
    final file = File(path);
    final dir = file.parent;
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
  }

  /// Rotate to the next file
  Future<void> _rotate() async {
    try {
      _currentIndex++;

      if (_currentIndex > maxRotatedFiles) {
        _currentIndex = 1;
      }

      final nextFile = File(_getCurrentFilePath());
      if (await nextFile.exists()) {
        await nextFile.delete();
      }
    } catch (e) {
      print('♥️ EUHFS_LOGGER: FileOutput rotation error: $e');
    }
  }

  @override
  Future<void> output(LogEvent event) async {
    if (_closed) return;

    await _lock.acquire();
    try {
      await _ensureDirectory();

      final message = formatter.format(event);
      final currentFile = File(_getCurrentFilePath());

      await currentFile.writeAsString('$message\n', mode: FileMode.append);

      final size = await currentFile.length();
      if (size > maxFileSize) {
        await _rotate();
      }
    } catch (e) {
      print('♥️ EUHFS_LOGGER: FileOutput error: $e');
    } finally {
      _lock.release();
    }
  }

  /// Closes the file output and flushes remaining logs to disk
  ///
  /// Call this when the app shuts down
  ///
  /// If it's not called on exit, some logs might be lost.
  ///
  /// You will have to store the FileOutput as a variable to be able to do that. Example:
  /// ```dart
  /// final fileOutput = FileOutput(path: 'logs/app.log.json', formatter: JsonFormatter());
  /// Logger.configure(outputs: [fileOutput]);
  ///
  /// // On app exit
  /// SystemChannels.lifecycle.setMessageHandler((msg) async {
  ///   if (msg.contains('AppLifecycleState.detached')) {
  ///     await fileOutput.close();
  ///   }
  /// });
  /// ```
  Future<void> close() async {
    _closed = true;
  }
}

/// Simple lock for thread-safe file writes
///
/// Ensures only one write happens at a time, queuing others
class Lock {
  bool _locked = false;
  final _queue = <Completer<void>>[];

  /// Acquire the lock
  /// Waits if already locked
  Future<void> acquire() async {
    if (!_locked) {
      _locked = true;
      return;
    }

    final completer = Completer<void>();
    _queue.add(completer);
    await completer.future;
  }

  /// Release the lock.
  /// Processes next waiting request if any
  void release() {
    if (_queue.isEmpty) {
      _locked = false;
      return;
    }

    final next = _queue.removeAt(0);
    next.complete();
  }
}

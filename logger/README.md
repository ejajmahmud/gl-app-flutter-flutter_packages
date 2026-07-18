# Logger

This is a simple to use logger package for flutter. I do not recommend to use it in production apps since it's still in development and it's not 100% finished. **Inspired by https://pub.dev/packages/logger**.

## Quick Start

```dart
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Set global log level based on build mode
  Logger.globalLevel = kDebugMode ? LogLevel.verbose : LogLevel.warning;

  // Configure global outputs (console + file)
  Logger.configure(
    outputs: [
      ConsoleOutput(formatter: ConsolePrettyFormatter()),
      FileOutput(
        path: 'logs/app.log',
        formatter: JSONPrettyFormatter(),
        maxFileSize: megabytes(5),
        maxRotatedFiles: 5,
      ),
    ],
  );

  // Configure global timestamp format
  Logger.globalTimeFormatter(TimeFormatPreset.isoStandard);

  runApp(MyApp());
}
```

## Features

* 6 logging levels: `verbose`, `debug`, `info`, `warning`, `error`, `fatal`
* Multiple output: `Console` and `File`, or both at the same time
* File rotation: automatic log file management with customizable rotation
* Many output formatting options: `JSON`, `pretty JSON`, `colored console output`, `compact single-line` and more.
* Flexible timestamps: customize time formats globally or per-formatter
* Named loggers: create and cache logger instances by name for easy identification
* Global and per-logger configuration: set defaults globally and/or override per-logger instance

## Getting started

1. Add this package to your `pubspec.yaml`:

```yaml
dependencies:
  euhfs_logger:
    git:
      url: https://gitlab.com/euhfs/flutter_packages.git
      path: logger
      ref: main
```

> **NOTE**:  It is like this because it's not published on `pub.dev`. I do not plan to publish it there any time soon.

2. Import it in files:

```dart
import 'package:euhfs_logger/logger.dart';
```

## Usage

### Basic logging

```dart
final logger = Logger('App');

logger.verbose('Verbose Message');
logger.debug('Debug information');
logger.info('Application started');
logger.warning('This is a warning');
logger.error('An error occurred', error: Exception('Something went wrong'));
logger.fatal('Fatal error', stackTrace: StackTrace.current);
```

### Named loggers (recommended)
Use `Logger.get()` to create or retrieve cached logger instances by name. This makes it easy to identify which part of your app is logging.

```dart
Logger.get('Database').warning('Query took 5 seconds');
Logger.get('Network').debug('HTTPS request sent');
Logger.get('Authentication').error('Login failed');
```

### Global configuration
Configure logging behavior globally for your entire app.

```dart
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Set global log level based on build mode
  Logger.globalLevel = kDebugMode ? LogLevel.verbose : LogLevel.warning;

  // Configure global outputs (console + file)
  Logger.configure(
    outputs: [
      ConsoleOutput(formatter: ConsolePrettyFormatter()),
      FileOutput(
        path: 'logs/app.log',
        formatter: JSONPrettyFormatter(),
        maxFileSize: megabytes(5),
        maxRotatedFiles: 5,
      ),
    ],
  );

  // Configure global timestamp format
  Logger.globalTimeFormatter(TimeFormatPreset.iso);

  runApp(MyApp());
}
```

### Per-logger configuration

```dart
final logger = Logger.get('Network');

// Set minimum log level for this logger only
logger.setLevel(LogLevel.error);

// Reset to global level
logger.clearLevel();
```

### Logging with errors and stack traces

```dart
try {
  // Your code
} catch (e, stackTrace) {
  Logger.get('App').error('Failed to process data', error: e, stackTrace: stackTrace);
}
```

### Output formats
This package includes a few built in formatters:

| **Formatter**    | **Use**     |
| -------      | ------------ |
| `SimpleFormatter`      | **Basic text output** |
| `ConsolePrettyFormatter`      | **Colored console output** |
| `CompactSingleLineFormatter`      | **Single line output with all details inline** |
| `JSONFormatter`      | **Single line output in json format** |
| `JSONPrettyFormatter`      | **Human readable json output** |


### Custom timestamps formats per formatter
Each formatter can have its own timestamp format, useful when you want different formats for console and file output:

```dart
Logger.configure(
  outputs: [
    ConsoleOutput(
      formatter: ConsolePrettyFormatter(
        timeFormat: TimeFormatPreset.isoTime
      ),
    ),
    FileOutput(
      path: 'logs/app.log',
      formatter: JSONPrettyFormatter(
        timeFormat: TimeFormatPreset.iso
      ),
    ),
  ],
);
```

## License

This project is under the MIT license. You can view it inside this project at [LICENSE](LICENSE)

Feel free to clone and modify and use it how you like.
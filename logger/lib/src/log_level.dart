/// Log levels from least to most severe
///
/// Used to filter and control which messages get logged.
/// Higher severity levels are always logged when lower levels are enabled
enum LogLevel {
  verbose(0),
  debug(1),
  info(2),
  warning(3),
  error(4),
  fatal(5);

  final int value;
  const LogLevel(this.value);
}

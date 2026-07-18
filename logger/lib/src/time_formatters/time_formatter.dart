/// Predefined time format presets for consistent timestamp formatting across the logger.
///
/// Provides type-safe, discoverable format options to avoid typos and string errors.
/// Each preset includes both ISO 8601 and locale-specific variants (ISO, ISO with milliseconds,
/// ISO date-only, ISO time-only, European, American, readable, and 12-hour formats).
enum TimeFormatPreset {
  /// ISO 8601 format with milliseconds: 'yyyy-MM-dd HH:mm:ss:SSS'
  iso('yyyy-MM-dd HH:mm:ss:SSS'),

  /// ISO 8601 standard format (default): 'yyyy-MM-dd HH:mm:ss'
  isoStandard('yyyy-MM-dd HH:mm:ss'),

  /// ISO 8601 date only: 'yyyy-MM-dd'
  isoDate('yyyy-MM-dd'),

  /// ISO 8601 time only: 'HH:mm:ss'
  isoTime('HH:mm:ss'),

  /// ISO 8601 date and time without seconds: 'yyyy-MM-dd HH:mm'
  isoDateTime('yyyy-MM-dd HH:mm'),

  /// European format with date and time: 'dd-MM-yyyy HH:mm:ss'
  europeanDateTime('dd-MM-yyyy HH:mm:ss'),

  /// European format date only: 'dd-MM-yyyy'
  europeanDate('dd-MM-yyyy'),

  /// American format with date and time: 'MM-dd-yyyy HH:mm:ss'
  americanDateTime('MM-dd-yyyy HH:mm:ss'),

  /// American format date only: 'MM-dd-yyyy'
  americanDate('MM-dd-yyyy'),

  /// Readable format with day name: 'E, MMM d, yyyy'
  readableDate('E, MMM d, yyyy'),

  /// Readable format with month name and time: 'MMM dd, yyyy HH:mm'
  readableDateTime('MMM dd, yyyy HH:mm'),

  /// 12-hour time format with AM/PM: 'hh:mm a'
  twelveHourTime('hh:mm a'),

  /// Time only short format: 'HH:mm'
  timeShort('HH:mm');

  final String timeFormat;
  const TimeFormatPreset(this.timeFormat);
}

/// Formats DateTime objects into custom string formats.
///
/// Supports multiple predefined [TimeFormatPreset] formats and maintains a global default.
/// Used by formatters to display timestamps in log messages.
class TimeFormatter {
  static TimeFormatter _global = TimeFormatter._(timeFormat: TimeFormatPreset.isoStandard.timeFormat);

  /// Set the global default time format for all new TimeFormatter instances.
  static void setFormat(TimeFormatPreset format) {
    _global = TimeFormatter._(timeFormat: format.timeFormat);
  }

  /// Get the current global TimeFormatter instance.
  static TimeFormatter get global => _global;

  /// The format string to use for formatting.
  final String timeFormat;

  TimeFormatter._({required this.timeFormat});

  /// Create a TimeFormatter with an optional predefined format preset.
  ///
  /// Falls back to global format if not specified.
  factory TimeFormatter({TimeFormatPreset? timeFormat}) {
    return TimeFormatter._(timeFormat: timeFormat?.timeFormat ?? _global.timeFormat);
  }

  /// Format a DateTime according to the configured format.
  ///
  /// Supports all [TimeFormatPreset] formats and falls back to ISO 8601 for unknown formats.
  String formatTime(DateTime time) {
    switch (timeFormat) {
      case 'yyyy-MM-dd HH:mm:ss:SSS':
        return '${time.year.toString().padLeft(4, '0')}-'
            '${time.month.toString().padLeft(2, '0')}-'
            '${time.day.toString().padLeft(2, '0')} '
            '${time.hour.toString().padLeft(2, '0')}:'
            '${time.minute.toString().padLeft(2, '0')}:'
            '${time.second.toString().padLeft(2, '0')}:'
            '${time.millisecond.toString().padLeft(3, '0')}';
      case 'yyyy-MM-dd HH:mm:ss':
        return '${time.year.toString().padLeft(4, '0')}-'
            '${time.month.toString().padLeft(2, '0')}-'
            '${time.day.toString().padLeft(2, '0')} '
            '${time.hour.toString().padLeft(2, '0')}:'
            '${time.minute.toString().padLeft(2, '0')}:'
            '${time.second.toString().padLeft(2, '0')}';
      case 'yyyy-MM-dd':
        return '${time.year.toString().padLeft(4, '0')}-'
            '${time.month.toString().padLeft(2, '0')}-'
            '${time.day.toString().padLeft(2, '0')}';
      case 'HH:mm:ss':
        return '${time.hour.toString().padLeft(2, '0')}:'
            '${time.minute.toString().padLeft(2, '0')}:'
            '${time.second.toString().padLeft(2, '0')}';
      case 'yyyy-MM-dd HH:mm':
        return '${time.year.toString().padLeft(4, '0')}-'
            '${time.month.toString().padLeft(2, '0')}-'
            '${time.day.toString().padLeft(2, '0')} '
            '${time.hour.toString().padLeft(2, '0')}:'
            '${time.minute.toString().padLeft(2, '0')}';
      case 'dd-MM-yyyy HH:mm:ss':
        return '${time.day.toString().padLeft(2, '0')}-'
            '${time.month.toString().padLeft(2, '0')}-'
            '${time.year.toString().padLeft(4, '0')} '
            '${time.hour.toString().padLeft(2, '0')}:'
            '${time.minute.toString().padLeft(2, '0')}:'
            '${time.second.toString().padLeft(2, '0')}';
      case 'dd-MM-yyyy':
        return '${time.day.toString().padLeft(2, '0')}-'
            '${time.month.toString().padLeft(2, '0')}-'
            '${time.year.toString().padLeft(4, '0')}';
      case 'MM-dd-yyyy HH:mm:ss':
        return '${time.month.toString().padLeft(2, '0')}-'
            '${time.day.toString().padLeft(2, '0')}-'
            '${time.year.toString().padLeft(4, '0')} '
            '${time.hour.toString().padLeft(2, '0')}:'
            '${time.minute.toString().padLeft(2, '0')}:'
            '${time.second.toString().padLeft(2, '0')}';
      case 'MM-dd-yyyy':
        return '${time.month.toString().padLeft(2, '0')}-'
            '${time.day.toString().padLeft(2, '0')}-'
            '${time.year.toString().padLeft(4, '0')}';
      case 'HH:mm':
        return '${time.hour.toString().padLeft(2, '0')}:'
            '${time.minute.toString().padLeft(2, '0')}';
      case 'E, MMM d, yyyy':
        final weekday = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'][time.weekday - 1];
        final month = [
          'Jan',
          'Feb',
          'Mar',
          'Apr',
          'May',
          'Jun',
          'Jul',
          'Aug',
          'Sep',
          'Oct',
          'Nov',
          'Dec',
        ][time.month - 1];
        return '$weekday, $month ${time.day}, ${time.year}';
      case 'MMM dd, yyyy HH:mm':
        final month = [
          'Jan',
          'Feb',
          'Mar',
          'Apr',
          'May',
          'Jun',
          'Jul',
          'Aug',
          'Sep',
          'Oct',
          'Nov',
          'Dec',
        ][time.month - 1];
        return '$month ${time.day.toString().padLeft(2, '0')}, ${time.year} '
            '${time.hour.toString().padLeft(2, '0')}:'
            '${time.minute.toString().padLeft(2, '0')}';
      case 'hh:mm a':
        return '${(time.hour % 12 == 0 ? 12 : time.hour % 12).toString().padLeft(2, '0')}:'
            '${time.minute.toString().padLeft(2, '0')} ${time.hour >= 12 ? 'PM' : 'AM'}';
      default:
        return time.toIso8601String();
    }
  }
}

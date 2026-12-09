/// Palestine timezone helper (UTC+3 fixed).
///
/// Palestine Standard Time = UTC+3.
/// This utility converts a UTC [DateTime] (as stored in MongoDB) to
/// Palestine local time so all apps always show the correct time
/// regardless of which timezone the device is running on.
class TimeUtils {
  TimeUtils._();

  /// Palestine is always UTC+3.
  static const int _offsetHours = 3;

  /// Converts a UTC [DateTime] to Palestine local [DateTime].
  static DateTime toPalestine(DateTime utcDate) {
    return utcDate.toUtc().add(const Duration(hours: _offsetHours));
  }

  /// Parses an ISO-8601 string and returns the Palestine local [DateTime].
  /// Returns `null` if [iso] is null or cannot be parsed.
  static DateTime? parseToPalestine(String? iso) {
    if (iso == null || iso.isEmpty) return null;
    try {
      return toPalestine(DateTime.parse(iso));
    } catch (_) {
      return null;
    }
  }

  /// Formats an ISO-8601 [dateStr] as `yyyy/MM/dd HH:mm` in Palestine time.
  /// Returns [fallback] on parse error.
  static String formatDateTime(String? dateStr, {String fallback = '-'}) {
    final dt = parseToPalestine(dateStr);
    if (dt == null) return fallback;
    final y = dt.year;
    final mo = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    final h = dt.hour.toString().padLeft(2, '0');
    final min = dt.minute.toString().padLeft(2, '0');
    return '$y/$mo/$d $h:$min';
  }

  /// Formats an ISO-8601 [dateStr] as `yyyy/MM/dd` (date only) in Palestine time.
  static String formatDateOnly(String? dateStr, {String fallback = '-'}) {
    final dt = parseToPalestine(dateStr);
    if (dt == null) return fallback;
    final y = dt.year;
    final mo = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y/$mo/$d';
  }

  /// Formats an ISO-8601 [dateStr] as `HH:mm` (time only) in Palestine time.
  static String formatTimeOnly(String? dateStr, {String fallback = '-'}) {
    final dt = parseToPalestine(dateStr);
    if (dt == null) return fallback;
    final h = dt.hour.toString().padLeft(2, '0');
    final min = dt.minute.toString().padLeft(2, '0');
    return '$h:$min';
  }
}

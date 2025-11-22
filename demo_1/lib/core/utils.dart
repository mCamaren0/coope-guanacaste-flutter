class Utils {
  static DateTime? parseTimestamp(Map<String, dynamic>? date) {
    if (date == null) return null;
    final seconds = date['_seconds'] as int?;
    final nanoseconds = date['_nanoseconds'] as int?;
    if (seconds == null || nanoseconds == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(
      seconds * 1000 + nanoseconds ~/ 1e6,
      isUtc: true,
    );
  }
}

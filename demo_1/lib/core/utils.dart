import 'package:cloud_firestore/cloud_firestore.dart';

class Utils {
  static DateTime? parseTimestamp(dynamic date) {
    if (date == null) return null;

    // Caso 1: Ya es un Timestamp de Firestore
    if (date is Timestamp) {
      return date.toDate();
    }

    // Caso 2: Es un Map con '_seconds' y '_nanoseconds'
    if (date is Map<String, dynamic>) {
      final seconds = date['_seconds'] as int?;
      final nanoseconds = date['_nanoseconds'] as int?;
      if (seconds == null || nanoseconds == null) return null;
      return DateTime.fromMillisecondsSinceEpoch(
        seconds * 1000 + nanoseconds ~/ 1e6,
        isUtc: true,
      );
    }
    return null;
  }
}

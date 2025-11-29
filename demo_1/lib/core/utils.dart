import 'package:flutter/material.dart';

final Map<String, IconData> tipoToIcon = {
  'Transformador': Icons.electric_meter,
  'Poste': Icons.electric_bolt,
  'Interruptor': Icons.toggle_on,
  'Línea': Icons.linear_scale,
  'Compensador': Icons.battery_charging_full,
  'Seccionador': Icons.segment,
  'Aislador': Icons.block, //
  'Batería': Icons.battery_full, //
  'Transformador de medición': Icons.speed, //
  'Pararrayos': Icons.flash_on, //
  'Panel': Icons.dashboard,
  'Línea subterránea': Icons.arrow_downward,
  'Auto-Transformador': Icons.sync_alt, //
  'Regulador': Icons.tune, //
};

final Map<String, List<Color>> prioridadToColor = {
  "alta": [Colors.red, Colors.white],
  "media": [Colors.yellow, Colors.black],
  "baja": [Colors.green, Colors.white],
};

final Map<String, IconData> tipoMantenimientoToIcon = {
  'Preventivo': Icons.build,
  'Correctivo': Icons.report_problem,
};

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

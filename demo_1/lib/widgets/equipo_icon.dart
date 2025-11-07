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

class EquipoIcon extends StatelessWidget {
  const EquipoIcon({super.key, required this.tipo, required this.size});
  final String tipo;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Icon(tipoToIcon[tipo], size: size),
    );
  }
}

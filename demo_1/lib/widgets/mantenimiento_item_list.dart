import 'package:demo_1/core/utils.dart';
import 'package:demo_1/models/mantenimiento.dart';
import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;

class MantenimientoItemList extends StatelessWidget {
  final Mantenimiento mantenimiento;

  const MantenimientoItemList({super.key, required this.mantenimiento});

  String get subtitleContent {
    final timeAgo = mantenimiento.fechaCreacion == null
        ? ""
        : timeago.format(mantenimiento.fechaCreacion!, locale: 'es');

    return "${mantenimiento.equipoId} • $timeAgo";
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/mantenimiento_get',
          arguments: mantenimiento.id,
        );
      },
      leading: CircleAvatar(
        backgroundColor: prioridadToColor[mantenimiento.prioridad]?[0],
        foregroundColor: prioridadToColor[mantenimiento.prioridad]?[1],
        child: Text(mantenimiento.prioridad.substring(0, 1).toUpperCase()),
      ),
      title: Text(mantenimiento.descripcion),
      subtitle: Text(subtitleContent),
      trailing: tipoMantenimientoToIcon[mantenimiento.tipo] != null
          ? Icon(tipoMantenimientoToIcon[mantenimiento.tipo]!)
          : null,
    );
  }
}

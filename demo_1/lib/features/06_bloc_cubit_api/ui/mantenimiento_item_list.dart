import 'package:demo_1/core/maps.dart';
import 'package:demo_1/shared/models/mantenimiento.dart';
import 'package:demo_1/shared/widgets/prioridad_detail.dart';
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
      leading: PrioridadDetail(prioridad: mantenimiento.prioridad),
      title: Text(mantenimiento.descripcion),
      subtitle: Text(subtitleContent),
      trailing: tipoMantenimientoToIcon[mantenimiento.tipo] != null
          ? Icon(tipoMantenimientoToIcon[mantenimiento.tipo]!)
          : null,
    );
  }
}

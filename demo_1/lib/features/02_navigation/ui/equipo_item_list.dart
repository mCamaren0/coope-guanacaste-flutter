import 'package:demo_1/features/02_navigation/events/navigation_by_route.dart';
import 'package:demo_1/shared/models/equipo.dart';
import 'package:demo_1/shared/widgets/equipo_icon.dart';
import 'package:flutter/material.dart';

class EquipoItemList extends StatelessWidget {
  const EquipoItemList({super.key, required this.equipo});

  final Equipo equipo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
      child: ListTile(
        onTap: () => onNavigationByRoute(context, equipo),
        leading: EquipoIcon(tipo: equipo.tipo, size: 24.0),
        title: Text(equipo.nombre),
        subtitle: Text(equipo.tipo),
        trailing: CircleAvatar(
          backgroundImage: NetworkImage(equipo.foto),
          radius: 25.0,
        ),
      ),
    );
  }
}

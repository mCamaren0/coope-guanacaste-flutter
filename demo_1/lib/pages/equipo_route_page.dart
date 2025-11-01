import 'package:demo_1/models/equipo.dart';
import 'package:flutter/material.dart';

class EquipoRoutePage extends StatelessWidget {
  const EquipoRoutePage({super.key});

  @override
  Widget build(BuildContext context) {
    //El Modelo viene como un argumento adjunto a la ruta
    final equipo = ModalRoute.of(context)!.settings.arguments as Equipo;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(equipo.nombre),
      ),
      body: Column(
        children: [
          Text(equipo.fabricante),
          Text(equipo.capacidad),
          Text(equipo.id),
          Text(equipo.tipo),
          Text(equipo.ubicacion),
          Text("${equipo.anioInstalacion}"),
        ],
      ),
    );
  }
}

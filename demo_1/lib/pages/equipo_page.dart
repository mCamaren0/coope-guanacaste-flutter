import 'package:demo_1/models/equipo.dart';
import 'package:flutter/material.dart';

class EquipoPage extends StatelessWidget {
  const EquipoPage({super.key, required this.equipo});
  final Equipo equipo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            pinned: true,
            expandedHeight: 280.0,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(equipo.nombre),
              centerTitle: true,
              background: Image.network(equipo.foto, fit: BoxFit.fill),
            ),
          ),
          SliverFillRemaining(
            child: Column(
              children: [
                Text(equipo.fabricante),
                Text(equipo.capacidad),
                Text(equipo.id),
                Text(equipo.tipo),
                Text(equipo.ubicacion),
                Text("${equipo.anioInstalacion}"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

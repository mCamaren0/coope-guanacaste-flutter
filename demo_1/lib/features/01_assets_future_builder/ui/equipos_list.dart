import 'package:demo_1/shared/models/equipo.dart';
import 'package:demo_1/features/01_assets_future_builder/datasource/equipo_datasource.dart';
import 'package:demo_1/features/02_navigation/ui/equipo_item_list.dart';
import 'package:flutter/material.dart';

class EquiposList extends StatelessWidget {
  const EquiposList({super.key});

  Future<List<Equipo>> _loadEquipos() async {
    EquipoDatasource equipoService = EquipoDatasource();
    return await equipoService.loadEquipos();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      // Permite implemetar una llamada asincrónica
      future: _loadEquipos(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData) {
          return Center(child: const Text("No hay equipos registrados."));
        }

        if (snapshot.hasError) {
          return Center(child: Text("Error al leer los equipos"));
        }

        final equipos = snapshot.data as List<Equipo>;

        return ListView.separated(
          itemCount: equipos.length,
          itemBuilder: (context, index) {
            return EquipoItemList(equipo: equipos[index]);
          },
          separatorBuilder: (context, index) => Divider(),
        );
      },
    );
  }
}

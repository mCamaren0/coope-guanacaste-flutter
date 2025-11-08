import 'package:demo_1/models/equipo.dart';
import 'package:demo_1/services/equipo_service.dart';
import 'package:demo_1/widgets/equipo_item_list.dart';
import 'package:flutter/material.dart';

class EquiposList extends StatelessWidget {
  const EquiposList({super.key});

  Future<List<Equipo>> _loadEquipos() async {
    EquipoService equipoService = EquipoService();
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

        return ListView.builder(
          itemCount: equipos.length,
          itemBuilder: (context, index) {
            return EquipoItemList(equipo: equipos[index]);
          },
        );
      },
    );
  }
}

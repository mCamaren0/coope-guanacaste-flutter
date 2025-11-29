import 'package:demo_1/models/equipo.dart';
import 'package:demo_1/pages/equipo_page.dart';
import 'package:demo_1/widgets/equipo_icon.dart';
import 'package:flutter/material.dart';

class EquipoItemList extends StatelessWidget {
  const EquipoItemList({super.key, required this.equipo});

  final Equipo equipo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
      child: Card(
        child: ListTile(
          onTap: () {
            // Caso 1. Utilizando EquipoPage con el modelo como parámetro
            // Navegar desde el listado hacia el detalle enviando el elemento como parámetro
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => EquipoPage(equipo: equipo)),
            );

            // Caso 2. Utilizando EquipoDetailPage con el modelo como argumento
            // Navigator.pushNamed(context, "/equipo", arguments: equipo);
          },
          leading: EquipoIcon(tipo: equipo.tipo, size: 24.0),
          title: Text(equipo.nombre),
          subtitle: Text(equipo.tipo),
          trailing: CircleAvatar(
            backgroundImage: NetworkImage(equipo.foto),
            radius: 25.0,
          ),
        ),
      ),
    );
  }
}

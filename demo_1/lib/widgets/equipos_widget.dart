import 'package:demo_1/models/equipo.dart';
import 'package:demo_1/pages/equipo_page.dart';
import 'package:demo_1/services/equipo_service.dart';
import 'package:flutter/material.dart';

class EquiposWidget extends StatefulWidget {
  const EquiposWidget({super.key});

  @override
  State<EquiposWidget> createState() => _EquiposWidgetState();
}

class _EquiposWidgetState extends State<EquiposWidget> {
  //Instancia del servicio
  final EquipoService _equipoService = EquipoService();
  //Lista de equipos
  List<Equipo> _elementos = [];

  _loadEquipos() async {
    _elementos = await _equipoService.loadEquipos();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _loadEquipos();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _elementos.length,
      itemBuilder: (context, index) {
        final equipo = _elementos[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
          child: Card(
            child: ListTile(
              onTap: () {
                // Caso 1. Utilizando EquipoPage con el modelo como parámetro
                // Navegar desde el listado hacia el detalle enviando el elemento como parámetro
                /*Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => EquipoPage(equipo: equipo)),
                );*/

                // Caso 2. Utilizando EquipoRoutePage con el modelo como argumento
                Navigator.pushNamed(context, "/equipo", arguments: equipo);
              },
              leading: Icon(Icons.topic_outlined),
              title: Text(equipo.nombre),
              subtitle: Text(equipo.tipo),
              trailing: CircleAvatar(
                backgroundImage: NetworkImage(equipo.foto),
                radius: 25.0,
              ),
            ),
          ),
        );
      },
    );
  }
}

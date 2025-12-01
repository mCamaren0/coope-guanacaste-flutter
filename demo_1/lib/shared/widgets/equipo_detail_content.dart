import 'package:demo_1/shared/models/equipo.dart';
import 'package:demo_1/shared/widgets/equipo_propiedad_card.dart';
import 'package:flutter/material.dart';

class EquipoDetailContent extends StatelessWidget {
  const EquipoDetailContent({super.key, required this.equipo});
  final Equipo equipo;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      children: [
        EquipoPropiedadCard(propiedad: 'Fabricante', valor: equipo.fabricante),
        EquipoPropiedadCard(propiedad: 'Capacidad', valor: equipo.capacidad),
        EquipoPropiedadCard(propiedad: 'Ubicación', valor: equipo.ubicacion),
        EquipoPropiedadCard(
          propiedad: 'Año de instalación',
          valor: "${equipo.anioInstalacion}",
        ),
      ],
    );
  }
}

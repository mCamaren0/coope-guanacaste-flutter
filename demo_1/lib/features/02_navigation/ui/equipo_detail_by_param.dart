import 'package:demo_1/shared/models/equipo.dart';
import 'package:demo_1/shared/widgets/equipo_detail_content.dart';
import 'package:flutter/material.dart';

class EquipoDetailByParam extends StatelessWidget {
  const EquipoDetailByParam({super.key, required this.equipo});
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
          SliverFillRemaining(child: EquipoDetailContent(equipo: equipo)),
        ],
      ),
    );
  }
}

import 'package:demo_1/features/02_navigation/ui/equipo_detail_by_param.dart';
import 'package:demo_1/shared/models/equipo.dart';
import 'package:flutter/material.dart';

// Navegar desde el listado hacia el detalle enviando el elemento como parámetro
// enviando el modelo como parámetro a EquipoDetailByParam

void onNavigationByParam(BuildContext context, Equipo equipo) => Navigator.push(
  context,
  MaterialPageRoute(builder: (_) => EquipoDetailByParam(equipo: equipo)),
);

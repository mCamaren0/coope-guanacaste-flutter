import 'package:flutter/material.dart';
import 'package:demo_1/shared/models/equipo.dart';

// Utilizando una route /equipo que apunta a EquipoDetailByArgument
// con el modelo como argumento
void onNavigationByRoute(BuildContext context, Equipo equipo) =>
    Navigator.pushNamed(context, "/equipo", arguments: equipo);

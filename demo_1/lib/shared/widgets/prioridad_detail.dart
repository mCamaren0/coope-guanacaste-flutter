import 'package:demo_1/core/maps.dart';
import 'package:flutter/material.dart';

class PrioridadDetail extends StatelessWidget {
  final String prioridad;

  const PrioridadDetail({super.key, required this.prioridad});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: prioridadToColor[prioridad]?[0],
      foregroundColor: prioridadToColor[prioridad]?[1],
      child: Text(prioridad.substring(0, 1).toUpperCase()),
    );
  }
}

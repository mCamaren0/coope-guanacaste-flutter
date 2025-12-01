import 'package:demo_1/core/maps.dart';
import 'package:flutter/material.dart';

class EquipoIcon extends StatelessWidget {
  const EquipoIcon({super.key, required this.tipo, required this.size});
  final String tipo;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Icon(tipoEquipoToIcon[tipo], size: size),
    );
  }
}

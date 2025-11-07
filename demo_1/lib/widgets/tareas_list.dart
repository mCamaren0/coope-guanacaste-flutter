import 'package:demo_1/providers/inspeccion_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TareasList extends StatelessWidget {
  const TareasList({super.key});

  _obtenerTexto(bool active) => active
      ? "La inspección está iniciada."
      : "La inspección está no iniciada.";

  @override
  Widget build(BuildContext context) {
    final inspeccion = context.watch<InspeccionProvider>();
    return Center(child: Text(_obtenerTexto(inspeccion.active)));
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:demo_1/features/03_provider_shared_preferences/provider/inspeccion_provider.dart';

bool finalizarInspeccion(BuildContext context, bool hayTareasPendientes) {
  if (hayTareasPendientes) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Importante"),
          content: Text(
            "Existen tareas pendientes por completar en esta inspección.",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text("Aceptar"),
            ),
          ],
        );
      },
    );
    return false;
  } else {
    final inspeccion = context.read<InspeccionProvider>();
    // Finalizar la inspección
    inspeccion.finalizarInspeccion();
    return true;
  }
}

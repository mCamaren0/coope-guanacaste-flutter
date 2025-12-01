import 'package:demo_1/features/04_provider_database_sqflite/provider/tarea_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:demo_1/features/03_provider_shared_preferences/provider/inspeccion_provider.dart';

class IniciarInspeccionDialog extends StatelessWidget {
  const IniciarInspeccionDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final inspeccion = context.watch<InspeccionProvider>();
    return AlertDialog(
      title: Text("Iniciar"),
      content: Text(
        "Las tareas predeterminadas son una guía de buenas prácticas para realizar inspecciones.\n\n¿Continuar?",
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text("Cancelar"),
        ),
        TextButton(
          onPressed: () {
            inspeccion.iniciarInspeccion();
            // Cargar las tareas predeterminadas al iniciar la inspección
            // 04_provider_database_sqflite
            final tareaProvider = context.read<TareaProvider>();
            tareaProvider.cargarTareasPredeterminadas();
            Navigator.of(context).pop();
          },
          child: Text("Aceptar"),
        ),
      ],
    );
  }
}

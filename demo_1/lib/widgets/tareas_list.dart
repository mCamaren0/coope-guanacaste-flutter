import 'package:demo_1/providers/inspeccion_provider.dart';
import 'package:demo_1/providers/tarea_provider.dart';
import 'package:demo_1/widgets/tarea_item_list.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TareasList extends StatelessWidget {
  const TareasList({super.key});

  void _iniciarInspeccion(
    InspeccionProvider inspeccion,
    TareaProvider tareasProvider,
  ) {
    inspeccion.iniciarInspeccion();
    tareasProvider.cargarTareasPredeterminadas();
  }

  @override
  Widget build(BuildContext context) {
    final inspeccion = context.watch<InspeccionProvider>();
    // Obtener la lista de tareas desde el proveedor
    final tareas = context.watch<TareaProvider>().tareas;
    return inspeccion.active
        ? Scaffold(
            body: ListView.builder(
              itemCount: tareas.length,
              itemBuilder: (context, index) {
                final tarea = tareas[index];
                return TareaItemList(tarea: tarea);
              },
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () {},
              child: Icon(Icons.add),
            ),
          )
        : Center(
            child: ElevatedButton(
              onPressed: () => showDialog(
                context: context,
                builder: (context) {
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
                          _iniciarInspeccion(
                            inspeccion,
                            context.read<TareaProvider>(),
                          );
                          Navigator.of(context).pop();
                        },
                        child: Text("Aceptar"),
                      ),
                    ],
                  );
                },
              ),
              child: Text(
                "Iniciar Inspección",
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          );
  }
}

import 'package:demo_1/providers/inspeccion_provider.dart';
import 'package:demo_1/providers/tarea_provider.dart';
import 'package:demo_1/widgets/tarea_form.dart';
import 'package:demo_1/widgets/tarea_item_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TareasList extends StatelessWidget {
  const TareasList({super.key});

  void _iniciarInspeccion(
    InspeccionProvider inspeccion,
    TareaProvider tareasProvider,
  ) {
    inspeccion.iniciarInspeccion();
    tareasProvider.cargarTareasPredeterminadas();
  }

  void _abrirFormulario(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Padding(padding: const EdgeInsets.all(25.0), child: TareaForm());
      },
    );
  }

  void _eliminarTarea(BuildContext context, int tareaId) {
    context.read<TareaProvider>().eliminarTarea(tareaId);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Tarea eliminada')));
  }

  @override
  Widget build(BuildContext context) {
    final inspeccion = context.watch<InspeccionProvider>();
    // Obtener la lista de tareas desde el proveedor
    final tareas = context.watch<TareaProvider>().tareas;
    return inspeccion.active
        ? Scaffold(
            body: Padding(
              padding: const EdgeInsets.only(bottom: 40.0),
              child: ListView.separated(
                itemCount: tareas.length,
                itemBuilder: (context, index) {
                  final tarea = tareas[index];
                  return Dismissible(
                    key: Key(tarea.id.toString()),
                    direction: DismissDirection.endToStart,
                    onDismissed: (_) {
                      _eliminarTarea(context, tarea.id!);
                    },
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                    child: TareaItemList(tarea: tarea),
                  );

                  //return TareaItemList(tarea: tarea);
                },
                separatorBuilder: (context, index) => Divider(),
              ),
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () => _abrirFormulario(context),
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

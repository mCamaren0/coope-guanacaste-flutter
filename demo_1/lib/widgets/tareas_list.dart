import 'package:demo_1/delegates/tarea_search_delegate.dart';
import 'package:demo_1/providers/inspeccion_provider.dart';
import 'package:demo_1/providers/tarea_provider.dart';
import 'package:demo_1/widgets/tarea_form.dart';
import 'package:demo_1/widgets/tarea_list_view.dart';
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

  @override
  Widget build(BuildContext context) {
    final inspeccion = context.watch<InspeccionProvider>();
    // Obtener la lista de tareas desde el proveedor
    final tareas = context.watch<TareaProvider>().tareas;
    return inspeccion.active
        ? Scaffold(
            appBar: AppBar(
              actions: [
                IconButton(
                  icon: Icon(Icons.search),
                  onPressed: () {
                    final provider = context.read<TareaProvider>();
                    // Abrir el SearchDelegate para mostrar la UI de búsqueda
                    showSearch(
                      context: context,
                      delegate: TareaSearchDelegate(provider),
                    );
                  },
                ),
              ],
            ),
            body: Padding(
              padding: const EdgeInsets.only(bottom: 40.0),
              child: TareaListView(tareas: tareas),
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

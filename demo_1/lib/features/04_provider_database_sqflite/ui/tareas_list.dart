import 'package:demo_1/features/04_provider_database_sqflite/delegate/tarea_search_delegate.dart';
import 'package:demo_1/features/03_provider_shared_preferences/provider/inspeccion_provider.dart';
import 'package:demo_1/features/03_provider_shared_preferences/ui/iniciar_inspeccion_dialog.dart';
import 'package:demo_1/features/04_provider_database_sqflite/provider/tarea_provider.dart';
import 'package:demo_1/features/05_bloc_provider/ui/tarea_form.dart';
import 'package:demo_1/shared/widgets/tarea_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TareasList extends StatelessWidget {
  const TareasList({super.key});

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
                      context: Navigator.of(
                        context,
                        rootNavigator: true,
                      ).context,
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
                builder: (context) => IniciarInspeccionDialog(),
              ),
              child: Text(
                "Iniciar Inspección",
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          );
  }
}

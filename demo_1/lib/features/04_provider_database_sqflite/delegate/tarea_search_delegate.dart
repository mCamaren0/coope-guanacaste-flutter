import 'package:demo_1/features/04_provider_database_sqflite/provider/tarea_provider.dart';
import 'package:demo_1/shared/widgets/tarea_list_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TareaSearchDelegate extends SearchDelegate {
  TareaSearchDelegate(this.provider);

  final TareaProvider provider;

  @override
  String get searchFieldLabel => 'Buscar tareas';

  // query es el criterio de búsqueda

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    provider.filtrarTareas(query);
    return _buildList();
  }

  @override
  Widget buildResults(BuildContext context) {
    provider.filtrarTareas(query);
    return _buildList();
  }

  Widget _buildList() => Consumer<TareaProvider>(
    // Consumer escucha los cambios del Provider y reconstruye el widget
    builder: (context, provider, _) =>
        TareaListView(tareas: provider.tareasFiltradas),
  );
}

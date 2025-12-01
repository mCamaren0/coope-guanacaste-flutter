import 'package:demo_1/shared/models/tarea.dart';
import 'package:demo_1/features/04_provider_database_sqflite/provider/tarea_provider.dart';
import 'package:demo_1/features/04_provider_database_sqflite/ui/tarea_item_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TareaListView extends StatelessWidget {
  const TareaListView({super.key, required this.tareas});

  final List<Tarea> tareas;

  void _eliminarTarea(BuildContext context, int tareaId) {
    context.read<TareaProvider>().eliminarTarea(tareaId);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Tarea eliminada')));
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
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
      },
      separatorBuilder: (context, index) => Divider(),
    );
  }
}

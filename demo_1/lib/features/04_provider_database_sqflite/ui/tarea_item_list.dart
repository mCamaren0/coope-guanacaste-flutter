import 'package:demo_1/features/04_provider_database_sqflite/provider/tarea_provider.dart';
import 'package:flutter/material.dart';
import 'package:demo_1/shared/models/tarea.dart';
import 'package:provider/provider.dart';

class TareaItemList extends StatelessWidget {
  const TareaItemList({super.key, required this.tarea});
  final Tarea tarea;

  @override
  Widget build(BuildContext context) {
    final provider = context.read<TareaProvider>();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
      child: ListTile(
        title: Text(tarea.titulo),
        subtitle: Text(tarea.descripcion),
        leading: Icon(Icons.task),
        trailing: Checkbox(
          value: tarea.realizada == 1,
          onChanged: (value) {
            final updatedTarea = tarea.copyWith(realizada: value! ? 1 : 0);
            provider.actualizarTarea(updatedTarea);
          },
        ),
      ),
    );
  }
}

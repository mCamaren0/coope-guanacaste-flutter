import 'package:demo_1/features/05_bloc_provider/bloc/tarea_bloc.dart';
import 'package:demo_1/features/05_bloc_provider/bloc/tarea_event.dart';
import 'package:demo_1/features/05_bloc_provider/bloc/tarea_state.dart';
import 'package:demo_1/features/04_provider_database_sqflite/provider/tarea_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TareaForm extends StatelessWidget {
  TareaForm({super.key});

  // Clave para el formulario y vincular el estado del Form
  final _formKey = GlobalKey<FormState>();
  // Controladores para los campos de texto
  final _tituloController = TextEditingController();
  final _descripcionController = TextEditingController();

  void _submitForm(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      // Obtener el Bloc de Tarea
      final tareaBloc = context.read<TareaBloc>();
      // Disparar el evento para crear la tarea
      tareaBloc.add(
        TareaCrearRegistro(
          titulo: _tituloController.text,
          descripcion: _descripcionController.text,
        ),
      );
    }
  }

  String? _validateTitulo(String? value) {
    if (value == null || value.isEmpty) {
      return 'Por favor ingrese un título';
    }
    return null;
  }

  String? _validateDescripcion(String? value) {
    if (value == null || value.isEmpty || value.length < 15) {
      return 'Por favor ingrese una descripción';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Text("Agregar Nueva Tarea", style: textTheme.titleLarge),
        SizedBox(height: 20),
        // Widget del formulario
        BlocConsumer<TareaBloc, TareaState>(
          listener: (context, state) {
            if (state is TareaCreated) {
              final tareasProvider = context.read<TareaProvider>();
              // Recarga las tareas desde el proveedor
              tareasProvider.cargarTareas();
              // Cierra el formulario al crear la tarea
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Tarea creada exitosamente")),
              );
            } else if (state is TareaError) {
              // Muestra un mensaje de error si ocurre un problema
              // SnackBar es un mensaje emergente en la parte inferior de la pantalla símil a Toast
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            final loading = state is TareaLoading;
            return Form(
              // Importante: asignar la clave al formulario
              key: _formKey,
              child: Column(
                children: [
                  // Campo de texto para el título de la tarea
                  TextFormField(
                    controller: _tituloController,
                    decoration: InputDecoration(
                      icon: Icon(Icons.title),
                      labelText: 'Título de la tarea',
                    ),
                    validator: (value) => _validateTitulo(value),
                  ),
                  TextFormField(
                    controller: _descripcionController,
                    decoration: InputDecoration(
                      icon: Icon(Icons.description),
                      labelText: 'Descripción de la tarea',
                    ),
                    maxLines: 3,
                    validator: (value) => _validateDescripcion(value),
                  ),
                  SizedBox(height: 35),
                  ElevatedButton(
                    //Si la tarea se está creando, deshabilita el botón
                    onPressed: loading ? null : () => _submitForm(context),
                    child: Text('Guardar'),
                  ),
                  if (loading) ...[
                    SizedBox(height: 20),
                    CircularProgressIndicator(),
                  ],
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

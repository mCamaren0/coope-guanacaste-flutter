import 'package:demo_1/bloc/mantenimiento/list/mantenimiento_list_cubit.dart';
import 'package:demo_1/bloc/mantenimiento/list/mantenimiento_list_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MantenimientoList extends StatelessWidget {
  const MantenimientoList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lista de Mantenimientos')),
      body: BlocBuilder<MantenimientoListCubit, MantenimientoListState>(
        builder: (context, state) {
          final isLoading = state.isLoading;
          final errorMessage = state.errorMessage;
          final mantenimientos = state.mantenimientos;

          return isLoading
              ? const Center(child: CircularProgressIndicator())
              : errorMessage != null
              ? Center(child: Text('Error: $errorMessage'))
              : ListView.builder(
                  itemCount: mantenimientos.length,
                  itemBuilder: (context, index) {
                    final mantenimiento = mantenimientos[index];
                    return ListTile(
                      title: Text(mantenimiento.descripcion),
                      subtitle: Text(mantenimiento.equipoId),
                    );
                  },
                );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/mantenimiento');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

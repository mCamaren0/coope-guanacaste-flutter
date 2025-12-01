import 'package:demo_1/features/06_bloc_cubit_api/bloc/list/mantenimiento_list_cubit.dart';
import 'package:demo_1/features/06_bloc_cubit_api/bloc/list/mantenimiento_list_state.dart';
import 'package:demo_1/features/06_bloc_cubit_api/ui/mantenimiento_item_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MantenimientoList extends StatelessWidget {
  const MantenimientoList({super.key});

  Future<void> _reloadMantenimientos(BuildContext context) async {
    await context.read<MantenimientoListCubit>().loadMantenimientos();
  }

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
              : RefreshIndicator(
                  onRefresh: () async {
                    _reloadMantenimientos(context);
                  },
                  child: ListView.separated(
                    itemCount: mantenimientos.length,
                    itemBuilder: (context, index) => MantenimientoItemList(
                      mantenimiento: mantenimientos[index],
                    ),
                    separatorBuilder: (context, index) => const Divider(),
                  ),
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

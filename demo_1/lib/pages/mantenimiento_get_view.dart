import 'package:demo_1/api/mantenimiento_api.dart';
import 'package:demo_1/bloc/mantenimiento/get/mantenimiento_get_cubit.dart';
import 'package:demo_1/bloc/mantenimiento/get/mantenimiento_get_state.dart';
import 'package:demo_1/firestore/mantenimiento_firestore.dart';
import 'package:demo_1/repository/mantenimiento_repository_impl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MantenimientoGetView extends StatelessWidget {
  const MantenimientoGetView({super.key});

  @override
  Widget build(BuildContext context) {
    final mantenimientoId =
        ModalRoute.of(context)!.settings.arguments as String;
    return BlocProvider(
      create: (context) => MantenimientoGetCubit(
        repository: MantenimientoRepositoryImpl(
          MantenimientoApi(),
          MantenimientoFirestore(),
        ),
      )..fetchMantenimientoById(mantenimientoId),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Detalle de Mantenimiento'),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        ),
        body: BlocConsumer<MantenimientoGetCubit, MantenimientoGetState>(
          builder: (context, state) {
            final isLoading = state.isLoading;
            final errorMessage = state.errorMessage;
            final mantenimiento = state.mantenimiento;

            if (isLoading) {
              return Column(
                children: [
                  Center(
                    child: Text(
                      'Consultando el mantenimiento con el Id: $mantenimientoId.',
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Center(child: CircularProgressIndicator()),
                ],
              );
            }

            if (errorMessage != null) {
              return Center(
                child: Text(
                  'Error: $errorMessage',
                  style: TextStyle(color: Colors.red),
                ),
              );
            }

            if (mantenimiento == null) {
              return Center(child: Text('Mantenimiento no encontrado.'));
            }

            return Center(
              child: Text('El mantenimiento tiene el id: $mantenimientoId.'),
            );
          },
          listener: (context, state) {},
        ),
      ),
    );
  }
}

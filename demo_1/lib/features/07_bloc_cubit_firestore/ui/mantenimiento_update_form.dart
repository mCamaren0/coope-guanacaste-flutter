import 'package:demo_1/core/constants.dart';
import 'package:demo_1/core/maps.dart';
import 'package:demo_1/features/07_bloc_cubit_firestore/bloc/form/mantenimiento_get_cubit.dart';
import 'package:demo_1/features/07_bloc_cubit_firestore/bloc/form/mantenimiento_get_state.dart';
import 'package:demo_1/shared/widgets/mantenimiento_logo.dart';
import 'package:demo_1/shared/widgets/mantenimiento_propiedad_detail.dart';
import 'package:demo_1/shared/widgets/prioridad_detail.dart';
import 'package:demo_1/shared/widgets/title_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class MantenimientoUpdateForm extends StatefulWidget {
  const MantenimientoUpdateForm({super.key});

  @override
  State<MantenimientoUpdateForm> createState() =>
      _MantenimientoUpdateFormState();
}

class _MantenimientoUpdateFormState extends State<MantenimientoUpdateForm> {
  @override
  void initState() {
    super.initState();
    // addPostFrameCallback para asegurar que el contexto esté disponible
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final route = ModalRoute.of(context);
      final mantenimientoId = route?.settings.arguments as String?;

      if (mantenimientoId == null) return;

      final cubit = context.read<MantenimientoGetCubit>();
      cubit.reset();
      cubit.fetchMantenimientoById(mantenimientoId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle de Mantenimiento'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: BlocConsumer<MantenimientoGetCubit, MantenimientoGetState>(
        builder: (context, state) {
          final isLoading = state.isLoading;
          final isSubmitting = state.isSubmitting;
          final errorMessage = state.errorMessage;
          final mantenimiento = state.mantenimiento;
          final cubit = context.read<MantenimientoGetCubit>();

          if (isLoading) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(child: Text('Consultando mantenimiento')),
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

          final completado = mantenimiento.estado == kEstados.last;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 40),
                  const MantenimientoLogo(),
                  SizedBox(height: 20),
                  MantenimientoPropiedadDetail(
                    leading: Icon(Icons.description),
                    title: "Descripción",
                    subtitle: mantenimiento.descripcion,
                  ),
                  SizedBox(height: 20),
                  ExpansionTile(
                    title: TitleField(title: "Detalles"),
                    children: [
                      Divider(),
                      MantenimientoPropiedadDetail(
                        leading: Icon(Icons.build),
                        title: "Equipo",
                        subtitle:
                            "${mantenimiento.equipoId} - ${state.equipoSeleccionado?.nombre ?? ''}",
                      ),
                      Divider(),
                      MantenimientoPropiedadDetail(
                        leading: PrioridadDetail(
                          prioridad: mantenimiento.prioridad,
                        ),
                        title: "Prioridad",
                        subtitle: mantenimiento.prioridad,
                      ),
                      Divider(),
                      MantenimientoPropiedadDetail(
                        leading:
                            tipoMantenimientoToIcon[mantenimiento.tipo] != null
                            ? Icon(tipoMantenimientoToIcon[mantenimiento.tipo]!)
                            : Icon(Icons.help_outline),
                        title: "Tipo",
                        subtitle: mantenimiento.tipo,
                      ),
                      Divider(),
                      MantenimientoPropiedadDetail(
                        leading: Icon(Icons.error_outline),
                        title: "Fallas",
                        subtitle: mantenimiento.fallas.join(', '),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.photo_camera),
                        title: TitleField(title: "Evidencia"),
                        subtitle: Text("Foto inicial"),
                        trailing: mantenimiento.fotoInicialUrl == null
                            ? SizedBox.shrink()
                            : CircleAvatar(
                                backgroundImage: NetworkImage(
                                  mantenimiento.fotoInicialUrl!,
                                ),
                                radius: 25.0,
                              ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  completado
                      ? MantenimientoPropiedadDetail(
                          leading: Icon(Icons.check_circle_outline),
                          title: "Estado",
                          subtitle: mantenimiento.estado,
                        )
                      : TitleField(title: "Estado:"),

                  completado
                      ? SizedBox.shrink()
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: kEstados
                              .map(
                                (p) => RadioMenuButton<String>(
                                  value: p,
                                  groupValue: state.estado,
                                  onChanged: (value) => cubit.setEstado(p),
                                  child: Text(p.toString()),
                                ),
                              )
                              .toList(),
                        ),
                  completado
                      ? SizedBox.shrink()
                      : state.estado == kEstados.last
                      ? ExpansionTile(
                          title: TitleField(title: "Evidencia Final"),
                          children: [
                            state.imagenFinal != null
                                ? Image.file(state.imagenFinal!, height: 200)
                                : SizedBox.shrink(),
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Tooltip(
                                  message: "Tomar Foto",
                                  child: ElevatedButton(
                                    onPressed: () =>
                                        cubit.pickImage(ImageSource.camera),
                                    child: const Icon(Icons.camera_alt),
                                  ),
                                ),
                                SizedBox(width: 20),
                                Tooltip(
                                  message: "Seleccionar Foto",
                                  child: ElevatedButton(
                                    onPressed: () =>
                                        cubit.pickImage(ImageSource.gallery),
                                    child: const Icon(Icons.photo_library),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                          ],
                        )
                      : SizedBox.shrink(),
                  SizedBox(height: 20),
                  state.isFinished
                      ? SizedBox.shrink()
                      : Center(
                          child: ElevatedButton(
                            onPressed: isSubmitting
                                ? null
                                : () => cubit.submit(),
                            child: const Text('Guardar'),
                          ),
                        ),
                  isSubmitting
                      ? Center(child: CircularProgressIndicator())
                      : SizedBox.shrink(),

                  SizedBox(height: 40),
                ],
              ),
            ),
          );
        },
        listener: (context, state) {
          if (state.isSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Mantenimiento actualizado exitosamente")),
            );
            Navigator.of(context).pop();
          }
        },
      ),
    );
  }
}

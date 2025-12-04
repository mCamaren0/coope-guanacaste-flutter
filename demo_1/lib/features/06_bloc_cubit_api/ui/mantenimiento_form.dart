import 'package:demo_1/core/dependecy_injection.dart';
import 'package:demo_1/features/06_bloc_cubit_api/bloc/form/mantenimiento_form_cubit.dart';
import 'package:demo_1/features/06_bloc_cubit_api/bloc/form/mantenimiento_form_state.dart';
import 'package:demo_1/core/constants.dart';
import 'package:demo_1/shared/models/equipo.dart';
import 'package:demo_1/shared/widgets/mantenimiento_logo.dart';
import 'package:demo_1/shared/widgets/title_field.dart';
import 'package:flutter/material.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class MantenimientoForm extends StatelessWidget {
  MantenimientoForm({super.key});

  final dropDownKey = GlobalKey<DropdownSearchState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MantenimientoFormCubit>(
      create: (context) => MantenimientoFormCubit(
        DependencyInjection.apiRepo,
        DependencyInjection.equipoDatasource,
        DependencyInjection.imagenService,
        DependencyInjection.authLocalDataSource,
      ),

      child: Scaffold(
        appBar: AppBar(
          title: const Text('Formulario de Mantenimiento'),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        ),
        // El BlocConsumer envuelve el contenido de la UI para integrarlo con el Cubit
        body: BlocConsumer<MantenimientoFormCubit, MantenimientoFormState>(
          listener: (context, state) {
            if (state.isSuccess == true) {
              // Si el mantenimiento se creó con éxito, cierra el formulario
              Navigator.of(context).pop();

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Mantenimiento creado exitosamente")),
              );
            }
          },
          builder: (context, state) {
            final isLoading = state.isLoading ?? false;
            final isSubmitting = state.isSubmitting;
            final cubit = context.read<MantenimientoFormCubit>();

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 35.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 40),
                    MantenimientoLogo(),
                    SizedBox(height: 20),
                    TitleField(title: 'Descripción'),
                    TextFormField(
                      maxLines: 3,
                      onChanged: (value) => cubit.setDescripcion(value),
                    ),

                    ExpansionTile(
                      title: TitleField(title: "Detalles"),
                      children: [
                        TitleField(title: "Equipo"),
                        // [state] atributo propio del Cubit desde se puede acceder a los valores definidos en el MantenimientoFormState
                        isLoading
                            ? CircularProgressIndicator()
                            : DropdownSearch<Equipo>(
                                key: dropDownKey,
                                selectedItem: state.equipoSeleccionado,
                                items: (filter, props) => state.equipos,
                                onChanged: (value) => cubit.setEquipo(value),
                                itemAsString: (Equipo? u) =>
                                    u == null ? '' : "${u.id} - ${u.nombre}",
                                compareFn: (item1, item2) =>
                                    item1.id == item2.id,
                                decoratorProps: DropDownDecoratorProps(
                                  decoration: InputDecoration(
                                    labelText: 'Seleccionar: ',
                                    border: InputBorder.none,
                                  ),
                                ),
                                popupProps: PopupProps.menu(
                                  showSearchBox: true,
                                  searchFieldProps: TextFieldProps(
                                    decoration: InputDecoration(
                                      contentPadding: EdgeInsets.all(12),
                                      hintText: "Buscar equipo",
                                    ),
                                  ),
                                  fit: FlexFit.loose,
                                  constraints: BoxConstraints(),
                                ),
                              ),

                        TitleField(title: "Prioridad"),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: Prioridades.values
                              .map(
                                (p) => RadioMenuButton<Prioridades>(
                                  value: p,
                                  groupValue: state.prioridad,
                                  onChanged: (value) => cubit.setPrioridad(p),
                                  child: Text(p.name.toString().toUpperCase()),
                                ),
                              )
                              .toList(),
                        ),
                        // Dropdown para Tipo de Mantenimiento
                        TitleField(title: "Tipo de Mantenimiento"),
                        DropdownButtonFormField<String>(
                          items: kTipos
                              .map(
                                (e) =>
                                    DropdownMenuItem(value: e, child: Text(e)),
                              )
                              .toList(),
                          onChanged: (value) => cubit.setTipo(value!),
                          decoration: InputDecoration(
                            labelText: 'Seleccione el tipo',
                          ),
                        ),
                      ],
                    ),
                    ExpansionTile(
                      title: TitleField(title: "Fallas Detectadas"),
                      children: kFallas.map((f) {
                        return CheckboxListTile(
                          title: Text(f),
                          value: cubit.isFallaSelected(f),
                          onChanged: (value) {
                            cubit.toggleFalla(f);
                          },
                        );
                      }).toList(),
                    ),
                    ExpansionTile(
                      title: TitleField(title: "Evidencias"),
                      children: [
                        state.imagenInicial != null
                            ? Image.file(state.imagenInicial!, height: 200)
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
                    ),
                    SizedBox(height: 40),
                    Center(
                      child: ElevatedButton(
                        onPressed: isSubmitting ? null : () => cubit.submit(),
                        child: const Text('Guardar'),
                      ),
                    ),
                    isSubmitting
                        ? Center(child: CircularProgressIndicator())
                        : SizedBox.shrink(),
                    SizedBox(height: 20),
                    state.errorMessage != null
                        ? Center(
                            child: Text(
                              state.errorMessage!,
                              style: TextStyle(color: Colors.red),
                            ),
                          )
                        : SizedBox.shrink(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

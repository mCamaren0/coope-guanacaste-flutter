import 'package:demo_1/core/home_provider.dart';
import 'package:demo_1/features/00_stateful_widget/increment_widget.dart';
import 'package:demo_1/features/03_provider_shared_preferences/events/finalizar_inspeccion.dart';
import 'package:demo_1/features/03_provider_shared_preferences/provider/inspeccion_provider.dart';
import 'package:demo_1/features/04_provider_database_sqflite/provider/tarea_provider.dart';
import 'package:demo_1/features/01_assets_future_builder/ui/equipos_list.dart';
import 'package:demo_1/features/06_bloc_cubit_api/ui/mantenimiento_list.dart';
import 'package:demo_1/features/04_provider_database_sqflite/ui/tareas_list.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/ui/logout_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static final List<Widget> _content = [
    MantenimientoList(),
    TareasList(),
    EquiposList(),
  ];

  void _revisarInspeccion(BuildContext context) {
    final tareasProvider = context.read<TareaProvider>();
    final hayTareasPendientes = tareasProvider.tareas.any(
      (tarea) => tarea.realizada == 0,
    );
    final si = finalizarInspeccion(context, hayTareasPendientes);
    if (si) {
      // Finalizar la inspección
      tareasProvider.limpiarTareas();
    }
  }

  @override
  Widget build(BuildContext context) {
    final inspeccion = context.watch<InspeccionProvider>();
    final homeProvider = context.watch<HomeProvider>();

    // Es un widget que sirve para estructurar una aplicación móvil
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children: [
            ListTile(
              title: Text("Stateful Widget Demo"),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) {
                    return AlertDialog(
                      title: Text("Stateful Widget Demo"),
                      content: IncrementWidget(),
                    );
                  },
                );
              },
            ),
            ListTile(
              title: Text("Cerrar sesión"),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) {
                    return LogoutPage();
                  },
                );
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Trifasic"),
        actions: [
          inspeccion.active
              ? IconButton(
                  tooltip: "Finalizar inspección",
                  onPressed: () => _revisarInspeccion(context),
                  icon: Icon(Icons.stop_circle),
                )
              : SizedBox.shrink(), // Widget vacío
        ],
      ),
      body: Center(
        //El parámetro child es común para alojar un widget
        child: _content[homeProvider.index],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: homeProvider.index,
        onDestinationSelected: homeProvider.changeIndex,
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.build),
            label: "Mantenimientos",
          ),
          NavigationDestination(icon: Icon(Icons.task), label: "Tareas"),
          NavigationDestination(
            icon: Icon(Icons.align_vertical_center_outlined),
            label: "Equipos",
          ),
        ],
      ),
    );
  }
}

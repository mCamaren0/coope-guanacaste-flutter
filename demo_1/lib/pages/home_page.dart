import 'package:demo_1/providers/inspeccion_provider.dart';
import 'package:demo_1/providers/tarea_provider.dart';
import 'package:demo_1/widgets/equipos_list.dart';
import 'package:demo_1/widgets/mantenimiento_list.dart';
import 'package:demo_1/widgets/tareas_list.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _content = [MantenimientoList(), TareasList(), EquiposList()];

  int _selectedIndex = 0;

  void _revisarInspeccion() {
    final tareasProvider = context.read<TareaProvider>();
    final hayTareasPendientes = tareasProvider.tareas.any(
      (tarea) => tarea.realizada == 0,
    );
    if (hayTareasPendientes) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("Importante"),
            content: Text(
              "Existen tareas pendientes por completar en esta inspección.",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text("Aceptar"),
              ),
            ],
          );
        },
      );
    } else {
      // Finalizar la inspección
      final inspeccion = context.read<InspeccionProvider>();
      inspeccion.finalizarInspeccion();
      tareasProvider.limpiarTareas();
    }
  }

  @override
  Widget build(BuildContext context) {
    final inspeccion = context.watch<InspeccionProvider>();

    // Es un widget que sirve para estructurar una aplicación móvil
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children: [
            ListTile(title: Text("Sign in"), onTap: () {}),
            ListTile(title: Text("Settings")),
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
                  onPressed: () => _revisarInspeccion(),
                  icon: Icon(Icons.stop_circle),
                )
              : SizedBox.shrink(), // Widget vacío
        ],
      ),
      body: Center(
        //El parámetro child es común para alojar un widget
        child: _content[_selectedIndex],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          _selectedIndex = index;
          // Verificar que el widget sigue montado en el árbol de widgets
          if (mounted) {
            // Actualizar el estado para reflejar el cambio en la interfaz
            setState(() {});
          }
        },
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

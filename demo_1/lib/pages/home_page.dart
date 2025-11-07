import 'package:demo_1/providers/inspeccion_provider.dart';
import 'package:demo_1/widgets/equipos_list.dart';
import 'package:demo_1/widgets/increment_widget.dart';
import 'package:demo_1/widgets/tareas_list.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _content = [IncrementWidget(), TareasList(), EquiposList()];

  int _selectedIndex = 0;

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
          IconButton(
            onPressed: () => inspeccion.cambiarInspeccion(),
            icon: inspeccion.active
                ? Icon(Icons.stop_circle)
                : Icon(Icons.play_circle),
          ),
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
          setState(() {});
        },
        destinations: [
          NavigationDestination(icon: Icon(Icons.add), label: "Contador"),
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

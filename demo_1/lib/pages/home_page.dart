import 'package:demo_1/widgets/equipos_widget.dart';
import 'package:demo_1/widgets/image_widget.dart';
import 'package:demo_1/widgets/increment_widget.dart';
import 'package:demo_1/widgets/row_widget.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _content = [
    IncrementWidget(),
    RowWidget(rigthToLeft: false),
    EquiposWidget(),
    ImageWidget(),
  ];

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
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
          IconButton(onPressed: () {}, icon: Icon(Icons.notifications)),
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
          NavigationDestination(icon: Icon(Icons.sailing), label: "Fila"),
          NavigationDestination(
            icon: Icon(Icons.align_vertical_center_outlined),
            label: "Equipos",
          ),
          NavigationDestination(icon: Icon(Icons.face), label: "Texto"),
        ],
      ),
    );
  }
}

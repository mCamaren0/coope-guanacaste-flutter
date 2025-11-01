import 'package:demo_1/core/theme.dart';
import 'package:demo_1/pages/equipo_route_page.dart';
import 'package:demo_1/pages/home_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Trifasic',
      theme: AppTheme.themeLight,
      darkTheme: AppTheme.themeDark,
      themeMode: ThemeMode.system,
      //home: HomePage(),
      initialRoute: "/",
      // Las rutas con el contenido que va a tener la aplicaciones
      routes: {
        "/": (context) => HomePage(),
        "/equipo": (context) => EquipoRoutePage(),
      },
    );
  }
}

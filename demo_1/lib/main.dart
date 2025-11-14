import 'package:demo_1/bloc/tarea_bloc.dart';
import 'package:demo_1/core/theme.dart';
import 'package:demo_1/pages/equipo_detail_page.dart';
import 'package:demo_1/pages/home_page.dart';
import 'package:demo_1/providers/inspeccion_provider.dart';
import 'package:demo_1/providers/tarea_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      // El registro del Bloc a nivel de la aplicación
      providers: [BlocProvider<TareaBloc>(create: (context) => TareaBloc())],
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => InspeccionProvider()),
          ChangeNotifierProvider(create: (_) => TareaProvider()),
        ],
        child: MaterialApp(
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
            "/equipo": (context) => EquipoDetailPage(),
          },
        ),
      ),
    );
  }
}

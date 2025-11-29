import 'package:demo_1/api/mantenimiento_api.dart';
import 'package:demo_1/bloc/mantenimiento/form/mantenimiento_form_cubit.dart';
import 'package:demo_1/bloc/mantenimiento/list/mantenimiento_list_cubit.dart';
import 'package:demo_1/bloc/tarea/tarea_bloc.dart';
import 'package:demo_1/core/theme.dart';
import 'package:demo_1/firebase_options.dart';
import 'package:demo_1/firestore/mantenimiento_firestore.dart';
import 'package:demo_1/pages/home_page.dart';
import 'package:demo_1/pages/mantenimiento_form.dart';
import 'package:demo_1/pages/mantenimiento_get_view.dart';
import 'package:demo_1/providers/inspeccion_provider.dart';
import 'package:demo_1/providers/tarea_provider.dart';
import 'package:demo_1/repository/mantenimiento_repository_impl.dart';
import 'package:demo_1/services/equipo_service.dart';
import 'package:demo_1/services/imagen_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      // El registro del Bloc a nivel de la aplicación DI
      providers: [
        BlocProvider<TareaBloc>(create: (context) => TareaBloc()),
        BlocProvider<MantenimientoFormCubit>(
          create: (context) => MantenimientoFormCubit(
            _getRepository(),
            EquipoService(),
            ImagenService(),
          ),
        ),
        BlocProvider<MantenimientoListCubit>(
          create: (context) =>
              MantenimientoListCubit(repository: _getRepository()),
        ),
      ],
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
            // "/equipo": (context) => EquipoDetailPage(),
            "/mantenimiento": (context) => MantenimientoForm(),
            "/mantenimiento_get": (context) => MantenimientoGetView(),
          },
        ),
      ),
    );
  }

  MantenimientoRepositoryImpl _getRepository() {
    return MantenimientoRepositoryImpl(
      MantenimientoApi(),
      MantenimientoFirestore(),
    );
  }
}

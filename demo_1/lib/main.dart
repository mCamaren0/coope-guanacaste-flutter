import 'package:demo_1/core/dependecy_injection.dart';
import 'package:demo_1/core/home_provider.dart';
import 'package:demo_1/core/maps.dart';
import 'package:demo_1/features/03_provider_shared_preferences/provider/inspeccion_provider.dart';
import 'package:demo_1/features/04_provider_database_sqflite/provider/tarea_provider.dart';
import 'package:demo_1/features/06_bloc_cubit_api/bloc/form/mantenimiento_form_cubit.dart';
import 'package:demo_1/features/06_bloc_cubit_api/bloc/list/mantenimiento_list_cubit.dart';
import 'package:demo_1/features/05_bloc_provider/bloc/tarea_bloc.dart';
import 'package:demo_1/core/theme.dart';
import 'package:demo_1/features/07_bloc_cubit_firestore/bloc/form/mantenimiento_get_cubit.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/bloc/login/login_cubit.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/bloc/logout/logout_cubit.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/ui/splash_page.dart';
import 'package:demo_1/firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  DependencyInjection.init();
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
            DependencyInjection.apiRepo,
            DependencyInjection.equipoDatasource,
            DependencyInjection.imagenService,
            DependencyInjection.authLocalDataSource,
          ),
        ),
        BlocProvider(
          create: (context) => MantenimientoGetCubit(
            ucGetMantenimiento: DependencyInjection.ucGetMantenimiento,
            ucUpdateMantenimiento: DependencyInjection.ucUpdateMantenimiento,
            equipoService: DependencyInjection.equipoDatasource,
            imagenService: DependencyInjection.imagenService,
          ),
        ),
        BlocProvider<MantenimientoListCubit>(
          create: (context) =>
              MantenimientoListCubit(repository: DependencyInjection.apiRepo),
        ),
        BlocProvider<LoginCubit>(
          create: (context) =>
              LoginCubit(ucSignInUsuario: DependencyInjection.ucSignInUsuario),
        ),
        BlocProvider<LogoutCubit>(
          create: (context) =>
              LogoutCubit(ucLogout: DependencyInjection.ucSignOutUsuario),
        ),
      ],
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => HomeProvider()),
          ChangeNotifierProvider(create: (_) => InspeccionProvider()),
          ChangeNotifierProvider(create: (_) => TareaProvider()),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Trifasic',
          theme: AppTheme.themeLight,
          darkTheme: AppTheme.themeDark,
          themeMode: ThemeMode.system,
          home: const SplashPage(),
          routes: routes,
        ),
      ),
    );
  }
}

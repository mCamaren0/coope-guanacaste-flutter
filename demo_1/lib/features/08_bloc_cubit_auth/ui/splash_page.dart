import 'package:demo_1/core/dependecy_injection.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/bloc/check_auth/check_auth_cubit.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/bloc/check_auth/check_auth_state.dart';
import 'package:demo_1/shared/widgets/mantenimiento_logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          CheckAuthCubit(ucCheckAuth: DependencyInjection.ucCheckAuth)
            ..checkAuth(),
      child: BlocListener<CheckAuthCubit, CheckAuthState>(
        listener: (_, state) {
          if (state.authenticated) {
            Navigator.pushReplacementNamed(context, "/home");
          }
          if (!state.authenticated) {
            Navigator.pushReplacementNamed(context, "/login");
          }
        },
        child: Scaffold(
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const MantenimientoLogo(),
                const Center(child: CircularProgressIndicator()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

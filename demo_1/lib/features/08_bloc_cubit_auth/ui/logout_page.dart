import 'package:demo_1/features/08_bloc_cubit_auth/bloc/logout/logout_cubit.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/bloc/logout/logout_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LogoutPage extends StatelessWidget {
  const LogoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LogoutCubit>();
    return BlocConsumer<LogoutCubit, LogoutState>(
      listener: (context, state) {
        if (state.loggedOut) {
          Navigator.of(context).popAndPushNamed("/login");
        }
      },
      builder: (context, state) {
        return AlertDialog(
          title: Text("Cerrar sesión"),
          content: Text("¿Está seguro que desea cerrar sesión?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text("Cancelar"),
            ),
            TextButton(
              onPressed: () {
                cubit.logout();
              },
              child: Text("Aceptar"),
            ),
          ],
        );
      },
    );
  }
}

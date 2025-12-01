import 'package:demo_1/features/08_bloc_cubit_auth/bloc/login/login_state.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/models/usuario.dart';
import 'package:demo_1/shared/widgets/mantenimiento_logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/bloc/login/login_cubit.dart';

class LoginPage extends StatelessWidget {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<LoginCubit, LoginState>(
        listener: (_, state) {
          if (state.authenticated) {
            Navigator.pushReplacementNamed(context, "/home");
          }
          if (state.error != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.error!)));
          }
        },
        builder: (_, state) {
          final cubit = context.read<LoginCubit>();
          final loading = state.loading;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const MantenimientoLogo(),
                const SizedBox(height: 30),
                TextField(
                  controller: emailCtrl,
                  decoration: InputDecoration(
                    labelText: "Correo electrónico",
                    hintText: "Ingrese su correo electrónico",
                    icon: Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: passCtrl,
                  // Propiedad para ocultar el texto
                  obscureText: state.obscurePassword,
                  decoration: InputDecoration(
                    labelText: "Contraseña",
                    hintText: "Ingrese su contraseña",
                    icon: Icon(Icons.password),
                    suffixIcon: IconButton(
                      onPressed: () =>
                          cubit.setObscurePassword(!state.obscurePassword),
                      icon: state.obscurePassword
                          ? Icon(Icons.visibility)
                          : Icon(Icons.visibility_off),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: loading
                      ? null
                      : () => cubit.signIn(
                          Usuario(
                            email: emailCtrl.text,
                            password: passCtrl.text,
                          ),
                        ),
                  child: Text("Ingresar"),
                ),
                loading
                    ? Center(child: CircularProgressIndicator())
                    : SizedBox.shrink(),
              ],
            ),
          );
        },
      ),
    );
  }
}

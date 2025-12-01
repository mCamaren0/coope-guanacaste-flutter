import 'package:demo_1/features/08_bloc_cubit_auth/bloc/login/login_state.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/models/usuario.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/use_cases/uc_sign_in_usuario.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  final UCSignInUsuario ucSignInUsuario;

  LoginCubit({required this.ucSignInUsuario})
    : super(LoginState(authenticated: false, loading: false, error: null));

  Future<void> signIn(Usuario usuario) async {
    emit(state.copyWith(loading: true, error: null));

    try {
      final success = await ucSignInUsuario(usuario);
      if (success) {
        emit(state.copyWith(authenticated: true, loading: false, error: null));
      } else {
        emit(state.copyWith(authenticated: false, loading: false, error: null));
      }
    } catch (e) {
      emit(state.copyWith(loading: false, error: e.toString()));
    }
  }

  void setObscurePassword(bool obscure) {
    emit(state.copyWith(obscurePassword: obscure));
  }
}

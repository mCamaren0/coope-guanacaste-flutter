import 'package:demo_1/features/08_bloc_cubit_auth/use_cases/uc_sign_out_usuario.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/bloc/logout/logout_state.dart';

class LogoutCubit extends Cubit<LogoutState> {
  final UCSignOutUsuario ucLogout;
  LogoutCubit({required this.ucLogout}) : super(const LogoutState());

  Future<void> logout() async {
    emit(state.copyWith(loading: true, error: null));

    try {
      await ucLogout.call();
      emit(state.copyWith(loading: false, error: null, loggedOut: true));
    } catch (e) {
      emit(
        state.copyWith(loading: false, error: e.toString(), loggedOut: false),
      );
    }
  }
}

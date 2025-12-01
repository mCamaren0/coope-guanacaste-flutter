import 'package:demo_1/features/08_bloc_cubit_auth/use_cases/uc_check_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'check_auth_state.dart';

class CheckAuthCubit extends Cubit<CheckAuthState> {
  final UCCheckAuth ucCheckAuth;

  CheckAuthCubit({required this.ucCheckAuth})
    : super(CheckAuthState(authenticated: false, loading: false, error: null));

  Future<void> checkAuth() async {
    emit(state.copyWith(loading: true, error: null));
    await Future.delayed(const Duration(seconds: 5));
    final hasToken = await ucCheckAuth();
    if (hasToken) {
      emit(state.copyWith(authenticated: true, loading: false, error: null));
    } else {
      emit(state.copyWith(authenticated: false, loading: false, error: null));
    }
  }
}

import 'package:demo_1/features/08_bloc_cubit_auth/models/usuario.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/repository/i_auth_repository.dart';

class UCSignInUsuario {
  final IAuthRepository repository;

  UCSignInUsuario(this.repository);

  Future<bool> call(Usuario usuario) {
    return repository.signIn(usuario);
  }
}

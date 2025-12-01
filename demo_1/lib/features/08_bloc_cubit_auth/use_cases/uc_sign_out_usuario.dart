import 'package:demo_1/features/08_bloc_cubit_auth/repository/i_auth_repository.dart';

class UCSignOutUsuario {
  final IAuthRepository repository;

  UCSignOutUsuario(this.repository);

  Future<void> call() => repository.signOut();
}

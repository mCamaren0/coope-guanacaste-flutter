import 'package:demo_1/features/08_bloc_cubit_auth/repository/i_auth_repository.dart';

class UCCheckAuth {
  final IAuthRepository repository;

  UCCheckAuth(this.repository);

  Future<bool> call() => repository.hasToken();
}

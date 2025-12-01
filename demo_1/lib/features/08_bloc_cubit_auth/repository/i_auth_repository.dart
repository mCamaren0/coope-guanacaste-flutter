import 'package:demo_1/features/08_bloc_cubit_auth/models/usuario.dart';

abstract class IAuthRepository {
  Future<bool> signIn(Usuario usuario);
  Future<void> signOut();
  Future<bool> hasToken();
}

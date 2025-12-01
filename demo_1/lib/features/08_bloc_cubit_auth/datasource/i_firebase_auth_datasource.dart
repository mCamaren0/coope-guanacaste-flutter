import 'package:demo_1/features/08_bloc_cubit_auth/models/usuario.dart';

abstract class IFirebaseAuthDataSource {
  Future<String?> signIn(Usuario usuario);
  Future<void> signOut();
}

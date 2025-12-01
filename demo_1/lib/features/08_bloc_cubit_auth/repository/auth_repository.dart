import 'package:demo_1/features/08_bloc_cubit_auth/datasource/i_auth_local_datasource.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/datasource/i_firebase_auth_datasource.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/models/usuario.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/repository/i_auth_repository.dart';

class AuthRepository implements IAuthRepository {
  final IFirebaseAuthDataSource remote;
  final IAuthLocalDataSource local;

  AuthRepository({required this.remote, required this.local});

  @override
  Future<bool> signIn(Usuario usuario) async {
    final token = await remote.signIn(usuario);

    if (token == null) return false;

    await local.guardarToken(token);
    await local.guardarInspector(usuario.email.split('@')[0]);

    return true;
  }

  @override
  Future<void> signOut() async {
    await remote.signOut();

    await local.borrar();
  }

  @override
  Future<bool> hasToken() async {
    final token = await local.obtenerToken();
    return token != null && token.isNotEmpty;
  }
}

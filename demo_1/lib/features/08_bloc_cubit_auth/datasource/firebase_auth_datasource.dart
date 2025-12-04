import 'package:demo_1/features/08_bloc_cubit_auth/datasource/i_firebase_auth_datasource.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/models/usuario.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthDataSource implements IFirebaseAuthDataSource {
  final FirebaseAuth auth = FirebaseAuth.instance;

  @override
  Future<String?> signIn(Usuario usuario) async {
    final result = await auth.signInWithEmailAndPassword(
      email: usuario.email,
      password: usuario.password,
    );

    final user = result.user;
    if (user == null) return null;

    // Obtener el token de ID del usuario autenticado
    final idToken = await user.getIdToken();
    return idToken;
  }

  @override
  Future<void> signOut() async {
    await auth.signOut();
  }
}

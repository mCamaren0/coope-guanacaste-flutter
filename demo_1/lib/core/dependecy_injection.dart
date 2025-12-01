import 'package:demo_1/features/01_assets_future_builder/datasource/equipo_datasource.dart';
import 'package:demo_1/features/06_bloc_cubit_api/api/mantenimiento_api.dart';
import 'package:demo_1/features/06_bloc_cubit_api/repository/api_repository.dart';
import 'package:demo_1/features/07_bloc_cubit_firestore/data/mantenimiento_firestore.dart';
import 'package:demo_1/features/07_bloc_cubit_firestore/repository/firestore_repository.dart';
import 'package:demo_1/features/07_bloc_cubit_firestore/use_cases/uc_get_mantemiento.dart';
import 'package:demo_1/features/07_bloc_cubit_firestore/use_cases/uc_update_mantenimiento.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/config/auth_preferences.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/datasource/auth_local_datasource.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/datasource/firebase_auth_datasource.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/datasource/i_auth_local_datasource.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/datasource/i_firebase_auth_datasource.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/repository/auth_repository.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/use_cases/uc_check_auth.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/use_cases/uc_sign_in_usuario.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/use_cases/uc_sign_out_usuario.dart';
import 'package:demo_1/shared/services/imagen_service.dart';

class DependencyInjection {
  // Shared Preferences
  static late final AuthPreferences authPreferences;

  // Datasources
  static late final EquipoDatasource equipoDatasource;
  static late final IAuthLocalDataSource authLocalDataSource;

  // API
  static late final MantenimientoApi api;

  // Firestore
  static late final MantenimientoFirestore firestore;

  //Firebase Auth
  static late final IFirebaseAuthDataSource firebaseAuthDataSource;

  // Repository
  static late final ApiRepository apiRepo;
  static late final FirestoreRepository firestoreRepo;
  static late final AuthRepository authRepository;

  // Services
  static late final ImagenService imagenService;

  //Use cases
  static late final UCGetMantenimiento ucGetMantenimiento;
  static late final UCUpdateMantenimiento ucUpdateMantenimiento;
  static late final UCSignInUsuario ucSignInUsuario;
  static late final UCSignOutUsuario ucSignOutUsuario;
  static late final UCCheckAuth ucCheckAuth;

  static Future<void> init() async {
    authPreferences = AuthPreferences();

    equipoDatasource = EquipoDatasource();
    authLocalDataSource = AuthLocalDataSource(authPreferences);

    api = MantenimientoApi();
    firestore = MantenimientoFirestore();

    firebaseAuthDataSource = FirebaseAuthDataSource();

    apiRepo = ApiRepository(api);
    firestoreRepo = FirestoreRepository(firestore);
    authRepository = AuthRepository(
      remote: firebaseAuthDataSource,
      local: authLocalDataSource,
    );

    imagenService = ImagenService();

    ucGetMantenimiento = UCGetMantenimiento(firestoreRepo);
    ucUpdateMantenimiento = UCUpdateMantenimiento(firestoreRepo);
    ucSignInUsuario = UCSignInUsuario(authRepository);
    ucSignOutUsuario = UCSignOutUsuario(authRepository);
    ucCheckAuth = UCCheckAuth(authRepository);
  }
}

import 'package:equatable/equatable.dart';

class Usuario extends Equatable {
  final String email;
  final String password;

  const Usuario({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

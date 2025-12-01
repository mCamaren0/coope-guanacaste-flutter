import 'package:equatable/equatable.dart';

class LoginState extends Equatable {
  final bool loading;
  final bool obscurePassword;
  final bool authenticated;
  final String? error;

  const LoginState({
    this.loading = false,
    this.authenticated = false,
    this.obscurePassword = true,
    this.error,
  });

  LoginState copyWith({
    bool? loading,
    bool? obscurePassword,
    bool? authenticated,
    String? error,
  }) {
    return LoginState(
      loading: loading ?? this.loading,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      error: error,
      authenticated: authenticated ?? this.authenticated,
    );
  }

  @override
  List<Object?> get props => [loading, obscurePassword, error, authenticated];
}

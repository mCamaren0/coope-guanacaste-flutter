import 'package:equatable/equatable.dart';

class CheckAuthState extends Equatable {
  final bool loading;
  final bool authenticated;
  final String? error;

  const CheckAuthState({
    this.loading = false,
    this.authenticated = false,
    this.error,
  });

  CheckAuthState copyWith({bool? loading, bool? authenticated, String? error}) {
    return CheckAuthState(
      loading: loading ?? this.loading,
      error: error,
      authenticated: authenticated ?? this.authenticated,
    );
  }

  @override
  List<Object?> get props => [loading, error, authenticated];
}

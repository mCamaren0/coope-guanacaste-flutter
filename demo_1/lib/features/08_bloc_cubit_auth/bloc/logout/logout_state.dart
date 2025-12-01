import 'package:equatable/equatable.dart';

class LogoutState extends Equatable {
  final bool loading;
  final bool loggedOut;
  final String? error;

  const LogoutState({this.loading = false, this.loggedOut = false, this.error});

  LogoutState copyWith({bool? loading, bool? loggedOut, String? error}) {
    return LogoutState(
      loading: loading ?? this.loading,
      loggedOut: loggedOut ?? this.loggedOut,
      error: error,
    );
  }

  @override
  List<Object?> get props => [loading, loggedOut, error];
}

import 'package:demo_1/shared/models/mantenimiento.dart';
import 'package:equatable/equatable.dart';

class MantenimientoListState extends Equatable {
  final bool isLoading;
  final String? errorMessage;
  final List<Mantenimiento> mantenimientos;

  const MantenimientoListState({
    this.isLoading = false,
    this.errorMessage,
    this.mantenimientos = const [],
  });

  MantenimientoListState copyWith({
    bool? isLoading,
    String? errorMessage,
    List<Mantenimiento>? mantenimientos,
  }) {
    return MantenimientoListState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      mantenimientos: mantenimientos ?? this.mantenimientos,
    );
  }

  @override
  List<Object?> get props => [isLoading, errorMessage, mantenimientos];
}

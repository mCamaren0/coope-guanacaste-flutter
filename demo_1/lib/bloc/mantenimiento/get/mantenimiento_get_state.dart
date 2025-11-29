import 'package:equatable/equatable.dart';
import 'package:demo_1/models/mantenimiento.dart';

class MantenimientoGetState extends Equatable {
  final bool isLoading;
  final String? errorMessage;
  final Mantenimiento? mantenimiento;

  const MantenimientoGetState({
    this.isLoading = false,
    this.errorMessage,
    this.mantenimiento,
  });

  MantenimientoGetState copyWith({
    bool? isLoading,
    String? errorMessage,
    Mantenimiento? mantenimiento,
  }) {
    return MantenimientoGetState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      mantenimiento: mantenimiento ?? this.mantenimiento,
    );
  }

  @override
  List<Object?> get props => [isLoading, errorMessage, mantenimiento];
}

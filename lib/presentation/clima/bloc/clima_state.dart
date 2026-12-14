import 'package:equatable/equatable.dart';
import '../../../domain/clima/entities/pronostico_clima.dart';

enum ClimaStatus { inicial, cargando, correcto, error }

class ClimaState extends Equatable {
  final ClimaStatus status;
  final PronosticoClima? pronostico;
  final String? mensajeError;

  const ClimaState({
    this.status = ClimaStatus.inicial,
    this.pronostico,
    this.mensajeError,
  });

  @override
  List<Object?> get props => [status, pronostico, mensajeError];
}

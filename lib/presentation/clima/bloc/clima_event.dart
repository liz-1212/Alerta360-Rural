import 'package:equatable/equatable.dart';

abstract class ClimaEvent extends Equatable {
  const ClimaEvent();

  @override
  List<Object?> get props => [];
}

class CargarClima extends ClimaEvent {
  const CargarClima();
}

import 'package:equatable/equatable.dart';

abstract class RecallEvent extends Equatable {
  const RecallEvent();
  @override
  List<Object?> get props => [];
}

class ElegirFenomeno extends RecallEvent {
  final String fenomeno;
  const ElegirFenomeno(this.fenomeno);
  @override
  List<Object?> get props => [fenomeno];
}

class SeleccionarOpcion extends RecallEvent {
  final int indice;
  const SeleccionarOpcion(this.indice);
  @override
  List<Object?> get props => [indice];
}

class MostrarRespuesta extends RecallEvent {
  const MostrarRespuesta();
}

class Autoevaluar extends RecallEvent {
  final String nivel;
  const Autoevaluar(this.nivel);
  @override
  List<Object?> get props => [nivel];
}

class VolverFenomenos extends RecallEvent {
  const VolverFenomenos();
}

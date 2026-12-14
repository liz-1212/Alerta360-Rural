import 'package:equatable/equatable.dart';
import '../models/pregunta.dart';

class RecallState extends Equatable {
  final String? fenomeno;
  final List<Pregunta> preguntas;
  final int indice;
  final int? opcionSeleccionada;
  final bool respuestaVisible;
  final bool finalizado;
  final int recordadas;
  final int olvidadas;
  final Set<String> repetidas;

  RecallState({
    this.fenomeno,
    List<Pregunta> preguntas = const [],
    this.indice = 0,
    this.opcionSeleccionada,
    this.respuestaVisible = false,
    this.finalizado = false,
    this.recordadas = 0,
    this.olvidadas = 0,
    Set<String> repetidas = const {},
  }) : preguntas = List.unmodifiable(preguntas),
       repetidas = Set.unmodifiable(repetidas);

  RecallState copyWith({
    String? fenomeno,
    List<Pregunta>? preguntas,
    int? indice,
    int? opcionSeleccionada,
    bool limpiarOpcion = false,
    bool? respuestaVisible,
    bool? finalizado,
    int? recordadas,
    int? olvidadas,
    Set<String>? repetidas,
  }) {
    return RecallState(
      fenomeno: fenomeno ?? this.fenomeno,
      preguntas: preguntas ?? this.preguntas,
      indice: indice ?? this.indice,
      opcionSeleccionada: limpiarOpcion ? null : (opcionSeleccionada ?? this.opcionSeleccionada),
      respuestaVisible: respuestaVisible ?? this.respuestaVisible,
      finalizado: finalizado ?? this.finalizado,
      recordadas: recordadas ?? this.recordadas,
      olvidadas: olvidadas ?? this.olvidadas,
      repetidas: repetidas ?? this.repetidas,
    );
  }

  @override
  List<Object?> get props => [
    fenomeno, preguntas, indice, opcionSeleccionada, respuestaVisible,
    finalizado, recordadas, olvidadas, repetidas,
  ];
}

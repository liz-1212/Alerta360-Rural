import 'package:flutter_bloc/flutter_bloc.dart';
import 'recall_event.dart';
import 'recall_state.dart';
import '../data/preguntas_data.dart';

class RecallBloc extends Bloc<RecallEvent, RecallState> {
  RecallBloc() : super(RecallState()) {
    on<ElegirFenomeno>((event, emit) {
      final seleccionadas = preguntasRecall
          .where((p) => p.tema == event.fenomeno)
          .toList();
      emit(RecallState(fenomeno: event.fenomeno, preguntas: seleccionadas));
    });

    on<SeleccionarOpcion>((event, emit) {
      if (state.respuestaVisible || state.finalizado) return;
      if (event.indice < 0 || event.indice >= state.preguntas[state.indice].opciones.length) return;
      emit(state.copyWith(opcionSeleccionada: event.indice));
    });

    on<MostrarRespuesta>((event, emit) {
      if (state.opcionSeleccionada == null || state.respuestaVisible || state.finalizado) return;
      emit(state.copyWith(respuestaVisible: true));
    });

    on<Autoevaluar>((event, emit) {
      if (!state.respuestaVisible || state.finalizado) return;

      final pregunta = state.preguntas[state.indice];
      final nuevaLista = List.of(state.preguntas);
      final repetidas = Set<String>.of(state.repetidas);
      var olvidadas = state.olvidadas;
      var recordadas = state.recordadas;

      if (event.nivel == 'Olvidado') {
        olvidadas++;
        if (!repetidas.contains(pregunta.id)) {
          nuevaLista.add(pregunta);
          repetidas.add(pregunta.id);
        }
      } else {
        recordadas++;
      }

      final siguiente = state.indice + 1;
      emit(state.copyWith(
        preguntas: nuevaLista,
        indice: siguiente,
        limpiarOpcion: true,
        respuestaVisible: false,
        recordadas: recordadas,
        olvidadas: olvidadas,
        repetidas: repetidas,
        finalizado: siguiente >= nuevaLista.length,
      ));
    });

    on<VolverFenomenos>((event, emit) {
      emit(RecallState());
    });
  }
}

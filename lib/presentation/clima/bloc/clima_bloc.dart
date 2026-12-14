import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/clima/usecases/obtener_pronostico.dart';
import 'clima_event.dart';
import 'clima_state.dart';

class ClimaBloc extends Bloc<ClimaEvent, ClimaState> {
  final ObtenerPronostico obtenerPronostico;

  ClimaBloc(this.obtenerPronostico) : super(const ClimaState()) {
    on<CargarClima>((event, emit) async {
      emit(const ClimaState(status: ClimaStatus.cargando));
      try {
        final resultado = await obtenerPronostico();
        emit(ClimaState(
          status: ClimaStatus.correcto,
          pronostico: resultado,
        ));
      } catch (e) {
        emit(ClimaState(
          status: ClimaStatus.error,
          mensajeError: 'No fue posible actualizar el clima. Comprueba tu conexión e inténtalo nuevamente.',
        ));
      }
    });
  }
}

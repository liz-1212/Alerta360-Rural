
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repositories/reporte_repository.dart';
import 'events/reporte_event.dart';
import 'states/reporte_state.dart';

class ReporteBloc extends Bloc<ReporteEvent, ReporteState> {
  final ReporteRepository repository;

  ReporteBloc(this.repository) : super(const ReporteState()) {

    // READ: cargar reportes
    on<CargarReportes>((event, emit) async {
      emit(state.copyWith(
        cargando: true,
        limpiarError: true,
      ));

      try {
        final reportes = await repository.obtenerReportes();

        emit(state.copyWith(
          reportes: reportes,
          cargando: false,
        ));
      } catch (e) {
        emit(state.copyWith(
          cargando: false,
          error: e.toString(),
        ));
      }
    });

    // CREATE: agregar reporte
    on<AgregarReporte>((event, emit) async {
      try {
        await repository.agregarReporte(event.reporte);
        final reportes = await repository.obtenerReportes();

        emit(state.copyWith(reportes: reportes));
      } catch (e) {
        emit(state.copyWith(error: e.toString()));
      }
    });

    // UPDATE: editar reporte
    on<EditarReporte>((event, emit) async {
      try {
        await repository.actualizarReporte(event.reporte);
        final reportes = await repository.obtenerReportes();

        emit(state.copyWith(reportes: reportes));
      } catch (e) {
        emit(state.copyWith(error: e.toString()));
      }
    });

    // DELETE: eliminar reporte
    on<EliminarReporte>((event, emit) async {
      try {
        await repository.eliminarReporte(event.id);
        final reportes = await repository.obtenerReportes();

        emit(state.copyWith(reportes: reportes));
      } catch (e) {
        emit(state.copyWith(error: e.toString()));
      }
    });

    // SEARCH: buscar por tipo de daño
    on<BuscarReportes>((event, emit) async {
      try {
        final reportes = event.tipo.isEmpty
            ? await repository.obtenerReportes()
            : await repository.buscarPorTipo(event.tipo);

        emit(state.copyWith(reportes: reportes));
      } catch (e) {
        emit(state.copyWith(error: e.toString()));
      }
    });
  }
}

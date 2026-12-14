import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/repositories/reporte_repository.dart';
import '../domain/usecases/agregar_reporte.dart' as usecases;
import '../domain/usecases/obtener_reportes.dart' as usecases;
import '../domain/usecases/actualizar_reporte.dart' as usecases;
import '../domain/usecases/eliminar_reporte.dart' as usecases;
import '../domain/usecases/buscar_reportes.dart' as usecases;
import 'events/reporte_event.dart';
import 'states/reporte_state.dart';

class ReporteBloc extends Bloc<ReporteEvent, ReporteState> {
  final usecases.AgregarReporte _agregar;
  final usecases.ObtenerReportes _obtener;
  final usecases.ActualizarReporte _actualizar;
  final usecases.EliminarReporte _eliminar;
  final usecases.BuscarReportes _buscar;

  ReporteBloc(ReporteRepository repository)
      : _agregar = usecases.AgregarReporte(repository),
        _obtener = usecases.ObtenerReportes(repository),
        _actualizar = usecases.ActualizarReporte(repository),
        _eliminar = usecases.EliminarReporte(repository),
        _buscar = usecases.BuscarReportes(repository),
        super(ReporteState()) {

    on<CargarReportes>((event, emit) async {
      emit(state.copyWith(
        cargando: true,
        limpiarError: true,
        limpiarOperacion: true,
      ));

      try {
        final reportes = await _obtener(
          productorId: event.productorId,
        );

        emit(state.copyWith(
          reportes: reportes,
          cargando: false,
        ));
      } catch (e) {
        emit(state.copyWith(
          cargando: false,
          error: 'No se pudieron cargar los reportes: $e',
        ));
      }
    });

    on<AgregarReporte>((event, emit) async {
      emit(state.copyWith(
        cargando: true,
        limpiarError: true,
        limpiarOperacion: true,
      ));

      try {
        await _agregar(event.reporte);

        final reportes = await _obtener(
          productorId: event.reporte.productorId,
        );

        emit(state.copyWith(
          reportes: reportes,
          cargando: false,
          operacionCompletada: 'crear',
          operacionCompletadaId: event.reporte.id,
        ));
      } catch (e) {
        emit(state.copyWith(
          cargando: false,
          error: 'No se pudo guardar el reporte: $e',
        ));
      }
    });

    on<EditarReporte>((event, emit) async {
      emit(state.copyWith(
        cargando: true,
        limpiarError: true,
        limpiarOperacion: true,
      ));

      try {
        await _actualizar(event.reporte);

        final reportes = await _obtener(
          productorId: event.reporte.productorId,
        );

        emit(state.copyWith(
          reportes: reportes,
          cargando: false,
          operacionCompletada: 'editar',
          operacionCompletadaId: event.reporte.id,
        ));
      } catch (e) {
        emit(state.copyWith(
          cargando: false,
          error: 'No se pudo actualizar el reporte: $e',
        ));
      }
    });

    on<EliminarReporte>((event, emit) async {
      emit(state.copyWith(
        cargando: true,
        limpiarError: true,
        limpiarOperacion: true,
      ));

      try {
        await _eliminar(event.id);

        final reportes = await _obtener(
          productorId: event.productorId,
        );

        emit(state.copyWith(
          reportes: reportes,
          cargando: false,
          operacionCompletada: 'eliminar',
          operacionCompletadaId: event.id,
        ));
      } catch (e) {
        emit(state.copyWith(
          cargando: false,
          error: 'No se pudo eliminar el reporte: $e',
        ));
      }
    });

    on<BuscarReportes>((event, emit) async {
      emit(state.copyWith(
        cargando: true,
        limpiarError: true,
        limpiarOperacion: true,
      ));

      try {
        final reportes = await _buscar(
          tipo: event.tipo,
          comunidad: event.comunidad,
          productorId: event.productorId,
        );

        emit(state.copyWith(
          reportes: reportes,
          cargando: false,
        ));
      } catch (e) {
        emit(state.copyWith(
          cargando: false,
          error: 'No se pudo realizar la búsqueda: $e',
        ));
      }
    });
  }
}



import 'package:equatable/equatable.dart';
import '../../models/reporte_dano.dart';

class ReporteState extends Equatable {
  final List<ReporteDano> reportes;
  final bool cargando;
  final String? error;
  final String? operacionCompletadaId;
  final String? operacionCompletada;

  ReporteState({
    List<ReporteDano> reportes = const [],
    this.cargando = false,
    this.error,
    this.operacionCompletadaId,
    this.operacionCompletada,
  }) : reportes = List.unmodifiable(reportes);

  ReporteState copyWith({
    List<ReporteDano>? reportes,
    bool? cargando,
    String? error,
    bool limpiarError = false,
    String? operacionCompletadaId,
    String? operacionCompletada,
    bool limpiarOperacion = false,
  }) {
    return ReporteState(
      reportes: reportes ?? this.reportes,
      cargando: cargando ?? this.cargando,
      error: limpiarError ? null : error ?? this.error,
      operacionCompletadaId: limpiarOperacion
          ? null
          : operacionCompletadaId ?? this.operacionCompletadaId,
      operacionCompletada: limpiarOperacion
          ? null
          : operacionCompletada ?? this.operacionCompletada,
    );
  }

  @override
  List<Object?> get props => [
        reportes,
        cargando,
        error,
        operacionCompletadaId,
        operacionCompletada,
      ];
}

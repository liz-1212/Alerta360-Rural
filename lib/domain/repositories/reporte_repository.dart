import '../entities/reporte_dano.dart';

abstract class ReporteRepository {
  Future<void> agregarReporte(ReporteDano reporte);

  Future<List<ReporteDano>> obtenerReportes({
    String? productorId,
  });

  Future<void> actualizarReporte(ReporteDano reporte);

  Future<void> eliminarReporte(String id);

  Future<List<ReporteDano>> buscarReportes({
    String tipo = '',
    String comunidad = '',
    String? productorId,
  });
}

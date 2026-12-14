import '../entities/reporte_dano.dart';
import '../repositories/reporte_repository.dart';

class ObtenerReportes {
  final ReporteRepository repository;

  ObtenerReportes(this.repository);

  Future<List<ReporteDano>> call({
    String? productorId,
  }) {
    return repository.obtenerReportes(
      productorId: productorId,
    );
  }
}

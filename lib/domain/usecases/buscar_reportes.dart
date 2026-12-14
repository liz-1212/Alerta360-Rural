import '../entities/reporte_dano.dart';
import '../repositories/reporte_repository.dart';

class BuscarReportes {
  final ReporteRepository repository;

  BuscarReportes(this.repository);

  Future<List<ReporteDano>> call({
    String tipo = '',
    String comunidad = '',
    String? productorId,
  }) {
    return repository.buscarReportes(
      tipo: tipo,
      comunidad: comunidad,
      productorId: productorId,
    );
  }
}

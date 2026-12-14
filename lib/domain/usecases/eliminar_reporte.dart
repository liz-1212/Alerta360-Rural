import '../repositories/reporte_repository.dart';

class EliminarReporte {
  final ReporteRepository repository;

  EliminarReporte(this.repository);

  Future<void> call(String id) {
    return repository.eliminarReporte(id);
  }
}

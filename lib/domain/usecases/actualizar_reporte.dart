import '../entities/reporte_dano.dart';
import '../repositories/reporte_repository.dart';

class ActualizarReporte {
  final ReporteRepository repository;

  ActualizarReporte(this.repository);

  Future<void> call(ReporteDano reporte) {
    return repository.actualizarReporte(reporte);
  }
}

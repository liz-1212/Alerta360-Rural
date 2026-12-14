import '../entities/reporte_dano.dart';
import '../repositories/reporte_repository.dart';

class AgregarReporte {
  final ReporteRepository repository;

  AgregarReporte(this.repository);

  Future<void> call(ReporteDano reporte) {
    return repository.agregarReporte(reporte);
  }
}

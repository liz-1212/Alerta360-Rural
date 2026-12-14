import '../entities/pronostico_clima.dart';
import '../repositories/clima_repository.dart';

class ObtenerPronostico {
  final ClimaRepository repository;

  const ObtenerPronostico(this.repository);

  Future<PronosticoClima> call() {
    return repository.obtenerPronostico();
  }
}

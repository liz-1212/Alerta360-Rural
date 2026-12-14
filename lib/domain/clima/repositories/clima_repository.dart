import '../entities/pronostico_clima.dart';

abstract class ClimaRepository {
  Future<PronosticoClima> obtenerPronostico();
}

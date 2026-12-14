import 'package:http/http.dart' as http;
import '../../../domain/clima/entities/pronostico_clima.dart';
import '../../../domain/clima/repositories/clima_repository.dart';
import '../datasources/clima_remote_datasource.dart';
import '../models/pronostico_clima_model.dart';

class ClimaRepositoryImpl implements ClimaRepository {
  final ClimaRemoteDataSource dataSource;

  ClimaRepositoryImpl({http.Client? client})
      : dataSource = ClimaRemoteDataSource(client ?? http.Client());

  @override
  Future<PronosticoClima> obtenerPronostico() async {
    final json = await dataSource.obtenerDatos();
    return PronosticoClimaModel.fromJson(json);
  }
}

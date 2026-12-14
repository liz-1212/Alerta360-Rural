import 'dart:convert';
import 'package:http/http.dart' as http;

class ClimaRemoteDataSource {
  final http.Client client;

  ClimaRemoteDataSource(this.client);

  Future<Map<String, dynamic>> obtenerDatos() async {
    final uri = Uri.https(
      'api.open-meteo.com',
      '/v1/forecast',
      {
        'latitude': '-21.5355',
        'longitude': '-64.7296',
        'current': 'temperature_2m,relative_humidity_2m,apparent_temperature,precipitation,weather_code,wind_speed_10m',
        'hourly': 'temperature_2m,precipitation_probability,precipitation,weather_code',
        'daily': 'weather_code,temperature_2m_max,temperature_2m_min,precipitation_probability_max,precipitation_sum,wind_speed_10m_max',
        'forecast_days': '5',
        'timezone': 'America/La_Paz',
      },
    );

    final response = await client.get(uri).timeout(
      const Duration(seconds: 20),
    );

    if (response.statusCode != 200) {
      throw Exception('No se pudo consultar el servicio meteorológico.');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}

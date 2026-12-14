import '../../../domain/clima/entities/clima_actual.dart';
import '../../../domain/clima/entities/clima_dia.dart';
import '../../../domain/clima/entities/clima_hora.dart';
import '../../../domain/clima/entities/pronostico_clima.dart';

class PronosticoClimaModel {
  static PronosticoClima fromJson(Map<String, dynamic> json) {
    final current = json['current'] as Map<String, dynamic>;
    final daily = json['daily'] as Map<String, dynamic>;
    final hourly = json['hourly'] as Map<String, dynamic>;

    final fechas = List<String>.from(daily['time'] as List);
    final maximas = List<num>.from(daily['temperature_2m_max'] as List);
    final minimas = List<num>.from(daily['temperature_2m_min'] as List);
    final probabilidades =
        List<num>.from(daily['precipitation_probability_max'] as List);
    final precipitaciones =
        List<num>.from(daily['precipitation_sum'] as List);
    final vientos = List<num>.from(daily['wind_speed_10m_max'] as List);
    final codigos = List<num>.from(daily['weather_code'] as List);

    final dias = List.generate(fechas.length, (i) {
      return ClimaDia(
        fecha: fechas[i],
        maxima: maximas[i].toDouble(),
        minima: minimas[i].toDouble(),
        probabilidadLluvia: probabilidades[i].toInt(),
        precipitacion: precipitaciones[i].toDouble(),
        viento: vientos[i].toDouble(),
        codigo: codigos[i].toInt(),
      );
    });

    final horasFecha = List<String>.from(hourly['time'] as List);
    final horasTemperatura =
        List<num>.from(hourly['temperature_2m'] as List);
    final horasProbabilidad =
        List<num>.from(hourly['precipitation_probability'] as List);
    final horasPrecipitacion =
        List<num>.from(hourly['precipitation'] as List);
    final horasCodigo = List<num>.from(hourly['weather_code'] as List);

    final horas = List.generate(horasFecha.length, (i) {
      return ClimaHora(
        fechaHora: horasFecha[i],
        temperatura: horasTemperatura[i].toDouble(),
        probabilidadLluvia: horasProbabilidad[i].toInt(),
        precipitacion: horasPrecipitacion[i].toDouble(),
        codigo: horasCodigo[i].toInt(),
      );
    });

    return PronosticoClima(
      actual: ClimaActual(
        temperatura: (current['temperature_2m'] as num).toDouble(),
        sensacionTermica:
            (current['apparent_temperature'] as num).toDouble(),
        humedad: (current['relative_humidity_2m'] as num).toInt(),
        precipitacion: (current['precipitation'] as num).toDouble(),
        viento: (current['wind_speed_10m'] as num).toDouble(),
        codigo: (current['weather_code'] as num).toInt(),
      ),
      dias: dias,
      horas: horas,
      actualizado: current['time'] as String,
    );
  }
}

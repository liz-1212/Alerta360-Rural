import 'clima_actual.dart';
import 'clima_dia.dart';
import 'clima_hora.dart';

class PronosticoClima {
  final ClimaActual actual;
  final List<ClimaDia> dias;
  final List<ClimaHora> horas;
  final String actualizado;

  PronosticoClima({
    required this.actual,
    required List<ClimaDia> dias,
    required List<ClimaHora> horas,
    required this.actualizado,
  })  : dias = List.unmodifiable(dias),
        horas = List.unmodifiable(horas);
}

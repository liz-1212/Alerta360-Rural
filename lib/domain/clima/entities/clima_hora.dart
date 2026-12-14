class ClimaHora {
  final String fechaHora;
  final double temperatura;
  final int probabilidadLluvia;
  final double precipitacion;
  final int codigo;

  const ClimaHora({
    required this.fechaHora,
    required this.temperatura,
    required this.probabilidadLluvia,
    required this.precipitacion,
    required this.codigo,
  });
}

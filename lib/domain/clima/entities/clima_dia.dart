class ClimaDia {
  final String fecha;
  final double maxima;
  final double minima;
  final int probabilidadLluvia;
  final double precipitacion;
  final double viento;
  final int codigo;

  const ClimaDia({
    required this.fecha,
    required this.maxima,
    required this.minima,
    required this.probabilidadLluvia,
    required this.precipitacion,
    required this.viento,
    required this.codigo,
  });
}

class ReporteDano {
  final String id;
  final String productorId;
  final String comunidad;
  final String cultivo;
  final DateTime fechaEvento;
  final String tipoDano;
  final String descripcion;
  final double superficieAfectada;
  final double perdidaEstimada;
  final double? latitud;
  final double? longitud;
  final String? referenciaUbicacion;
  final String estado;
  final String estadoSync;
  final DateTime fechaCreacion;

  const ReporteDano({
    required this.id,
    required this.productorId,
    required this.comunidad,
    required this.cultivo,
    required this.fechaEvento,
    required this.tipoDano,
    required this.descripcion,
    required this.superficieAfectada,
    required this.perdidaEstimada,
    this.latitud,
    this.longitud,
    this.referenciaUbicacion,
    this.estado = 'REGISTRADO',
    this.estadoSync = 'PENDIENTE',
    required this.fechaCreacion,
  });
}

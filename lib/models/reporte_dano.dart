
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

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'productor_id': productorId,
      'comunidad': comunidad,
      'cultivo': cultivo,
      'fecha_evento': fechaEvento.toIso8601String(),
      'tipo_dano': tipoDano,
      'descripcion': descripcion,
      'superficie_afectada': superficieAfectada,
      'perdida_estimada': perdidaEstimada,
      'latitud': latitud,
      'longitud': longitud,
      'referencia_ubicacion': referenciaUbicacion,
      'estado': estado,
      'estado_sync': estadoSync,
      'fecha_creacion': fechaCreacion.toIso8601String(),
    };
  }

  factory ReporteDano.fromMap(Map<String, dynamic> map) {
    return ReporteDano(
      id: map['id'],
      productorId: map['productor_id'],
      comunidad: map['comunidad'],
      cultivo: map['cultivo'],
      fechaEvento: DateTime.parse(map['fecha_evento']),
      tipoDano: map['tipo_dano'],
      descripcion: map['descripcion'],
      superficieAfectada:
          (map['superficie_afectada'] as num).toDouble(),
      perdidaEstimada:
          (map['perdida_estimada'] as num).toDouble(),
      latitud: map['latitud'] == null
          ? null
          : (map['latitud'] as num).toDouble(),
      longitud: map['longitud'] == null
          ? null
          : (map['longitud'] as num).toDouble(),
      referenciaUbicacion: map['referencia_ubicacion'],
      estado: map['estado'],
      estadoSync: map['estado_sync'],
      fechaCreacion: DateTime.parse(map['fecha_creacion']),
    );
  }
}

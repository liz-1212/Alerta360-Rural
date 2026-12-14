import '../../domain/entities/reporte_dano.dart';

class ReporteDanoModel {
  static Map<String, dynamic> toMap(ReporteDano reporte) {
    return {
      'id': reporte.id,
      'productor_id': reporte.productorId,
      'comunidad': reporte.comunidad,
      'cultivo': reporte.cultivo,
      'fecha_evento': reporte.fechaEvento.toIso8601String(),
      'tipo_dano': reporte.tipoDano,
      'descripcion': reporte.descripcion,
      'superficie_afectada': reporte.superficieAfectada,
      'perdida_estimada': reporte.perdidaEstimada,
      'latitud': reporte.latitud,
      'longitud': reporte.longitud,
      'referencia_ubicacion': reporte.referenciaUbicacion,
      'estado': reporte.estado,
      'estado_sync': reporte.estadoSync,
      'fecha_creacion': reporte.fechaCreacion.toIso8601String(),
    };
  }

  static String _texto(Map<String, dynamic> map, String campo) {
    final valor = map[campo];

    if (valor is! String) {
      throw FormatException(
        'El campo "$campo" del reporte no contiene un texto válido.',
      );
    }

    return valor;
  }

  static double _numero(Map<String, dynamic> map, String campo) {
    final valor = map[campo];

    if (valor is! num || !valor.isFinite) {
      throw FormatException(
        'El campo "$campo" del reporte no contiene un número válido.',
      );
    }

    return valor.toDouble();
  }

  static DateTime _fecha(Map<String, dynamic> map, String campo) {
    final valor = map[campo];

    if (valor is! String) {
      throw FormatException(
        'La fecha "$campo" del reporte no es válida.',
      );
    }

    final fecha = DateTime.tryParse(valor);

    if (fecha == null) {
      throw FormatException(
        'No se pudo interpretar la fecha "$campo" del reporte.',
      );
    }

    return fecha;
  }

  static double? _numeroOpcional(
    Map<String, dynamic> map,
    String campo,
  ) {
    final valor = map[campo];

    if (valor == null) return null;

    if (valor is! num || !valor.isFinite) {
      throw FormatException(
        'El campo opcional "$campo" no contiene un número válido.',
      );
    }

    return valor.toDouble();
  }

  static ReporteDano fromMap(Map<String, dynamic> map) {
    return ReporteDano(
      id: _texto(map, 'id'),
      productorId: _texto(map, 'productor_id'),
      comunidad: _texto(map, 'comunidad'),
      cultivo: _texto(map, 'cultivo'),
      fechaEvento: _fecha(map, 'fecha_evento'),
      tipoDano: _texto(map, 'tipo_dano'),
      descripcion: _texto(map, 'descripcion'),
      superficieAfectada: _numero(map, 'superficie_afectada'),
      perdidaEstimada: _numero(map, 'perdida_estimada'),
      latitud: _numeroOpcional(map, 'latitud'),
      longitud: _numeroOpcional(map, 'longitud'),
      referenciaUbicacion: map['referencia_ubicacion'] as String?,
      estado: _texto(map, 'estado'),
      estadoSync: _texto(map, 'estado_sync'),
      fechaCreacion: _fecha(map, 'fecha_creacion'),
    );
  }
}

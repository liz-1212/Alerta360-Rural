
class Usuario {
  final String id;
  final String nombre;
  final String celular;
  final String contrasenaHash;
  final DateTime fechaCreacion;

  const Usuario({
    required this.id,
    required this.nombre,
    required this.celular,
    required this.contrasenaHash,
    required this.fechaCreacion,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'celular': celular,
      'contrasena_hash': contrasenaHash,
      'fecha_creacion': fechaCreacion.toIso8601String(),
    };
  }

  factory Usuario.fromMap(Map<String, dynamic> map) {
    return Usuario(
      id: map['id'],
      nombre: map['nombre'],
      celular: map['celular'],
      contrasenaHash: map['contrasena_hash'],
      fechaCreacion: DateTime.parse(map['fecha_creacion']),
    );
  }
}

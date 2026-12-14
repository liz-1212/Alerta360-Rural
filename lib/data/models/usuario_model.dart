import '../../domain/entities/usuario.dart';

class UsuarioModel {
  static Map<String, dynamic> toMap(Usuario usuario) {
    return {
      'id': usuario.id,
      'nombre': usuario.nombre,
      'celular': usuario.celular,
      'contrasena_hash': usuario.contrasenaHash,
      'fecha_creacion': usuario.fechaCreacion.toIso8601String(),
    };
  }

  static Usuario fromMap(Map<String, dynamic> map) {
    return Usuario(
      id: map['id'] as String,
      nombre: map['nombre'] as String,
      celular: map['celular'] as String,
      contrasenaHash: map['contrasena_hash'] as String,
      fechaCreacion: DateTime.parse(map['fecha_creacion'] as String),
    );
  }
}

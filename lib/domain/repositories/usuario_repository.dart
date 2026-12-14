import '../entities/usuario.dart';

abstract class UsuarioRepository {
  Future<void> registrarUsuario({
    required String nombre,
    required String celular,
    required String contrasena,
  });

  Future<Usuario?> iniciarSesion({
    required String celular,
    required String contrasena,
  });
}

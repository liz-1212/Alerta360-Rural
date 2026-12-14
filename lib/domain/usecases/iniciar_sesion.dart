import '../entities/usuario.dart';
import '../repositories/usuario_repository.dart';

class IniciarSesion {
  final UsuarioRepository repository;

  IniciarSesion(this.repository);

  Future<Usuario?> call({
    required String celular,
    required String contrasena,
  }) {
    return repository.iniciarSesion(
      celular: celular,
      contrasena: contrasena,
    );
  }
}

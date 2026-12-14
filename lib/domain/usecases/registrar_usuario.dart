import '../repositories/usuario_repository.dart';

class RegistrarUsuario {
  final UsuarioRepository repository;

  RegistrarUsuario(this.repository);

  Future<void> call({
    required String nombre,
    required String celular,
    required String contrasena,
  }) {
    return repository.registrarUsuario(
      nombre: nombre,
      celular: celular,
      contrasena: contrasena,
    );
  }
}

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
}

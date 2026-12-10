
class Terreno {
  final String id;
  final String productor;
  final String nombre;
  final String comunidad;
  final String cultivo;
  final double superficieHectareas;

  const Terreno({
    required this.id,
    required this.productor,
    required this.nombre,
    required this.comunidad,
    required this.cultivo,
    required this.superficieHectareas,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'productor': productor,
      'nombre': nombre,
      'comunidad': comunidad,
      'cultivo': cultivo,
      'superficie_hectareas': superficieHectareas,
    };
  }

  factory Terreno.fromMap(Map<String, dynamic> map) {
    return Terreno(
      id: map['id'],
      productor: map['productor'],
      nombre: map['nombre'],
      comunidad: map['comunidad'],
      cultivo: map['cultivo'],
      superficieHectareas:
          (map['superficie_hectareas'] as num).toDouble(),
    );
  }
}

class Pregunta {
  final String id;
  final String tema;
  final String enunciado;
  final List<String> opciones;
  final int respuestaCorrecta;
  final String explicacion;

  const Pregunta({
    required this.id,
    required this.tema,
    required this.enunciado,
    required this.opciones,
    required this.respuestaCorrecta,
    required this.explicacion,
  });
}

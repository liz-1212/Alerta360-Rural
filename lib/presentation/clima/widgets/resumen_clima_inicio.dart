import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/clima/repositories/clima_repository_impl.dart';
import '../../../domain/clima/entities/pronostico_clima.dart';
import '../../../domain/clima/usecases/obtener_pronostico.dart';
import '../bloc/clima_bloc.dart';
import '../bloc/clima_event.dart';
import '../bloc/clima_state.dart';

class ResumenClimaInicio extends StatelessWidget {
  const ResumenClimaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ClimaBloc(
        ObtenerPronostico(ClimaRepositoryImpl()),
      )..add(const CargarClima()),
      child: const _ContenidoResumen(),
    );
  }
}

class _ContenidoResumen extends StatelessWidget {
  const _ContenidoResumen();

  String descripcion(int codigo) {
    if (codigo == 0) return 'Despejado';
    if (codigo <= 3) return 'Parcialmente nublado';
    if (codigo == 45 || codigo == 48) return 'Neblina';
    if (codigo >= 51 && codigo <= 67) return 'Lluvia';
    if (codigo >= 71 && codigo <= 77) return 'Nieve';
    if (codigo >= 80 && codigo <= 82) return 'Chubascos';
    if (codigo >= 95) return 'Tormenta';
    return 'Condiciones variables';
  }

  String recomendacion(PronosticoClima p) {
    final horas = p.horas.take(24).toList();

    final posibleGranizo = horas.any(
      (h) => h.codigo == 96 || h.codigo == 99,
    );

    final posibleRiadas = p.dias.any(
      (d) => d.precipitacion >= 20,
    );

    if (posibleGranizo || posibleRiadas) {
      return 'Si ocurre una granizada o riada y causa daños, registra tu reporte con fotografías y ubicación.';
    }

    if (p.dias.any((d) => d.minima <= 3)) {
      return 'Protege tus cultivos sensibles: se esperan temperaturas muy bajas.';
    }

    if (horas.any((h) => h.probabilidadLluvia >= 60)) {
      return 'Se acercan lluvias: prepara tus terrenos y revisa los drenajes.';
    }

    final diasSecos = p.dias.length >= 3 &&
        p.dias.take(3).every(
          (d) => d.precipitacion < 1 && d.probabilidadLluvia < 30,
        );

    if (diasSecos) {
      return 'Vienen días secos: revisa la humedad del suelo y planifica el riego.';
    }

    return 'Mantente atento al clima y revisa el estado de tus cultivos.';
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ClimaBloc, ClimaState>(
      builder: (context, state) {
        if (state.status == ClimaStatus.inicial ||
            state.status == ClimaStatus.cargando) {
          return const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Center(child: CircularProgressIndicator()),
            ),
          );
        }

        if (state.pronostico == null) {
          return const Card(
            child: ListTile(
              leading: Text('🌱', style: TextStyle(fontSize: 30)),
              title: Text('Clima de Tarija'),
              subtitle: Text('No se pudo actualizar el pronóstico.'),
            ),
          );
        }

        final p = state.pronostico!;
        final actual = p.actual;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: Colors.green.shade700,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.location_on, color: Colors.white),
                        SizedBox(width: 5),
                        Text(
                          'Tarija, Bolivia',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${actual.temperatura.toStringAsFixed(1)} °C',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              descripcion(actual.codigo),
                              style: const TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        const Text('🌤️', style: TextStyle(fontSize: 48)),
                      ],
                    ),
                    const Divider(color: Colors.white54, height: 24),
                    Wrap(
                      spacing: 14,
                      runSpacing: 10,
                      children: [
                        _Dato(texto: 'Sensación ${actual.sensacionTermica.toStringAsFixed(0)}°'),
                        _Dato(texto: 'Humedad ${actual.humedad}%'),
                        _Dato(texto: 'Viento ${actual.viento.toStringAsFixed(0)} km/h'),
                        _Dato(texto: 'Lluvia ${actual.precipitacion.toStringAsFixed(1)} mm'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Card(
              color: Colors.lightGreen.shade50,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const _MascotaAnimada(),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '¡Hola, productor!',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            recomendacion(p),
                            style: const TextStyle(fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Dato extends StatelessWidget {
  final String texto;

  const _Dato({required this.texto});

  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      style: const TextStyle(color: Colors.white, fontSize: 12),
    );
  }
}

class _MascotaAnimada extends StatefulWidget {
  const _MascotaAnimada();

  @override
  State<_MascotaAnimada> createState() => _MascotaAnimadaState();
}

class _MascotaAnimadaState extends State<_MascotaAnimada>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animacion;

  @override
  void initState() {
    super.initState();
    _animacion = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _animacion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animacion,
      builder: (context, child) {
        final movimiento = math.sin(_animacion.value * math.pi);
        return Transform.translate(
          offset: Offset(0, -4 * movimiento),
          child: SizedBox(
            width: 90,
            height: 100,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  top: 0,
                  child: Row(
                    children: [
                      Transform.rotate(
                        angle: -0.5,
                        child: const Icon(
                          Icons.eco,
                          color: Colors.green,
                          size: 27,
                        ),
                      ),
                      Transform.rotate(
                        angle: 0.5,
                        child: const Icon(
                          Icons.eco,
                          color: Colors.lightGreen,
                          size: 27,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 23,
                  child: Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      color: Colors.lightGreen.shade400,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.green.shade800,
                        width: 2,
                      ),
                    ),
                    child: Stack(
                      children: [
                        const Positioned(
                          top: 23,
                          left: 17,
                          child: _Ojo(),
                        ),
                        const Positioned(
                          top: 23,
                          right: 17,
                          child: _Ojo(),
                        ),
                        Positioned(
                          top: 39,
                          left: 25,
                          child: Container(
                            width: 18,
                            height: 9,
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: Colors.green,
                                  width: 2,
                                ),
                              ),
                              borderRadius: BorderRadius.vertical(
                                bottom: Radius.circular(20),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 12,
                          left: 8,
                          child: Container(
                            width: 9,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: Colors.pinkAccent,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 12,
                          right: 8,
                          child: Container(
                            width: 9,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: Colors.pinkAccent,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  child: Transform.rotate(
                    angle: -0.2 + movimiento * 0.5,
                    child: const Icon(
                      Icons.waving_hand,
                      color: Colors.green,
                      size: 25,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Ojo extends StatelessWidget {
  const _Ojo();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 10,
      decoration: const BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
    );
  }
}

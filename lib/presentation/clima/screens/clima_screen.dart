import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/clima/repositories/clima_repository_impl.dart';
import '../../../domain/clima/entities/clima_dia.dart';
import '../../../domain/clima/usecases/obtener_pronostico.dart';
import '../bloc/clima_bloc.dart';
import '../bloc/clima_event.dart';
import '../bloc/clima_state.dart';
import '../widgets/pronostico_por_hora.dart';

class ClimaScreen extends StatelessWidget {
  const ClimaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ClimaBloc(
        ObtenerPronostico(ClimaRepositoryImpl()),
      )..add(const CargarClima()),
      child: const _ClimaContenido(),
    );
  }
}

class _ClimaContenido extends StatelessWidget {
  const _ClimaContenido();

  String descripcionClima(int codigo) {
    if (codigo == 0) return 'Despejado';
    if (codigo <= 3) return 'Parcialmente nublado';
    if (codigo == 45 || codigo == 48) return 'Neblina';
    if (codigo >= 51 && codigo <= 67) return 'Llovizna o lluvia';
    if (codigo >= 71 && codigo <= 77) return 'Nieve o granizo';
    if (codigo >= 80 && codigo <= 82) return 'Chubascos';
    if (codigo >= 85 && codigo <= 86) return 'Nevadas';
    if (codigo >= 95) return 'Tormenta eléctrica';
    return 'Condiciones variables';
  }

  IconData iconoClima(int codigo) {
    if (codigo == 0) return Icons.wb_sunny;
    if (codigo <= 3) return Icons.cloud;
    if (codigo == 45 || codigo == 48) return Icons.foggy;
    if (codigo >= 95) return Icons.thunderstorm;
    if (codigo >= 51 && codigo <= 82) return Icons.cloudy_snowing;
    return Icons.cloud;
  }

  String nombreDia(String fecha) {
    final date = DateTime.parse(fecha);
    const dias = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];
    return dias[date.weekday - 1];
  }

  List<String> crearAvisos(List<ClimaDia> dias) {
    final avisos = <String>[];
    if (dias.isEmpty) return avisos;

    final lluvia = dias.reduce(
      (a, b) => a.probabilidadLluvia >= b.probabilidadLluvia ? a : b,
    );
    final viento = dias.reduce(
      (a, b) => a.viento >= b.viento ? a : b,
    );
    final frio = dias.reduce(
      (a, b) => a.minima <= b.minima ? a : b,
    );

    if (lluvia.probabilidadLluvia >= 70) {
      avisos.add('Probabilidad elevada de lluvia (${lluvia.probabilidadLluvia}%). Revisa drenajes y evita dejar insumos expuestos.');
    }
    if (viento.viento >= 40) {
      avisos.add('Se pronostican vientos de hasta ${viento.viento.toStringAsFixed(0)} km/h. Asegura herramientas y estructuras.');
    }
    if (frio.minima <= 3) {
      avisos.add('Se pronostica una mínima de ${frio.minima.toStringAsFixed(0)} °C. Revisa cultivos sensibles a las bajas temperaturas.');
    }
    if (avisos.isEmpty) {
      avisos.add('No se identificaron condiciones que superen los umbrales preventivos configurados. Mantente atento a los cambios del pronóstico.');
    }
    return avisos;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clima y alertas'),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Actualizar',
            onPressed: () => context.read<ClimaBloc>().add(const CargarClima()),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: BlocBuilder<ClimaBloc, ClimaState>(
        builder: (context, state) {
          if (state.status == ClimaStatus.inicial ||
              state.status == ClimaStatus.cargando) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == ClimaStatus.error || state.pronostico == null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.cloud_off, size: 64),
                    const SizedBox(height: 16),
                    Text(state.mensajeError ?? 'No hay datos meteorológicos disponibles.',
                      textAlign: TextAlign.center),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: () => context.read<ClimaBloc>().add(const CargarClima()),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reintentar'),
                    ),
                  ],
                ),
              ),
            );
          }

          final pronostico = state.pronostico!;
          final actual = pronostico.actual;

          return RefreshIndicator(
            onRefresh: () async {
              context.read<ClimaBloc>().add(const CargarClima());
              await context.read<ClimaBloc>().stream.firstWhere(
                (s) => s.status == ClimaStatus.correcto || s.status == ClimaStatus.error,
              );
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  color: Colors.green.shade700,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.location_on, color: Colors.white),
                            SizedBox(width: 6),
                            Text('Tarija, Bolivia',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('${actual.temperatura.toStringAsFixed(1)} °C',
                                  style: const TextStyle(color: Colors.white, fontSize: 42, fontWeight: FontWeight.bold)),
                                Text(descripcionClima(actual.codigo),
                                  style: const TextStyle(color: Colors.white, fontSize: 16)),
                              ],
                            ),
                            Icon(iconoClima(actual.codigo), color: Colors.white, size: 65),
                          ],
                        ),
                        const Divider(color: Colors.white54, height: 28),
                        Wrap(
                          spacing: 18,
                          runSpacing: 12,
                          children: [
                            _DatoClima(icono: Icons.thermostat, texto: 'Sensación ${actual.sensacionTermica.toStringAsFixed(0)} °C'),
                            _DatoClima(icono: Icons.water_drop, texto: 'Humedad ${actual.humedad}%'),
                            _DatoClima(icono: Icons.air, texto: 'Viento ${actual.viento.toStringAsFixed(0)} km/h'),
                            _DatoClima(icono: Icons.grain, texto: 'Lluvia ${actual.precipitacion.toStringAsFixed(1)} mm'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text('Pronóstico de 5 días',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                ...pronostico.dias.map((dia) => Card(
                  child: ListTile(
                    leading: Icon(iconoClima(dia.codigo), color: Colors.green.shade700, size: 30),
                    title: Text('${nombreDia(dia.fecha)} · ${descripcionClima(dia.codigo)}'),
                    subtitle: Text('Lluvia: ${dia.probabilidadLluvia}% · Viento: ${dia.viento.toStringAsFixed(0)} km/h'),
                    trailing: Text('${dia.maxima.toStringAsFixed(0)}° / ${dia.minima.toStringAsFixed(0)}°',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                )),
                const SizedBox(height: 20),
                const Text('Pronóstico por hora · próximas 24 horas', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                PronosticoPorHora(horas: pronostico.horas),
                const SizedBox(height: 20),
                const Text('Avisos preventivos para el campo',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                ...crearAvisos(pronostico.dias).map((aviso) => Card(
                  color: Colors.orange.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.warning_amber, color: Colors.deepOrange),
                        const SizedBox(width: 10),
                        Expanded(child: Text(aviso)),
                      ],
                    ),
                  ),
                )),
                const SizedBox(height: 8),
                const Text(
                  'Avisos orientativos generados a partir del pronóstico meteorológico. No sustituyen las alertas oficiales de las autoridades.',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                Text('Última actualización: ${pronostico.actualizado}',
                  style: const TextStyle(fontSize: 11, color: Colors.grey)),
                const SizedBox(height: 16),
                const Text('Fuente meteorológica: Open-Meteo',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _DatoClima extends StatelessWidget {
  final IconData icono;
  final String texto;

  const _DatoClima({required this.icono, required this.texto});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icono, color: Colors.white, size: 18),
        const SizedBox(width: 5),
        Text(texto, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }
}


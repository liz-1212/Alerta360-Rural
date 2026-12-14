import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/recall_bloc.dart';
import '../bloc/recall_event.dart';
import '../bloc/recall_state.dart';
import '../data/preguntas_data.dart';

class RecallScreen extends StatelessWidget {
  const RecallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RecallBloc(),
      child: const _RecallContenido(),
    );
  }
}

class _RecallContenido extends StatelessWidget {
  const _RecallContenido();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aprende y prepárate'),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
      ),
      body: BlocBuilder<RecallBloc, RecallState>(
        builder: (context, state) {
          final bloc = context.read<RecallBloc>();

          if (state.fenomeno == null) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Elige qué fenómeno climático quieres aprender.',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('Practica con cuatro preguntas y aprende cómo proteger tus cultivos.'),
                  const SizedBox(height: 18),
                  ...List.generate(fenomenosRecall.length, (i) {
                    final nombre = fenomenosRecall[i];
                    final descripciones = [
                      'Prevención y seguridad',
                      'Protección de cultivos',
                      'Prevención de pérdidas',
                      'Cuidado del agua y cultivos',
                      'Protección de instalaciones',
                      'Prevención de daños',
                    ];
                    final iconos = [
                      Icons.water,
                      Icons.grain,
                      Icons.ac_unit,
                      Icons.water_drop,
                      Icons.air,
                      Icons.cloud,
                    ];
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.green.shade100,
                          child: Icon(iconos[i], color: Colors.green.shade800),
                        ),
                        title: Text(nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(descripciones[i]),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 17),
                        onTap: () => bloc.add(ElegirFenomeno(nombre)),
                      ),
                    );
                  }),
                ],
              ),
            );
          }

          if (state.finalizado) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.emoji_events, size: 75, color: Colors.amber),
                    const SizedBox(height: 16),
                    const Text('¡Repaso terminado!',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Text('Fenómeno: ${state.fenomeno}'),
                    Text('Recordadas: ${state.recordadas}'),
                    Text('Marcadas para repasar: ${state.olvidadas}'),
                    const SizedBox(height: 22),
                    FilledButton.icon(
                      onPressed: () => bloc.add(const VolverFenomenos()),
                      icon: const Icon(Icons.category),
                      label: const Text('Elegir otro fenómeno'),
                    ),
                  ],
                ),
              ),
            );
          }

          final pregunta = state.preguntas[state.indice];
          final esCorrecta = state.opcionSeleccionada == pregunta.respuestaCorrecta;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(state.fenomeno!.toUpperCase(),
                  style: TextStyle(color: Colors.green.shade800, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('Pregunta ${state.indice + 1} de ${state.preguntas.length}'),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: (state.indice + 1) / state.preguntas.length,
                  color: Colors.green,
                ),
                const SizedBox(height: 20),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(pregunta.enunciado,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 12),
                const Text('Selecciona tu respuesta:'),
                const SizedBox(height: 8),
                ...List.generate(pregunta.opciones.length, (i) {
                  final seleccionada = state.opcionSeleccionada == i;
                  final correcta = pregunta.respuestaCorrecta == i;
                  return Card(
                    color: state.respuestaVisible && correcta
                        ? Colors.green.shade100
                        : (seleccionada ? Colors.green.shade50 : null),
                    child: ListTile(
                      leading: Icon(
                        state.respuestaVisible && correcta
                            ? Icons.check_circle
                            : (seleccionada ? Icons.radio_button_checked : Icons.radio_button_off),
                        color: state.respuestaVisible && correcta ? Colors.green : null,
                      ),
                      title: Text(pregunta.opciones[i]),
                      onTap: state.respuestaVisible
                          ? null
                          : () => bloc.add(SeleccionarOpcion(i)),
                    ),
                  );
                }),
                const SizedBox(height: 12),
                if (!state.respuestaVisible)
                  FilledButton.icon(
                    onPressed: state.opcionSeleccionada == null
                        ? null
                        : () => bloc.add(const MostrarRespuesta()),
                    icon: const Icon(Icons.visibility),
                    label: const Text('Comprobar respuesta'),
                  ),
                if (state.respuestaVisible) ...[
                  Card(
                    color: esCorrecta ? Colors.green.shade50 : Colors.orange.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(esCorrecta ? '¡Respuesta correcta!' : 'Repasemos la respuesta',
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Text('Respuesta correcta: ${pregunta.opciones[pregunta.respuestaCorrecta]}'),
                          const SizedBox(height: 8),
                          Text(pregunta.explicacion),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text('¿Cómo recordaste esta información?',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: () => bloc.add(const Autoevaluar('Olvidado')),
                    child: const Text('Olvidado – Quiero repetirla'),
                  ),
                  OutlinedButton(
                    onPressed: () => bloc.add(const Autoevaluar('Bien')),
                    child: const Text('Bien – Lo recordé'),
                  ),
                  OutlinedButton(
                    onPressed: () => bloc.add(const Autoevaluar('Fácil')),
                    child: const Text('Fácil – Lo sé muy bien'),
                  ),
                ],
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () => bloc.add(const VolverFenomenos()),
                  child: const Text('Volver a los fenómenos'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}


import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/reporte_bloc.dart';
import '../bloc/events/reporte_event.dart';
import '../bloc/states/reporte_state.dart';
import '../data/repositories/reporte_repository.dart';


class MisReportesScreen extends StatelessWidget {
  final String productorId;

  const MisReportesScreen({
    super.key,
    required this.productorId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ReporteBloc(ReporteRepository())
        ..add(CargarReportes()),
      child: _ListaReportes(productorId: productorId),
    );
  }
}

class _ListaReportes extends StatelessWidget {
  final String productorId;

  const _ListaReportes({required this.productorId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mis reportes')),
      body: BlocBuilder<ReporteBloc, ReporteState>(
        builder: (context, state) {
          if (state.cargando) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.error != null) {
            return Center(child: Text(state.error!));
            
          }

          final reportes = state.reportes
              .where((r) => r.productorId == productorId)
              .toList();

          if (reportes.isEmpty) {
            return const Center(
              child: Text('Todavía no tienes reportes registrados.'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: reportes.length,
            itemBuilder: (context, index) {
              final reporte = reportes[index];

              return Card(
                child: ListTile(
                  title: Text('${reporte.tipoDano} - ${reporte.cultivo}'),
                  subtitle: Text(
                    'Comunidad: ${reporte.comunidad}\n'
                    'Superficie: ${reporte.superficieAfectada} ha\n'
                    'Pérdida: ${reporte.perdidaEstimada} Bs\n'
                    '${reporte.descripcion}',
                  ),
                  isThreeLine: true,
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (dialogContext) => AlertDialog(
                          title: const Text('Eliminar reporte'),
                          content: const Text(
                            '¿Deseas eliminar este reporte?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(dialogContext),
                              child: const Text('Cancelar'),
                            ),
                            FilledButton(
                              onPressed: () {
                                context.read<ReporteBloc>().add(
                                  EliminarReporte(reporte.id),
                                );
                                Navigator.pop(dialogContext);
                              },
                              child: const Text('Eliminar'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}


import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/reporte_bloc.dart';
import '../bloc/events/reporte_event.dart';
import '../bloc/states/reporte_state.dart';
import '../domain/repositories/reporte_repository.dart';
import '../models/reporte_dano.dart';
import 'reporte_form_screen.dart';

class MisReportesScreen extends StatelessWidget {
  final String productorId;

  const MisReportesScreen({
    super.key,
    required this.productorId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReporteBloc(context.read<ReporteRepository>())
        ..add(CargarReportes(productorId: productorId)),
      child: _ListaReportes(productorId: productorId),
    );
  }
}

class _ListaReportes extends StatefulWidget {
  final String productorId;

  const _ListaReportes({required this.productorId});

  @override
  State<_ListaReportes> createState() => _ListaReportesState();
}

class _ListaReportesState extends State<_ListaReportes> {
  final _tipoController = TextEditingController();
  final _comunidadController = TextEditingController();

  @override
  void dispose() {
    _tipoController.dispose();
    _comunidadController.dispose();
    super.dispose();
  }

  void _buscar() {
    context.read<ReporteBloc>().add(
      BuscarReportes(
        tipo: _tipoController.text,
        comunidad: _comunidadController.text,
        productorId: widget.productorId,
      ),
    );
  }

  Future<void> _editar(ReporteDano reporte) async {
    final actualizado = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => ReporteFormScreen(
          productorId: widget.productorId,
          reporte: reporte,
        ),
      ),
    );

    if (!mounted) return;

    if (actualizado == true) {
      context.read<ReporteBloc>().add(
        CargarReportes(productorId: widget.productorId),
      );
    }
  }

  Future<void> _confirmarEliminar(ReporteDano reporte) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Eliminar reporte'),
        content: const Text(
          'Â¿EstÃ¡s seguro de que deseas eliminar este reporte? '
          'Esta acciÃ³n no se puede deshacer.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmar == true && mounted) {
      context.read<ReporteBloc>().add(
        EliminarReporte(
          reporte.id,
          productorId: widget.productorId,
        ),
      );
    }
  }

  String _fecha(DateTime fecha) {
    final dia = fecha.day.toString().padLeft(2, '0');
    final mes = fecha.month.toString().padLeft(2, '0');
    return '$dia/$mes/${fecha.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis reportes'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: TextField(
              controller: _tipoController,
              decoration: InputDecoration(
                labelText: 'Buscar por tipo de daÃ±o',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  tooltip: 'Limpiar bÃºsqueda',
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _tipoController.clear();
                    _buscar();
                  },
                ),
                border: const OutlineInputBorder(),
              ),
              onChanged: (_) => _buscar(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
            child: TextField(
              controller: _comunidadController,
              decoration: const InputDecoration(
                labelText: 'Filtrar por comunidad',
                prefixIcon: Icon(Icons.location_on_outlined),
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => _buscar(),
            ),
          ),
          Expanded(
            child: BlocConsumer<ReporteBloc, ReporteState>(
              listener: (context, state) {
                if (state.error != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.error!)),
                  );
                }

                if (state.operacionCompletada == 'eliminar') {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Reporte eliminado correctamente.'),
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (state.cargando) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (state.error != null && state.reportes.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(state.error!),
                          const SizedBox(height: 12),
                          FilledButton(
                            onPressed: () {
                              context.read<ReporteBloc>().add(
                                CargarReportes(
                                  productorId: widget.productorId,
                                ),
                              );
                            },
                            child: const Text('Reintentar'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final reportes = state.reportes
                    .where((r) => r.productorId == widget.productorId)
                    .toList();

                if (reportes.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.assignment_outlined,
                            size: 64,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'No tienes reportes registrados.',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 16),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Cuando registres un daÃ±o agrÃ­cola, '
                            'aparecerÃ¡ aquÃ­.',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    context.read<ReporteBloc>().add(
                      CargarReportes(
                        productorId: widget.productorId,
                      ),
                    );
                    await Future<void>.delayed(
                      const Duration(milliseconds: 400),
                    );
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: reportes.length,
                    itemBuilder: (context, index) {
                      final reporte = reportes[index];

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.warning_amber_rounded,
                                    color: Colors.deepOrange,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      reporte.tipoDano,
                                      style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  PopupMenuButton<String>(
                                    onSelected: (opcion) {
                                      if (opcion == 'editar') {
                                        _editar(reporte);
                                      } else if (opcion == 'eliminar') {
                                        _confirmarEliminar(reporte);
                                      }
                                    },
                                    itemBuilder: (_) => const [
                                      PopupMenuItem(
                                        value: 'editar',
                                        child: Row(
                                          children: [
                                            Icon(Icons.edit_outlined),
                                            SizedBox(width: 8),
                                            Text('Editar'),
                                          ],
                                        ),
                                      ),
                                      PopupMenuItem(
                                        value: 'eliminar',
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.delete_outline,
                                              color: Colors.red,
                                            ),
                                            SizedBox(width: 8),
                                            Text('Eliminar'),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const Divider(),
                              Text('Cultivo: ${reporte.cultivo}'),
                              Text('Comunidad: ${reporte.comunidad}'),
                              Text('Fecha: ${_fecha(reporte.fechaEvento)}'),
                              Text(
                                'Superficie afectada: '
                                '${reporte.superficieAfectada} ha',
                              ),
                              Text(
                                'PÃ©rdida estimada: '
                                '${reporte.perdidaEstimada} Bs',
                              ),
                              const SizedBox(height: 8),
                              Text(reporte.descripcion),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.sync,
                                    size: 16,
                                    color: Colors.orange,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    'SincronizaciÃ³n: ${reporte.estadoSync}',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}




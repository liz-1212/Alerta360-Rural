
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../bloc/reporte_bloc.dart';
import '../bloc/events/reporte_event.dart';
import '../bloc/states/reporte_state.dart';
import '../data/repositories/reporte_repository.dart';
import '../models/reporte_dano.dart';

class ReporteFormScreen extends StatelessWidget {
  final String productorId;

  const ReporteFormScreen({
    super.key,
    required this.productorId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ReporteBloc(ReporteRepository()),
      child: _FormularioReporte(productorId: productorId),
    );
  }
}

class _FormularioReporte extends StatefulWidget {
  final String productorId;

  const _FormularioReporte({required this.productorId});

  @override
  State<_FormularioReporte> createState() => _FormularioReporteState();
}

class _FormularioReporteState extends State<_FormularioReporte> {
  final _formKey = GlobalKey<FormState>();
  final _comunidad = TextEditingController();
  final _cultivo = TextEditingController();
  final _descripcion = TextEditingController();
  final _superficie = TextEditingController();
  final _perdida = TextEditingController();

  String _tipoDano = 'Granizada';
  bool _guardando = false;

  @override
  void dispose() {
    _comunidad.dispose();
    _cultivo.dispose();
    _descripcion.dispose();
    _superficie.dispose();
    _perdida.dispose();
    super.dispose();
  }

  void _guardar() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _guardando = true);

    final reporte = ReporteDano(
      id: const Uuid().v4(),
      productorId: widget.productorId,
      comunidad: _comunidad.text.trim(),
      cultivo: _cultivo.text.trim(),
      fechaEvento: DateTime.now(),
      tipoDano: _tipoDano,
      descripcion: _descripcion.text.trim(),
      superficieAfectada: double.parse(
        _superficie.text.replaceAll(',', '.'),
      ),
      perdidaEstimada: double.parse(
        _perdida.text.replaceAll(',', '.'),
      ),
      fechaCreacion: DateTime.now(),
    );

    context.read<ReporteBloc>().add(AgregarReporte(reporte));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ReporteBloc, ReporteState>(
      listener: (context, state) {
        if (_guardando &&
            state.error == null &&
            state.reportes.any((r) =>
                r.id.isNotEmpty &&
                r.productorId == widget.productorId &&
                r.comunidad == _comunidad.text.trim() &&
                r.cultivo == _cultivo.text.trim())) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Reporte guardado correctamente')),
          );
          Navigator.pop(context);
        }

        if (state.error != null) {
          setState(() => _guardando = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error!)),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Reportar daño agrícola')),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text(
                'Registra los daños ocasionados en tu cultivo.',
                style: TextStyle(fontSize: 17),
              ),
              const SizedBox(height: 20),
              _campo(_comunidad, 'Comunidad'),
              _campo(_cultivo, 'Cultivo afectado'),
              DropdownButtonFormField<String>(
                initialValue: _tipoDano,
                decoration: const InputDecoration(
                  labelText: 'Tipo de daño',
                  border: OutlineInputBorder(),
                ),
                items: [
                  'Granizada',
                  'Helada',
                  'Sequía',
                  'Inundación',
                  'Lluvia intensa',
                ].map((tipo) => DropdownMenuItem(
                  value: tipo,
                  child: Text(tipo),
                )).toList(),
                onChanged: (valor) {
                  if (valor != null) {
                    setState(() => _tipoDano = valor);
                  }
                },
              ),
              const SizedBox(height: 14),
              _campo(_descripcion, 'Descripción del daño', maxLines: 3),
              _campo(
                _superficie,
                'Superficie afectada (hectáreas)',
                numerico: true,
              ),
              _campo(
                _perdida,
                'Pérdida estimada (Bs)',
                numerico: true,
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _guardando ? null : _guardar,
                icon: const Icon(Icons.save),
                label: Text(_guardando ? 'Guardando...' : 'Guardar reporte'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _campo(
    TextEditingController controlador,
    String etiqueta, {
    bool numerico = false,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controlador,
        maxLines: maxLines,
        keyboardType: numerico
            ? const TextInputType.numberWithOptions(decimal: true)
            : TextInputType.text,
        decoration: InputDecoration(
          labelText: etiqueta,
          border: const OutlineInputBorder(),
        ),
        validator: (valor) {
          if (valor == null || valor.trim().isEmpty) {
            return 'Completa este campo';
          }
          if (numerico) {
            final numero = double.tryParse(valor.replaceAll(',', '.'));
            if (numero == null || numero < 0) {
              return 'Ingresa un número válido';
            }
          }
          return null;
        },
      ),
    );
  }
}

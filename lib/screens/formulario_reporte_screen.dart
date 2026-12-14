
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../bloc/reporte_bloc.dart';
import '../bloc/events/reporte_event.dart';
import '../bloc/states/reporte_state.dart';
import '../domain/repositories/reporte_repository.dart';
import '../models/reporte_dano.dart';

class ReporteFormScreen extends StatefulWidget {
  final String productorId;

  const ReporteFormScreen({
    super.key,
    required this.productorId,
  });

  @override
  State<ReporteFormScreen> createState() => _ReporteFormScreenState();
}

class _ReporteFormScreenState extends State<ReporteFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _comunidad = TextEditingController();
  final _cultivo = TextEditingController();
  final _descripcion = TextEditingController();
  final _superficie = TextEditingController();
  final _perdida = TextEditingController();

  String _tipoDano = 'Granizada';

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

    final reporte = ReporteDano(
      id: const Uuid().v4(),
      productorId: widget.productorId,
      comunidad: _comunidad.text.trim(),
      cultivo: _cultivo.text.trim(),
      fechaEvento: DateTime.now(),
      tipoDano: _tipoDano,
      descripcion: _descripcion.text.trim(),
      superficieAfectada: double.parse(_superficie.text),
      perdidaEstimada: double.parse(_perdida.text),
      fechaCreacion: DateTime.now(),
    );

    context.read<ReporteBloc>().add(AgregarReporte(reporte));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReporteBloc(context.read<ReporteRepository>())
        ..add(CargarReportes()),
      child: Builder(
        builder: (context) => BlocListener<ReporteBloc, ReporteState>(
          listener: (context, state) {
            if (state.reportes.isNotEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Reporte guardado correctamente'),
                ),
              );
              Navigator.pop(context);
            }

            if (state.error != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.error!)),
              );
            }
          },
          child: Scaffold(
            appBar: AppBar(title: const Text('Reportar daÃ±o agrÃ­cola')),
            body: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  const Text(
                    'Registra el daÃ±o ocurrido en tu cultivo.',
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  _campo(_comunidad, 'Comunidad'),
                  _campo(_cultivo, 'Cultivo afectado'),
                  DropdownButtonFormField<String>(
                    initialValue: _tipoDano,
                    decoration: const InputDecoration(
                      labelText: 'Tipo de daÃ±o',
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      'Granizada',
                      'Helada',
                      'SequÃ­a',
                      'InundaciÃ³n',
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
                  _campo(_descripcion, 'DescripciÃ³n del daÃ±o', maxLines: 3),
                  _campo(
                    _superficie,
                    'Superficie afectada (hectÃ¡reas)',
                    numeric: true,
                  ),
                  _campo(
                    _perdida,
                    'PÃ©rdida estimada (Bs)',
                    numeric: true,
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: _guardar,
                    icon: const Icon(Icons.save),
                    label: const Text('Guardar reporte'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _campo(
    TextEditingController controller,
    String etiqueta, {
    bool numeric = false,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: numeric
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
          if (numeric &&
              (double.tryParse(valor.replaceAll(',', '.')) == null ||
               double.parse(valor.replaceAll(',', '.')) < 0)) {
            return 'Ingresa un nÃºmero vÃ¡lido';
          }
          return null;
        },
      ),
    );
  }
}



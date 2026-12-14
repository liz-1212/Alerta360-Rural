
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../bloc/reporte_bloc.dart';
import '../bloc/events/reporte_event.dart';
import '../bloc/states/reporte_state.dart';
import '../domain/repositories/reporte_repository.dart';
import '../models/reporte_dano.dart';

class ReporteFormScreen extends StatelessWidget {
  final String productorId;
  final ReporteDano? reporte;

  const ReporteFormScreen({
    super.key,
    required this.productorId,
    this.reporte,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReporteBloc(context.read<ReporteRepository>()),
      child: _FormularioReporte(
        productorId: productorId,
        reporte: reporte,
      ),
    );
  }
}

class _FormularioReporte extends StatefulWidget {
  final String productorId;
  final ReporteDano? reporte;

  const _FormularioReporte({
    required this.productorId,
    this.reporte,
  });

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

  bool get _esEdicion => widget.reporte != null;

  final List<String> _tiposDano = [
    'Granizada',
    'Helada',
    'SequÃ­a',
    'Riada',
    'Lluvia intensa',
    'Viento fuerte',
  ];

  @override
  void initState() {
    super.initState();

    final reporte = widget.reporte;

    if (reporte != null) {
      _comunidad.text = reporte.comunidad;
      _cultivo.text = reporte.cultivo;
      _descripcion.text = reporte.descripcion;
      _superficie.text = reporte.superficieAfectada.toString();
      _perdida.text = reporte.perdidaEstimada.toString();

      _tipoDano = _tiposDano.contains(reporte.tipoDano)
          ? reporte.tipoDano
          : _tiposDano.first;
    }
  }

  @override
  void dispose() {
    _comunidad.dispose();
    _cultivo.dispose();
    _descripcion.dispose();
    _superficie.dispose();
    _perdida.dispose();
    super.dispose();
  }

  double _convertirNumero(String valor) {
    return double.parse(valor.trim().replaceAll(',', '.'));
  }

  void _guardar() {
    if (!_formKey.currentState!.validate() || _guardando) return;

    final anterior = widget.reporte;

    final reporte = ReporteDano(
      id: anterior?.id ?? const Uuid().v4(),
      productorId: widget.productorId,
      comunidad: _comunidad.text.trim(),
      cultivo: _cultivo.text.trim(),
      fechaEvento: anterior?.fechaEvento ?? DateTime.now(),
      tipoDano: _tipoDano,
      descripcion: _descripcion.text.trim(),
      superficieAfectada: _convertirNumero(_superficie.text),
      perdidaEstimada: _convertirNumero(_perdida.text),
      latitud: anterior?.latitud,
      longitud: anterior?.longitud,
      referenciaUbicacion: anterior?.referenciaUbicacion,
      estado: anterior?.estado ?? 'REGISTRADO',
      estadoSync: anterior?.estadoSync ?? 'PENDIENTE',
      fechaCreacion: anterior?.fechaCreacion ?? DateTime.now(),
    );

    setState(() => _guardando = true);

    final bloc = context.read<ReporteBloc>();

    if (_esEdicion) {
      bloc.add(EditarReporte(reporte));
    } else {
      bloc.add(AgregarReporte(reporte));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ReporteBloc, ReporteState>(
      listener: (context, state) {
        if (state.operacionCompletadaId == widget.reporte?.id &&
            _esEdicion &&
            state.operacionCompletada == 'editar') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Reporte actualizado correctamente.'),
            ),
          );
          Navigator.pop(context, true);
          return;
        }

        if (!_esEdicion &&
            state.operacionCompletada == 'crear' &&
            state.operacionCompletadaId != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Reporte guardado correctamente.'),
            ),
          );
          Navigator.pop(context, true);
          return;
        }

        if (state.error != null) {
          setState(() => _guardando = false);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error!)),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            _esEdicion ? 'Editar reporte' : 'Reportar daÃ±o agrÃ­cola',
          ),
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                _esEdicion
                    ? 'Modifica la informaciÃ³n del daÃ±o registrado.'
                    : 'Registra los daÃ±os ocasionados en tu cultivo.',
                style: const TextStyle(fontSize: 17),
              ),
              const SizedBox(height: 20),

              _campo(_comunidad, 'Comunidad'),
              _campo(_cultivo, 'Cultivo afectado'),

              DropdownButtonFormField<String>(
                initialValue: _tipoDano,
                decoration: const InputDecoration(
                  labelText: 'Tipo de daÃ±o',
                  border: OutlineInputBorder(),
                ),
                items: _tiposDano.map((tipo) {
                  return DropdownMenuItem(
                    value: tipo,
                    child: Text(tipo),
                  );
                }).toList(),
                onChanged: _guardando
                    ? null
                    : (valor) {
                        if (valor != null) {
                          setState(() => _tipoDano = valor);
                        }
                      },
              ),

              const SizedBox(height: 14),

              _campo(
                _descripcion,
                'DescripciÃ³n del daÃ±o',
                maxLines: 3,
              ),

              _campo(
                _superficie,
                'Superficie afectada (hectÃ¡reas)',
                numerico: true,
              ),

              _campo(
                _perdida,
                'PÃ©rdida estimada (Bs)',
                numerico: true,
              ),

              const SizedBox(height: 20),

              FilledButton.icon(
                onPressed: _guardando ? null : _guardar,
                icon: _guardando
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.save),
                label: Text(
                  _guardando
                      ? 'Guardando...'
                      : _esEdicion
                          ? 'Guardar cambios'
                          : 'Guardar reporte',
                ),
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
            final numero = double.tryParse(
              valor.trim().replaceAll(',', '.'),
            );

            if (numero == null || !numero.isFinite || numero < 0) {
              return 'Ingresa un nÃºmero vÃ¡lido';
            }
          }

          return null;
        },
      ),
    );
  }
}



import '../../models/reporte_dano.dart';

abstract class ReporteEvent {}

class CargarReportes extends ReporteEvent {
  final String? productorId;

  CargarReportes({this.productorId});
}

class AgregarReporte extends ReporteEvent {
  final ReporteDano reporte;

  AgregarReporte(this.reporte);
}

class EditarReporte extends ReporteEvent {
  final ReporteDano reporte;

  EditarReporte(this.reporte);
}

class EliminarReporte extends ReporteEvent {
  final String id;
  final String? productorId;

  EliminarReporte(this.id, {this.productorId});
}

class BuscarReportes extends ReporteEvent {
  final String tipo;
  final String comunidad;
  final String? productorId;

  BuscarReportes({
    this.tipo = '',
    this.comunidad = '',
    this.productorId,
  });
}

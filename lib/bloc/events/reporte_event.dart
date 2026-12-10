
import '../../models/reporte_dano.dart';

abstract class ReporteEvent {}

class CargarReportes extends ReporteEvent {}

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

  EliminarReporte(this.id);
}

class BuscarReportes extends ReporteEvent {
  final String tipo;

  BuscarReportes(this.tipo);
}

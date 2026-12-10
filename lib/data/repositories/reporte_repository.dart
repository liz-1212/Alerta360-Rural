
import '../database/alerta_database.dart';
import '../../models/reporte_dano.dart';

class ReporteRepository {
  final AlertaDatabase _database = AlertaDatabase.instance;

  // CREATE: registrar reporte
  Future<void> agregarReporte(ReporteDano reporte) async {
    final db = await _database.database;

    await db.insert(
      'reportes_dano',
      reporte.toMap(),
    );
  }

  // READ: consultar reportes
  Future<List<ReporteDano>> obtenerReportes() async {
    final db = await _database.database;

    final resultado = await db.query(
      'reportes_dano',
      orderBy: 'fecha_creacion DESC',
    );

    return resultado
        .map((fila) => ReporteDano.fromMap(fila))
        .toList();
  }

  // UPDATE: actualizar reporte
  Future<void> actualizarReporte(ReporteDano reporte) async {
    final db = await _database.database;

    await db.update(
      'reportes_dano',
      reporte.toMap(),
      where: 'id = ?',
      whereArgs: [reporte.id],
    );
  }

  // DELETE: eliminar reporte
  Future<void> eliminarReporte(String id) async {
    final db = await _database.database;

    await db.delete(
      'reportes_dano',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // SEARCH: buscar por tipo de daño
  Future<List<ReporteDano>> buscarPorTipo(String tipo) async {
    final db = await _database.database;

    final resultado = await db.query(
      'reportes_dano',
      where: 'tipo_dano LIKE ?',
      whereArgs: ['%$tipo%'],
      orderBy: 'fecha_creacion DESC',
    );

    return resultado
        .map((fila) => ReporteDano.fromMap(fila))
        .toList();
  }
}

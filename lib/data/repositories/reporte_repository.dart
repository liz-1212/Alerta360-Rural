import '../../domain/entities/reporte_dano.dart';
import '../../domain/repositories/reporte_repository.dart';
import '../database/alerta_database.dart';
import '../models/reporte_dano_model.dart';

class ReporteRepositoryImpl implements ReporteRepository {
  final AlertaDatabase _database = AlertaDatabase.instance;

  @override
  Future<void> agregarReporte(ReporteDano reporte) async {
    final db = await _database.database;

    await db.insert(
      'reportes_dano',
      ReporteDanoModel.toMap(reporte),
    );
  }

  @override
  Future<List<ReporteDano>> obtenerReportes({
    String? productorId,
  }) async {
    final db = await _database.database;

    final resultado = await db.query(
      'reportes_dano',
      where: productorId == null ? null : 'productor_id = ?',
      whereArgs: productorId == null ? null : [productorId],
      orderBy: 'fecha_creacion DESC',
    );

    return resultado
        .map((fila) => ReporteDanoModel.fromMap(fila))
        .toList();
  }

  @override
  Future<void> actualizarReporte(ReporteDano reporte) async {
    final db = await _database.database;

    final filasActualizadas = await db.update(
      'reportes_dano',
      ReporteDanoModel.toMap(reporte),
      where: 'id = ?',
      whereArgs: [reporte.id],
    );

    if (filasActualizadas == 0) {
      throw Exception('No se encontró el reporte que deseas editar.');
    }
  }

  @override
  Future<void> eliminarReporte(String id) async {
    final db = await _database.database;

    final filasEliminadas = await db.delete(
      'reportes_dano',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (filasEliminadas == 0) {
      throw Exception('No se encontró el reporte que deseas eliminar.');
    }
  }

  @override
  Future<List<ReporteDano>> buscarReportes({
    String tipo = '',
    String comunidad = '',
    String? productorId,
  }) async {
    final db = await _database.database;

    final condiciones = <String>[];
    final argumentos = <Object>[];

    if (productorId != null) {
      condiciones.add('productor_id = ?');
      argumentos.add(productorId);
    }

    if (tipo.trim().isNotEmpty) {
      condiciones.add('tipo_dano LIKE ?');
      argumentos.add('%${tipo.trim()}%');
    }

    if (comunidad.trim().isNotEmpty) {
      condiciones.add('comunidad LIKE ?');
      argumentos.add('%${comunidad.trim()}%');
    }

    final resultado = await db.query(
      'reportes_dano',
      where: condiciones.isEmpty ? null : condiciones.join(' AND '),
      whereArgs: condiciones.isEmpty ? null : argumentos,
      orderBy: 'fecha_creacion DESC',
    );

    return resultado
        .map((fila) => ReporteDanoModel.fromMap(fila))
        .toList();
  }
}

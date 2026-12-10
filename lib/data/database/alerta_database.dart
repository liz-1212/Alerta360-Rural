
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AlertaDatabase {
  AlertaDatabase._internal();

  static final AlertaDatabase instance =
      AlertaDatabase._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    final ruta = join(
      await getDatabasesPath(),
      'alerta360_rural.db',
    );

    _database = await openDatabase(
      ruta,
      version: 2,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: (db, version) async {
        await _crearTablas(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('DROP TABLE IF EXISTS reportes_dano');
          await _crearTablas(db);
        }
      },
    );

    return _database!;
  }

  Future<void> _crearTablas(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS usuarios (
        id TEXT PRIMARY KEY,
        nombre TEXT NOT NULL,
        celular TEXT NOT NULL UNIQUE,
        contrasena_hash TEXT NOT NULL,
        fecha_creacion TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS reportes_dano (
        id TEXT PRIMARY KEY,
        productor_id TEXT NOT NULL,
        comunidad TEXT NOT NULL,
        cultivo TEXT NOT NULL,
        fecha_evento TEXT NOT NULL,
        tipo_dano TEXT NOT NULL,
        descripcion TEXT NOT NULL,
        superficie_afectada REAL NOT NULL,
        perdida_estimada REAL NOT NULL,
        latitud REAL,
        longitud REAL,
        referencia_ubicacion TEXT,
        estado TEXT NOT NULL,
        estado_sync TEXT NOT NULL DEFAULT 'PENDIENTE',
        fecha_creacion TEXT NOT NULL,
        FOREIGN KEY (productor_id)
          REFERENCES usuarios(id)
      )
    ''');
  }
}

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AlertaDatabase {
  AlertaDatabase._internal();

  static final AlertaDatabase instance =
      AlertaDatabase._internal();

  static Database? _database;
  static Future<Database>? _inicializando;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _inicializando ??= _abrirDatabase();

    try {
      return await _inicializando!;
    } catch (_) {
      _inicializando = null;
      rethrow;
    }
  }

  Future<Database> _abrirDatabase() async {
    final ruta = join(
      await getDatabasesPath(),
      'alerta360_rural.db',
    );

    final db = await openDatabase(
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
          await _migrarAVersion2(db);
        }
      },
    );

    _database = db;
    return db;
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

  Future<void> _migrarAVersion2(Database db) async {
    await _crearTablas(db);

    final resultado = await db.rawQuery(
      'PRAGMA table_info(reportes_dano)',
    );

    final columnasExistentes = resultado
        .map((columna) => columna['name'] as String)
        .toSet();

    final columnasNuevas = <String, String>{
      'comunidad': "TEXT NOT NULL DEFAULT ''",
      'cultivo': "TEXT NOT NULL DEFAULT ''",
      'fecha_evento': "TEXT NOT NULL DEFAULT ''",
      'tipo_dano': "TEXT NOT NULL DEFAULT ''",
      'descripcion': "TEXT NOT NULL DEFAULT ''",
      'superficie_afectada': 'REAL NOT NULL DEFAULT 0',
      'perdida_estimada': 'REAL NOT NULL DEFAULT 0',
      'latitud': 'REAL',
      'longitud': 'REAL',
      'referencia_ubicacion': 'TEXT',
      'estado': "TEXT NOT NULL DEFAULT 'REGISTRADO'",
      'estado_sync': "TEXT NOT NULL DEFAULT 'PENDIENTE'",
      'fecha_creacion': "TEXT NOT NULL DEFAULT ''",
    };

    for (final columna in columnasNuevas.entries) {
      if (!columnasExistentes.contains(columna.key)) {
        await db.execute(
          'ALTER TABLE reportes_dano '
          'ADD COLUMN ${columna.key} ${columna.value}',
        );
      }
    }
  }
}

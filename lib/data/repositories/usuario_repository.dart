import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/usuario.dart';
import '../../domain/repositories/usuario_repository.dart';
import '../database/alerta_database.dart';
import '../models/usuario_model.dart';

class UsuarioRepositoryImpl implements UsuarioRepository {
  final AlertaDatabase _database = AlertaDatabase.instance;
  final Uuid _uuid = const Uuid();

  String _generarHash(String contrasena) {
    final aleatorio = Random.secure();
    final sal = List<int>.generate(
      16,
      (_) => aleatorio.nextInt(256),
    );

    final datos = [...sal, ...utf8.encode(contrasena)];
    final hash = sha256.convert(datos).toString();

    return '${base64Encode(sal)}:$hash';
  }

  @override
  Future<void> registrarUsuario({
    required String nombre,
    required String celular,
    required String contrasena,
  }) async {
    final db = await _database.database;

    final usuario = Usuario(
      id: _uuid.v4(),
      nombre: nombre.trim(),
      celular: celular.trim(),
      contrasenaHash: _generarHash(contrasena),
      fechaCreacion: DateTime.now(),
    );

    await db.insert('usuarios', UsuarioModel.toMap(usuario));
  }

  Future<Usuario?> _buscarPorCelular(String celular) async {
    final db = await _database.database;

    final resultado = await db.query(
      'usuarios',
      where: 'celular = ?',
      whereArgs: [celular.trim()],
      limit: 1,
    );

    if (resultado.isEmpty) return null;

    return UsuarioModel.fromMap(resultado.first);
  }

  @override
  Future<Usuario?> iniciarSesion({
    required String celular,
    required String contrasena,
  }) async {
    final usuario = await _buscarPorCelular(celular);

    if (usuario == null) return null;

    final partes = usuario.contrasenaHash.split(':');

    if (partes.length != 2) return null;

    final sal = base64Decode(partes[0]);
    final datos = [...sal, ...utf8.encode(contrasena)];
    final hashIngresado = sha256.convert(datos).toString();

    if (hashIngresado != partes[1]) return null;

    return usuario;
  }
}

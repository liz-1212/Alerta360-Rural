import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import 'domain/repositories/reporte_repository.dart';
import 'domain/repositories/usuario_repository.dart' as usuario_domain;
import 'data/repositories/reporte_repository.dart' as reporte_data;
import 'data/repositories/usuario_repository.dart' as usuario_data;
import 'screens/login_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }

  runApp(const Alerta360App());
}

class Alerta360App extends StatelessWidget {
  const Alerta360App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ReporteRepository>(
          create: (_) => reporte_data.ReporteRepositoryImpl(),
        ),
        RepositoryProvider<usuario_domain.UsuarioRepository>(
          create: (_) => usuario_data.UsuarioRepositoryImpl(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Alerta360 Rural',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.green,
          ),
          useMaterial3: true,
        ),
        home: const LoginScreen(),
      ),
    );
  }
}

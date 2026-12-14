import 'package:material_ui/material_ui.dart';

import '../models/usuario.dart';
import 'reporte_form_screen.dart';
import 'mis_reportes_screen.dart';
import '../active_recall/screens/recall_screen.dart';
import '../presentation/clima/screens/clima_screen.dart';
import '../presentation/clima/widgets/resumen_clima_inicio.dart';

class InicioScreen extends StatelessWidget {
  final Usuario usuario;

  const InicioScreen({
    super.key,
    required this.usuario,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alerta360 Rural'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              '¡Hola, ${usuario.nombre}!',
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text('Protegemos el trabajo del campo.'),
            const SizedBox(height: 16),
            const ResumenClimaInicio(),
            const SizedBox(height: 28),
            FilledButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ReporteFormScreen(
                      productorId: usuario.id,
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.add_alert),
              label: const Text('Reportar daño agrícola'),
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MisReportesScreen(
                      productorId: usuario.id,
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.list_alt),
              label: const Text('Mis reportes'),
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const RecallScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.psychology),
              label: const Text('Aprender con Active Recall'),
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ClimaScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.cloud),
              label: const Text('Clima y alertas'),
            ),
          ],
        ),
      ),
    );
  }
}




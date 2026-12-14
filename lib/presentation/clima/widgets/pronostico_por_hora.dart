import 'package:material_ui/material_ui.dart';
import '../../../domain/clima/entities/clima_hora.dart';

class PronosticoPorHora extends StatelessWidget {
  final List<ClimaHora> horas;

  const PronosticoPorHora({super.key, required this.horas});

  String icono(int codigo) {
    if (codigo == 0) return '☀️';
    if (codigo <= 3) return '🌤️';
    if (codigo == 45 || codigo == 48) return '🌫️';
    if (codigo >= 51 && codigo <= 67) return '🌧️';
    if (codigo >= 80 && codigo <= 82) return '🌦️';
    if (codigo >= 95) return '⛈️';
    return '☁️';
  }

  @override
  Widget build(BuildContext context) {
    final ahora = DateTime.now();
    final siguientes = horas.where((h) {
      final fecha = DateTime.parse(h.fechaHora);
      return !fecha.isBefore(ahora.subtract(const Duration(minutes: 30)));
    }).take(24).toList();

    if (siguientes.isEmpty) {
      return const Text('No hay datos horarios disponibles.');
    }

    return SizedBox(
      height: 132,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: siguientes.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final hora = siguientes[index];
          final fecha = DateTime.parse(hora.fechaHora);
          final textoHora = hora.fechaHora.length >= 16
              ? hora.fechaHora.substring(11, 16)
              : '--:--';

          return Container(
            width: 100,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.blue.shade100),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  fecha.day != ahora.day ? '${fecha.day}/${fecha.month} $textoHora' : textoHora,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
                Text(icono(hora.codigo), style: const TextStyle(fontSize: 24)),
                Text('${hora.temperatura.toStringAsFixed(0)} °C'),
                Text(
                  '💧 ${hora.probabilidadLluvia}%',
                  style: const TextStyle(fontSize: 12),
                ),
                Text(
                  '${hora.precipitacion.toStringAsFixed(1)} mm',
                  style: const TextStyle(fontSize: 11),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

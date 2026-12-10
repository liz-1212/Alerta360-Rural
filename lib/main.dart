
import 'package:material_ui/material_ui.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const Alerta360App());
}

class Alerta360App extends StatelessWidget {
  const Alerta360App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Alerta360 Rural',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
        ),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}

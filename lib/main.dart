import 'package:material_ui/material_ui.dart';
import 'package:actauto1_05_ejer03/screens/pantallaInicio.dart';
import 'package:actauto1_05_ejer03/screens/pantallaResultado.dart';
import 'package:actauto1_05_ejer03/screens/pantallaConversion.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => PantallaInicio(),
        '/conversion': (context) => PantallaConversion(),
        '/resultado': (context) => PantallaResultado(),
      },
    );
  }
}


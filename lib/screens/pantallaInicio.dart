import 'package:material_ui/material_ui.dart';
import 'package:actauto1_05_ejer03/navigation/MyDrawer.dart';

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Conversor de sistemas"),
      ),

      drawer: MyDrawer(),

      body: Center(
        child: Text("Seleccione una conversión en el menú"),
      ),
    );
  }
}

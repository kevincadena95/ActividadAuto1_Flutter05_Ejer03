import 'package:material_ui/material_ui.dart';


class PantallaResultado extends StatelessWidget {
  const PantallaResultado({super.key});

  @override
  Widget build(BuildContext context) {

    //Recibir datos de la pantalla de conversion
    final datos = ModalRoute.of(context)!.settings.arguments
        as Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar(
        title: Text("Resultado"),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              datos['titulo'],
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 20),

            Text("Resultado:"),
            Text(
              datos['resultado'],
              style: TextStyle(fontSize: 26),
            ),
            Divider(),

            Text("Procedimiento:"),
            SizedBox(height: 10),

            Text(
              datos['procedimiento'],
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Volver"),
            ),
          ],
        ),
      ),
    );
  }
}

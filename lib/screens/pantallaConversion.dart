import 'dart:math';
import 'package:material_ui/material_ui.dart';
import 'package:actauto1_05_ejer03/navigation/MyDrawer.dart';

class PantallaConversion extends StatelessWidget {
  const PantallaConversion({super.key});

  @override
  Widget build(BuildContext context) {

    //Recibir tipo de conversion
    final tipo = ModalRoute.of(context)!.settings.arguments as String;

    final formKey = GlobalKey<FormState>();
    String numero = "";

    String titulo = tipo == 'decimalBinario'
        ? "Decimal a Binario"
        : tipo == 'decimalHexadecimal'
            ? "Decimal a Hexadecimal"
            : "Binario a Decimal";

    return Scaffold(
      appBar: AppBar(
        title: Text("Conversión"),
      ),

      drawer: MyDrawer(),

      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titulo,
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 20),

            Form(
              key: formKey,
              child: TextFormField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: tipo == 'binarioDecimal'
                      ? "Ingrese el número binario"
                      : "Ingrese el número decimal",
                  border: OutlineInputBorder(),
                ),
                onSaved: (valor) {
                  numero = valor ?? "";
                },
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                formKey.currentState!.save();
                numero = numero.trim();

                String resultado = "";
                String procedimiento = "";

                if (tipo == 'binarioDecimal') {

                  if (!RegExp(r'^[01]+$').hasMatch(numero)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Ingrese solo 0 y 1")),
                    );
                    return;
                  }

                  var datos = convertirBinario(numero);
                  resultado = datos['resultado']!;
                  procedimiento = datos['procedimiento']!;

                } else {

                  if (!RegExp(r'^[0-9]+$').hasMatch(numero)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Ingrese un número entero positivo"),
                      ),
                    );
                    return;
                  }

                  int? valor = int.tryParse(numero);

                  if (valor == null || valor <= 0 || valor > 1000000) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("El número debe estar entre 1 y 1000000"),
                      ),
                    );
                    return;
                  }

                  int base = tipo == 'decimalBinario' ? 2 : 16;

                  var datos = convertirDecimal(valor, base);
                  resultado = datos['resultado']!;
                  procedimiento = datos['procedimiento']!;
                }

                Navigator.pushNamed(
                  context,
                  '/resultado',
                  arguments: {
                    'titulo': titulo,
                    'resultado': resultado,
                    'procedimiento': procedimiento,
                  },
                );
              },
              child: Text("Convertir"),
            ),
          ],
        ),
      ),
    );
  }
}

//Convertir decimal a binario o hexadecimal
Map<String, String> convertirDecimal(int numero, int base) {

  List<int> residuos = [];
  List<String> pasos = [];

  while (numero > 0) {
    int cociente = numero ~/ base;
    int residuo = numero % base;

    residuos.add(residuo);

    if (base == 16 && residuo >= 10) {
      pasos.add("$numero ÷ $base = $cociente, residuo $residuo = ${digitoHex(residuo)}");
    } else {
      pasos.add("$numero ÷ $base = $cociente, residuo $residuo");
    }

    numero = cociente;
  }

  String resultado = "";

  for (int i = residuos.length - 1; i >= 0; i--) {
    resultado += base == 16
        ? digitoHex(residuos[i])
        : residuos[i].toString();
  }

  return {
    'resultado': resultado,
    'procedimiento': "${pasos.join('\n')}\n\nResiduos de abajo hacia arriba: $resultado",
  };
}

//Convertir residuos a hexadecimal
String digitoHex(int residuo) {
  if (residuo == 10) return "A";
  if (residuo == 11) return "B";
  if (residuo == 12) return "C";
  if (residuo == 13) return "D";
  if (residuo == 14) return "E";
  if (residuo == 15) return "F";

  return residuo.toString();
}

//Convertir binario a decimal
Map<String, String> convertirBinario(String numero) {

  int total = 0;
  List<String> terminos = [];

  for (int i = 0; i < numero.length; i++) {
    int digito = numero[i] == '1' ? 1 : 0;
    int exponente = numero.length - i - 1;
    int potencia = pow(2, exponente).toInt();

    total += digito * potencia;
    terminos.add("$digito×2^$exponente");
  }

  return {
    'resultado': total.toString(),
    'procedimiento': "${terminos.join(' + ')} = $total",
  };
}

import 'package:material_ui/material_ui.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            child: Column(
              children: [
                Text("Conversor de sistemas"),
                Flexible(
                  child: Icon(
                    Icons.calculate,
                    size: 70,
                  ),
                ),
              ],
            ),
          ),

          ListTile(
            title: Text("Decimal → Binario"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(
                context, '/conversion',
                arguments: 'decimalBinario',
              );
            },
          ),

          ListTile(
            title: Text("Decimal → Hexadecimal"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(
                context, '/conversion',
                arguments: 'decimalHexadecimal',
              );
            },
          ),

          ListTile(
            title: Text("Binario → Decimal"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(
                context, '/conversion',
                arguments: 'binarioDecimal',
              );
            },
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

void main() => runApp(const HomePage());

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(),
        drawer: const Drawer(),
        body: Container(
          width: 500,
          height: 100,
          alignment: Alignment.center,
          margin: const EdgeInsets.only(top: 100, left: 50),
          padding: const EdgeInsets.all(10),
          color: Colors.red,
          child: const Text(
            "Container",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 30),
          ),
        ),
      ),
    );
  }
}
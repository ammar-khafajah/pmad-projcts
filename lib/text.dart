import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MyTextPage(),
    );
  }
}

class MyTextPage extends StatelessWidget {
  const MyTextPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Text Widget Example")),
      body: Center(
        child: Text(
          "Hello World! This is a Text Widget.",
          style: TextStyle(
            fontSize: 35,
            color: Colors.purple,
            fontWeight: FontWeight.w700,
            fontStyle: FontStyle.italic,
            letterSpacing: 8,
            wordSpacing: 20,
            backgroundColor: Colors.yellow,
            shadows: [
              Shadow(
                color: Colors.blueAccent,
                offset: Offset(2, 1),
                blurRadius: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

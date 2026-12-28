import 'package:material_ui/material_ui.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // It is the root widget of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Single Layout Widget',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // This is the theme of your application.
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("OverflowBox Widget")),
      body: Center(
        child: Container(
          height: 100.0,
          width: 100.0,
          color: Colors.orange,
          //----------------------------------------------------------
          child: OverflowBox(
            maxHeight: 200.0,
            maxWidth: 200.0,
            child: Container(
              color: Colors.red.withValues(alpha: 0.5),
              //height: double.infinity,
              //width: double.infinity,
            ),
          ),
        ),
      ),
    );
  }
}

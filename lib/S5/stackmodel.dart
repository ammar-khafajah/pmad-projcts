import 'package:material_ui/material_ui.dart';
void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // It is the root widget of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyHomePage(),
    );
  }
} 
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        alignment: Alignment.center,
        color: Colors.white,
        child: Stack(
          children: <Widget>[
            // Max Size
            Container(
              color: Colors.greenAccent,
            ),
            Container(
              color: Colors.redAccent,
              height: 400.0,
              width: 300.0,
            ),
            Container(
              color: Colors.yellowAccent,
              height: 220.0,
              width: 200.0,
            )
          ],
        ),
      ),
    );
  }
}
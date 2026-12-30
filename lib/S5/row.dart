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
//----------------------------------------------------------
        child: Row(
          children: <Widget>[
//
            Expanded(
              child: Text('MCS', textAlign: TextAlign.center),
            ),
            Expanded(
              child: Text('MAD', textAlign: TextAlign.center ),

            ),
            Expanded(
              child: FittedBox(//take the rest of dimensions
                fit: BoxFit.contain, // otherwise the logo will be tiny
                child: const FlutterLogo(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
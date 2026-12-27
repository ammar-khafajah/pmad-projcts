import 'package:material_ui/material_ui.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _volume = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('InkWell Button Example')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              //----------------------------------------------------------
              InkWell(
                splashColor: Colors.green,
                highlightColor: Colors.yellow,
                child: Icon(Icons.ring_volume, size: 100, color: Colors.red),
                onTap: () {
                  setState(() {
                    _volume += 2;
                  });
                },
              ),
              Text(_volume.toString(), style: TextStyle(fontSize: 50)),
            ],
          ),
        ),
      ),
    );
  }
}

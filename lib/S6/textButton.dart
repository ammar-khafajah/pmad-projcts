import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();//create status inside the state, it initialize the state and return it
}

class _MyAppState extends State<MyApp> {
  String msg = 'Flutter Text Button Example';
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.redAccent,
          title: Text('Text Button'),
        ),
        body: Center(
          child: Column(
            children: <Widget>[
              Text(
                msg,
                style: TextStyle(fontSize: 30, fontStyle: FontStyle.italic),
              ),
              Container(
                margin: EdgeInsets.all(25),
                child: TextButton(
                  onLongPress: _changeText,
                  onPressed: () {},
                  child: Text('SignUp', style: TextStyle(fontSize: 20.0)),
                ),
              ),
              Card(
                margin: EdgeInsets.all(25),
                color: Colors.yellowAccent,
                //----------------------------------------------------------
                child: TextButton(
                  onPressed: _changeText,
                  child: Text(
                    'LogIn',
                    style: TextStyle(fontSize: 20.0, color: Colors.blue),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _changeText() {
    setState(() {
      if (msg.startsWith('F')) {
        msg = 'We have learned Text button.';
      } else {
        msg = 'Flutter Text Button Example';
      }
    });
  }
}

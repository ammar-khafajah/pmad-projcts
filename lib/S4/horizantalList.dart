import 'package:material_ui/material_ui.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final title = 'Flutter Horizontal Demo List';
    return MaterialApp(
      title: title,
      home: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: Container(
          margin: EdgeInsets.symmetric(vertical: 25.0), //symmetric يعني متناظر
          //هامش من الأعلى والأسفل 25
          height: 150.0,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: <Widget>[
              Container(
                width: 150.0,
                color: Colors.blue,
                child: Stack(
                  children: <Widget>[
                    //----------------------------------------------------------
                    ListTile(leading: Icon(Icons.home), title: Text('Home')),
                  ],
                ),
              ),
              Container(
                // each container represent an item
                width: 148.0,
                color: Colors.green,
                child: Stack(
                  //----------------------------------------------------------
                  children: <Widget>[
                    ListTile(
                      leading: Icon(Icons.camera_alt),
                      title: Text('Camera'),
                    ),
                  ],
                ),
              ),
              Container(
                width: 148.0,
                color: Colors.yellow,
                child: Stack(
                  children: <Widget>[
                    ListTile(leading: Icon(Icons.phone), title: Text('Phone')),
                  ],
                ),
              ),
              Container(
                width: 148.0,
                color: Colors.red,
                child: Stack(
                  children: <Widget>[
                    ListTile(leading: Icon(Icons.map), title: Text('Map')),
                  ],
                ),
              ),
              Container(
                width: 148.0,
                color: Colors.orange,
                child: Stack(
                  children: <Widget>[
                    ListTile(
                      leading: Icon(Icons.settings),
                      title: Text('Setting'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

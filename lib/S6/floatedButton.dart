import 'package:material_ui/material_ui.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int num = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("number $num"),
          backgroundColor: Colors.yellowAccent,
          actions: <Widget>[
            //----------------------------------------------------------
            IconButton(
              icon: Icon(Icons.camera_alt),
              onPressed: () {
                setState(() {
                  ++num;
                });
              },
            ),
            //----------------------------------------------------------
            IconButton(
              icon: Icon(Icons.account_circle),
              onPressed: () {
                setState(() {
                  ++num;
                });
              },
            ),
          ],
        ),
        //----------------------------------------------------------
        /*loatingActionButton: FloatingActionButton(
child: Icon(Icons.navigation),
backgroundColor: Colors.red,
foregroundColor: Colors.white,
onPressed: () {
setState(() {
++num;
});
},
),
*/
        //----------------------------------------------------------
        floatingActionButton: FloatingActionButton.extended(
          icon: Icon(Icons.add),
          label: Text("add"),
          splashColor: Colors.red,//اللون الابتدائي
          backgroundColor: Colors.yellow,
          onPressed: () {
            setState(() {
              ++num;
            });
          },
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
void main() {
runApp(MyApp());
}class MyApp extends StatefulWidget {
@override
_MyAppState createState() => _MyAppState();
}class _MyAppState extends State<MyApp> {
String msg = 'Flutter Text Button Example';
@override
Widget build(BuildContext context) {
return MaterialApp(
home: Scaffold(
appBar: AppBar(
backgroundColor: Colors.redAccent ,
title: Text('Text Button'),
),
body: Center(child: Column(children: <Widget>[
Text(msg, style: TextStyle(fontSize: 30, fontStyle: FontStyle.italic),),
Container(
margin: EdgeInsets.all(25),
child: TextButton(
child: Text('SignUp', style: TextStyle(fontSize: 20.0),),
onLongPress: _changeText, onPressed: () { },),
),
Card(
margin: EdgeInsets.all(25),
color: Colors.yellowAccent ,
//----------------------------------------------------------
child: TextButton(
child: Text('LogIn', style: TextStyle(fontSize: 20.0, color:Colors.blue ),),
//textColor: Colors.blue,
onPressed: _changeText),
),
]
))
),
);
}
_changeText() {
setState(() {
if (msg.startsWith('F')) {
msg = 'We have learned Text button.';
} else {
msg = 'Flutter Text Button Example';
}
});
}
}
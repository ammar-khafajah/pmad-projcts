import 'package:initialization/main.dart';
import 'package:material_ui/material_ui.dart';

void main()
{
  runApp(
     MaterialApp(
      home: MyHomePage('My App'),
    ),
  );
}
class MyHomePage extends StatelessWidget {
  String title="";
  MyHomePage( this.title) ;
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
       home: Scaffold(
         appBar: AppBar(title: Text(title),
         ),
         drawer: const Drawer(),
         body: Center(
             child: Icon(Icons.email, size: 100, color:Colors.cyan,)
         ),
       )
   );
  }
}
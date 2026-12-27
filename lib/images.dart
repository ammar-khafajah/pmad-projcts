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
class MyHomePage extends StatelessWidget
{
  String title = "";
  MyHomePage(this.title);
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
   return Material(
    child:Scaffold(
      appBar: AppBar(
        title: Text(title)
      ),
      body: Center(
        child:Image.asset("../images/photo.jpg")
      ),
    )
   );
  }
}


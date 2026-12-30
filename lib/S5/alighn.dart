
import 'package:material_ui/material_ui.dart';
 
void main() => runApp(const MyApp());
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
 @override
Widget build(BuildContext context) {
  return MaterialApp(
    title: 'Flutter layout',
    home: Scaffold(
      appBar: AppBar(
        title: Text('Flutter Offset'),
      ),
      body: Center(
      child: Container(
      height: 100.0,
      width: 100.0,
      color: Colors.yellow,
      child: Align(
        alignment: FractionalOffset(0.2, 0.6),//ازاحة العنصر (x,y)
        child: Container(
          height: 40.0,
          width: 40.0,
          color: Colors.red,
        ),
      ),
    ),
  )
    )
  );
}
} 
// مثال لقائمة أساسية
// تستخدم فقط في حال كانت شاشة الموبايل كافية لعرض جميع عناصر القائمة
import 'package:material_ui/material_ui.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const appTitle = 'Flutter Basic List Demo';
    return MaterialApp(
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(title: Text(appTitle)),
        body: ListView(
          children: <Widget>[
            // Widget is the type of children
            ListTile(
              leading: Icon(Icons.map),
              title: Text('Map'),
              subtitle: Text('Map of my home'),
              tileColor: Colors.cyan,
            ),
            ListTile(
              leading: Icon(Icons.photo_album),
              title: Text('Album'),
              subtitle: Text('Album for me'),
            ),
            ListTile(leading: Icon(Icons.phone), title: Text('Phone')),
            ListTile(leading: Icon(Icons.contacts), title: Text('Contact')),
            ListTile(leading: Icon(Icons.settings), title: Text('Setting')),
          ],
        ),
      ),
    );
  }
}

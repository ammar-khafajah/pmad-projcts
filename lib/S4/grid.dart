//GRID
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appTitle = "Flutter Grid List Example";
    return MaterialApp(
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(title: Text(appTitle)),
        //----------------------------------------------------------
        body: GridView.count(
          crossAxisCount: 3,
          children: List.generate(choices.length, (index) {
            return Center(child: SelectCard(choice: choices[index]));
          }),
        ),
      ),
    );
  }
}

class Choice {
  const Choice({required this.title, required this.icon});
  final String title;
  final IconData icon;
}

//----------------------------------------------------------
const List<Choice> choices = <Choice>[
  Choice(title: 'Home', icon: Icons.home),
  Choice(title: 'Contact', icon: Icons.contacts),
  Choice(title: 'Map', icon: Icons.map),
  Choice(title: 'Phone', icon: Icons.phone),
  Choice(title: 'Camera', icon: Icons.camera_alt),
  Choice(title: 'Setting', icon: Icons.settings),
  Choice(title: 'Album', icon: Icons.photo_album),
  Choice(title: 'WiFi', icon: Icons.wifi),
  Choice(title: 'GPS', icon: Icons.gps_fixed),
];

class SelectCard extends StatelessWidget {
  const SelectCard({super.key, required this.choice});
  final Choice choice;
  @override
  Widget build(BuildContext context) {
    final TextStyle? textStyle = Theme.of(context).textTheme.titleLarge;
    return Card(
      color: Colors.lightBlueAccent,
      child: Center(
        child: Column(
          mainAxisSize:
              MainAxisSize.min, // the item does note take its full size
          crossAxisAlignment:
              CrossAxisAlignment.center, //تحديد مكان بداية توزيع العناصر
          children: <Widget>[
            Expanded(
              // الأيقونة تتوسع بمقدار الفراغ المتاح
              child: Icon(choice.icon, size: 50.0, color: textStyle?.color),
            ),
            Text(choice.title, style: textStyle),
          ],
        ),
      ),
    );
  }
}

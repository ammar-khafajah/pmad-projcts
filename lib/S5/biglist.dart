import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    MyApp(
      products: List<String>.generate(500, (i) => "Product List: $i"),
    ), // seclare a products list
  );
}

class MyApp extends StatelessWidget {
  final List<String> products; // initialized in main function
  const MyApp({super.key, required this.products});
  @override
  Widget build(BuildContext context) {
    final String appTitle = 'Flutter Long List example';
    return MaterialApp(
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(title: Text(appTitle)),
        body: ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            //context  لنحدد كل عنصر أين مكانه
            //index: the index of item
            return ListTile(
              title: Text(products[index]),
              leading: Icon(Icons.accessibility_new),
            );
          },
        ),
      ),
    );
  }
}

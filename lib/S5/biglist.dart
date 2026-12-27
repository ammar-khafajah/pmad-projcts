import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    MyApp(products: List<String>.generate(500, (i) => "Product List: $i")),
  );
}

class MyApp extends StatelessWidget {
  final List<String> products;
  const MyApp({super.key, required this.products});
  @override
  Widget build(BuildContext context) {
    final String appTitle = 'Flutter Long List ecample';
    return MaterialApp(
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(title: Text(appTitle)),
        body: ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            return ListTile(title: Text(products[index]));
          },
        ),
      ),
    );
  }
}

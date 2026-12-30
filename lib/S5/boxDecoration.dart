import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyHomePage("The Layouts"));
}

class MyHomePage extends StatelessWidget {
  final String title;
  final MyButton button1 = const MyButton();

  const MyHomePage(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(title),
          centerTitle: true,
          backgroundColor: Colors.red,
        ),
        drawer: const Drawer(),
        body: Center(child: button1),
      ),
    );
  }
}

class MyButton extends StatelessWidget {
  const MyButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 80,
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(width: 1, color: Color(0xFFFFFFFF)),
          left: BorderSide(width: 1, color: Color(0xFFFFFFFF)),
          right: BorderSide(width: 1, color: Color(0xFF000000)),
          bottom: BorderSide(width: 1, color: Color(0xFF000000)),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
        decoration: BoxDecoration(
          color: Colors.yellowAccent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.black, width: 3),
        ),
        child: const Center(
          child: Text(
            'OK',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black, fontSize: 20),
          ),
        ),
      ),
    );
  }
}
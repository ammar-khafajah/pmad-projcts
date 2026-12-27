import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Gesture Example', home: SwipeGestureExample());
  }
}

class SwipeGestureExample extends StatefulWidget {
  const SwipeGestureExample({super.key});

  @override
  _SwipeGestureExampleState createState() => _SwipeGestureExampleState();
}

class _SwipeGestureExampleState extends State<SwipeGestureExample> {
  Color _backgroundColor = Colors.blue; // Initial background color
  //----------------------------------------------------------
  void _changeColorOnSwipe(DragUpdateDetails details) {
    if (details.delta.dx > 0) {
      // Swipe right
      setState(() {
        _backgroundColor = Colors.green;
      });
    } else if (details.delta.dx < 0) {
      // Swipe left
      setState(() {
        _backgroundColor = Colors.red;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Swipe Gesture Detector Example')),
      body: Center(
        //----------------------------------------------------------
        child: GestureDetector(
          onHorizontalDragUpdate: _changeColorOnSwipe,
          child: Card(
            margin: EdgeInsets.symmetric(horizontal: 50, vertical: 300),
            color: _backgroundColor, // Use the current background color
            child: Center(
              child: Text(
                'Swipe me!',
                style: TextStyle(fontSize: 24, color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

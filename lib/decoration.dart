import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter layout',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Flutter layout'),
        ),
        body: Container(
          // يتم تطبيق قيود على الحاوية
          // يتمدد بما يتوافق مع حجم الأب
          constraints: BoxConstraints.expand(
            height:
                Theme.of(context).textTheme.headlineMedium!.fontSize! * 1.1 + 200.0,
          ),
          padding: EdgeInsets.all(8.0),
          color: Colors.red[600],
          alignment: Alignment.center,
          transform: Matrix4.rotationZ(0.1),
          child: Text('AMW Course',
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium!
                  .copyWith(color: Colors.white)),
        ),
      ),
    );
  }
}
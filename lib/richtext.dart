// هو عنصر واجهة مستخدم مفيد جدا في فلتر، يُستخدم لعرض فقرة من النص
// على واجهة المستخدم بأنماط متعددة. داخل الأداة، يمكننا الحصول على أنماط مختلفة من
// خلال إعطائها شجرة من عناصر واجهة المستخدم TextSpan . يمكن لكل TextSpan تعيين النمط الخاص به لتجاوز النمط الافتراضي.
// rich text
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
void main() { runApp(MyApp()); }
class MyApp extends StatelessWidget {
@override
Widget build(BuildContext context) {
return MaterialApp(
theme: ThemeData(
primarySwatch: Colors.blue,
),
home: MyTextPage()
);
}
}
class MyTextPage extends StatelessWidget 
{
@override
  Widget build(BuildContext context) 
  {
    return Scaffold(
      appBar: AppBar(
      title: Text("Text Widget Example")
                    ),
      body: Center(
      child: RichText(
                      text: TextSpan(
                                    text: 'Don\'t have an account?',
                                    style: TextStyle(color: Colors.black, fontSize: 20),
                                    children: <TextSpan>[
                                                          TextSpan(text: ' Sign up',
                                                          style: TextStyle(color: Colors.blueAccent , fontSize:20),
                                                          recognizer: TapGestureRecognizer()
                                                          ..onTap = () {}
                                                                    )
                                                        ]
                                  ),
                      ),
                  )
                  );

  }
}
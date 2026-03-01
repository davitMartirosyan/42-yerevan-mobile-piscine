import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        primarySwatch: Colors.blue,
      ),
      home: Ex01(),
    );
  }
}

class Ex01 extends StatefulWidget {
  const Ex01({super.key});

  @override
  State<Ex01> createState() => HomePage();
}

class HomePage extends State<Ex01> {
  String shallowText = "A Simple Text";

  void toggleText() {
    setState(() {
      if (shallowText == "Hello World") {
        shallowText = "A Simple Text";
      } else {
        shallowText = "Hello World";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Container(
              decoration: BoxDecoration(color: Color(0x00FF0000)),
              child: Text(shallowText),
            ),
            ElevatedButton(onPressed: toggleText, child: Text("Click Me")),
          ],
        ),
      ),
    );
  }
}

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
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Container(
              child: const Text('A Simple Text', style: TextStyle(color: Color(0xFF0FAF00))),
              decoration: BoxDecoration(color: Color(0x00FF0000)),
            ),
            ElevatedButton(
              onPressed: () {
                print("Button Pressed");
              },
              child: Text("Click Me"),
            ),
          ],
        ),
      ),
    );
  }
}

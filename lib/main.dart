import 'package:flutter/material.dart';
import 'package:practice_app/checkerboard.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 48, 187, 99),
        appBar: AppBar(
          title: Text(
            "Practice App",
            style: TextStyle(fontSize: 25, color: Colors.white),
          ),
          backgroundColor: const Color.fromARGB(255, 48, 127, 99),
          shadowColor: const Color.fromARGB(255, 48, 117, 99),
          elevation: 5,
        ),

        body: Checkerboard(),
      ),
    );
  }
}

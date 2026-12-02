import 'package:flutter/material.dart';
import 'package:lesson701m/auth_page.dart';
import 'package:lesson701m/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      //корневой всегда держится в памяти
      home: const MyHomePage(title: ""),
    );
  }
}


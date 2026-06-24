import 'package:flutter/material.dart';
import 'package:sqlite_project/screens/homescreen.dart';
import 'package:sqlite_project/screens/view_screen.dart';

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

      ),
      home: Homescreen()
    );
  }
}


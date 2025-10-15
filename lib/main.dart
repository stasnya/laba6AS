import 'package:flutter/material.dart';
import 'widgets/logscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stasnya`s app',
      theme: ThemeData(primarySwatch: Colors.yellow),
      home: const logScreen(),
    );
  }
}
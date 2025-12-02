import 'package:flutter/material.dart';
import 'HolaMundo.dart';
import 'tendencias.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //  title: "Mi app",
      //  home: HolaMundo(),
      initialRoute: "/",
      routes: {
        "/": (context) => const Tendencias(),
        "/EjHolaMundo": (context) => const HolaMundo(),
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_basic_session_4/home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Test Application",
      home: HomeScreen(),
    );
  }
}

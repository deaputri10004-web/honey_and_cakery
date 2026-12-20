import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const HoneyCakeryApp());
}

class HoneyCakeryApp extends StatelessWidget {
  const HoneyCakeryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Honey & Cakery',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        scaffoldBackgroundColor: const Color(0xFFFFF8F0),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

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
        useMaterial3: true,
        primarySwatch: Colors.brown,
        scaffoldBackgroundColor: const Color(0xFFFFF8F0),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.brown,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

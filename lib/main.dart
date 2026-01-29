import 'package:flutter/material.dart'; // Verified push
import 'src/home_screen.dart';

void main() {
  runApp(const GimBooksApp());
}

class GimBooksApp extends StatelessWidget {
  const GimBooksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GimBooks Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFFFFD700), // Gold/Yellow
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFFD700)),
        useMaterial3: true,
        fontFamily: 'Roboto', // Default, but explicit is good
      ),
      home: const HomeScreen(),
    );
  }
}

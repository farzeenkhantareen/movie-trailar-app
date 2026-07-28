import 'package:flutter/material.dart';

import 'screens/main_layout.dart';

void main() {
  runApp(const MovieApp());
}

class MovieApp extends StatelessWidget {
  const MovieApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Booking App',
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF6F6FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF6F6FA),
          foregroundColor: Color(0xFF202C43),
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const MainLayout(),
    );
  }
}

import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const SidraApp());
}

class SidraApp extends StatelessWidget {
  const SidraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sidra Learning',
      theme: ThemeData(
        fontFamily: 'Poppins',
        hintColor: Color(0xFF00434C),
        primaryColor: Colors.teal,
        scaffoldBackgroundColor: Colors.white,
        textTheme: GoogleFonts.plusJakartaSansTextTheme(),
      ),
      home: const HomeScreen(),
    );
  }
}

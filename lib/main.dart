import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/first_screen.dart';

void main() {
  runApp(const SeemaProApp());
}

class SeemaProApp extends StatefulWidget {
  const SeemaProApp({super.key});

  @override
  State<SeemaProApp> createState() => _SeemaProAppState();
}

class _SeemaProAppState extends State<SeemaProApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF6C63FF);
    return MaterialApp(
      title: 'Seema Bano — Personal Portfolio',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.light),
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark),
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: FirstScreen(onToggleTheme: toggleTheme, themeMode: _themeMode),
    );
  }
}










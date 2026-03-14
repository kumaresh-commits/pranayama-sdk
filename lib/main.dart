import 'package:flutter/material.dart';
import 'ui/pranayama_screen.dart';

void main() {
  runApp(const PranayamaApp());
}

class PranayamaApp extends StatelessWidget {
  const PranayamaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pranayama Breathing',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF639922),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF639922),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const PranayamaScreen(),
    );
  }
}

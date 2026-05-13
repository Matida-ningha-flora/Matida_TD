import 'package:flutter/material.dart';
import 'matida_widgets/matida_theme.dart';
import 'matida_screens/matida_home_screen.dart';

void main() {
  runApp(const MatidaApp());
}

class MatidaApp extends StatelessWidget {
  const MatidaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Matida_Tp',
      debugShowCheckedModeBanner: false,
      theme: matidaTheme(),
      home: const MatidaHomeScreen(),
    );
  }
}

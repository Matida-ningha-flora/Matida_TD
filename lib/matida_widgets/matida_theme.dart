import 'package:flutter/material.dart';

class MatidaColors {
  static const List<Color> matidaCouleurs = [
    Color(0xFF6C63FF), // violet
    Color(0xFF00BFA5), // teal
    Color(0xFFFF6B6B), // rouge
    Color(0xFFFFB300), // jaune
    Color(0xFF42A5F5), // bleu
    Color(0xFF66BB6A), // vert
  ];

  static const Color matidaPrimaire = Color(0xFF6C63FF);
  static const Color matidaFond = Color(0xFFF5F6FA);
  static const Color matidaCarte = Colors.white;
  static const Color matidaTexte = Color(0xFF2D3436);
  static const Color matidaSousTitre = Color(0xFF636E72);
}

ThemeData matidaTheme() {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: MatidaColors.matidaPrimaire),
    useMaterial3: true,
    scaffoldBackgroundColor: MatidaColors.matidaFond,
    appBarTheme: const AppBarTheme(
      backgroundColor: MatidaColors.matidaPrimaire,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: MatidaColors.matidaCarte,
    ),
  );
}

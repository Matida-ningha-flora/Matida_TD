import 'package:flutter/material.dart';
import '../matida_data/matida_data.dart';
import '../matida_widgets/matida_theme.dart';
import 'matida_chapitres/matida_corrections.dart';

class MatidaExerciceScreen extends StatelessWidget {
  final int matidaChapitreIndex;
  final int matidaExerciceIndex;

  const MatidaExerciceScreen({
    super.key,
    required this.matidaChapitreIndex,
    required this.matidaExerciceIndex,
  });

  @override
  Widget build(BuildContext context) {
    final matidaChapitre = matidaChapitres[matidaChapitreIndex];
    final matidaExo = matidaChapitre.matidaExercices[matidaExerciceIndex];
    final matidaCouleur =
        MatidaColors.matidaCouleurs[matidaChapitre.matidaCouleurIndex];
    final matidaEstTd = matidaExo.matidaType == 'td';

    final matidaTotalExos = matidaChapitre.matidaExercices.length;
    final matidaHasPrev = matidaExerciceIndex > 0;
    final matidaHasNext = matidaExerciceIndex < matidaTotalExos - 1;

    return Scaffold(
      backgroundColor: MatidaColors.matidaFond,
      appBar: AppBar(
        backgroundColor: matidaCouleur,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          matidaExo.matidaTitre,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              '${matidaExerciceIndex + 1}/$matidaTotalExos',
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badge type
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: matidaEstTd
                              ? Colors.orange
                              : matidaCouleur,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          matidaEstTd
                              ? '📋 Travail Dirigé'
                              : '💻 Exercice',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Énoncé
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: matidaCouleur.withOpacity(0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.help_outline,
                                color: matidaCouleur, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              'Énoncé',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: matidaCouleur,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          matidaExo.matidaEnonce,
                          style: const TextStyle(
                            fontSize: 14,
                            color: MatidaColors.matidaTexte,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Correction interactive
                  Row(
                    children: [
                      Icon(Icons.lightbulb, color: matidaCouleur, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Correction Interactive',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: matidaCouleur,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Widget de correction
                  matidaGetCorrection(
                    matidaChapitreIndex,
                    matidaExerciceIndex,
                    matidaCouleur,
                    context,
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          // Navigation précédent / suivant
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Color(0x1A000000),
                  blurRadius: 8,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                if (matidaHasPrev)
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MatidaExerciceScreen(
                              matidaChapitreIndex: matidaChapitreIndex,
                              matidaExerciceIndex: matidaExerciceIndex - 1,
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.arrow_back_ios, size: 14),
                      label: const Text('Précédent'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: matidaCouleur,
                        side: BorderSide(color: matidaCouleur),
                      ),
                    ),
                  ),
                if (matidaHasPrev && matidaHasNext)
                  const SizedBox(width: 12),
                if (matidaHasNext)
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MatidaExerciceScreen(
                              matidaChapitreIndex: matidaChapitreIndex,
                              matidaExerciceIndex: matidaExerciceIndex + 1,
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.arrow_forward_ios, size: 14),
                      label: const Text('Suivant'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: matidaCouleur,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

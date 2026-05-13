import 'package:flutter/material.dart';
import '../matida_data/matida_data.dart';
import '../matida_widgets/matida_theme.dart';
import 'matida_chapitre_screen.dart';

class MatidaHomeScreen extends StatelessWidget {
  const MatidaHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Matida_Tp',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${matidaChapitres.length} chapitres',
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            decoration: const BoxDecoration(
              color: MatidaColors.matidaPrimaire,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28),
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Cours Flutter & Dart',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Sélectionnez un chapitre pour voir les exercices et TD',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: matidaChapitres.length,
              itemBuilder: (context, index) {
                final matidaChapitre = matidaChapitres[index];
                final matidaCouleur =
                    MatidaColors.matidaCouleurs[matidaChapitre.matidaCouleurIndex];
                final matidaNbExos = matidaChapitre.matidaExercices
                    .where((e) => e.matidaType == 'exercice')
                    .length;
                final matidaNbTd = matidaChapitre.matidaExercices
                    .where((e) => e.matidaType == 'td')
                    .length;

                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MatidaChapitreScreen(
                        matidaIndex: index,
                      ),
                    ),
                  ),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: matidaCouleur.withOpacity(0.15),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 6,
                          height: 90,
                          decoration: BoxDecoration(
                            color: matidaCouleur,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(16),
                              bottomLeft: Radius.circular(16),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: matidaCouleur.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Center(
                              child: Text(
                                '${index + 1}',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: matidaCouleur,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  matidaChapitre.matidaTitre,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: MatidaColors.matidaTexte,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  matidaChapitre.matidaDescription,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: MatidaColors.matidaSousTitre,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    _matidaChip(
                                        '$matidaNbExos Exercice${matidaNbExos > 1 ? 's' : ''}',
                                        matidaCouleur),
                                    if (matidaNbTd > 0) ...[
                                      const SizedBox(width: 6),
                                      _matidaChip(
                                          '$matidaNbTd TD', Colors.orange),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                            color: matidaCouleur,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _matidaChip(String matidaLabel, Color matidaCouleur) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: matidaCouleur.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        matidaLabel,
        style: TextStyle(
          fontSize: 11,
          color: matidaCouleur,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

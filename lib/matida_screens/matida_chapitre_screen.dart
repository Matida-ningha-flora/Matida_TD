import 'package:flutter/material.dart';
import '../matida_data/matida_data.dart';
import '../matida_widgets/matida_theme.dart';
import 'matida_exercice_screen.dart';

class MatidaChapitreScreen extends StatelessWidget {
  final int matidaIndex;
  const MatidaChapitreScreen({super.key, required this.matidaIndex});

  @override
  Widget build(BuildContext context) {
    final matidaChapitre = matidaChapitres[matidaIndex];
    final matidaCouleur =
        MatidaColors.matidaCouleurs[matidaChapitre.matidaCouleurIndex];

    return Scaffold(
      backgroundColor: MatidaColors.matidaFond,
      appBar: AppBar(
        backgroundColor: matidaCouleur,
        title: Text(
          matidaChapitre.matidaTitre,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            decoration: BoxDecoration(
              color: matidaCouleur,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Text(
              matidaChapitre.matidaDescription,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: matidaChapitre.matidaExercices.length,
              itemBuilder: (context, i) {
                final matidaExo = matidaChapitre.matidaExercices[i];
                final matidaEstTd = matidaExo.matidaType == 'td';
                final matidaIcone =
                    matidaEstTd ? Icons.assignment : Icons.code;
                final matidaBadgeCouleur =
                    matidaEstTd ? Colors.orange : matidaCouleur;

                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MatidaExerciceScreen(
                        matidaChapitreIndex: matidaIndex,
                        matidaExerciceIndex: i,
                      ),
                    ),
                  ),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: matidaBadgeCouleur.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            matidaIcone,
                            color: matidaBadgeCouleur,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    matidaExo.matidaTitre,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                      color: MatidaColors.matidaTexte,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: matidaBadgeCouleur.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      matidaEstTd ? 'TD' : 'EX',
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: matidaBadgeCouleur,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                matidaExo.matidaEnonce,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: MatidaColors.matidaSousTitre,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 14,
                          color: matidaCouleur,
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
}

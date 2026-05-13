import 'package:flutter/material.dart';
import '../../matida_models/matida_models.dart';
import '../../matida_widgets/matida_widgets.dart';

// Routeur principal — renvoie la bonne correction
Widget matidaGetCorrection(
  int matidaChapIndex,
  int matidaExoIndex,
  Color matidaCouleur,
  BuildContext context,
) {
  switch (matidaChapIndex) {
    case 0:
      switch (matidaExoIndex) {
        case 0:
          return MatidaCorrection1_1(matidaCouleur: matidaCouleur);
        case 1:
          return MatidaCorrection1_2(matidaCouleur: matidaCouleur);
        case 2:
          return MatidaCorrection1_3(matidaCouleur: matidaCouleur);
        case 3:
          return MatidaCorrectionTD1(matidaCouleur: matidaCouleur);
      }
    case 1:
      switch (matidaExoIndex) {
        case 0:
          return const MatidaCorrection2_1();
        case 1:
          return const MatidaCorrection2_2();
        case 2:
          return const MatidaCorrectionTD2();
      }
    case 2:
      switch (matidaExoIndex) {
        case 0:
          return MatidaCorrection3_1(matidaCouleur: matidaCouleur);
        case 1:
          return MatidaCorrection3_2(matidaCouleur: matidaCouleur);
        case 2:
          return MatidaCorrectionTD3(matidaCouleur: matidaCouleur);
      }
    case 3:
      return const MatidaCorrection4_1();
    case 4:
      return const MatidaCorrection5_1();
    case 5:
      return MatidaCorrection6_1(matidaCouleur: matidaCouleur);
  }
  return const SizedBox();
}

// ─────────────────────────────────────────────────────────────────────────────
// CHAPITRE 1
// ─────────────────────────────────────────────────────────────────────────────

class MatidaCorrection1_1 extends StatelessWidget {
  final Color matidaCouleur;
  const MatidaCorrection1_1({super.key, required this.matidaCouleur});

  @override
  Widget build(BuildContext context) {
    final matidaFrameworks = [
      {
        'nom': 'Android Natif',
        'lang': 'Kotlin / Java',
        'avantages': 'Performances maximales, accès total aux APIs',
        'inconvenients': 'Code non réutilisable iOS',
        'couleur': Colors.green,
      },
      {
        'nom': 'iOS Natif',
        'lang': 'Swift / Obj-C',
        'avantages': 'Expérience utilisateur optimale Apple',
        'inconvenients': 'Code non réutilisable Android',
        'couleur': Colors.blue,
      },
      {
        'nom': 'React Native',
        'lang': 'JavaScript',
        'avantages': 'Code partagé 70–80%, communauté large',
        'inconvenients': 'Bridge JS-natif = latences',
        'couleur': Colors.cyan,
      },
      {
        'nom': 'Flutter',
        'lang': 'Dart',
        'avantages': 'Rendu propre, code 100% partagé, rapide',
        'inconvenients': 'Dart moins connu, taille APK plus grande',
        'couleur': matidaCouleur,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final matidaFw in matidaFrameworks)
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: (matidaFw['couleur'] as Color).withOpacity(0.4),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: (matidaFw['couleur'] as Color).withOpacity(0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        matidaFw['nom'] as String,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: matidaFw['couleur'] as Color,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      matidaFw['lang'] as String,
                      style: const TextStyle(
                          fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.check_circle,
                        color: Colors.green, size: 14),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        matidaFw['avantages'] as String,
                        style:
                            const TextStyle(fontSize: 12, color: Colors.black87),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.cancel, color: Colors.red, size: 14),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        matidaFw['inconvenients'] as String,
                        style:
                            const TextStyle(fontSize: 12, color: Colors.black87),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class MatidaCorrection1_2 extends StatelessWidget {
  final Color matidaCouleur;
  const MatidaCorrection1_2({super.key, required this.matidaCouleur});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MatidaInfoCard(
          matidaTitre: 'Rendu Natif (React Native)',
          matidaContenu:
              'Traduit les composants JS en composants natifs de la plateforme (UIView sur iOS, View sur Android). '
              'Le "bridge" entre JS et natif peut causer des latences lors d\'animations complexes.',
          matidaCouleur: Colors.cyan,
          matidaIcone: Icons.phone_android,
        ),
        MatidaInfoCard(
          matidaTitre: 'Rendu Personnalisé Flutter (Skia / Impeller)',
          matidaContenu:
              'Flutter dessine TOUT lui-même pixel par pixel via son propre moteur graphique. '
              'Aucun pont natif → performances constantes sur toutes les plateformes. '
              'Impeller (nouveau moteur) pré-compile les shaders pour éliminer les saccades.',
          matidaCouleur: matidaCouleur,
          matidaIcone: Icons.brush,
        ),
        MatidaCodeBlock(
          matidaCode:
              '// Flutter utilise Skia/Impeller pour dessiner\n'
              '// Chaque widget = instruction de dessin sur un Canvas\n'
              'Canvas.drawRect(...);\n'
              'Canvas.drawText(...);\n'
              '// Résultat : même rendu sur iOS, Android, Web, Desktop',
        ),
      ],
    );
  }
}

class MatidaCorrection1_3 extends StatelessWidget {
  final Color matidaCouleur;
  const MatidaCorrection1_3({super.key, required this.matidaCouleur});

  @override
  Widget build(BuildContext context) {
    final matidaEtapes = [
      {'num': '1', 'titre': 'Télécharger Flutter SDK', 'desc': 'flutter.dev → Download SDK'},
      {'num': '2', 'titre': 'Extraire et configurer PATH', 'desc': 'export PATH="\$PATH:/flutter/bin"'},
      {'num': '3', 'titre': 'Installer Android Studio', 'desc': 'Avec Android SDK & émulateur'},
      {'num': '4', 'titre': 'flutter doctor', 'desc': 'Vérifier les dépendances manquantes'},
      {'num': '5', 'titre': 'Créer un projet', 'desc': 'flutter create mon_app'},
      {'num': '6', 'titre': 'Lancer', 'desc': 'flutter run'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final matidaEtape in matidaEtapes)
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: matidaCouleur.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: matidaCouleur,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      matidaEtape['num']!,
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        matidaEtape['titre']!,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                      Text(
                        matidaEtape['desc']!,
                        style: const TextStyle(
                            fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class MatidaCorrectionTD1 extends StatelessWidget {
  final Color matidaCouleur;
  const MatidaCorrectionTD1({super.key, required this.matidaCouleur});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MatidaInfoCard(
          matidaTitre: 'Contexte de la startup',
          matidaContenu:
              'Budget limité + équipe JavaScript → La priorité est la productivité et le coût de développement.',
          matidaCouleur: Colors.orange,
          matidaIcone: Icons.business,
        ),
        MatidaInfoCard(
          matidaTitre: '❌ Natif Android + iOS — Déconseillé',
          matidaContenu:
              'Deux équipes séparées, deux bases de code → coût doublé. '
              'Impossible avec budget limité.',
          matidaCouleur: Colors.red,
          matidaIcone: Icons.cancel,
        ),
        MatidaInfoCard(
          matidaTitre: '✅ React Native — Bonne option',
          matidaContenu:
              'L\'équipe JS peut l\'adopter rapidement. '
              'Code partagé ~80%. Écosystème npm disponible. '
              'Recommandé si l\'app est simple et utilise beaucoup d\'APIs web.',
          matidaCouleur: Colors.blue,
          matidaIcone: Icons.recommend,
        ),
        MatidaInfoCard(
          matidaTitre: '⭐ Flutter — Meilleure option long terme',
          matidaContenu:
              'Performances supérieures, code 100% partagé sur 6 plateformes. '
              'Courbe d\'apprentissage Dart acceptable (2-3 semaines). '
              'Recommandé si l\'app a des animations ou une UI riche.',
          matidaCouleur: matidaCouleur,
          matidaIcone: Icons.star,
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: matidaCouleur.withOpacity(0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: matidaCouleur.withOpacity(0.3)),
          ),
          child: const Text(
            '📋 Conclusion : Pour une startup avec budget limité, Flutter est recommandé '
            'pour sa productivité (1 codebase = iOS + Android + Web) et ses performances. '
            'L\'investissement initial en apprentissage Dart est compensé par la réduction '
            'des coûts de maintenance à long terme.',
            style: TextStyle(fontSize: 13, height: 1.6),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CHAPITRE 2
// ─────────────────────────────────────────────────────────────────────────────

class MatidaCorrection2_1 extends StatefulWidget {
  const MatidaCorrection2_1({super.key});
  @override
  State<MatidaCorrection2_1> createState() => _MatidaCorrection2_1State();
}

class _MatidaCorrection2_1State extends State<MatidaCorrection2_1> {
  final List<int> matidaNombres = [12, 45, 7, 89, 34, 23, 56, 78, 11, 90];
  final TextEditingController matidaController = TextEditingController();

  int get matidaSomme => matidaNombres.fold(0, (a, b) => a + b);
  double get matidaMoyenne =>
      matidaNombres.isEmpty ? 0 : matidaSomme / matidaNombres.length;
  int get matidaMin => matidaNombres.isEmpty ? 0 : matidaNombres.reduce((a, b) => a < b ? a : b);
  int get matidaMax => matidaNombres.isEmpty ? 0 : matidaNombres.reduce((a, b) => a > b ? a : b);

  void matidaAjouter() {
    final matidaVal = int.tryParse(matidaController.text);
    if (matidaVal != null) {
      setState(() {
        matidaNombres.add(matidaVal);
        matidaController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Stats
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 2.2,
          children: [
            _matidaStat('Somme', '$matidaSomme', Colors.blue),
            _matidaStat('Moyenne', matidaMoyenne.toStringAsFixed(1), Colors.green),
            _matidaStat('Minimum', '$matidaMin', Colors.orange),
            _matidaStat('Maximum', '$matidaMax', Colors.purple),
          ],
        ),
        const SizedBox(height: 12),
        // Liste
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E2E),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Wrap(
            spacing: 8,
            runSpacing: 6,
            children: matidaNombres
                .map((n) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.blue.withOpacity(0.4)),
                      ),
                      child: Text(
                        '$n',
                        style: const TextStyle(
                            color: Colors.white, fontSize: 13),
                      ),
                    ))
                .toList(),
          ),
        ),
        const SizedBox(height: 12),
        // Ajouter un nombre
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: matidaController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Ajouter un nombre...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 10),
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: matidaAjouter,
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white),
              child: const Text('Ajouter'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const MatidaCodeBlock(
          matidaCode:
              'List<int> nombres = [12, 45, 7, 89, 34];\n\n'
              'int somme = nombres.fold(0, (a, b) => a + b);\n'
              'double moyenne = somme / nombres.length;\n'
              'int min = nombres.reduce((a, b) => a < b ? a : b);\n'
              'int max = nombres.reduce((a, b) => a > b ? a : b);\n\n'
              'print("Somme: \$somme");\n'
              'print("Moyenne: \$moyenne");\n'
              'print("Min: \$min | Max: \$max");',
        ),
      ],
    );
  }

  Widget _matidaStat(String matidaLabel, String matidaVal, Color matidaC) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: matidaC.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: matidaC.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(matidaVal,
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: matidaC)),
          Text(matidaLabel,
              style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }
}

class MatidaCorrection2_2 extends StatefulWidget {
  const MatidaCorrection2_2({super.key});
  @override
  State<MatidaCorrection2_2> createState() => _MatidaCorrection2_2State();
}

class _MatidaCorrection2_2State extends State<MatidaCorrection2_2> {
  final MatidaCompteBancaire matidaCompte = MatidaCompteBancaire(
    matidaTitulaire: 'Matida',
    matidaSolde: 50000,
  );
  final TextEditingController matidaController = TextEditingController();
  String matidaMessage = '';

  void matidaDeposer() {
    final matidaMontant = double.tryParse(matidaController.text);
    if (matidaMontant != null && matidaMontant > 0) {
      setState(() {
        matidaCompte.matidaDeposer(matidaMontant);
        matidaMessage = '✅ Dépôt de ${matidaMontant.toStringAsFixed(0)} FCFA effectué';
        matidaController.clear();
      });
    }
  }

  void matidaRetirer() {
    final matidaMontant = double.tryParse(matidaController.text);
    if (matidaMontant != null && matidaMontant > 0) {
      setState(() {
        final matidaOk = matidaCompte.matidaRetirer(matidaMontant);
        matidaMessage = matidaOk
            ? '✅ Retrait de ${matidaMontant.toStringAsFixed(0)} FCFA effectué'
            : '❌ Solde insuffisant !';
        matidaController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Carte bancaire
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF00BFA5), Color(0xFF00897B)],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('COMPTE BANCAIRE',
                  style: TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                      letterSpacing: 2)),
              const SizedBox(height: 8),
              Text(
                matidaCompte.matidaTitulaire.toUpperCase(),
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                '${matidaCompte.matidaSolde.toStringAsFixed(0)} FCFA',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        // Saisie montant
        TextField(
          controller: matidaController,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            hintText: 'Montant en FCFA...',
            border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: matidaDeposer,
                icon: const Icon(Icons.add),
                label: const Text('Déposer'),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: matidaRetirer,
                icon: const Icon(Icons.remove),
                label: const Text('Retirer'),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white),
              ),
            ),
          ],
        ),
        if (matidaMessage.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(matidaMessage,
              style: TextStyle(
                  color: matidaMessage.startsWith('✅')
                      ? Colors.green
                      : Colors.red,
                  fontWeight: FontWeight.w600)),
        ],
        const SizedBox(height: 12),
        // Historique
        if (matidaCompte.matidaHistorique.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Historique',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              for (int i = matidaCompte.matidaHistorique.length - 1;
                  i >= 0 && i >= matidaCompte.matidaHistorique.length - 5;
                  i--)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    matidaCompte.matidaHistorique[i],
                    style: TextStyle(
                      color: matidaCompte.matidaHistorique[i].startsWith('+')
                          ? Colors.green
                          : Colors.red,
                      fontSize: 13,
                    ),
                  ),
                ),
            ],
          ),
        const MatidaCodeBlock(
          matidaCode:
              'class CompteBancaire {\n'
              '  String titulaire;\n'
              '  double solde;\n\n'
              '  void deposer(double montant) {\n'
              '    solde += montant;\n'
              '  }\n\n'
              '  bool retirer(double montant) {\n'
              '    if (montant > solde) return false;\n'
              '    solde -= montant;\n'
              '    return true;\n'
              '  }\n'
              '}',
        ),
      ],
    );
  }
}

class MatidaCorrectionTD2 extends StatefulWidget {
  const MatidaCorrectionTD2({super.key});
  @override
  State<MatidaCorrectionTD2> createState() => _MatidaCorrectionTD2State();
}

class _MatidaCorrectionTD2State extends State<MatidaCorrectionTD2> {
  final List<MatidaEtudiant> matidaEtudiants = [
    MatidaEtudiant(matidaNom: 'Alice', matidaNote: 16.5),
    MatidaEtudiant(matidaNom: 'Bob', matidaNote: 12.0),
    MatidaEtudiant(matidaNom: 'Claire', matidaNote: 18.0),
    MatidaEtudiant(matidaNom: 'David', matidaNote: 9.5),
    MatidaEtudiant(matidaNom: 'Eva', matidaNote: 14.0),
  ];
  final TextEditingController matidaNomCtrl = TextEditingController();
  final TextEditingController matidaNoteCtrl = TextEditingController();
  String matidaRecherche = '';

  List<MatidaEtudiant> get matidaFiltres => matidaEtudiants
      .where((e) =>
          e.matidaNom.toLowerCase().contains(matidaRecherche.toLowerCase()))
      .toList()
    ..sort((a, b) => b.matidaNote.compareTo(a.matidaNote));

  double get matidaMoyenneGenerale =>
      matidaEtudiants.isEmpty
          ? 0
          : matidaEtudiants.map((e) => e.matidaNote).reduce((a, b) => a + b) /
              matidaEtudiants.length;

  void matidaAjouterEtudiant() {
    final matidaNom = matidaNomCtrl.text.trim();
    final matidaNote = double.tryParse(matidaNoteCtrl.text);
    if (matidaNom.isNotEmpty && matidaNote != null) {
      setState(() {
        matidaEtudiants
            .add(MatidaEtudiant(matidaNom: matidaNom, matidaNote: matidaNote));
        matidaNomCtrl.clear();
        matidaNoteCtrl.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Moyenne générale
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.teal.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.teal.withOpacity(0.3)),
          ),
          child: Row(
            children: [
              const Icon(Icons.school, color: Colors.teal),
              const SizedBox(width: 10),
              Text(
                'Moyenne générale : ${matidaMoyenneGenerale.toStringAsFixed(2)}/20',
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.teal),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        // Recherche
        TextField(
          decoration: InputDecoration(
            hintText: 'Rechercher un étudiant...',
            prefixIcon: const Icon(Icons.search),
            border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
          onChanged: (val) => setState(() => matidaRecherche = val),
        ),
        const SizedBox(height: 10),
        // Liste classée
        for (int i = 0; i < matidaFiltres.length; i++)
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: i == 0
                    ? Colors.amber
                    : i == 1
                        ? Colors.grey
                        : i == 2
                            ? const Color(0xFFCD7F32)
                            : Colors.transparent,
                width: i < 3 ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                Text(
                  i == 0 ? '🥇' : i == 1 ? '🥈' : i == 2 ? '🥉' : '${i + 1}.',
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    matidaFiltres[i].matidaNom,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: matidaFiltres[i].matidaNote >= 10
                        ? Colors.green.withOpacity(0.15)
                        : Colors.red.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${matidaFiltres[i].matidaNote}/20',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: matidaFiltres[i].matidaNote >= 10
                          ? Colors.green
                          : Colors.red,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 10),
        // Ajouter étudiant
        const Text('Ajouter un étudiant',
            style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: TextField(
                controller: matidaNomCtrl,
                decoration: InputDecoration(
                  hintText: 'Nom',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 10),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: matidaNoteCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Note',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 10),
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: matidaAjouterEtudiant,
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white),
              child: const Icon(Icons.add),
            ),
          ],
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CHAPITRE 3
// ─────────────────────────────────────────────────────────────────────────────

class MatidaCorrection3_1 extends StatelessWidget {
  final Color matidaCouleur;
  const MatidaCorrection3_1({super.key, required this.matidaCouleur});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Carte profil
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                  color: Color(0x1A000000), blurRadius: 10, offset: Offset(0, 4))
            ],
          ),
          child: Column(
            children: [
              CircleAvatar(
                radius: 36,
                backgroundColor: matidaCouleur.withOpacity(0.15),
                child: Text(
                  'M',
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: matidaCouleur),
                ),
              ),
              const SizedBox(height: 10),
              const Text('Matida Dev',
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              const Text('Développeur Flutter Senior',
                  style: TextStyle(color: Colors.grey, fontSize: 13)),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _matidaStatProfil('42', 'Posts'),
                  Container(
                      height: 30,
                      width: 1,
                      color: Colors.grey.shade200),
                  _matidaStatProfil('1.2k', 'Abonnés'),
                  Container(
                      height: 30,
                      width: 1,
                      color: Colors.grey.shade200),
                  _matidaStatProfil('310', 'Abonnements'),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                          backgroundColor: matidaCouleur,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10))),
                      child: const Text('Suivre'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                          foregroundColor: matidaCouleur,
                          side: BorderSide(color: matidaCouleur),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10))),
                      child: const Text('Message'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const MatidaCodeBlock(
          matidaCode:
              'Column(\n'
              '  children: [\n'
              '    CircleAvatar(radius: 36, child: Text("M")),\n'
              '    Text("Matida Dev"),\n'
              '    Row(\n'
              '      children: [\n'
              '        ElevatedButton(child: Text("Suivre"), ...),\n'
              '        OutlinedButton(child: Text("Message"), ...),\n'
              '      ],\n'
              '    ),\n'
              '  ],\n'
              ')',
        ),
      ],
    );
  }

  Widget _matidaStatProfil(String matidaVal, String matidaLabel) {
    return Column(
      children: [
        Text(matidaVal,
            style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 16)),
        Text(matidaLabel,
            style: const TextStyle(color: Colors.grey, fontSize: 11)),
      ],
    );
  }
}

class MatidaCorrection3_2 extends StatelessWidget {
  final Color matidaCouleur;
  const MatidaCorrection3_2({super.key, required this.matidaCouleur});

  @override
  Widget build(BuildContext context) {
    final matidaArticles = [
      {
        'titre': 'Flutter 3.0 — Nouvelles fonctionnalités',
        'desc': 'Support complet de Material 3, Impeller sur iOS, performances améliorées.',
        'icon': Icons.flutter_dash,
        'couleur': Colors.blue,
      },
      {
        'titre': 'Dart null safety expliqué',
        'desc': 'Comment le null safety de Dart permet d\'éviter les erreurs à runtime.',
        'icon': Icons.security,
        'couleur': Colors.green,
      },
      {
        'titre': 'State Management : Provider vs Riverpod',
        'desc': 'Comparaison détaillée pour choisir la bonne solution de gestion d\'état.',
        'icon': Icons.compare_arrows,
        'couleur': Colors.orange,
      },
    ];

    return Column(
      children: [
        for (final matidaArticle in matidaArticles)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: const [
                BoxShadow(
                    color: Color(0x0F000000),
                    blurRadius: 8,
                    offset: Offset(0, 3))
              ],
            ),
            child: Column(
              children: [
                Container(
                  height: 80,
                  decoration: BoxDecoration(
                    color: (matidaArticle['couleur'] as Color).withOpacity(0.15),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(14),
                      topRight: Radius.circular(14),
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      matidaArticle['icon'] as IconData,
                      size: 40,
                      color: matidaArticle['couleur'] as Color,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        matidaArticle['titre'] as String,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        matidaArticle['desc'] as String,
                        style: const TextStyle(
                            fontSize: 12, color: Colors.grey, height: 1.4),
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: matidaArticle['couleur'] as Color,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text('Lire', style: TextStyle(fontSize: 12)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        const MatidaCodeBlock(
          matidaCode:
              'Card(\n'
              '  child: Column(children: [\n'
              '    Image.network(url, height: 150, fit: BoxFit.cover),\n'
              '    ListTile(\n'
              '      title: Text("Titre"),\n'
              '      subtitle: Text("Description"),\n'
              '    ),\n'
              '    ElevatedButton(child: Text("Lire")),\n'
              '  ]),\n'
              ')',
        ),
      ],
    );
  }
}

class MatidaCorrectionTD3 extends StatefulWidget {
  final Color matidaCouleur;
  const MatidaCorrectionTD3({super.key, required this.matidaCouleur});
  @override
  State<MatidaCorrectionTD3> createState() => _MatidaCorrectionTD3State();
}

class _MatidaCorrectionTD3State extends State<MatidaCorrectionTD3> {
  final List<Map<String, dynamic>> matidaPrevisions = [
    {'jour': 'Lun', 'temp': 28, 'icon': Icons.wb_sunny, 'couleur': Colors.orange},
    {'jour': 'Mar', 'temp': 25, 'icon': Icons.cloud, 'couleur': Colors.grey},
    {'jour': 'Mer', 'temp': 22, 'icon': Icons.grain, 'couleur': Colors.blue},
    {'jour': 'Jeu', 'temp': 27, 'icon': Icons.wb_cloudy, 'couleur': Colors.blueGrey},
    {'jour': 'Ven', 'temp': 30, 'icon': Icons.wb_sunny, 'couleur': Colors.orange},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Météo principale
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              const Text(
                'Yaoundé, Cameroun',
                style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    letterSpacing: 1),
              ),
              const SizedBox(height: 10),
              const Icon(Icons.wb_sunny, size: 64, color: Colors.amber),
              const SizedBox(height: 10),
              const Text(
                '28°C',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 52,
                    fontWeight: FontWeight.bold),
              ),
              const Text(
                'Ensoleillé',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _matidaInfoMeteo(Icons.water_drop, '78%', 'Humidité'),
                  _matidaInfoMeteo(Icons.air, '15 km/h', 'Vent'),
                  _matidaInfoMeteo(Icons.visibility, '10 km', 'Visibilité'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        // Prévisions horizontales
        SizedBox(
          height: 90,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: matidaPrevisions.length,
            itemBuilder: (context, i) {
              final matidaP = matidaPrevisions[i];
              return Container(
                width: 72,
                margin: const EdgeInsets.only(right: 10),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                        color: Color(0x0F000000), blurRadius: 6)
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      matidaP['jour'] as String,
                      style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                          fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Icon(matidaP['icon'] as IconData,
                        color: matidaP['couleur'] as Color, size: 22),
                    const SizedBox(height: 4),
                    Text(
                      '${matidaP['temp']}°',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        const MatidaCodeBlock(
          matidaCode:
              'Container(\n'
              '  decoration: BoxDecoration(\n'
              '    gradient: LinearGradient(\n'
              '      colors: [Colors.blue, Colors.lightBlue],\n'
              '    ),\n'
              '  ),\n'
              '  child: Column(children: [\n'
              '    Text("28°C", style: TextStyle(fontSize: 52)),\n'
              '    ListView.builder(\n'
              '      scrollDirection: Axis.horizontal,\n'
              '      itemCount: 5,\n'
              '      itemBuilder: (ctx, i) => CarteJour(...),\n'
              '    ),\n'
              '  ]),\n'
              ')',
        ),
      ],
    );
  }

  Widget _matidaInfoMeteo(IconData matidaIcon, String matidaVal, String matidaLabel) {
    return Column(
      children: [
        Icon(matidaIcon, color: Colors.white70, size: 20),
        const SizedBox(height: 4),
        Text(matidaVal,
            style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13)),
        Text(matidaLabel,
            style:
                const TextStyle(color: Colors.white60, fontSize: 10)),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CHAPITRE 4
// ─────────────────────────────────────────────────────────────────────────────

class MatidaCorrection4_1 extends StatefulWidget {
  const MatidaCorrection4_1({super.key});
  @override
  State<MatidaCorrection4_1> createState() => _MatidaCorrection4_1State();
}

class _MatidaCorrection4_1State extends State<MatidaCorrection4_1> {
  List<String> matidaItems = [
    'Flutter Widget',
    'Dart Language',
    'State Management',
    'Navigation',
    'Firebase',
    'Animations',
  ];

  void matidaSupprimerItem(int matidaIndex) {
    final matidaNom = matidaItems[matidaIndex];
    setState(() => matidaItems.removeAt(matidaIndex));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$matidaNom supprimé'),
        backgroundColor: Colors.red.shade700,
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'ANNULER',
          textColor: Colors.white,
          onPressed: () {
            setState(() => matidaItems.insert(matidaIndex, matidaNom));
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${matidaItems.length} item${matidaItems.length > 1 ? 's' : ''}',
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
        const SizedBox(height: 8),
        if (matidaItems.isEmpty)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Text('Liste vide !',
                  style: TextStyle(color: Colors.grey)),
            ),
          )
        else
          Column(
            children: List.generate(
              matidaItems.length,
              (i) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.amber.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text('${i + 1}',
                            style: const TextStyle(
                                color: Colors.amber,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        matidaItems[i],
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline,
                          color: Colors.red),
                      onPressed: () => matidaSupprimerItem(i),
                      tooltip: 'Supprimer',
                    ),
                  ],
                ),
              ),
            ),
          ),
        const SizedBox(height: 12),
        const MatidaCodeBlock(
          matidaCode:
              'ListView.builder(\n'
              '  itemCount: items.length,\n'
              '  itemBuilder: (context, index) {\n'
              '    return ListTile(\n'
              '      title: Text(items[index]),\n'
              '      trailing: IconButton(\n'
              '        icon: Icon(Icons.delete),\n'
              '        onPressed: () {\n'
              '          setState(() => items.removeAt(index));\n'
              '          ScaffoldMessenger.of(context)\n'
              '            .showSnackBar(SnackBar(\n'
              '              content: Text("Supprimé"),\n'
              '            ));\n'
              '        },\n'
              '      ),\n'
              '    );\n'
              '  },\n'
              ')',
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CHAPITRE 5
// ─────────────────────────────────────────────────────────────────────────────

class MatidaCorrection5_1 extends StatefulWidget {
  const MatidaCorrection5_1({super.key});
  @override
  State<MatidaCorrection5_1> createState() => _MatidaCorrection5_1State();
}

class _MatidaCorrection5_1State extends State<MatidaCorrection5_1> {
  int matidaEcranActuel = 0;
  String? matidaProduitSelectionne;

  final List<Map<String, String>> matidaProduits = [
    {'nom': 'Flutter Book', 'prix': '15 000 FCFA', 'desc': 'Le guide complet Flutter 3.0'},
    {'nom': 'Dart Course', 'prix': '10 000 FCFA', 'desc': 'Maîtriser Dart en 30 jours'},
    {'nom': 'UI Kit', 'prix': '25 000 FCFA', 'desc': '200+ composants Flutter prêts à l\'emploi'},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Barre de navigation simulée
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF42A5F5).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.home, color: Color(0xFF42A5F5), size: 16),
              const SizedBox(width: 4),
              Text(
                matidaEcranActuel == 0
                    ? 'Accueil'
                    : matidaEcranActuel == 1
                        ? 'Liste des produits'
                        : 'Détail : $matidaProduitSelectionne',
                style: const TextStyle(
                    color: Color(0xFF42A5F5),
                    fontWeight: FontWeight.bold,
                    fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Écrans
        if (matidaEcranActuel == 0) _matidaEcranAccueil(),
        if (matidaEcranActuel == 1) _matidaEcranListe(),
        if (matidaEcranActuel == 2) _matidaEcranDetail(),
      ],
    );
  }

  Widget _matidaEcranAccueil() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.blue.shade100),
      ),
      child: Column(
        children: [
          const Icon(Icons.store, size: 48, color: Color(0xFF42A5F5)),
          const SizedBox(height: 10),
          const Text('Bienvenue dans la boutique',
              style:
                  TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 6),
          const Text('Découvrez nos cours Flutter & Dart',
              style: TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => setState(() => matidaEcranActuel = 1),
            icon: const Icon(Icons.list),
            label: const Text('Voir les produits'),
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF42A5F5),
                foregroundColor: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _matidaEcranListe() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.blue.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => setState(() => matidaEcranActuel = 0),
                child: const Icon(Icons.arrow_back,
                    color: Color(0xFF42A5F5)),
              ),
              const SizedBox(width: 8),
              const Text('Nos produits',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
          const SizedBox(height: 12),
          for (final matidaProduit in matidaProduits)
            GestureDetector(
              onTap: () => setState(() {
                matidaProduitSelectionne = matidaProduit['nom'];
                matidaEcranActuel = 2;
              }),
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.book, color: Color(0xFF42A5F5)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(matidaProduit['nom']!,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600)),
                    ),
                    Text(matidaProduit['prix']!,
                        style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                            fontSize: 12)),
                    const SizedBox(width: 4),
                    const Icon(Icons.arrow_forward_ios,
                        size: 12, color: Colors.grey),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _matidaEcranDetail() {
    final matidaProduit = matidaProduits
        .firstWhere((p) => p['nom'] == matidaProduitSelectionne);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.blue.shade100),
      ),
      child: Column(
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => setState(() => matidaEcranActuel = 1),
                child: const Icon(Icons.arrow_back,
                    color: Color(0xFF42A5F5)),
              ),
              const SizedBox(width: 8),
              const Text('Détail produit',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.book,
                size: 40, color: Color(0xFF42A5F5)),
          ),
          const SizedBox(height: 12),
          Text(matidaProduit['nom']!,
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(matidaProduit['prix']!,
              style: const TextStyle(
                  fontSize: 22,
                  color: Colors.green,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(matidaProduit['desc']!,
              textAlign: TextAlign.center,
              style:
                  const TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF42A5F5),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10))),
              child: const Text('Acheter maintenant'),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CHAPITRE 6
// ─────────────────────────────────────────────────────────────────────────────

class MatidaCorrection6_1 extends StatelessWidget {
  final Color matidaCouleur;
  const MatidaCorrection6_1({super.key, required this.matidaCouleur});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tableau comparatif
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            children: [
              // En-tête
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 12),
                decoration: const BoxDecoration(
                  color: Color(0xFFF5F6FA),
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(12)),
                ),
                child: const Row(
                  children: [
                    Expanded(
                        flex: 2,
                        child: Text('Critère',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12))),
                    Expanded(
                        child: Text('Firestore',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.orange,
                                fontSize: 12),
                            textAlign: TextAlign.center)),
                    Expanded(
                        child: Text('Realtime DB',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                                fontSize: 12),
                            textAlign: TextAlign.center)),
                  ],
                ),
              ),
              // Lignes
              for (final matidaLigne in _matidaTableau)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border(
                        top: BorderSide(color: Colors.grey.shade100)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                          flex: 2,
                          child: Text(matidaLigne[0],
                              style:
                                  const TextStyle(fontSize: 11))),
                      Expanded(
                          child: Text(matidaLigne[1],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.orange))),
                      Expanded(
                          child: Text(matidaLigne[2],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.blue))),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        MatidaInfoCard(
          matidaTitre: '🛍️ E-commerce → Firestore',
          matidaContenu:
              'Produits, commandes, utilisateurs → structure complexe. '
              'Requêtes filtrées (par catégorie, prix). '
              'Firestore gère la scalabilité automatiquement.',
          matidaCouleur: Colors.orange,
          matidaIcone: Icons.shopping_cart,
        ),
        MatidaInfoCard(
          matidaTitre: '💬 Messagerie → Realtime Database',
          matidaContenu:
              'Messages en temps réel avec latence ultra-faible. '
              'Structure JSON plate et simple. '
              'Synchronisation instantanée entre utilisateurs.',
          matidaCouleur: Colors.blue,
          matidaIcone: Icons.chat,
        ),
        const MatidaCodeBlock(
          matidaCode:
              '// Firestore — structure documents\n'
              'FirebaseFirestore.instance\n'
              '  .collection("produits")\n'
              '  .where("categorie", isEqualTo: "flutter")\n'
              '  .get();\n\n'
              '// Realtime DB — lecture temps réel\n'
              'FirebaseDatabase.instance\n'
              '  .ref("messages/room1")\n'
              '  .onChildAdded\n'
              '  .listen((event) { ... });',
        ),
      ],
    );
  }

  static const List<List<String>> _matidaTableau = [
    ['Structure', 'Documents/Collections', 'JSON arbre'],
    ['Requêtes', 'Avancées (filtres)', 'Limitées'],
    ['Temps réel', '✅ Oui', '✅ Oui'],
    ['Hors ligne', '✅ Oui', '✅ Oui'],
    ['Scalabilité', '⭐⭐⭐', '⭐⭐'],
    ['Prix', 'Par lecture/écriture', 'Par bande passante'],
  ];
}

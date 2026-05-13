class MatidaEtudiant {
  final String matidaNom;
  final double matidaNote;
  MatidaEtudiant({required this.matidaNom, required this.matidaNote});
}

class MatidaCompteBancaire {
  String matidaTitulaire;
  double matidaSolde;
  List<String> matidaHistorique;

  MatidaCompteBancaire({
    required this.matidaTitulaire,
    this.matidaSolde = 0.0,
    List<String>? matidaHistorique,
  }) : matidaHistorique = matidaHistorique ?? [];

  void matidaDeposer(double montant) {
    matidaSolde += montant;
    matidaHistorique.add('+ ${montant.toStringAsFixed(0)} FCFA');
  }

  bool matidaRetirer(double montant) {
    if (montant > matidaSolde) return false;
    matidaSolde -= montant;
    matidaHistorique.add('- ${montant.toStringAsFixed(0)} FCFA');
    return true;
  }
}

class MatidaChapitre {
  final String matidaTitre;
  final String matidaDescription;
  final List<MatidaExercice> matidaExercices;
  final int matidaCouleurIndex;

  const MatidaChapitre({
    required this.matidaTitre,
    required this.matidaDescription,
    required this.matidaExercices,
    required this.matidaCouleurIndex,
  });
}

class MatidaExercice {
  final String matidaTitre;
  final String matidaEnonce;
  final String matidaType; // 'exercice' ou 'td'

  const MatidaExercice({
    required this.matidaTitre,
    required this.matidaEnonce,
    required this.matidaType,
  });
}

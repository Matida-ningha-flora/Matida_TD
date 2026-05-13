import '../matida_models/matida_models.dart';

final List<MatidaChapitre> matidaChapitres = [
  MatidaChapitre(
    matidaTitre: 'Chapitre 1',
    matidaDescription: 'Introduction à Flutter & Dart',
    matidaCouleurIndex: 0,
    matidaExercices: [
      MatidaExercice(
        matidaTitre: 'Exercice 1.1',
        matidaType: 'exercice',
        matidaEnonce:
            'Listez et comparez les principaux frameworks de développement mobile (natif Android, natif iOS, React Native, Flutter). '
            'Quels sont les avantages et inconvénients de chacun ?',
      ),
      MatidaExercice(
        matidaTitre: 'Exercice 1.2',
        matidaType: 'exercice',
        matidaEnonce:
            'Expliquez la différence entre le rendu natif et le rendu personnalisé de Flutter. '
            'Pourquoi Flutter utilise-t-il son propre moteur de rendu (Skia/Impeller) ?',
      ),
      MatidaExercice(
        matidaTitre: 'Exercice 1.3',
        matidaType: 'exercice',
        matidaEnonce:
            'Décrivez les étapes d\'installation de Flutter sur votre système d\'exploitation. '
            'Quelles sont les dépendances nécessaires ?',
      ),
      MatidaExercice(
        matidaTitre: 'TD 1',
        matidaType: 'td',
        matidaEnonce:
            'Vous êtes consultant pour une startup qui veut créer une application mobile. '
            'Le budget est limité et l\'équipe maîtrise JavaScript. '
            'Rédigez une recommandation argumentée pour le choix de la technologie mobile, '
            'en comparant Flutter, React Native et le développement natif.',
      ),
    ],
  ),
  MatidaChapitre(
    matidaTitre: 'Chapitre 2',
    matidaDescription: 'Bases du langage Dart',
    matidaCouleurIndex: 1,
    matidaExercices: [
      MatidaExercice(
        matidaTitre: 'Exercice 2.1',
        matidaType: 'exercice',
        matidaEnonce:
            'Créez une liste de nombres entiers et calculez : la somme, la moyenne, le minimum et le maximum. '
            'Utilisez les collections Dart (List) et les méthodes fonctionnelles (fold, reduce).',
      ),
      MatidaExercice(
        matidaTitre: 'Exercice 2.2',
        matidaType: 'exercice',
        matidaEnonce:
            'Implémentez une classe CompteBancaire avec les attributs titulaire et solde, '
            'et les méthodes deposer(montant), retirer(montant) et afficherSolde(). '
            'La méthode retirer doit vérifier que le solde est suffisant.',
      ),
      MatidaExercice(
        matidaTitre: 'TD 2',
        matidaType: 'td',
        matidaEnonce:
            'Créez une application de gestion d\'étudiants en Dart. '
            'La classe Etudiant doit avoir : nom, prénom, notes (liste). '
            'Implémentez : ajout d\'étudiant, calcul de moyenne, classement par moyenne, '
            'recherche par nom, et affichage du tableau de bord.',
      ),
    ],
  ),
  MatidaChapitre(
    matidaTitre: 'Chapitre 3',
    matidaDescription: 'Widgets Flutter — Mise en page',
    matidaCouleurIndex: 2,
    matidaExercices: [
      MatidaExercice(
        matidaTitre: 'Exercice 3.1',
        matidaType: 'exercice',
        matidaEnonce:
            'Créez une interface avec Column, Row et Container. '
            'Affichez une carte de profil utilisateur avec : photo (CircleAvatar), nom, '
            'titre et boutons d\'action (Suivre, Message).',
      ),
      MatidaExercice(
        matidaTitre: 'Exercice 3.2',
        matidaType: 'exercice',
        matidaEnonce:
            'Réalisez une maquette d\'écran avec 3 cartes (Card widget) disposées en liste verticale. '
            'Chaque carte doit avoir une image, un titre, une description et un bouton.',
      ),
      MatidaExercice(
        matidaTitre: 'TD 3',
        matidaType: 'td',
        matidaEnonce:
            'Créez une maquette complète d\'application météo pour Yaoundé. '
            'L\'écran doit afficher : température actuelle, conditions météo, '
            'prévisions sur 5 jours (ListView horizontal), humidité, vent. '
            'Utilisez des icônes et des couleurs adaptées.',
      ),
    ],
  ),
  MatidaChapitre(
    matidaTitre: 'Chapitre 4',
    matidaDescription: 'Widgets interactifs & État',
    matidaCouleurIndex: 3,
    matidaExercices: [
      MatidaExercice(
        matidaTitre: 'Exercice 4.1',
        matidaType: 'exercice',
        matidaEnonce:
            'Créez une liste d\'items avec ListView.builder. '
            'Chaque item doit avoir un bouton "Supprimer" qui retire l\'élément de la liste '
            'et affiche un SnackBar de confirmation. '
            'Utilisez setState pour mettre à jour l\'interface.',
      ),
    ],
  ),
  MatidaChapitre(
    matidaTitre: 'Chapitre 5',
    matidaDescription: 'Navigation & Routes',
    matidaCouleurIndex: 4,
    matidaExercices: [
      MatidaExercice(
        matidaTitre: 'Exercice 5.1',
        matidaType: 'exercice',
        matidaEnonce:
            'Implémentez une navigation entre 3 écrans : '
            'Accueil → Liste de produits → Détail produit. '
            'Passez des données entre les écrans avec Navigator.push et les arguments de route. '
            'Ajoutez un bouton retour fonctionnel.',
      ),
    ],
  ),
  MatidaChapitre(
    matidaTitre: 'Chapitre 6',
    matidaDescription: 'Firebase & Base de données',
    matidaCouleurIndex: 5,
    matidaExercices: [
      MatidaExercice(
        matidaTitre: 'Exercice 6.1',
        matidaType: 'exercice',
        matidaEnonce:
            'Comparez Firebase Firestore et Firebase Realtime Database. '
            'Dans quels cas utiliser l\'un ou l\'autre ? '
            'Donnez des exemples concrets d\'utilisation pour une application de messagerie '
            'et une application de e-commerce.',
      ),
    ],
  ),
];

#!/bin/bash
# Script d'installation Matida_Tp
# Copie tous les fichiers corrigés dans ton projet existant

DEST=~/Téléchargements/Matida_Tp

echo "=== Installation Matida_Tp ==="

# Copier les fichiers dart
cp lib/main.dart "$DEST/lib/"
cp lib/matida_models/matida_models.dart "$DEST/lib/matida_models/"
cp lib/matida_data/matida_data.dart "$DEST/lib/matida_data/"
cp lib/matida_widgets/matida_theme.dart "$DEST/lib/matida_widgets/"
cp lib/matida_widgets/matida_widgets.dart "$DEST/lib/matida_widgets/"
cp lib/matida_screens/matida_home_screen.dart "$DEST/lib/matida_screens/"
cp lib/matida_screens/matida_chapitre_screen.dart "$DEST/lib/matida_screens/"
cp lib/matida_screens/matida_exercice_screen.dart "$DEST/lib/matida_screens/"

# Créer le dossier matida_chapitres si besoin
mkdir -p "$DEST/lib/matida_screens/matida_chapitres"
cp lib/matida_screens/matida_chapitres/matida_corrections.dart "$DEST/lib/matida_screens/matida_chapitres/"

# Copier pubspec.yaml
cp pubspec.yaml "$DEST/"

echo "=== Fichiers copiés ! ==="
echo ""
echo "Maintenant lance :"
echo "  cd $DEST"
echo "  flutter pub get"
echo "  flutter run -d chrome"

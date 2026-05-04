#!/bin/bash

# 🎓 Dart Demon - Script de vérification
# Ce script vérifie que tous les fichiers ont été créés correctement

echo "╔════════════════════════════════════════════════════════════╗"
echo "║         VÉRIFICATION DU PROJET DART DEMON                 ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

PROJECT_ROOT="/Users/douvewane/Desktop/Me/dart_demon"
ERRORS=0

# Fonction pour vérifier un fichier
check_file() {
    local file=$1
    local description=$2
    
    if [ -f "$PROJECT_ROOT/$file" ]; then
        echo "✅ $file"
        echo "   $description"
    else
        echo "❌ $file - MANQUANT!"
        ERRORS=$((ERRORS + 1))
    fi
}

# Fonction pour vérifier un répertoire
check_dir() {
    local dir=$1
    local description=$2
    
    if [ -d "$PROJECT_ROOT/$dir" ]; then
        echo "✅ $dir/"
        echo "   $description"
    else
        echo "❌ $dir/ - MANQUANT!"
        ERRORS=$((ERRORS + 1))
    fi
}

echo "📂 DOCUMENTATION"
echo "─────────────────────────────────────────────────────────────"
check_file "README.md" "Présentation du projet"
check_file "GUIDE.md" "Guide complet"
check_file "QUICKSTART.md" "Démarrage rapide"
check_file "RESUME.md" "Résumé du projet"
check_file "TIPS_AND_PATTERNS.md" "Astuces et patterns"
check_file "INDEX.md" "Index de navigation"
echo ""

echo "🎓 EXERCICES"
echo "─────────────────────────────────────────────────────────────"
check_file "lib/exercises/1_types.dart" "Types de données"
check_file "lib/exercises/2_collections.dart" "Collections"
check_file "lib/exercises/3_functions.dart" "Fonctions"
check_file "lib/exercises/5_poo.dart" "POO"
echo ""

echo "🏢 PROJET: GESTION DES EMPLOYÉS"
echo "─────────────────────────────────────────────────────────────"
check_file "lib/projects/employee_management/main.dart" "Point d'entrée"
check_file "lib/projects/employee_management/models/employee.dart" "Modèles"
check_file "lib/projects/employee_management/services/employee_service.dart" "Services"
check_file "lib/projects/employee_management/controllers/employee_controller.dart" "Contrôleurs"
check_file "lib/projects/employee_management/views/employee_view.dart" "Vues"
echo ""

echo "🚀 POINTS D'ENTRÉE"
echo "─────────────────────────────────────────────────────────────"
check_file "bin/exercises.dart" "Menu des exercices"
check_file "bin/employee_management.dart" "Menu du projet"
echo ""

echo "📊 RÉSUMÉ"
echo "─────────────────────────────────────────────────────────────"
echo ""

if [ $ERRORS -eq 0 ]; then
    echo "✅ SUCCÈS! Tous les fichiers sont présents."
    echo ""
    echo "📝 Pour commencer:"
    echo "   dart run bin/exercises.dart"
    echo ""
    echo "📚 Pour en savoir plus:"
    echo "   - Consulter QUICKSTART.md"
    echo "   - Lire GUIDE.md"
    echo "   - Voir INDEX.md pour navigation"
    exit 0
else
    echo "❌ ATTENTION! $ERRORS fichier(s) manquant(s)."
    exit 1
fi

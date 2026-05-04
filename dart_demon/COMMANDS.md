# 💻 Commandes Utiles - Dart Demon

Référence rapide de toutes les commandes pour utiliser Dart Demon.

## 🚀 Lancer les applications

### Exercices (Menu d'accueil)
```bash
dart run bin/exercises.dart
```

### Exercice 1: Types
```bash
dart run lib/exercises/1_types.dart
```

### Exercice 2: Collections
```bash
dart run lib/exercises/2_collections.dart
```

### Exercice 3: Fonctions
```bash
dart run lib/exercises/3_functions.dart
```

### Exercice 4: POO
```bash
dart run lib/exercises/5_poo.dart
```

### Projet: Gestion des employés
```bash
dart run bin/employee_management.dart
```

---

## 📖 Consulter la documentation

### Démarrage rapide (30 sec - 3h)
```bash
cat QUICKSTART.md
open QUICKSTART.md  # macOS
```

### Guide complet
```bash
cat GUIDE.md
open GUIDE.md  # macOS
```

### Résumé du projet
```bash
cat RESUME.md
open RESUME.md  # macOS
```

### Astuces et patterns
```bash
cat TIPS_AND_PATTERNS.md
open TIPS_AND_PATTERNS.md  # macOS
```

### Index de navigation
```bash
cat INDEX.md
open INDEX.md  # macOS
```

---

## 🔧 Vérifier le projet

### Vérifier que tous les fichiers sont présents
```bash
bash check_project.sh
```

### Lister tous les fichiers Dart
```bash
find lib -name "*.dart" | sort
```

### Lister tous les fichiers de documentation
```bash
ls -la *.md
```

---

## 📊 Explorer la structure

### Voir la structure complète
```bash
tree -L 3 --charset ascii
```

### Voir la taille des fichiers
```bash
du -sh lib/exercises/
du -sh lib/projects/
```

### Compter les lignes de code
```bash
wc -l lib/**/*.dart
```

---

## 🎓 Parcours d'apprentissage

### Commencer par le début (2-3h)
```bash
# 1. Lire le guide rapide
cat QUICKSTART.md

# 2. Exercice 1: Types (15 min)
dart run lib/exercises/1_types.dart

# 3. Exercice 2: Collections (30 min)
dart run lib/exercises/2_collections.dart

# 4. Exercice 3: Fonctions (30 min)
dart run lib/exercises/3_functions.dart

# 5. Exercice 4: POO (30 min)
dart run lib/exercises/5_poo.dart

# 6. Lire les astuces
cat TIPS_AND_PATTERNS.md

# 7. Projet complet (30 min)
dart run bin/employee_management.dart
```

---

## 📁 Naviguer dans le projet

### Aller au dossier racine
```bash
cd /Users/douvewane/Desktop/Me/dart_demon
```

### Explorer les exercices
```bash
ls -la lib/exercises/
cat lib/exercises/1_types.dart | less
```

### Explorer le projet
```bash
ls -la lib/projects/employee_management/
ls -la lib/projects/employee_management/models/
ls -la lib/projects/employee_management/services/
ls -la lib/projects/employee_management/controllers/
ls -la lib/projects/employee_management/views/
```

---

## 📝 Modifier le code

### Ouvrir dans un éditeur
```bash
# VS Code
code .

# Vim
vim lib/exercises/1_types.dart

# Nano
nano lib/exercises/1_types.dart
```

### Voir un fichier spécifique
```bash
cat lib/exercises/1_types.dart
```

### Voir les premières lignes
```bash
head -50 lib/exercises/1_types.dart
```

### Voir les dernières lignes
```bash
tail -50 lib/exercises/1_types.dart
```

### Chercher du texte
```bash
grep -n "factory" lib/exercises/5_poo.dart
grep -n "class" lib/projects/employee_management/models/employee.dart
```

---

## 🔍 Analyser le code

### Vérifier la syntaxe Dart
```bash
dart analyze lib/exercises/1_types.dart
```

### Analyser tout le projet
```bash
dart analyze
```

### Formater le code
```bash
dart format lib/exercises/1_types.dart
```

### Formater tout
```bash
dart format .
```

---

## 🧪 Tester (optionnel)

### Lancer les tests (s'il y en a)
```bash
dart test
```

### Lancer un fichier de test spécifique
```bash
dart test test/dart_demon_test.dart
```

---

## 📦 Configuration du projet

### Voir les dépendances
```bash
cat pubspec.yaml
```

### Obtenir les dépendances
```bash
dart pub get
```

### Mettre à jour les dépendances
```bash
dart pub upgrade
```

---

## 🎯 Scénarios courants

### "Je veux apprendre les types Dart"
```bash
dart run lib/exercises/1_types.dart
```
Puis consulter: `QUICKSTART.md`

### "Je veux voir comment utiliser une List"
```bash
grep -A 10 "List<int> numbers" lib/exercises/2_collections.dart
```

### "Je veux comprendre les Factory constructors"
```bash
grep -B 2 -A 8 "factory Developer" lib/exercises/5_poo.dart
grep -B 2 -A 8 "factory Developer" lib/projects/employee_management/models/employee.dart
```

### "Je veux voir l'architecture MVC"
```bash
echo "Models:" && ls -la lib/projects/employee_management/models/
echo "Services:" && ls -la lib/projects/employee_management/services/
echo "Controllers:" && ls -la lib/projects/employee_management/controllers/
echo "Views:" && ls -la lib/projects/employee_management/views/
```

### "Je veux tester le projet complet"
```bash
dart run bin/employee_management.dart
```
Puis tester les fonctionnalités du menu.

---

## 🐛 Dépannage

### Le programme ne s'exécute pas
```bash
# Vérifier Dart
dart --version

# Analyser les erreurs
dart analyze

# Obtenir les dépendances
dart pub get
```

### Erreur de fichier non trouvé
```bash
# Vérifier les fichiers
ls -la lib/exercises/
ls -la lib/projects/employee_management/
```

### Erreur de syntaxe
```bash
# Formater le code
dart format .

# Analyser
dart analyze lib/exercises/1_types.dart
```

---

## 📊 Statistiques du projet

### Compter les fichiers
```bash
find . -name "*.dart" | wc -l
```

### Compter les lignes de code
```bash
find . -name "*.dart" -exec wc -l {} + | tail -1
```

### Compter les classes
```bash
grep -r "^class " lib/ | wc -l
```

### Compter les fonctions
```bash
grep -r "^void " lib/ | wc -l
```

---

## 🚀 Workflow rapide

```bash
# 1. Aller au projet
cd /Users/douvewane/Desktop/Me/dart_demon

# 2. Vérifier les fichiers
bash check_project.sh

# 3. Modifier un fichier
code lib/exercises/1_types.dart

# 4. Formater
dart format lib/exercises/1_types.dart

# 5. Analyser
dart analyze

# 6. Exécuter
dart run lib/exercises/1_types.dart
```

---

## 📚 Ressources rapides

### Documentation Dart officielle
```bash
# Ouvrir dans le navigateur
open https://dart.dev
```

### DartPad (pour tester rapidement)
```bash
open https://dartpad.dev
```

### Dart Language Tour
```bash
open https://dart.dev/guides/language/language-tour
```

---

## 💡 Tips Pro

### Exécuter avec arguments
```bash
dart run lib/exercises/1_types.dart -- --verbose
```

### Compiler en JavaScript
```bash
dart compile js lib/exercises/1_types.dart
```

### Compiler en binaire
```bash
dart compile exe lib/exercises/1_types.dart -o my_app
```

### Voir les temps d'exécution
```bash
time dart run lib/exercises/1_types.dart
```

---

## 📞 Aide rapide

```bash
# Aide Dart
dart help

# Aide pour une sous-commande
dart run --help

# Version de Dart
dart --version

# Informations système
dart info
```

---

**Besoin d'aide?** Consultez [INDEX.md](INDEX.md) ou [GUIDE.md](GUIDE.md)

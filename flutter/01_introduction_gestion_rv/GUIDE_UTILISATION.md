# 🚀 Guide d'Utilisation — Chapitre 1

## Avant de démarrer

### Prérequis
- ✅ Flutter SDK installé
- ✅ VS Code avec extension Flutter
- ✅ Émulateur Android/iOS configuré OU appareil physique connecté

### Vérifier que tout est OK
```bash
flutter doctor
```

---

## Lancer l'app

### Étape 1 : Aller au dossier du projet
```bash
cd /Users/douvewane/Desktop/Mobile-Dart/flutter/01_introduction_gestion_rv/gestion_rv
```

### Étape 2 : Récupérer les dépendances
```bash
flutter pub get
```

### Étape 3 : Lancer l'app
```bash
flutter run
```

### Résultat attendu
- Écran bleu avec titre "Gestion Demande de RV"
- Message de bienvenue "👋 Bienvenue !"
- Liste des fonctionnalités à venir

---

## Hot Reload & Hot Restart

### Hot Reload (rapide)
- **Raccourci** : Appuyez sur `r` dans le terminal
- **Effet** : Recharge le code SANS perdre l'état
- **Quand l'utiliser** : Après chaque modification de code UI

Exemple :
```dart
Text('Bienvenue !')  // Changez ça en
Text('Bonjour !')    // → Appuyez sur r
```

### Hot Restart (complet)
- **Raccourci** : Appuyez sur `R` dans le terminal (maj)
- **Effet** : Redémarre complètement l'app
- **Quand l'utiliser** : Après modif de main(), pubspec.yaml, ou structure majeure

---

## Débogage et Logs

### Afficher des logs
```dart
import 'package:flutter/foundation.dart';

void main() {
  if (kDebugMode) {
    print('Ceci s\'affiche en debug !');
  }
  runApp(const GestionRVApp());
}
```

### Console de débogage VS Code
- **View → Debug Console**
- Vous verrez les logs et les erreurs

---

## Fichiers Importants À Connaître

| Fichier | Rôle |
|---------|------|
| `lib/main.dart` | Code de l'app (c'est ici qu'on code) |
| `pubspec.yaml` | Dépendances et config du projet |
| `pubspec.lock` | Version exacte des dépendances (auto-généré) |
| `android/` | Code spécifique Android |
| `ios/` | Code spécifique iOS |
| `test/` | Tests unitaires |

---

## Troubleshooting

### Problème : "Device not found"
```bash
flutter devices  # Voir les appareils connectés
adb devices     # Pour Android
```

### Problème : "Pub get" échoue
```bash
flutter clean
flutter pub get
```

### Problème : L'app crash au démarrage
- Ouvrez la **Debug Console** (VS Code)
- Cherchez l'erreur (stack trace)
- Vérifiez `main.dart` pour les typos

### Problème : Changement de code non pris en compte
- Appuyez sur `R` (hot restart) au lieu de `r`
- Si ça persiste : `Ctrl+C` → `flutter run` à nouveau

---

## Format du Code

On utilise `dartfmt` pour formater :

```bash
dart format lib/main.dart
```

Ou automatiquement dans VS Code :
- **Commande Palette** → "Format Document" (`Shift+Opt+F` sur Mac)

---

## Architecture du Projet Chaque Chapitre

À partir du Chapitre 2, on organisera le code ainsi :

```
gestion_rv/
├── lib/
│   ├── main.dart
│   ├── screens/
│   │   ├── home_screen.dart
│   │   └── create_rv_screen.dart (à venir)
│   ├── models/
│   │   └── rv.dart (à venir)
│   └── widgets/
│       └── bullet_point.dart
├── test/
└── pubspec.yaml
```

---

## Conseils pour Apprendre

✅ **À faire**
- Modifiez le code et utilisez hot reload pour voir les changements
- Exécutez souvent pour tester rapidement
- Posez des questions si quelque chose n'est pas clair

❌ **À éviter**
- Ne pas comprendre le widget tree = vous serez perdu
- Oublier que Flutter rebuild quand setState() est appelé
- Copier du code sans le comprendre

---

## Prochaines étapes

1. ✅ Lancez l'app avec `flutter run`
2. ✅ Explorez la section Chapitre 1 (CHAPITRE_1.md)
3. ✅ Comprenez chaque ligne de `main.dart`
4. 📝 Essayez de modifier le texte de bienvenue
5. 🚀 Quand prêt → avancez au Chapitre 2

---

Bon courage ! 🎉

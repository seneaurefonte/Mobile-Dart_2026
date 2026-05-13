# Chapitre 1 — Introduction à Flutter & Mise en Place du Projet Fil Rouge

## 📚 Contexte & Objectifs

Vous déboutez Flutter avec une base solide en Dart. Ce chapitre pose les **fondations** :
- Comprendre la différence Dart ↔ Flutter
- Configurer l'environnement
- Découvrir l'architecture d'un projet Flutter
- Lancer votre premier projet : **"Gestion Demande de RV"**

---

## 🎯 Partie 1 : Dart vs Flutter — C'est quoi la différence ?

### Dart
- **Langage de programmation** (comme Python, Java, C++)
- Code compilé → machine exécutable
- Syntaxe : variables, fonctions, classes, async/await (vous le connaissez !)
- Utilisé aussi en back-end (serveurs)

### Flutter
- **Framework UI** basé sur Dart
- Framework = ensemble de briques prêtes à l'emploi
- Permet de créer des interfaces graphiques magnifiques
- **Une seule codebase** = fonctionne sur iOS + Android + Web + Desktop

### Le "Widget Tree" (arbre de widgets)

Un widget = composant visuel (bouton, texte, liste, etc.)

Flutter construit l'UI comme un **arbre** où chaque nœud est un widget :

```
GestionRVApp (racine)
  ├── MaterialApp
  │   ├── AppBar
  │   │   └── Text("Gestion Demande de RV")
  │   └── HomeScreen
  │       ├── Scaffold
  │       └── Center
  │           └── Column
  │               ├── Text("👋 Bienvenue !")
  │               └── ...
```

### Le Rendering Engine (Skia/Impeller)

- **Skia** = ancien moteur de dessin (2D)
- **Impeller** = nouveau moteur (plus rapide, performant)
- Flutter **ne dépend pas du système** : même code = même rendu iOS/Android
- Contrairement à React Native qui wrapp les composants natifs

---

## 🔧 Partie 2 : Structure d'un Projet Flutter

Quand vous exécutez `flutter create gestion_rv`, cela crée :

```
gestion_rv/
├── lib/                      # 👈 CODE PRINCIPAL (c'est ici qu'on code)
│   └── main.dart             # Point d'entrée
├── pubspec.yaml              # Dépendances et métadonnées du projet
├── android/                  # Code spécifique à Android
├── ios/                       # Code spécifique à iOS
├── test/                      # Tests unitaires
└── web/, windows/, macos/     # Autres plateformes
```

### `lib/main.dart` — Détail par détail

```dart
import 'package:flutter/material.dart';

// 1️⃣ POINT D'ENTRÉE
void main() {
  runApp(const GestionRVApp());
}
// - main() : fonction lancée en premier
// - runApp() : enregistre le widget principal dans Flutter


// 2️⃣ WIDGET RACINE (ROOT WIDGET)
class GestionRVApp extends StatelessWidget {
  const GestionRVApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // MaterialApp = conteneur de base pour une app Material Design
      title: 'Gestion Demande de RV',
      theme: ThemeData(
        // Thème GLOBAL de l'app
        primarySwatch: Colors.blue,  // Couleur primaire
        useMaterial3: true,           // Design moderne
      ),
      home: const HomeScreen(),  // Écran d'accueil
    );
  }
}


// 3️⃣ PREMIER ÉCRAN
class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold = structure de base d'une page
      // Fournit : appBar, body, floatingActionButton, drawer...
      appBar: AppBar(
        // La barre en haut
        title: const Text('Gestion Demande de RV'),
      ),
      body: const Center(
        // body = contenu principal
        child: Text('Bienvenue !'),
      ),
    );
  }
}
```

### `pubspec.yaml` — Les dépendances

```yaml
name: gestion_rv
description: App de gestion de rendez-vous

version: 1.0.0+1

environment:
  sdk: '>=2.19.0 <3.0.0'

dependencies:
  flutter:
    sdk: flutter

dev_dependencies:
  flutter_test:
    sdk: flutter
```

- `dependencies` = packages qu'on utilise (ex: Firebase, http, etc.)
- `dev_dependencies` = packages juste pour développer (tests, etc.)
- On utilise `flutter pub get` pour télécharger les dépendances

---

## 🎨 Partie 3 : Stateless vs Stateful Widgets

### StatelessWidget
- **Pas de state** = pas de données qui changent
- Build une seule fois
- Parfait pour afficher du contenu fixe
- ✅ Notre `HomeScreen` est stateless (pour le moment)

```dart
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text('Je ne change jamais');
  }
}
```

### StatefulWidget
- **Avec state** = données qui changent
- Rebuild quand `setState()` est appelé
- Utilisé pour compteurs, listes, formulaires, etc.
- À venir dans les chapitres suivants !

```dart
class MonWidget extends StatefulWidget {
  @override
  State<MonWidget> createState() => _MonWidgetState();
}

class _MonWidgetState extends State<MonWidget> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('$counter'),
        ElevatedButton(
          onPressed: () {
            setState(() {
              counter++;  // Rebuild automatique !
            });
          },
          child: const Text('Incrémenter'),
        ),
      ],
    );
  }
}
```

---

## 📦 Partie 4 : Les Widgets Clés

### Scaffold
```dart
Scaffold(
  appBar: AppBar(...),      // Barre du haut
  body: Center(...),         // Contenu principal
  floatingActionButton: ..., // Bouton arrondi en bas à droite
  drawer: ...,               // Menu latéral
)
```

### AppBar
```dart
AppBar(
  title: Text('Mon Titre'),
  centerTitle: true,
  elevation: 5,             // Ombre
  backgroundColor: Colors.blue,
)
```

### Center & Column
```dart
Center(
  child: Text('Centré'),
)

Column(
  mainAxisAlignment: MainAxisAlignment.center,  // Vertical
  crossAxisAlignment: CrossAxisAlignment.start, // Horizontal
  children: [
    Text('Item 1'),
    Text('Item 2'),
  ],
)
```

### SizedBox (espacement)
```dart
SizedBox(height: 20)  // Espacement vertical de 20px
SizedBox(width: 20)   // Espacement horizontal
```

---

## 🚀 Parties 5 : Lancer l'App

### Depuis le terminal
```bash
cd gestion_rv
flutter run
```

### Que voit-on ?
1. Un écran bleu avec titre "Gestion Demande de RV"
2. Texte "👋 Bienvenue !"
3. Sous-titre + liste des fonctionnalités à venir

---

## ✨ Partie 6 : Créer un Widget Personnalisé

Dans `main.dart`, j'ai créé un widget réutilisable `BulletPoint` :

```dart
class BulletPoint extends StatelessWidget {
  final String text;  // Paramètre
  
  const BulletPoint({
    Key? key,
    required this.text,  // Obligatoire
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          const Text('• ', style: TextStyle(color: Colors.blue)),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

// Utilisation :
BulletPoint(text: 'Création de nouvelles demandes')
```

**Pourquoi c'est utile ?**
- Réutilisable partout
- Code plus lisible
- Facile à maintenir

---

## 📚 Concepts Clés À Retenir

| Concept | Explication |
|---------|-----------|
| **Widget** | Composant visuel (briques d'UI) |
| **StatelessWidget** | Widget sans données changeantes |
| **StatefulWidget** | Widget avec état (données changeantes) |
| **build()** | Méthode qui dessine le widget |
| **Scaffold** | Structure de base d'une page |
| **AppBar** | Barre en haut |
| **Center, Column, Row** | Layouts pour arranger les widgets |
| **Theme** | Apparence globale (couleurs, typo) |
| **MaterialApp** | Conteneur principal de l'app |

---

## 🎬 Résumé Chapitre 1

### ✅ Ce qu'on a fait
1. **Créé le projet fil rouge** : "Gestion Demande de RV"
2. **Compris la différence** Dart (langage) ↔ Flutter (framework UI)
3. **Exploré l'architecture** d'un projet Flutter
4. **Écrit le premier écran** avec AppBar + texte + liste
5. **Créé un widget personnalisé** réutilisable

### 📝 Structure de nos fichiers
```
01_introduction_gestion_rv/
└── gestion_rv/
    ├── lib/main.dart          (code du Chapitre 1)
    └── pubspec.yaml
```

---

## 🔮 Chapitre 2 — Widgets de Base & Layout

### Ce qu'on traitera
1. **Les Widgets essentiels**
   - Text, Button, Icon, Image
   - TextField pour saisir du texte
   - Checkbox, RadioButton

2. **Les Layouts**
   - Row (disposition horizontale)
   - Column (verticale)
   - Stack (superposition)
   - Flexible & Expanded

3. **Décoration & Style**
   - Container avec couleurs, bordures, ombres
   - TextStyle pour formatter le texte
   - Padding, Margin

4. **Sur notre projet**
   - Ajouter un formulaire pour créer une demande de RV
   - Bouton "Nouvelle demande"
   - Premiers champs d'entrée (nom, date, heure)

### Aperçu du Chapitre 2
```dart
// On va transformer HomeScreen en :
Scaffold(
  appBar: AppBar(...),
  body: Column(
    children: [
      // Formulaire pour ajouter une RV
      TextField(label: 'Nom du client'),
      TextField(label: 'Date'),
      ElevatedButton(
        onPressed: () {},
        child: Text('Créer une demande'),
      ),
      
      // Liste des RV (vide pour l'instant)
      Text('Aucune demande'),
    ],
  ),
)
```

**À bientôt ! 👋**

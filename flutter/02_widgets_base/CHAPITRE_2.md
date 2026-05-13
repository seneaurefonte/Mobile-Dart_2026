# Chapitre 2 — Widgets de Base & Layouts

## 📚 Contexte & Objectifs

Vous maîtrisez maintenant les **fondations** de Flutter (Chapitre 1). 
Ce chapitre vous enseigne les **briques essentielles** pour créer des UIs réalistes :

- Les **widgets d'entrée** : comment laisser l'utilisateur saisir des données
- Les **layouts** : comment arranger les widgets
- **setState()** : comment mettre à jour l'interface quand les données changent
- L'**architecture de données** : comment structurer les informations

---

## 🎯 Partie 1 : Les Widgets d'Entrée

### 1️⃣ TextField — Champ de Saisie de Texte

```dart
TextField(
  // Contrôleur pour accéder à la valeur saisie
  controller: nomController,
  
  // Décoration : l'apparence du champ
  decoration: InputDecoration(
    labelText: 'Nom du client',           // Label au-dessus
    prefixIcon: const Icon(Icons.person), // Icône à gauche
    border: OutlineInputBorder(           // Bordure
      borderRadius: BorderRadius.circular(8),
    ),
    helperText: 'Ex: Jean Dupont',        // Texte d'aide en bas
  ),
)
```

**Explication**

- `TextEditingController` : permet de lire/modifier le texte
- `decoration` : structure l'apparence
- `labelText` : label flottant (monte quand on clique)
- `prefixIcon` : icône avant le texte
- `helperText` : texte gris explicatif

**Accéder à la valeur**
```dart
String valeur = nomController.text;  // Lire
nomController.clear();               // Vider
```

### 2️⃣ TextField avec DatePicker

```dart
TextField(
  controller: dateController,
  readOnly: true,  // Impossible d'éditer directement
  decoration: InputDecoration(
    labelText: 'Date',
    prefixIcon: const Icon(Icons.calendar_today),
  ),
  onTap: () async {  // Quand on clique
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),  // Date par défaut
      firstDate: DateTime.now(),    // Date min
      lastDate: DateTime.now().add(const Duration(days: 365)),  // Date max
    );
    
    if (date != null) {  // Si une date est sélectionnée
      setState(() {
        dateController.text = '${date.day}/${date.month}/${date.year}';
      });
    }
  },
)
```

**Concepts**
- `readOnly: true` : le champ est en lecture seule
- `onTap` : fonction appelée quand on clique
- `async/await` : attendre la réponse de l'utilisateur
- `showDatePicker()` : widget système pour choisir une date

### 3️⃣ TextField avec TimePicker

```dart
TextField(
  controller: heureController,
  readOnly: true,
  onTap: () async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),  // Heure par défaut
    );
    
    if (time != null) {
      setState(() {
        heureController.text = 
          '${time.hour.toString().padLeft(2, '0')}:' +
          '${time.minute.toString().padLeft(2, '0')}';
      });
    }
  },
)
```

**Explication**
- `TimeOfDay` : classe pour représenter une heure (hours + minutes)
- `padLeft(2, '0')` : ajouter des zéros devant (ex: 9 → 09)

---

## 🎨 Partie 2 : Les Boutons

### 1️⃣ ElevatedButton — Bouton Standard

```dart
ElevatedButton(
  onPressed: () {  // Action quand on clique
    print('Bouton cliqué !');
  },
  child: const Text('Cliquez-moi'),
)
```

### 2️⃣ ElevatedButton avec Icon

```dart
ElevatedButton(
  onPressed: ajouterDemande,
  child: const Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(Icons.add),        // Icône
      SizedBox(width: 8),    // Espacement
      Text('Créer'),        // Texte
    ],
  ),
)
```

**Avantage**
- Combiner icône + texte = meilleure UX
- `Row` : aligner horizontalement

### 3️⃣ Autres Boutons

```dart
// Bouton avec bordure (pas rempli)
OutlinedButton(
  onPressed: () {},
  child: const Text('Bordure'),
)

// Bouton texte simple
TextButton(
  onPressed: () {},
  child: const Text('Texte'),
)

// Bouton avec icône seul
IconButton(
  onPressed: () {},
  icon: const Icon(Icons.delete),
)
```

---

## 🎭 Partie 3 : Icons & Images

### 1️⃣ Icons — Icônes

```dart
// Icône simple
Icon(
  Icons.person,
  size: 32,
  color: Colors.blue,
)

// Icône colorée
Icon(
  Icons.star,
  color: Colors.yellow,
)

// Icône dans un bouton
IconButton(
  onPressed: () {},
  icon: const Icon(Icons.delete, color: Colors.red),
)
```

**Les icônes disponibles**
- `Icons.person` : personne
- `Icons.calendar_today` : calendrier
- `Icons.access_time` : horloge
- `Icons.delete` : poubelle
- `Icons.add` : plus
- `Icons.edit` : éditer
- `Icons.search` : recherche
- Consultez la [documentation](https://api.flutter.dev/flutter/material/Icons-class.html) pour les autres

### 2️⃣ Images

```dart
// Image depuis internet
Image.network('https://example.com/image.png')

// Image depuis les assets
Image.asset('assets/mon_image.png')

// Image locale avec path
Image.file(File('/chemin/vers/image.png'))
```

---

## 🏗️ Partie 4 : Layouts Essentiels

### 1️⃣ Column — Arrangement Vertical

```dart
Column(
  mainAxisAlignment: MainAxisAlignment.center,  // Vertical
  crossAxisAlignment: CrossAxisAlignment.start, // Horizontal
  children: [
    Text('Item 1'),
    Text('Item 2'),
    Text('Item 3'),
  ],
)
```

**Alignements disponibles**
```
mainAxisAlignment (vertical) :
- center : centré
- start : en haut
- end : en bas
- spaceAround : espaces égaux autour
- spaceBetween : espaces entre items

crossAxisAlignment (horizontal) :
- start : à gauche
- center : centré
- end : à droite
- stretch : prend toute la largeur
```

### 2️⃣ Row — Arrangement Horizontal

```dart
Row(
  mainAxisAlignment: MainAxisAlignment.spaceAround,
  children: [
    Icon(Icons.phone),
    Icon(Icons.email),
    Icon(Icons.location_on),
  ],
)
```

### 3️⃣ SizedBox — Espacement

```dart
// Espacement vertical
Column(
  children: [
    Text('Item 1'),
    SizedBox(height: 16),  // Espace de 16 pixels
    Text('Item 2'),
  ],
)

// Espacement horizontal
Row(
  children: [
    Icon(Icons.add),
    SizedBox(width: 8),  // Espace de 8 pixels
    Text('Ajouter'),
  ],
)
```

### 4️⃣ Flexible & Expanded

```dart
// Flexible : prend l'espace si disponible
Row(
  children: [
    Text('Titre : '),
    Flexible(
      flex: 1,  // Proportion d'espace
      child: Text('Mon texte qui peut s\'étirer'),
    ),
  ],
)

// Expanded : prend TOUT l'espace restant
Row(
  children: [
    Text('Gauche'),
    Expanded(
      child: Container(color: Colors.blue),  // Prend tout
    ),
    Text('Droite'),
  ],
)
```

### 5️⃣ Container — Boîte Personnalisée

```dart
Container(
  padding: const EdgeInsets.all(16),  // Espace interne
  margin: const EdgeInsets.symmetric(horizontal: 8),  // Espace externe
  decoration: BoxDecoration(
    color: Colors.blue.shade50,
    borderRadius: BorderRadius.circular(12),  // Coins arrondis
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withOpacity(0.3),
        blurRadius: 8,
      ),
    ],
  ),
  child: Text('Contenu'),
)
```

### 6️⃣ Stack — Superposition

```dart
Stack(
  children: [
    // Premier (en dessous)
    Container(
      width: 200,
      height: 200,
      color: Colors.blue,
    ),
    
    // Deuxième (au-dessus)
    Positioned(
      top: 20,
      left: 20,
      child: Container(
        width: 50,
        height: 50,
        color: Colors.red,
      ),
    ),
  ],
)
```

---

## 🔄 Partie 5 : setState() — Mise à Jour d'État

### Comment fonctionne setState()

```dart
class MonWidget extends StatefulWidget {
  @override
  State<MonWidget> createState() => _MonWidgetState();
}

class _MonWidgetState extends State<MonWidget> {
  // ✅ DONNÉES (state)
  int counter = 0;
  String nom = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Compteur : $counter'),
        ElevatedButton(
          onPressed: () {
            // 🔴 ❌ NE FONCTIONNE PAS :
            // counter = counter + 1;  // Pas de rebuild !

            // 🟢 ✅ FONCTIONNE :
            setState(() {
              counter = counter + 1;  // Rebuild l'UI
            });
          },
          child: const Text('Incrémenter'),
        ),
      ],
    );
  }
}
```

**Cycle de vie**
1. `build()` est appelé initialement
2. Utilisateur clique → `onPressed()` est appelé
3. On appelle `setState()` avec les nouveaux données
4. Flutter regénère le widget (`build()` rappelé)
5. L'écran affiche les nouvelles données

### Pattern : Saisie + Affichage

```dart
class MyForm extends StatefulWidget {
  @override
  State<MyForm> createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  final TextEditingController nomController = TextEditingController();
  String nomAffiche = '';

  void saisir() {
    setState(() {
      nomAffiche = nomController.text;  // Mettre à jour l'état
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: nomController,
          decoration: const InputDecoration(labelText: 'Nom'),
        ),
        ElevatedButton(
          onPressed: saisir,
          child: const Text('Valider'),
        ),
        if (nomAffiche.isNotEmpty)
          Text('Nom saisi : $nomAffiche'),
      ],
    );
  }

  @override
  void dispose() {
    nomController.dispose();  // Nettoyer !
    super.dispose();
  }
}
```

---

## 📦 Partie 6 : Widgets d'Affichage

### 1️⃣ Card — Carte avec Ombre

```dart
Card(
  margin: const EdgeInsets.all(8),
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: Text('Contenu dans une carte'),
  ),
)
```

### 2️⃣ ListTile — Ligne de Liste

```dart
ListTile(
  leading: Icon(Icons.person),              // Icône gauche
  title: Text('Jean Dupont'),               // Titre principal
  subtitle: Text('12/05/2026 à 14:00'),     // Sous-titre
  trailing: IconButton(                     // Icône droite
    onPressed: () {},
    icon: const Icon(Icons.delete, color: Colors.red),
  ),
)
```

### 3️⃣ Divider — Ligne de Séparation

```dart
Column(
  children: [
    Text('Élément 1'),
    const Divider(),        // Ligne grise
    Text('Élément 2'),
    const Divider(color: Colors.red, height: 2),
    Text('Élément 3'),
  ],
)
```

---

## 📝 Partie 7 : ListView — Listes Dynamiques

### 1️⃣ ListView Simple

```dart
ListView(
  children: [
    ListTile(title: Text('Item 1')),
    ListTile(title: Text('Item 2')),
    ListTile(title: Text('Item 3')),
  ],
)
```

### 2️⃣ ListView.builder — Listes Longues

```dart
ListView.builder(
  itemCount: demandes.length,
  itemBuilder: (context, index) {
    final demande = demandes[index];
    return ListTile(
      title: Text(demande.nom),
      subtitle: Text('${demande.date} à ${demande.heure}'),
    );
  },
)
```

**Avantage**
- Construit les widgets à la volée (performance)
- Parfait pour des listes de milliers d'items

### 3️⃣ ListView dans SingleChildScrollView

```dart
SingleChildScrollView(
  child: Column(
    children: [
      Text('Titre'),
      ListView.builder(
        shrinkWrap: true,  // Important !
        physics: NeverScrollableScrollPhysics(),  // Pas de scroll interne
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(title: Text(items[index]));
        },
      ),
    ],
  ),
)
```

---

## 🎯 Partie 8 : SnackBar — Messages d'Info

```dart
ElevatedButton(
  onPressed: () {
    // Afficher un message temporaire en bas
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Demande ajoutée avec succès !'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  },
  child: const Text('Cliquer'),
)
```

---

## 💾 Partie 9 : Classe de Données

### Créer une classe pour structurer les données

```dart
class DemandeRV {
  final String nom;
  final String date;
  final String heure;

  DemandeRV({
    required this.nom,
    required this.date,
    required this.heure,
  });

  // Optionnel : pour afficher facilement
  @override
  String toString() => '$nom le $date à $heure';
}

// Utilisation
final demande1 = DemandeRV(
  nom: 'Jean Dupont',
  date: '12/05/2026',
  heure: '14:00',
);

// Ajouter dans une liste
List<DemandeRV> demandes = [];
demandes.add(demande1);
demandes.removeAt(0);  // Supprimer
```

---

## 🏛️ Partie 10 : Architecture du Code

### Bonne Structure

```dart
import 'package:flutter/material.dart';

// 1. Point d'entrée
void main() => runApp(const App());

// 2. Widget racine
class App extends StatelessWidget {}

// 3. Écrans principaux
class HomeScreen extends StatefulWidget {}
class _HomeScreenState extends State<HomeScreen> {}

// 4. Widgets personnalisés
class DemandeTile extends StatelessWidget {}

// 5. Modèles de données
class DemandeRV {}
```

**Principes**
- Modèles de données au-dessus
- Widgets personnalisés au milieu
- Écrans en bas
- Un fichier = un concept logique

---

## 📚 Concepts Clés À Retenir

| Concept | Explication |
|---------|-----------|
| **TextField** | Champ d'entrée texte |
| **TextEditingController** | Contrôle d'accès au texte du champ |
| **ElevatedButton** | Bouton standard rempli |
| **Icon** | Icône Material Design |
| **Row** | Arrangement horizontal |
| **Column** | Arrangement vertical |
| **Flexible/Expanded** | Widgets qui s'adaptent à l'espace |
| **Container** | Boîte avec décoration |
| **Stack** | Superposition de widgets |
| **setState()** | Mise à jour de l'état |
| **ListTile** | Ligne de liste formatée |
| **ListView.builder** | Liste dynamique efficace |
| **SnackBar** | Message temporaire |
| **Card** | Carte avec ombre |

---

## 🎬 Résumé Chapitre 2

### ✅ Ce qu'on a fait
1. **Exploré les widgets d'entrée** : TextField, DatePicker, TimePicker
2. **Maîtrisé les boutons** : ElevatedButton, OutlinedButton, IconButton
3. **Utilisé icons et images**
4. **Appris les layouts** : Column, Row, Flexible, Expanded, Container, Stack
5. **Transformé HomeScreen en StatefulWidget**
6. **Implémenté setState()** pour mettre à jour l'UI
7. **Créé un formulaire de demande de RV complet**
8. **Affichées les demandes dans une liste**
9. **Créé une classe `DemandeRV` pour structurer les données**

### 📝 Structure de nos fichiers
```
02_widgets_base/
└── gestion_rv/
    ├── lib/
    │   └── main.dart          (Code du Chapitre 2 - 400+ lignes commentées)
    └── pubspec.yaml
```

### 🎯 Ce qu'on peut faire maintenant
- ✨ Créer des formulaires avec validation
- ✨ Afficher des listes dynamiques
- ✨ Gérer l'état local avec setState()
- ✨ Créer des UIs réalistes et fonctionnelles

---

## 🔮 Chapitre 3 — Gestion d'État Avancée (State Management)

### Ce qu'on traitera
1. **Provider Pattern** — gestion d'état à travers toute l'app
2. **ChangeNotifier** — notifier les widgets de changements
3. **Lifting State Up** — partager l'état entre widgets
4. **Architecture** — organiser le code proprement

### Sur notre projet
On va refactoriser le code pour :
- Séparer la logique métier de l'UI
- Utiliser Provider pour gérer la liste de demandes
- Rendre le code plus testable

### Aperçu du Chapitre 3
```dart
// ❌ Avant (setState dans HomeScreen)
class _HomeScreenState extends State<HomeScreen> {
  List<DemandeRV> demandes = [];
  void ajouterDemande() {
    setState(() {
      demandes.add(...);
    });
  }
}

// ✅ Après (Provider)
class GestionnaireRV extends ChangeNotifier {
  List<DemandeRV> demandes = [];
  
  void ajouterDemande(DemandeRV demande) {
    demandes.add(demande);
    notifyListeners();  // Notifier l'UI
  }
}

// Dans la UI
Consumer<GestionnaireRV>(
  builder: (context, gestionnaire, child) {
    return ListView.builder(
      itemCount: gestionnaire.demandes.length,
      itemBuilder: (context, index) {
        return DemandeTile(demande: gestionnaire.demandes[index]);
      },
    );
  },
)
```

**À bientôt ! 👋**

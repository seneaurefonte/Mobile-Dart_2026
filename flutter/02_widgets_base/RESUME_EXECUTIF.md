# 📱 Chapitre 2 — Résumé Exécutif

## ✅ Ce Qu'on a Couvert

### 1️⃣ Widgets d'Entrée
```dart
// TextField : champ de saisie
TextField(
  controller: nomController,
  decoration: InputDecoration(
    labelText: 'Nom',
    prefixIcon: Icon(Icons.person),
  ),
)

// DatePicker : choisir une date
TextField(
  readOnly: true,
  onTap: () async {
    final date = await showDatePicker(...);
  },
)

// TimePicker : choisir une heure
TextField(
  readOnly: true,
  onTap: () async {
    final time = await showTimePicker(...);
  },
)
```

### 2️⃣ Boutons
```dart
// ElevatedButton : bouton standard
ElevatedButton(
  onPressed: ajouterDemande,
  child: Text('Créer'),
)

// Avec icône
ElevatedButton(
  onPressed: () {},
  child: Row(
    children: [Icon(Icons.add), Text('Ajouter')],
  ),
)
```

### 3️⃣ Icons
```dart
Icon(Icons.person)          // Personne
Icon(Icons.calendar_today)  // Calendrier
Icon(Icons.access_time)     // Horloge
Icon(Icons.delete)          // Poubelle
Icon(Icons.add)             // Plus
```

### 4️⃣ Layouts
```dart
Column(       // Vertical
  children: [...]
)

Row(          // Horizontal
  children: [...]
)

Container(    // Boîte avec décoration
  color: Colors.blue,
  borderRadius: BorderRadius.circular(12),
  child: Text('...'),
)

Flexible(     // Prend l'espace disponible
  flex: 1,
  child: Text('...'),
)

Expanded(     // Prend TOUT l'espace
  child: Text('...'),
)
```

### 5️⃣ setState() — Mise à Jour d'État
```dart
class MonWidget extends StatefulWidget {
  @override
  State<MonWidget> createState() => _MonWidgetState();
}

class _MonWidgetState extends State<MonWidget> {
  int counter = 0;  // Données

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          counter++;  // Rebuild l'UI
        });
      },
      child: Text('$counter'),
    );
  }
}
```

### 6️⃣ Listes
```dart
// ListTile : ligne formatée
ListTile(
  leading: Icon(Icons.person),
  title: Text('Jean Dupont'),
  subtitle: Text('12/05/2026'),
  trailing: Icon(Icons.delete),
)

// ListView.builder : liste dynamique
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) {
    return ListTile(title: Text(items[index]));
  },
)
```

### 7️⃣ Classes de Données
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
}
```

### 8️⃣ Widgets Personnalisés
```dart
class DemandeTile extends StatelessWidget {
  final DemandeRV demande;
  final VoidCallback onDelete;

  const DemandeTile({
    required this.demande,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(demande.nom),
        trailing: IconButton(
          icon: Icon(Icons.delete),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
```

---

## 🎯 Concepts Clés À Retenir

| Concept | Utilité |
|---------|---------|
| **TextEditingController** | Accéder à la valeur d'un TextField |
| **setState()** | Déclencher le rebuild de l'UI |
| **build()** | Méthode appelée chaque fois qu'on rebuild |
| **ListTile** | Ligne de liste formatée (icône + titre + sous-titre) |
| **ListView.builder** | Liste efficace pour les données dynamiques |
| **Container** | Boîte pour décorer le contenu |
| **Row/Column** | Arranger horizontalement/verticalement |
| **Flexible/Expanded** | Adapter la taille selon l'espace disponible |
| **Card** | Conteneur avec ombre |
| **SnackBar** | Message temporaire |

---

## 🚀 Lancer l'App du Chapitre 2

```bash
cd /Users/douvewane/Desktop/Mobile-Dart/flutter/02_widgets_base/gestion_rv
flutter run
```

**Vous verrez** :
- Écran avec formulaire
- Création de demandes de RV
- Affichage dans une liste
- Suppression de demandes

---

## 📝 Points À Valider Avant d'Avancer

- ✅ Je comprends comment utiliser `TextField`
- ✅ Je peux créer et modifier des données avec `setState()`
- ✅ Je sais arranger des widgets avec `Column`, `Row`, `Container`
- ✅ Je comprends `ListView.builder` et `ListTile`
- ✅ Je peux créer des widgets personnalisés
- ✅ Je comprends le cycle : user clique → `setState()` → rebuild → affichage
- ✅ Je peux utiliser hot reload efficacement

Si c'est **OUI** à tous → vous êtes prêt pour le Chapitre 3 ! 🚀

Si **NON** à certains → relisez CHAPITRE_2.md sur ce sujet

---

## 💡 Tips d'Apprentissage

✅ **À faire**
- Testez chaque widget en le modifiant
- Utilisez hot reload après chaque changement
- Lisez les erreurs complètement
- Faites les exercices bonus

❌ **À éviter**
- Copier du code sans comprendre
- Oublier `setState()` quand les données changent
- Oublier `dispose()` pour les contrôleurs
- Sauter des parties de la documentation

---

## 🔮 Chapitre 3 — Gestion d'État Avancée

### Ce qu'on fera
- **Provider** : gestion d'état à travers l'app
- **ChangeNotifier** : notifier les widgets
- **Refactorisation** : code plus propre et testable

### Aperçu
```dart
// Avant (setState dans HomeScreen)
class _HomeScreenState extends State<HomeScreen> {
  List<DemandeRV> demandes = [];
  void ajouterDemande() => setState(() { ... });
}

// Après (Provider)
class GestionnaireRV extends ChangeNotifier {
  List<DemandeRV> demandes = [];
  void ajouterDemande(DemandeRV demande) {
    demandes.add(demande);
    notifyListeners();  // Notifier l'UI
  }
}
```

**Durée estimée** : 3 heures

---

**Questions ?** Consultez CHAPITRE_2.md ou GUIDE_UTILISATION.md

**Prêt pour Chapitre 3 ?** 🚀 Allez-y !

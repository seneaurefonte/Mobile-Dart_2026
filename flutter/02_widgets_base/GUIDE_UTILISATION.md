# 🚀 Guide d'Utilisation — Chapitre 2

## Avant de démarrer

### Prérequis
- ✅ Chapitre 1 compris et testé
- ✅ Flutter SDK installé
- ✅ VS Code avec extension Flutter
- ✅ Émulateur ou appareil connecté

---

## Lancer l'app du Chapitre 2

### Étape 1 : Aller au dossier du projet
```bash
cd /Users/douvewane/Desktop/Mobile-Dart/flutter/02_widgets_base/gestion_rv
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
- Écran avec titre "Gestion Demande de RV"
- **Formulaire** : 3 champs (nom, date, heure) + bouton
- **Liste** : affiche les demandes créées
- **Interactions** : créer et supprimer des demandes

---

## Tester les Fonctionnalités

### Test 1 : Créer une Demande
1. Remplir "Nom du client" → "Jean Dupont"
2. Cliquer sur "Date" → choisir une date
3. Cliquer sur "Heure" → choisir une heure
4. Cliquer sur "Créer une Demande"
5. **Résultat** : demande apparaît dans la liste ✅

### Test 2 : Message d'Erreur
1. Cliquer sur "Créer" sans remplir les champs
2. **Résultat** : message d'erreur rouge en bas ✅

### Test 3 : Supprimer une Demande
1. Cliquer sur l'icône poubelle → demande disparaît ✅

### Test 4 : Hot Reload
1. Modifiez le texte du bouton dans `main.dart`
2. Appuyez sur `r` dans le terminal
3. **Résultat** : changement instantané ✅

---

## Comprendre le Code

### Structure du main.dart
```
1. Point d'entrée (main)
2. Widget racine (GestionRVApp)
3. HomeScreen (StatefulWidget)
4. _HomeScreenState (l'état et la logique)
   - Données (List<DemandeRV>, TextEditingControllers)
   - Méthode ajouterDemande()
   - build() : l'UI
5. Modèle DemandeRV
6. Widget personnalisé DemandeTile
```

### Zones Clés à Modifier

**Zone 1 : Les couleurs**
```dart
color: Colors.blue.shade50,  // Changez Colors.blue
```

**Zone 2 : Les champs du formulaire**
```dart
TextField(
  controller: nomController,
  decoration: InputDecoration(
    labelText: 'Nom du client',  // Changez le label
    //...
  ),
)
```

**Zone 3 : Le message de succès**
```dart
ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(
    content: Text('Demande ajoutée !'),  // Changez le texte
  ),
)
```

---

## Déboguer

### Afficher des logs
```dart
print('Nombre de demandes : ${demandes.length}');
```

### Ouvrir la Console de Débogage
- **VS Code** → View → Debug Console
- Vous verrez les `print()` et erreurs

### Erreur Courante : "TextEditingController not disposed"
**Solution** : `dispose()` est déjà appelé dans le code ✅

---

## Exercices Bonus

### Exercice 1 : Ajouter un Champ "Téléphone"
1. Créer un `TextEditingController phoneController`
2. Ajouter un `TextField` pour le téléphone
3. Le stocker dans `DemandeRV`
4. L'afficher dans `DemandeTile`

### Exercice 2 : Changer les Couleurs
1. Remplacer `Colors.blue` par `Colors.green`
2. Observer tous les changements

### Exercice 3 : Ajouter un Email
1. Même processus que l'exercice 1
2. Mais sans date/heure

### Exercice 4 : Créer un Bouton "Éditer"
1. Ajouter un icône "edit" dans `DemandeTile`
2. Ouvrir un dialogue pour éditer
3. (Ce sera couvert au Chapitre 4)

---

## Ressources

**Documentation Officielle**
- [TextField API](https://api.flutter.dev/flutter/material/TextField-class.html)
- [ElevatedButton API](https://api.flutter.dev/flutter/material/ElevatedButton-class.html)
- [Icons disponibles](https://api.flutter.dev/flutter/material/Icons-class.html)
- [ListView.builder](https://api.flutter.dev/flutter/widgets/ListView/ListView.builder.html)

**Vidéos**
- [Flutter Widgets 101](https://www.youtube.com/playlist?list=PLjxrf2q8roU23XGwZ3Km7sQZFTdB996iG)
- [Flutter TextField](https://www.youtube.com/watch?v=I6gJrqFRPMw)

---

## Checklist d'Apprentissage

- [ ] L'app se lance sans erreur
- [ ] J'ai compris comment fonctionne `setState()`
- [ ] Je peux créer une demande
- [ ] Je peux supprimer une demande
- [ ] Je comprends `TextEditingController`
- [ ] Je peux modifier le formulaire (ajouter des champs)
- [ ] Je comprends `DatePicker` et `TimePicker`
- [ ] Je peux utiliser hot reload efficacement
- [ ] Je sais déboguer avec les logs

Si tout est coché ✅ → Avancez au Chapitre 3 ! 🚀

---

Bon courage ! 💪

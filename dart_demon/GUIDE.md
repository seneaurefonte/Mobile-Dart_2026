# 📚 Dart Demon - Guide Complet des Exercices et Projet

Bienvenue dans **Dart Demon**, un projet pédagogique complet pour apprendre la programmation Dart avec des exercices progressifs et un projet réel d'application.

## 📋 Table des matières

- [Structure du projet](#structure-du-projet)
- [Exercices](#exercices)
- [Projet: Gestion des employés](#projet-gestion-des-employés)
- [Architecture MVC](#architecture-mvc)
- [Principes SOLID](#principes-solid)
- [Comment exécuter](#comment-exécuter)

---

## 🏗️ Structure du projet

```
dart_demon/
├── bin/
│   ├── dart_demon.dart          # Point d'entrée principal
│   ├── exercises.dart            # Sélecteur d'exercices
│   └── employee_management.dart  # Point d'entrée du projet
├── lib/
│   ├── exercises/
│   │   ├── 1_types.dart                    # Types de données
│   │   ├── 2_collections.dart              # Collections (List, Set, Map)
│   │   ├── 3_functions.dart                # Fonctions
│   │   └── 5_poo.dart                      # Programmation Orientée Objet
│   └── projects/
│       └── employee_management/
│           ├── main.dart                   # Point d'entrée du projet
│           ├── models/
│           │   └── employee.dart           # Modèles (Entity classes)
│           ├── services/
│           │   └── employee_service.dart   # Services et Repository
│           ├── controllers/
│           │   └── employee_controller.dart # Contrôleurs
│           └── views/
│               └── employee_view.dart      # Vues (Interface utilisateur)
├── pubspec.yaml                 # Configuration du projet
├── analysis_options.yaml        # Options d'analyse
├── CHANGELOG.md                 # Historique des versions
└── README.md                    # Ce fichier
```

---

## 🎓 Exercices

### 1️⃣ Types de données (`lib/exercises/1_types.dart`)

Apprentissage des types primaires en Dart:

**Concepts couverts:**
- ✅ Types primitifs (int, double, String, bool)
- ✅ Type dynamic et nullable
- ✅ Conversion de types
- ✅ Null safety (?, !, ??)
- ✅ Constantes et finals

**Exercices inclus:**
1. **Exercice 1.1** - Variables et types primitifs
2. **Exercice 1.2** - String interpolation et opérations
3. **Exercice 1.3** - Conversion de types
4. **Exercice 1.4** - Null safety
5. **Exercice 1.5** - Constantes et finals

**Commande pour exécuter:**
```bash
dart run lib/exercises/1_types.dart
```

---

### 2️⃣ Collections (`lib/exercises/2_collections.dart`)

Maîtrise des structures de données:

**Concepts couverts:**

#### Lists
- Création et manipulation de listes
- Itération (for, forEach, map, filter)
- Opérations avancées (reduce, fold, sort)
- Listes imbriquées

#### Sets
- Collections sans doublons
- Union, intersection, différence

#### Maps
- Création et accès
- Itération et filtrage
- Maps imbriquées
- Transformation

**Exercices inclus:**
1. **Exercice 2.1** - Listes - Opérations de base
2. **Exercice 2.2** - Listes - Itération et filtrage
3. **Exercice 2.3** - Listes - Opérations avancées
4. **Exercice 2.4** - Listes de listes et structures complexes
5. **Exercice 2.5** - Sets (Ensembles)
6. **Exercice 2.6** - Maps - Opérations de base
7. **Exercice 2.7** - Maps - Itération et filtrage
8. **Exercice 2.8** - Maps complexes

**Commande pour exécuter:**
```bash
dart run lib/exercises/2_collections.dart
```

---

### 3️⃣ Fonctions (`lib/exercises/3_functions.dart`)

Programmation fonctionnelle:

**Concepts couverts:**
- Fonctions simples et avec retour
- Paramètres positionnels et nommés
- Paramètres par défaut
- Closures
- Functions comme paramètres
- Opérations sur les collections (map, filter, reduce)
- Fonctions asynchrones (introduction)
- Streams (introduction)
- Fonctions récursives
- Gestion d'erreurs

**Exercices inclus:**
1. **Exercice 3.1** - Fonctions simples
2. **Exercice 3.2** - Paramètres positionnels et nommés
3. **Exercice 3.3** - Paramètres par défaut et varargs
4. **Exercice 3.4** - Closures et Functions comme paramètres
5. **Exercice 3.5** - Fonctions de liste
6. **Exercice 3.6** - Fonctions asynchrones
7. **Exercice 3.8** - Fonctions récursives
8. **Exercice 3.9** - Gestion d'erreurs

**Commande pour exécuter:**
```bash
dart run lib/exercises/3_functions.dart
```

---

### 5️⃣ Programmation Orientée Objet (`lib/exercises/5_poo.dart`)

Les concepts avancés de la POO:

**Concepts couverts:**
- Classes et objets
- **Constructeurs nommés**
- **Factory constructors**
- Héritage (extends)
- Interfaces (implements)
- Classes abstraites
- Getters et Setters
- Attributs et méthodes statiques
- Énumérations (enum)
- Mixins

**Exercices inclus:**
1. **Exercice 5.1** - Classes de base
2. **Exercice 5.2** - Constructeurs nommés
3. **Exercice 5.3** - Factory constructors
4. **Exercice 5.4** - Getters et Setters
5. **Exercice 5.5** - Héritage
6. **Exercice 5.6** - Interfaces
7. **Exercice 5.7** - Classes abstraites
8. **Exercice 5.8** - Statiques et Constantes
9. **Exercice 5.9** - Énumérations
10. **Exercice 5.10** - Mixins

**Commande pour exécuter:**
```bash
dart run lib/exercises/5_poo.dart
```

---

## 🏢 Projet: Gestion des employés

Un système complet de gestion des employés implémentant une architecture MVC avec les principes SOLID.

### 📌 Fonctionnalités

✅ **Gestion des employés**
- Ajouter/supprimer des employés
- Consulter les détails
- Rechercher par nom
- Mettre à jour le statut

✅ **Types d'employés**
- Développeurs (avec compétences)
- Managers (avec équipe)
- Designers (avec projets)
- Analystes (avec rapports)

✅ **Calcul des salaires**
- Salaire de base
- Bonus selon l'expérience
- Bonus selon les compétences/équipe

✅ **Rapports**
- Rapport de paie
- Rapport RH
- Rapport par département

✅ **Statistiques**
- Total d'employés
- Distribution par type
- Masse salariale totale
- Salaires min/max/moyen

### 🗂️ Structure du projet

#### Models (`models/employee.dart`)
```
Employee (classe abstraite)
├── Developer (développeurs)
├── Manager (managers)
├── Designer (designers)
└── Analyst (analystes)

EmployeeStatistics (statistiques)
```

**Fonctionnalités:**
- Classes avec **héritage**
- **Factory constructors** pour créer rapidement
- **Constructeurs nommés** pour différentes configurations
- Calcul du salaire avec bonus
- Énumérations pour type et statut

#### Services (`services/employee_service.dart`)
```
EmployeeRepository (interface)
├── EmployeeService (implémentation)
└── ReportService (rapports)
```

**Fonctionnalités:**
- **Pattern Repository** pour la persistance
- **Dependency Injection** via les services
- Recherche et filtrage
- Export de données
- Génération de rapports

#### Controllers (`controllers/employee_controller.dart`)
```
EmployeeController
```

**Fonctionnalités:**
- Logique métier
- Interaction entre Model et View
- Gestion des erreurs
- Statistiques et rapports

#### Views (`views/employee_view.dart`)
```
EmployeeManagementView
```

**Fonctionnalités:**
- Menu interactif
- Interface utilisateur
- Saisie utilisateur
- Affichage des résultats

### 🎯 Architecture MVC

```
┌─────────────────────────────────────────────────────┐
│                    VIEW LAYER                       │
│           (EmployeeManagementView)                  │
│         Affichage & Saisie utilisateur              │
└──────────────────┬──────────────────────────────────┘
                   │
                   ↓
┌─────────────────────────────────────────────────────┐
│               CONTROLLER LAYER                      │
│          (EmployeeController)                       │
│          Logique métier & orchestration             │
└──────────────────┬──────────────────────────────────┘
                   │
                   ↓
┌─────────────────────────────────────────────────────┐
│               SERVICE LAYER                         │
│    (EmployeeService, ReportService)                 │
│      Accès aux données & traitements                │
└──────────────────┬──────────────────────────────────┘
                   │
                   ↓
┌─────────────────────────────────────────────────────┐
│                MODEL LAYER                          │
│         (Employee, Developer, Manager...)           │
│         Représentation des données                  │
└─────────────────────────────────────────────────────┘
```

### 🏗️ Principes SOLID

#### 🔹 S - Single Responsibility Principle
Chaque classe a une responsabilité unique:
- `Employee` & sous-classes: représenter les employés
- `EmployeeService`: gérer le stockage et la récupération
- `EmployeeController`: orchestrer la logique métier
- `EmployeeManagementView`: afficher l'interface

#### 🔹 O - Open/Closed Principle
Les classes sont ouvertes à l'extension, fermées à la modification:
- On peut créer de nouveaux types d'employés en héritant d'`Employee`
- Pas besoin de modifier le code existant

#### 🔹 L - Liskov Substitution Principle
Les sous-classes peuvent se substituer à la classe parente:
- `Developer`, `Manager`, `Designer`, `Analyst` héritent d'`Employee`
- Peuvent être utilisées là où `Employee` est attendu

#### 🔹 I - Interface Segregation Principle
Les interfaces sont spécifiques et granulaires:
- `EmployeeRepository`: interface pour les opérations CRUD
- `ReportService`: interface pour les rapports

#### 🔹 D - Dependency Inversion Principle
Les classes dépendent d'abstractions, pas d'implémentations concrètes:
- `EmployeeService` implémente `EmployeeRepository`
- `EmployeeController` utilise `EmployeeService` via l'interface

### 🎓 Concepts Dart utilisés

✅ **Classes et objets**
```dart
class Employee { ... }
```

✅ **Héritage**
```dart
class Developer extends Employee { ... }
```

✅ **Factory constructors**
```dart
factory Developer.junior(String id, String firstName, String lastName) { ... }
```

✅ **Constructeurs nommés**
```dart
Developer.copy(Developer other) : ... { ... }
```

✅ **Propriétés abstraites**
```dart
abstract class Employee {
  EmployeeType get employeeType;
}
```

✅ **Collections (List, Map)**
```dart
List<Employee> employees = [];
Map<String, Employee> employeeMap = {};
```

✅ **Énumérations**
```dart
enum EmployeeType { developer, manager, designer, analyst }
```

✅ **Null safety**
```dart
Employee? getEmployee(String id) => _employees[id];
```

✅ **Getters et Setters**
```dart
double get area => _width * _height;
set width(double value) => _width = value;
```

### 💻 Comment exécuter

```bash
# Exécuter le projet de gestion des employés
dart run bin/employee_management.dart

# Ou avec la structure complète
dart lib/projects/employee_management/main.dart
```

---

## 🚀 Comment exécuter

### Exécuter tous les exercices
```bash
dart run bin/exercises.dart
```

Puis sélectionner l'exercice désiré (1-4).

### Exécuter un exercice spécifique

**Types:**
```bash
dart run lib/exercises/1_types.dart
```

**Collections:**
```bash
dart run lib/exercises/2_collections.dart
```

**Fonctions:**
```bash
dart run lib/exercises/3_functions.dart
```

**POO:**
```bash
dart run lib/exercises/5_poo.dart
```

### Exécuter le projet complet
```bash
dart run bin/employee_management.dart
```

---

## 📚 Ressources complémentaires

### Documentation Dart officielle
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Dart API Documentation](https://api.dart.dev/)
- [Effective Dart](https://dart.dev/guides/language/effective-dart)

### Architecture et Design Patterns
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [SOLID Principles](https://www.baeldung.com/solid-principles)
- [MVC Pattern](https://en.wikipedia.org/wiki/Model%E2%80%93view%E2%80%93controller)

---

## 📝 Notes importantes

### Pour débuter
1. Commencez par les **Exercices 1 (Types)** pour comprendre les bases
2. Progressez vers les **Exercices 2 (Collections)**
3. Explorez les **Exercices 3 (Fonctions)**
4. Maîtrisez les **Exercices 5 (POO)**
5. Étudiez le **Projet complet** pour voir tout ensemble

### Bonnes pratiques
- Lisez les commentaires dans le code
- Expérimentez en modifiant les exemples
- Essayez de créer vos propres classes et fonctions
- Respectez les principes SOLID dans vos projets

---

## 🎯 Objectifs pédagogiques

À la fin de ce parcours, vous serez capable de:
- ✅ Comprendre et utiliser tous les types de données Dart
- ✅ Maîtriser les collections (List, Set, Map)
- ✅ Écrire des fonctions efficaces et réutilisables
- ✅ Concevoir des classes avec héritage et polymorphisme
- ✅ Implémenter une architecture MVC
- ✅ Appliquer les principes SOLID
- ✅ Créer des projets Dart professionnels

---

## 📞 Support

Pour des questions ou des améliorations, n'hésitez pas à consulter:
- Les commentaires dans le code source
- La documentation Dart officielle
- Les tutoriels sur Dart.dev

---

**Bon apprentissage! 🚀**

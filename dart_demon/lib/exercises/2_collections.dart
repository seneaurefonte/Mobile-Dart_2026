/// Exercice 2 : Collections en Dart
///
/// Dart propose plusieurs types de collections:
/// - List: collection ordonnée
/// - Set: collection sans doublons
/// - Map: collection clé-valeur

/// EXERCICE 2.1 : Listes - Opérations de base
void exercice2_1() {
  print('=== EXERCICE 2.1 : Listes - Opérations de base ===');
  
  // Création de listes
  List<int> numbers = [1, 2, 3, 4, 5];
  print('Liste: $numbers');
  print('Longueur: ${numbers.length}');
  print('Premier élément: ${numbers.first}');
  print('Dernier élément: ${numbers.last}');
  
  // Accès par index
  print('Élément à l\'index 2: ${numbers[2]}');
  
  // Ajout d'éléments
  numbers.add(6);
  print('Après add(6): $numbers');
  
  numbers.addAll([7, 8, 9]);
  print('Après addAll([7,8,9]): $numbers');
  
  // Insertion à une position
  numbers.insert(0, 0);
  print('Après insert(0, 0): $numbers');
  
  // Suppression
  numbers.remove(0);
  print('Après remove(0): $numbers');
  
  numbers.removeAt(0);
  print('Après removeAt(0): $numbers');
  
  numbers.removeLast();
  print('Après removeLast(): $numbers');
}

/// EXERCICE 2.2 : Listes - Itération et filtrage
void exercice2_2() {
  print('\n=== EXERCICE 2.2 : Listes - Itération et filtrage ===');
  
  List<int> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  
  // Boucle for
  print('Boucle for:');
  for (int i = 0; i < numbers.length; i++) {
    print('  Index $i: ${numbers[i]}');
  }
  
  // Boucle for-in
  print('\nBoucle for-in:');
  for (int num in numbers) {
    print('  Nombre: $num');
  }
  
  // forEach
  print('\nforEach:');
  numbers.forEach((num) => print('  Nombre: $num'));
  
  // map (transformation)
  print('\nmap (doubler):');
  List<int> doubled = numbers.map((n) => n * 2).toList();
  print('  $doubled');
  
  // where (filtrage)
  print('\nwhere (nombres pairs):');
  List<int> evenNumbers = numbers.where((n) => n % 2 == 0).toList();
  print('  $evenNumbers');
  
  // any et every
  print('\nany (contient 5): ${numbers.any((n) => n == 5)}');
  print('every (tous > 0): ${numbers.every((n) => n > 0)}');
  
  // reduce et fold
  print('\nreduce (somme): ${numbers.reduce((a, b) => a + b)}');
  print('fold (somme): ${numbers.fold(0, (sum, n) => sum + n)}');
}

/// EXERCICE 2.3 : Listes - Opérations avancées
void exercice2_3() {
  print('\n=== EXERCICE 2.3 : Listes - Opérations avancées ===');
  
  List<int> numbers = [3, 1, 4, 1, 5, 9, 2, 6, 5];
  
  // Tri
  print('Liste originale: $numbers');
  List<int> sorted = [...numbers]..sort();
  print('Triée: $sorted');
  
  // Tri personnalisé
  List<int> sortedDesc = [...numbers]..sort((a, b) => b.compareTo(a));
  print('Triée (décroissant): $sortedDesc');
  
  // Unique (avec Set)
  print('Uniques: ${numbers.toSet().toList()}');
  
  // Reverse
  print('Inversée: ${numbers.reversed.toList()}');
  
  // sublist
  print('Sous-liste [1:4]: ${numbers.sublist(1, 4)}');
  
  // indexOf et lastIndexOf
  print('Index de 1: ${numbers.indexOf(1)}');
  print('Dernier index de 5: ${numbers.lastIndexOf(5)}');
  
  // contains
  print('Contient 6: ${numbers.contains(6)}');
  print('Contient 10: ${numbers.contains(10)}');
  
  // join
  print('Jointe avec "-": ${numbers.join("-")}');
}

/// EXERCICE 2.4 : Listes de listes et structures complexes
void exercice2_4() {
  print('\n=== EXERCICE 2.4 : Listes de listes et structures complexes ===');
  
  // Matrice 2D
  List<List<int>> matrix = [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9]
  ];
  
  print('Matrice:');
  for (var row in matrix) {
    print('  $row');
  }
  
  print('Élément [1][2]: ${matrix[1][2]}');
  
  // Liste de maps
  List<Map<String, dynamic>> people = [
    {'name': 'Alice', 'age': 30},
    {'name': 'Bob', 'age': 25},
    {'name': 'Charlie', 'age': 35}
  ];
  
  print('\nListe de personnes:');
  for (var person in people) {
    print('  ${person['name']}: ${person['age']} ans');
  }
}

/// EXERCICE 2.5 : Sets (Ensembles)
void exercice2_5() {
  print('\n=== EXERCICE 2.5 : Sets ===');
  
  // Création
  Set<int> numbers = {1, 2, 3, 4, 5, 5, 4}; // Les doublons sont supprimés
  print('Set: $numbers');
  print('Longueur: ${numbers.length}');
  
  // Opérations de Set
  Set<int> set1 = {1, 2, 3};
  Set<int> set2 = {2, 3, 4};
  
  print('\nSet1: $set1');
  print('Set2: $set2');
  
  // Union
  print('Union: ${set1.union(set2)}');
  
  // Intersection
  print('Intersection: ${set1.intersection(set2)}');
  
  // Différence
  print('Différence: ${set1.difference(set2)}');
  
  // Contains
  print('Set1 contient 2: ${set1.contains(2)}');
  
  // Add et Remove
  set1.add(6);
  print('Après add(6): $set1');
  
  set1.remove(1);
  print('Après remove(1): $set1');
}

/// EXERCICE 2.6 : Maps - Opérations de base
void exercice2_6() {
  print('\n=== EXERCICE 2.6 : Maps - Opérations de base ===');
  
  // Création
  Map<String, String> person = {
    'name': 'John',
    'email': 'john@example.com',
    'city': 'Paris'
  };
  
  print('Map: $person');
  print('Longueur: ${person.length}');
  
  // Accès aux valeurs
  print('Nom: ${person['name']}');
  print('Email: ${person['email']}');
  
  // Ajout et modification
  person['phone'] = '06 12 34 56 78';
  print('Après ajout du téléphone: $person');
  
  person['name'] = 'Jane';
  print('Après modification du nom: $person');
  
  // Suppression
  person.remove('city');
  print('Après suppression de city: $person');
  
  // Vérification
  print('Contient "email": ${person.containsKey('email')}');
  print('Contient "Paris": ${person.containsValue('Paris')}');
  
  // Clés et valeurs
  print('Clés: ${person.keys}');
  print('Valeurs: ${person.values}');
}

/// EXERCICE 2.7 : Maps - Itération et filtrage
void exercice2_7() {
  print('\n=== EXERCICE 2.7 : Maps - Itération et filtrage ===');
  
  Map<String, int> scores = {
    'Alice': 95,
    'Bob': 87,
    'Charlie': 92,
    'David': 78
  };
  
  // forEach
  print('Scores avec forEach:');
  scores.forEach((name, score) {
    print('  $name: $score');
  });
  
  // map (transformation)
  print('\nTransformation (ajout 10):');
  Map<String, int> boosted = scores.map(
    (key, value) => MapEntry(key, value + 10)
  );
  print('  $boosted');
  
  // where (filtrage)
  print('\nFiltre (score >= 90):');
  Map<String, int> excellent = Map.fromEntries(
    scores.entries.where((e) => e.value >= 90)
  );
  print('  $excellent');
  
  // cast
  Map<String, int> cast = scores.cast<String, int>();
  print('Cast: $cast');
}

/// EXERCICE 2.8 : Maps complexes
void exercice2_8() {
  print('\n=== EXERCICE 2.8 : Maps complexes ===');
  
  // Map imbriquée
  Map<String, Map<String, dynamic>> employees = {
    'EMP001': {
      'name': 'Alice Martin',
      'position': 'Manager',
      'salary': 50000
    },
    'EMP002': {
      'name': 'Bob Smith',
      'position': 'Developer',
      'salary': 45000
    }
  };
  
  print('Employés:');
  employees.forEach((id, info) {
    print('  $id: ${info['name']} - ${info['position']} (${info['salary']}€)');
  });
  
  // Accès profond
  print('\nNom de EMP001: ${employees['EMP001']?['name']}');
  
  // getIfAbsent
  employees.putIfAbsent('EMP003', () => {
    'name': 'Charlie Brown',
    'position': 'Designer',
    'salary': 42000
  });
  print('\nAprès putIfAbsent:');
  employees.forEach((id, info) {
    print('  $id: ${info['name']}');
  });
}

/// Fonction principale
void main() {
  exercice2_1();
  exercice2_2();
  exercice2_3();
  exercice2_4();
  exercice2_5();
  exercice2_6();
  exercice2_7();
  exercice2_8();
  
  print('\n✅ Tous les exercices sur les Collections sont complétés!');
}

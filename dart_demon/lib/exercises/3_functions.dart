/// Exercice 3 : Fonctions en Dart
///
/// Les fonctions sont des blocs de code réutilisable
/// Syntaxe: returnType functionName(parameters) { body }

/// EXERCICE 3.1 : Fonctions simples
void exercice3_1() {
  print('=== EXERCICE 3.1 : Fonctions simples ===');
  
  // Fonction sans paramètres
  void greet() {
    print('Bonjour!');
  }
  greet();
  
  // Fonction avec paramètres
  void greetPerson(String name) {
    print('Bonjour, $name!');
  }
  greetPerson('Alice');
  
  // Fonction avec retour
  int add(int a, int b) {
    return a + b;
  }
  print('2 + 3 = ${add(2, 3)}');
  
  // Fonction avec raccourci =>
  int multiply(int a, int b) => a * b;
  print('4 * 5 = ${multiply(4, 5)}');
  
  // Fonction retournant null
  String? findUser(String id) {
    if (id == '1') {
      return 'Alice';
    }
    return null;
  }
  print('Utilisateur trouvé: ${findUser('1')}');
  print('Utilisateur non trouvé: ${findUser('999')}');
}

/// EXERCICE 3.2 : Paramètres positionnels et nommés
void exercice3_2() {
  print('\n=== EXERCICE 3.2 : Paramètres ===');
  
  // Paramètres positionnels
  void showPersonInfo(String name, int age, String city) {
    print('$name, $age ans, habite à $city');
  }
  showPersonInfo('Bob', 30, 'Lyon');
  
  // Paramètres nommés
  void showUserInfo({
    required String name,
    required int age,
    String city = 'Inconnu'
  }) {
    print('Utilisateur: $name, $age ans, $city');
  }
  showUserInfo(name: 'Charlie', age: 25);
  showUserInfo(name: 'Diana', age: 28, city: 'Bordeaux');
  
  // Mix de positionnels et nommés
  void mixedParams(String name, int age, {String? title}) {
    String fullTitle = title != null ? '$title ' : '';
    print('${fullTitle}$name, $age ans');
  }
  mixedParams('Eve', 35);
  mixedParams('Frank', 40, title: 'Dr');
  
  // Paramètres optionnels positionnels
  void optionalParams(String name, [int age = 0, String city = 'N/A']) {
    print('$name, $age ans, $city');
  }
  optionalParams('Grace');
  optionalParams('Henry', 45);
  optionalParams('Iris', 50, 'Nice');
}

/// EXERCICE 3.3 : Paramètres par défaut et varargs
void exercice3_3() {
  print('\n=== EXERCICE 3.3 : Paramètres par défaut ===');
  
  // Paramètres nommés avec défaut
  void printMessage(String message, {String prefix = '📢', int repeat = 1}) {
    for (int i = 0; i < repeat; i++) {
      print('$prefix $message');
    }
  }
  
  printMessage('Coucou');
  printMessage('Attention!', prefix: '⚠️');
  printMessage('Boum!', prefix: '💣', repeat: 3);
  
  // Fonction avec liste variable d'arguments (utiliser List)
  int sumNumbers(List<int> numbers) {
    int total = 0;
    for (int num in numbers) {
      total += num;
    }
    return total;
  }
  
  print('Somme: ${sumNumbers([1, 2, 3, 4, 5])}');
  print('Somme: ${sumNumbers([10, 20, 30])}');
}

/// EXERCICE 3.4 : Closures et Functions comme paramètres
void exercice3_4() {
  print('\n=== EXERCICE 3.4 : Closures et Functions ===');
  
  // Fonction acceptant une autre fonction
  void executeOperation(int a, int b, int Function(int, int) operation) {
    int result = operation(a, b);
    print('Résultat: $result');
  }
  
  executeOperation(5, 3, (a, b) => a + b);
  executeOperation(5, 3, (a, b) => a - b);
  executeOperation(5, 3, (a, b) => a * b);
  
  // Retourner une fonction
  Function makeMultiplier(int factor) {
    return (int value) => value * factor;
  }
  
  var double = makeMultiplier(2);
  var triple = makeMultiplier(3);
  
  print('Double de 5: ${double(5)}');
  print('Triple de 5: ${triple(5)}');
  
  // Closure (accès à variable externe)
  int counter = 0;
  Function incrementCounter() {
    return () => ++counter;
  }
  
  var increment = incrementCounter();
  print('Compteur: ${increment()}');
  print('Compteur: ${increment()}');
  print('Compteur: ${increment()}');
}

/// EXERCICE 3.5 : Fonctions de liste (map, filter, reduce)
void exercice3_5() {
  print('\n=== EXERCICE 3.5 : Fonctions de liste ===');
  
  List<int> numbers = [1, 2, 3, 4, 5];
  
  // map
  List<int> squared = numbers.map((n) => n * n).toList();
  print('Carrés: $squared');
  
  // filter (where)
  List<int> evens = numbers.where((n) => n % 2 == 0).toList();
  print('Pairs: $evens');
  
  // reduce
  int sum = numbers.reduce((a, b) => a + b);
  print('Somme: $sum');
  
  // fold
  int product = numbers.fold(1, (acc, n) => acc * n);
  print('Produit: $product');
  
  // any, every
  bool hasEven = numbers.any((n) => n % 2 == 0);
  bool allPositive = numbers.every((n) => n > 0);
  print('Contient pair: $hasEven');
  print('Tous positifs: $allPositive');
}

/// EXERCICE 3.6 : Fonctions asynchrones (introduction)
Future<void> exercice3_6() async {
  print('\n=== EXERCICE 3.6 : Fonctions asynchrones ===');
  
  // Fonction asynchrone simple
  Future<String> fetchData() async {
    await Future.delayed(Duration(seconds: 1));
    return 'Données chargées';
  }
  
  print('Début du chargement...');
  String data = await fetchData();
  print('$data');
  
  // Multiple await
  Future<String> task1() async {
    await Future.delayed(Duration(milliseconds: 500));
    return 'Tâche 1 complète';
  }
  
  Future<String> task2() async {
    await Future.delayed(Duration(milliseconds: 500));
    return 'Tâche 2 complète';
  }
  
  print('Démarrage des tâches...');
  String result1 = await task1();
  String result2 = await task2();
  print('$result1');
  print('$result2');
}

/// EXERCICE 3.7 : Streams (introduction)
void exercice3_7() {
  print('\n=== EXERCICE 3.7 : Streams ===');
  
  // Créer un stream
  Stream<int> countStream() async* {
    for (int i = 1; i <= 3; i++) {
      yield i;
      await Future.delayed(Duration(milliseconds: 500));
    }
  }
  
  // Utiliser le stream (async for loop)
  void processStream() async {
    print('Stream commencé');
    await for (int value in countStream()) {
      print('Valeur reçue: $value');
    }
    print('Stream terminé');
  }
  
  // Note: processStream() doit être appelé dans une fonction async
}

/// EXERCICE 3.8 : Fonctions récursives
void exercice3_8() {
  print('\n=== EXERCICE 3.8 : Fonctions récursives ===');
  
  // Factorielle
  int factorial(int n) {
    if (n <= 1) return 1;
    return n * factorial(n - 1);
  }
  
  print('Factorielle de 5: ${factorial(5)}');
  
  // Fibonacci
  int fibonacci(int n) {
    if (n <= 1) return n;
    return fibonacci(n - 1) + fibonacci(n - 2);
  }
  
  print('Fibonacci de 8: ${fibonacci(8)}');
  
  // Parcourir une liste récursivement
  void printList(List<int> list, int index) {
    if (index >= list.length) return;
    print('  Élément $index: ${list[index]}');
    printList(list, index + 1);
  }
  
  print('Parcours récursif:');
  printList([10, 20, 30, 40], 0);
}

/// EXERCICE 3.9 : Gestion d'erreurs dans les fonctions
void exercice3_9() {
  print('\n=== EXERCICE 3.9 : Gestion d\'erreurs ===');
  
  // Try-catch
  int divide(int a, int b) {
    if (b == 0) {
      throw ArgumentError('Division par zéro non autorisée');
    }
    return a ~/ b;
  }
  
  try {
    print('10 / 2 = ${divide(10, 2)}');
    print('10 / 0 = ${divide(10, 0)}');
  } on ArgumentError catch (e) {
    print('Erreur: ${e.message}');
  }
  
  // on/catch/finally
  void processFile(String filename) {
    try {
      if (!filename.contains('.txt')) {
        throw FormatException('Format non autorisé');
      }
      print('Fichier traité: $filename');
    } on FormatException catch (e) {
      print('Erreur de format: $e');
    } catch (e) {
      print('Erreur générale: $e');
    } finally {
      print('Nettoyage effectué');
    }
  }
  
  processFile('document.txt');
  print('---');
  processFile('image.jpg');
}

/// Fonction principale
void main() async {
  exercice3_1();
  exercice3_2();
  exercice3_3();
  exercice3_4();
  exercice3_5();
  await exercice3_6();
  exercice3_8();
  exercice3_9();
  
  print('\n✅ Tous les exercices sur les Fonctions sont complétés!');
}

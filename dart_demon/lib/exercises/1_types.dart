/// Exercice 1 : Types de données en Dart
/// 
/// Dart supporte les types primaires suivants:
/// - int, double, num
/// - String
/// - bool
/// - dynamic
/// - Object
/// - null safety (null, ?, !)

/// EXERCICE 1.1 : Variables et types primitifs
void exercice1_1() {
  print('=== EXERCICE 1.1 : Variables et types primitifs ===');
  
  // Entiers
  int age = 25;
  print('Age: $age (type: ${age.runtimeType})');
  
  // Doubles
  double height = 1.75;
  print('Taille: $height (type: ${height.runtimeType})');
  
  // Strings
  String name = 'John Doe';
  print('Nom: $name (type: ${name.runtimeType})');
  
  // Booléens
  bool isActive = true;
  print('Actif: $isActive (type: ${isActive.runtimeType})');
  
  // Type dynamic (attention!)
  dynamic flexible = 42;
  print('Dynamic (int): $flexible');
  flexible = 'Maintenant une string';
  print('Dynamic (string): $flexible');
  
  // Type num (parent d'int et double)
  num number = 10;
  number = 10.5;
  print('Num: $number');
}

/// EXERCICE 1.2 : String interpolation et operations
void exercice1_2() {
  print('\n=== EXERCICE 1.2 : Strings ===');
  
  String firstName = 'Jean';
  String lastName = 'Dupont';
  int year = 2026;
  
  // Interpolation
  print('Nom complet: $firstName $lastName');
  print('Expression: ${firstName.length} + ${lastName.length} = ${firstName.length + lastName.length}');
  
  // Multi-ligne
  String multiLine = '''
  Ceci est un texte
  sur plusieurs lignes
  ''';
  print('Texte multi-lignes:$multiLine');
  
  // Chaînes brutes
  String raw = r'C:\Users\John\Documents';
  print('Chemin brut: $raw');
}

/// EXERCICE 1.3 : Conversion de types
void exercice1_3() {
  print('\n=== EXERCICE 1.3 : Conversion de types ===');
  
  // String vers int
  String str1 = '42';
  int num1 = int.parse(str1);
  print('String "$str1" -> int $num1');
  
  // String vers double
  String str2 = '3.14';
  double num2 = double.parse(str2);
  print('String "$str2" -> double $num2');
  
  // int vers String
  int number = 100;
  String str3 = number.toString();
  print('int $number -> String "$str3"');
  
  // double vers int (attention à la précision!)
  double decimal = 9.7;
  int truncated = decimal.toInt();
  print('double $decimal -> int $truncated (troncature)');
  
  // Conversion sécurisée
  String invalid = 'abc';
  int? safeConvert = int.tryParse(invalid);
  print('Conversion sécurisée de "$invalid": $safeConvert (null si échoue)');
}

/// EXERCICE 1.4 : Null safety
void exercice1_4() {
  print('\n=== EXERCICE 1.4 : Null Safety ===');
  
  // Nullable
  String? nullableString = null;
  print('String nullable: $nullableString');
  
  String? name = 'Alice';
  // print(name.length); // ERREUR : peut être null
  print('Longueur: ${name?.length}'); // Utiliser l'opérateur ?
  
  // Non-nullable (défaut)
  String nonNullable = 'Bob';
  print('String non-null: $nonNullable');
  print('Longueur: ${nonNullable.length}'); // OK
  
  // Opérateur ??
  String? value = null;
  String result = value ?? 'valeur par défaut';
  print('Opérateur ??: $result');
  
  // Opérateur ??=
  String? value2;
  value2 ??= 'initialisé';
  print('Opérateur ??=: $value2');
  
  // Assertion (!)
  String? value3 = 'test';
  String forced = value3!; // Affirme que ce n'est pas null
  print('Assertion !: $forced');
}

/// EXERCICE 1.5 : Constantes et finals
void exercice1_5() {
  print('\n=== EXERCICE 1.5 : Constantes et Finals ===');
  
  // final : peut être initialisé une seule fois
  final int maxAttempts = 3;
  print('Max tentatives (final): $maxAttempts');
  // maxAttempts = 5; // ERREUR
  
  // const : complie time constant
  const String appName = 'Dart Demon';
  print('Nom app (const): $appName');
  // appName = 'Autre'; // ERREUR
  
  // late : initialisé plus tard
  late String description;
  print('Description déclarée (late)');
  description = 'Une application Dart';
  print('Description initialisée: $description');
}

/// Fonction principale
void main() {
  exercice1_1();
  exercice1_2();
  exercice1_3();
  exercice1_4();
  exercice1_5();
  
  print('\n✅ Tous les exercices sur les Types sont complétés!');
}

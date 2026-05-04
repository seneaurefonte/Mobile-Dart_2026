/// Exercice 5 : Programmation Orientée Objet en Dart
///
/// Dart est un langage orienté objet avec support pour:
/// - Classes et objets
/// - Héritage
/// - Interfaces
/// - Getters et Setters
/// - Factory constructors
/// - Constructeurs nommés

// ============ EXERCICE 5.1 : Classes de base ============

/// Classe simple pour représenter une personne
class Person {
  String name;
  int age;
  
  // Constructeur
  Person(this.name, this.age);
  
  // Méthode
  void introduce() {
    print('Bonjour, je m\'appelle $name et j\'ai $age ans');
  }
  
  @override
  String toString() => 'Person(name: $name, age: $age)';
}

void exercice5_1() {
  print('=== EXERCICE 5.1 : Classes de base ===');
  
  Person person = Person('Alice', 30);
  person.introduce();
  print('Représentation: $person');
  
  // Modification des attributs
  person.name = 'Alicia';
  person.age = 31;
  person.introduce();
}

// ============ EXERCICE 5.2 : Constructeurs nommés ============

class Car {
  String brand;
  String model;
  int year;
  
  // Constructeur principal
  Car(this.brand, this.model, this.year);
  
  // Constructeur nommé
  Car.fromString(String carString) {
    List<String> parts = carString.split('-');
    brand = parts[0];
    model = parts[1];
    year = int.parse(parts[2]);
  }
  
  // Constructeur nommé pour créer une copie
  Car.copy(Car other) 
    : brand = other.brand,
      model = other.model,
      year = other.year;
  
  @override
  String toString() => '$year $brand $model';
}

void exercice5_2() {
  print('\n=== EXERCICE 5.2 : Constructeurs nommés ===');
  
  // Constructeur par défaut
  Car car1 = Car('Toyota', 'Camry', 2022);
  print('Car1: $car1');
  
  // Constructeur nommé fromString
  Car car2 = Car.fromString('Honda-Civic-2021');
  print('Car2: $car2');
  
  // Constructeur nommé copy
  Car car3 = Car.copy(car1);
  print('Car3 (copie): $car3');
}

// ============ EXERCICE 5.3 : Factory constructors ============

class Animal {
  String name;
  String type;
  
  Animal(this.name, this.type);
  
  // Factory constructor pour créer des animaux
  factory Animal.dog(String name) {
    return Animal(name, 'Chien');
  }
  
  factory Animal.cat(String name) {
    return Animal(name, 'Chat');
  }
  
  factory Animal.bird(String name) {
    return Animal(name, 'Oiseau');
  }
  
  void speak() {
    switch (type) {
      case 'Chien':
        print('$name dit: Ouaf!');
        break;
      case 'Chat':
        print('$name dit: Miaou!');
        break;
      case 'Oiseau':
        print('$name dit: Cui-cui!');
        break;
      default:
        print('$name fait un bruit');
    }
  }
  
  @override
  String toString() => '$name ($type)';
}

void exercice5_3() {
  print('\n=== EXERCICE 5.3 : Factory constructors ===');
  
  Animal dog = Animal.dog('Rex');
  Animal cat = Animal.cat('Minou');
  Animal bird = Animal.bird('Piou');
  
  print('$dog');
  print('$cat');
  print('$bird');
  
  dog.speak();
  cat.speak();
  bird.speak();
}

// ============ EXERCICE 5.4 : Getters et Setters ============

class Rectangle {
  double _width;  // attribut privé
  double _height;
  
  Rectangle(this._width, this._height);
  
  // Getters
  double get width => _width;
  double get height => _height;
  double get area => _width * _height;
  double get perimeter => 2 * (_width + _height);
  
  // Setters
  set width(double value) {
    if (value > 0) {
      _width = value;
    } else {
      throw ArgumentError('Width doit être positive');
    }
  }
  
  set height(double value) {
    if (value > 0) {
      _height = value;
    } else {
      throw ArgumentError('Height doit être positive');
    }
  }
  
  @override
  String toString() => 'Rectangle(${_width}x$_height)';
}

void exercice5_4() {
  print('\n=== EXERCICE 5.4 : Getters et Setters ===');
  
  Rectangle rect = Rectangle(10, 5);
  print('Rectangle: $rect');
  print('Aire: ${rect.area}');
  print('Périmètre: ${rect.perimeter}');
  
  // Utiliser les setters
  rect.width = 15;
  rect.height = 8;
  print('Nouveau rectangle: $rect');
  print('Nouvelle aire: ${rect.area}');
}

// ============ EXERCICE 5.5 : Héritage ============

class Employee {
  String name;
  double salary;
  
  Employee(this.name, this.salary);
  
  void work() {
    print('$name travaille');
  }
  
  void getSalary() {
    print('$name gagne: ${salary}€');
  }
  
  @override
  String toString() => 'Employee(name: $name, salary: $salary)';
}

class Manager extends Employee {
  int teamSize;
  
  Manager(String name, double salary, this.teamSize) 
    : super(name, salary);
  
  @override
  void work() {
    print('$name gère une équipe de $teamSize personnes');
  }
  
  void conductMeeting() {
    print('$name dirige une réunion');
  }
}

class Developer extends Employee {
  String language;
  
  Developer(String name, double salary, this.language) 
    : super(name, salary);
  
  @override
  void work() {
    print('$name développe en $language');
  }
  
  void codeReview() {
    print('$name fait une revue de code');
  }
}

void exercice5_5() {
  print('\n=== EXERCICE 5.5 : Héritage ===');
  
  Employee emp = Employee('John', 30000);
  emp.work();
  emp.getSalary();
  
  print('\n---');
  
  Manager manager = Manager('Alice', 50000, 5);
  manager.work();
  manager.getSalary();
  manager.conductMeeting();
  
  print('\n---');
  
  Developer dev = Developer('Bob', 40000, 'Dart');
  dev.work();
  dev.getSalary();
  dev.codeReview();
}

// ============ EXERCICE 5.6 : Interfaces (à travers des classes abstraites) ============

abstract class Vehicle {
  String brand;
  
  Vehicle(this.brand);
  
  void start();
  void stop();
  void honk();
}

class Car2 implements Vehicle {
  @override
  String brand;
  
  Car2(this.brand);
  
  @override
  void start() => print('$brand démarre avec un ronronnement');
  
  @override
  void stop() => print('$brand s\'arrête');
  
  @override
  void honk() => print('$brand fait: Bip bip!');
}

class Motorcycle implements Vehicle {
  @override
  String brand;
  
  Motorcycle(this.brand);
  
  @override
  void start() => print('$brand démarre avec un vrombissement');
  
  @override
  void stop() => print('$brand s\'arrête');
  
  @override
  void honk() => print('$brand fait: Bzzzzz!');
}

void exercice5_6() {
  print('\n=== EXERCICE 5.6 : Interfaces ===');
  
  List<Vehicle> vehicles = [
    Car2('Toyota'),
    Motorcycle('Harley-Davidson')
  ];
  
  for (Vehicle v in vehicles) {
    v.start();
    v.honk();
    v.stop();
    print('---');
  }
}

// ============ EXERCICE 5.7 : Classes abstraites ============

abstract class Shape {
  String name;
  
  Shape(this.name);
  
  double calculateArea();
  
  void display() {
    print('Forme: $name, Aire: ${calculateArea()}');
  }
}

class Circle extends Shape {
  double radius;
  
  Circle(this.radius) : super('Cercle');
  
  @override
  double calculateArea() => 3.14 * radius * radius;
}

class Square extends Shape {
  double side;
  
  Square(this.side) : super('Carré');
  
  @override
  double calculateArea() => side * side;
}

void exercice5_7() {
  print('\n=== EXERCICE 5.7 : Classes abstraites ===');
  
  List<Shape> shapes = [
    Circle(5),
    Square(4),
    Circle(3)
  ];
  
  for (Shape shape in shapes) {
    shape.display();
  }
}

// ============ EXERCICE 5.8 : Statiques et Constantes ============

class MathUtils {
  static const double PI = 3.14159;
  static const double E = 2.71828;
  
  static double circleArea(double radius) {
    return PI * radius * radius;
  }
  
  static int fibonacci(int n) {
    if (n <= 1) return n;
    return fibonacci(n - 1) + fibonacci(n - 2);
  }
}

void exercice5_8() {
  print('\n=== EXERCICE 5.8 : Statiques et Constantes ===');
  
  print('PI = ${MathUtils.PI}');
  print('E = ${MathUtils.E}');
  
  double area = MathUtils.circleArea(5);
  print('Aire du cercle (r=5): $area');
  
  print('Fibonacci(10) = ${MathUtils.fibonacci(10)}');
}

// ============ EXERCICE 5.9 : Énumérations ============

enum Status {
  active,
  inactive,
  pending,
  deleted
}

enum Priority {
  low,
  medium,
  high
}

class Task {
  String title;
  Status status;
  Priority priority;
  
  Task(this.title, this.status, this.priority);
  
  bool isUrgent() => priority == Priority.high;
  
  @override
  String toString() => '$title [$status] - Priorité: $priority';
}

void exercice5_9() {
  print('\n=== EXERCICE 5.9 : Énumérations ===');
  
  Task task1 = Task('Terminer rapport', Status.active, Priority.high);
  Task task2 = Task('Email', Status.pending, Priority.low);
  Task task3 = Task('Réunion', Status.active, Priority.medium);
  
  print('$task1 - Urgent: ${task1.isUrgent()}');
  print('$task2 - Urgent: ${task2.isUrgent()}');
  print('$task3 - Urgent: ${task3.isUrgent()}');
  
  // Itérer sur les enums
  print('\nTous les statuts:');
  for (Status s in Status.values) {
    print('  - $s');
  }
}

// ============ EXERCICE 5.10 : Mixins ============

mixin Runnable {
  void run() {
    print('Je cours!');
  }
}

mixin Swimmable {
  void swim() {
    print('Je nage!');
  }
}

class Duck with Runnable, Swimmable {
  String name;
  
  Duck(this.name);
  
  void quack() {
    print('$name couine: Coin-coin!');
  }
}

class Athlete with Runnable {
  String name;
  
  Athlete(this.name);
  
  void train() {
    print('$name s\'entraîne');
  }
}

void exercice5_10() {
  print('\n=== EXERCICE 5.10 : Mixins ===');
  
  Duck duck = Duck('Canard');
  duck.quack();
  duck.run();
  duck.swim();
  
  print('\n---');
  
  Athlete athlete = Athlete('Alice');
  athlete.train();
  athlete.run();
}

/// Fonction principale
void main() {
  exercice5_1();
  exercice5_2();
  exercice5_3();
  exercice5_4();
  exercice5_5();
  exercice5_6();
  exercice5_7();
  exercice5_8();
  exercice5_9();
  exercice5_10();
  
  print('\n✅ Tous les exercices sur la POO sont complétés!');
}

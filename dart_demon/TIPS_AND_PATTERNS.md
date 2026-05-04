# 🎓 Astuces et Patterns Dart

## Astuces Dart essentielles

### 1. Null Safety

**Avant (non-null)**
```dart
String name = 'Alice';  // Ne peut pas être null
```

**Nullable**
```dart
String? name = null;  // Peut être null

// Accès sécurisé
print(name?.length);  // Affiche null si name est null
```

**Opérateur ??**
```dart
String displayName = name ?? 'Anonyme';  // Utilise 'Anonyme' si name est null
```

**Opérateur ??=**
```dart
name ??= 'John';  // Assigne seulement si name est null
```

### 2. Destructuration dans les collections

```dart
List<int> numbers = [1, 2, 3];
int a = numbers[0];
int b = numbers[1];

// Mieux : spread operator
List<int> moreNumbers = [...numbers, 4, 5, 6];
```

### 3. Mappage et filtrage en chaîne

```dart
// ❌ Moins lisible
List<int> result = [];
for (int n in numbers) {
  if (n % 2 == 0) {
    result.add(n * 2);
  }
}

// ✅ Plus lisible
List<int> result = numbers
  .where((n) => n % 2 == 0)
  .map((n) => n * 2)
  .toList();
```

### 4. Extension methods

```dart
extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }
}

print('hello'.capitalize());  // 'Hello'
```

### 5. Named parameters

```dart
// ✅ Bien
void printUser({
  required String name,
  required int age,
  String city = 'Paris',
}) {
  print('$name, $age ans, $city');
}

printUser(name: 'Alice', age: 30);
```

---

## Patterns Dart utiles

### Pattern 1: Factory Constructor

```dart
abstract class Vehicle {
  String brand;
  Vehicle(this.brand);
  
  factory Vehicle(String type, String brand) {
    switch (type) {
      case 'car':
        return Car(brand);
      case 'bike':
        return Bike(brand);
      default:
        throw Exception('Type inconnu');
    }
  }
}

class Car extends Vehicle {
  Car(String brand) : super(brand);
}

class Bike extends Vehicle {
  Bike(String brand) : super(brand);
}

// Utilisation
Vehicle car = Vehicle('car', 'Toyota');
Vehicle bike = Vehicle('bike', 'Harley');
```

### Pattern 2: Singleton

```dart
class Database {
  static final Database _instance = Database._internal();
  
  factory Database() {
    return _instance;
  }
  
  Database._internal();
  
  void connect() {
    print('Connecté à la base de données');
  }
}

// Utilisation
Database db1 = Database();
Database db2 = Database();
assert(identical(db1, db2));  // true - même instance
```

### Pattern 3: Builder

```dart
class User {
  final String name;
  final int age;
  final String? email;
  final String? phone;
  
  User({
    required this.name,
    required this.age,
    this.email,
    this.phone,
  });
}

class UserBuilder {
  String? _name;
  int? _age;
  String? _email;
  String? _phone;
  
  UserBuilder setName(String name) {
    _name = name;
    return this;
  }
  
  UserBuilder setAge(int age) {
    _age = age;
    return this;
  }
  
  UserBuilder setEmail(String email) {
    _email = email;
    return this;
  }
  
  UserBuilder setPhone(String phone) {
    _phone = phone;
    return this;
  }
  
  User build() {
    return User(
      name: _name!,
      age: _age!,
      email: _email,
      phone: _phone,
    );
  }
}

// Utilisation
User user = UserBuilder()
  .setName('Alice')
  .setAge(30)
  .setEmail('alice@example.com')
  .build();
```

### Pattern 4: Observer

```dart
class EventBus {
  static final EventBus _instance = EventBus._internal();
  final Map<String, List<Function>> _listeners = {};
  
  factory EventBus() => _instance;
  EventBus._internal();
  
  void on(String event, Function callback) {
    _listeners.putIfAbsent(event, () => []).add(callback);
  }
  
  void emit(String event, [dynamic data]) {
    _listeners[event]?.forEach((callback) => callback(data));
  }
}

// Utilisation
EventBus bus = EventBus();
bus.on('userAdded', (user) => print('Nouvel utilisateur: $user'));
bus.emit('userAdded', 'Alice');
```

### Pattern 5: Repository

```dart
abstract class UserRepository {
  Future<User?> getUser(String id);
  Future<List<User>> getAllUsers();
  Future<void> addUser(User user);
}

class UserRepositoryImpl implements UserRepository {
  final List<User> _users = [];
  
  @override
  Future<User?> getUser(String id) async {
    return _users.firstWhere(
      (u) => u.id == id,
      orElse: () => null,
    );
  }
  
  @override
  Future<List<User>> getAllUsers() async => _users;
  
  @override
  Future<void> addUser(User user) async => _users.add(user);
}
```

---

## Bonnes pratiques

### 1. Nommage

```dart
// ✅ Bon
const maxRetries = 3;
Future<List<User>> fetchUsers() { }
bool isValid() { }

// ❌ Mauvais
const MAX_RETRIES = 3;
fetch_users() { }
isvalidate() { }
```

### 2. Commentaires

```dart
/// Classe pour gérer les utilisateurs
/// 
/// Utilise le pattern Repository pour l'accès aux données.
/// 
/// Exemple:
/// ```dart
/// final repo = UserRepository();
/// final users = await repo.getAllUsers();
/// ```
class UserRepository {
  // ...
}
```

### 3. Gestion d'erreurs

```dart
// ✅ Bien
try {
  final result = await fetchData();
  return result;
} on TimeoutException {
  print('Timeout');
} on FormatException {
  print('Format invalide');
} catch (e) {
  print('Erreur: $e');
} finally {
  print('Nettoyage');
}

// ❌ Éviter
try {
  final result = await fetchData();
} catch (e) {
  print(e);
}
```

### 4. Type safety

```dart
// ✅ Bon
List<String> names = ['Alice', 'Bob'];
Map<String, int> scores = {'Alice': 95, 'Bob': 87};

// ❌ Éviter (type dynamic)
List names = ['Alice', 'Bob'];  // type: List<dynamic>
var scores = {'Alice': 95, 'Bob': 87};  // type: Map<String, int> - ok, mais moins explicite
```

### 5. Const pour les constantes

```dart
// ✅ Bon
const appName = 'My App';
const maxRetries = 3;

// ❌ Éviter
final appName = 'My App';  // Peut être modifié
var maxRetries = 3;  // Type dynamique
```

---

## Performance

### 1. Utiliser List.generate pour les collections

```dart
// ✅ Bien
List<int> numbers = List.generate(1000, (i) => i);

// ❌ Moins efficace
List<int> numbers = [];
for (int i = 0; i < 1000; i++) {
  numbers.add(i);
}
```

### 2. Utiliser Map pour les recherches rapides

```dart
// ✅ Bien - O(1)
Map<String, User> usersMap = {'id1': user1, 'id2': user2};
User? user = usersMap['id1'];

// ❌ Moins efficace - O(n)
List<User> usersList = [user1, user2];
User? user = usersList.firstWhere((u) => u.id == 'id1', orElse: () => null);
```

### 3. Lazy evaluation

```dart
// ✅ Bien
Iterable<int> evens = numbers.where((n) => n % 2 == 0);
// Pas d'allocation de liste jusqu'à utilisation

// ❌ Moins efficace
List<int> evens = numbers.where((n) => n % 2 == 0).toList();
// Crée une nouvelle liste immédiatement
```

---

## Dépannage commun

### Problème: Null reference

```dart
// ❌ Erreur
String? name = null;
print(name.length);  // ERREUR: null reference

// ✅ Solution
print(name?.length);  // null
print(name?.length ?? 0);  // 0
```

### Problème: Type mismatch

```dart
// ❌ Erreur
List<String> strings = ['a', 'b'];
List<dynamic> dynamics = strings as List<int>;  // ERREUR

// ✅ Solution
List<String> strings = ['a', 'b'];
List<dynamic> dynamics = strings.cast<dynamic>();
```

### Problème: Modification de liste en itération

```dart
// ❌ Erreur
for (var item in items) {
  if (item == 5) {
    items.remove(item);  // Problème: modifie la liste en cours d'itération
  }
}

// ✅ Solution
items.removeWhere((item) => item == 5);

// Ou
for (var item in items.toList()) {  // Copie temporaire
  if (item == 5) {
    items.remove(item);
  }
}
```

---

## Ressources utiles

- [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style)
- [Dart Patterns](https://dart.dev/guides/language/patterns)
- [Flutter Best Practices](https://flutter.dev/docs/testing/best-practices)

---

**Bonne programmation! 🚀**

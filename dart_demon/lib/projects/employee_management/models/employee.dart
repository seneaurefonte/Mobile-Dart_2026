/// Modèles pour le système de gestion des employés
/// Architecture MVC - Layer: Model

/// Énumération pour les types d'employés
enum EmployeeType {
  developer,
  manager,
  designer,
  analyst
}

/// Énumération pour le statut des employés
enum EmployeeStatus {
  active,
  inactive,
  onLeave,
  terminated
}

/// Classe abstraite de base pour tous les employés
/// Principe SOLID: Single Responsibility - chaque classe a une responsabilité unique
abstract class Employee {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final double baseSalary;
  final DateTime hireDate;
  EmployeeStatus status;
  
  Employee({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.baseSalary,
    required this.hireDate,
    this.status = EmployeeStatus.active,
  });
  
  // Propriété calculée
  String get fullName => '$firstName $lastName';
  
  // Propriété abstraite pour le type d'employé
  EmployeeType get employeeType;
  
  // Méthode abstraite pour calculer le salaire
  double calculateSalary();
  
  // Méthodes concrètes
  int getYearsOfService() {
    return DateTime.now().year - hireDate.year;
  }
  
  void displayInfo() {
    print('ID: $id | $fullName | Email: $email | Statut: $status');
  }
  
  @override
  String toString() => 'Employee(id: $id, name: $fullName, salary: ${calculateSalary()}€)';
}

/// Classe pour les développeurs
/// Hérite d'Employee et ajoute des propriétés spécifiques
class Developer extends Employee {
  final String primaryLanguage;
  final List<String> skills;
  final int linesOfCodeWritten;
  
  Developer({
    required String id,
    required String firstName,
    required String lastName,
    required String email,
    required double baseSalary,
    required DateTime hireDate,
    required this.primaryLanguage,
    this.skills = const [],
    this.linesOfCodeWritten = 0,
    EmployeeStatus status = EmployeeStatus.active,
  }) : super(
    id: id,
    firstName: firstName,
    lastName: lastName,
    email: email,
    baseSalary: baseSalary,
    hireDate: hireDate,
    status: status,
  );
  
  // Factory constructor : crée un développeur junior
  factory Developer.junior(String id, String firstName, String lastName) {
    return Developer(
      id: id,
      firstName: firstName,
      lastName: lastName,
      email: '${firstName.toLowerCase()}.${lastName.toLowerCase()}@company.com',
      baseSalary: 30000,
      hireDate: DateTime.now(),
      primaryLanguage: 'Dart',
      skills: ['Dart', 'Flutter', 'OOP'],
    );
  }
  
  // Factory constructor : crée un développeur senior
  factory Developer.senior(String id, String firstName, String lastName) {
    return Developer(
      id: id,
      firstName: firstName,
      lastName: lastName,
      email: '${firstName.toLowerCase()}.${lastName.toLowerCase()}@company.com',
      baseSalary: 50000,
      hireDate: DateTime.now().subtract(Duration(days: 365 * 5)),
      primaryLanguage: 'Dart',
      skills: ['Dart', 'Flutter', 'OOP', 'Design Patterns', 'Architecture'],
      linesOfCodeWritten: 100000,
    );
  }
  
  // Constructeur nommé pour la copie
  Developer.copy(Developer other)
    : primaryLanguage = other.primaryLanguage,
      skills = List.from(other.skills),
      linesOfCodeWritten = other.linesOfCodeWritten,
      super(
        id: other.id,
        firstName: other.firstName,
        lastName: other.lastName,
        email: other.email,
        baseSalary: other.baseSalary,
        hireDate: other.hireDate,
        status: other.status,
      );
  
  @override
  EmployeeType get employeeType => EmployeeType.developer;
  
  @override
  double calculateSalary() {
    // Bonus basé sur l'expérience et le nombre de skills
    double bonus = baseSalary * (0.05 * getYearsOfService() + 0.02 * skills.length);
    return baseSalary + bonus;
  }
  
  void addSkill(String skill) {
    if (!skills.contains(skill)) {
      (skills as List<String>).add(skill);
    }
  }
  
  @override
  void displayInfo() {
    super.displayInfo();
    print('  Type: Développeur | Langage: $primaryLanguage | Skills: ${skills.join(", ")}');
  }
}

/// Classe pour les managers
/// Hérite d'Employee et gère une équipe
class Manager extends Employee {
  final List<String> managedEmployeeIds;
  final int teamSize;
  final String department;
  
  Manager({
    required String id,
    required String firstName,
    required String lastName,
    required String email,
    required double baseSalary,
    required DateTime hireDate,
    required this.department,
    this.managedEmployeeIds = const [],
    this.teamSize = 0,
    EmployeeStatus status = EmployeeStatus.active,
  }) : super(
    id: id,
    firstName: firstName,
    lastName: lastName,
    email: email,
    baseSalary: baseSalary,
    hireDate: hireDate,
    status: status,
  );
  
  // Factory constructor : créer un manager junior
  factory Manager.junior(String id, String firstName, String lastName, String department) {
    return Manager(
      id: id,
      firstName: firstName,
      lastName: lastName,
      email: '${firstName.toLowerCase()}.${lastName.toLowerCase()}@company.com',
      baseSalary: 40000,
      hireDate: DateTime.now(),
      department: department,
      teamSize: 3,
    );
  }
  
  // Factory constructor : créer un manager senior
  factory Manager.senior(String id, String firstName, String lastName, String department) {
    return Manager(
      id: id,
      firstName: firstName,
      lastName: lastName,
      email: '${firstName.toLowerCase()}.${lastName.toLowerCase()}@company.com',
      baseSalary: 60000,
      hireDate: DateTime.now().subtract(Duration(days: 365 * 8)),
      department: department,
      teamSize: 10,
    );
  }
  
  // Constructeur nommé pour créer depuis une map
  Manager.fromMap(Map<String, dynamic> data)
    : department = data['department'] ?? 'Unknown',
      managedEmployeeIds = List.from(data['managed'] ?? []),
      teamSize = data['teamSize'] ?? 0,
      super(
        id: data['id'],
        firstName: data['firstName'],
        lastName: data['lastName'],
        email: data['email'],
        baseSalary: data['baseSalary'],
        hireDate: DateTime.parse(data['hireDate']),
        status: _parseStatus(data['status']),
      );
  
  @override
  EmployeeType get employeeType => EmployeeType.manager;
  
  @override
  double calculateSalary() {
    // Bonus basé sur l'expérience et la taille de l'équipe
    double bonus = baseSalary * (0.1 * getYearsOfService() + 0.05 * teamSize);
    return baseSalary + bonus;
  }
  
  void addTeamMember(String employeeId) {
    if (!managedEmployeeIds.contains(employeeId)) {
      (managedEmployeeIds as List<String>).add(employeeId);
    }
  }
  
  void removeTeamMember(String employeeId) {
    (managedEmployeeIds as List<String>).remove(employeeId);
  }
  
  @override
  void displayInfo() {
    super.displayInfo();
    print('  Type: Manager | Département: $department | Équipe: $teamSize personnes');
  }
}

/// Classe pour les designers
class Designer extends Employee {
  final String designSpecialty;
  final int projectsCompleted;
  final List<String> tools;
  
  Designer({
    required String id,
    required String firstName,
    required String lastName,
    required String email,
    required double baseSalary,
    required DateTime hireDate,
    required this.designSpecialty,
    this.projectsCompleted = 0,
    this.tools = const [],
    EmployeeStatus status = EmployeeStatus.active,
  }) : super(
    id: id,
    firstName: firstName,
    lastName: lastName,
    email: email,
    baseSalary: baseSalary,
    hireDate: hireDate,
    status: status,
  );
  
  @override
  EmployeeType get employeeType => EmployeeType.designer;
  
  @override
  double calculateSalary() {
    double bonus = baseSalary * (0.03 * projectsCompleted);
    return baseSalary + bonus;
  }
  
  @override
  void displayInfo() {
    super.displayInfo();
    print('  Type: Designer | Spécialité: $designSpecialty | Outils: ${tools.join(", ")}');
  }
}

/// Classe pour les analystes
class Analyst extends Employee {
  final String analysisArea;
  final int reportsCreated;
  
  Analyst({
    required String id,
    required String firstName,
    required String lastName,
    required String email,
    required double baseSalary,
    required DateTime hireDate,
    required this.analysisArea,
    this.reportsCreated = 0,
    EmployeeStatus status = EmployeeStatus.active,
  }) : super(
    id: id,
    firstName: firstName,
    lastName: lastName,
    email: email,
    baseSalary: baseSalary,
    hireDate: hireDate,
    status: status,
  );
  
  @override
  EmployeeType get employeeType => EmployeeType.analyst;
  
  @override
  double calculateSalary() {
    double bonus = baseSalary * (0.02 * reportsCreated);
    return baseSalary + bonus;
  }
  
  @override
  void displayInfo() {
    super.displayInfo();
    print('  Type: Analyst | Domaine: $analysisArea | Rapports: $reportsCreated');
  }
}

/// Classe pour gérer les statistiques des employés
class EmployeeStatistics {
  final List<Employee> employees;
  
  EmployeeStatistics(this.employees);
  
  int getTotalCount() => employees.length;
  
  int getCountByType(EmployeeType type) {
    return employees.where((e) => e.employeeType == type).length;
  }
  
  double getTotalPayroll() {
    return employees.fold(0, (sum, emp) => sum + emp.calculateSalary());
  }
  
  double getAverageSalary() {
    if (employees.isEmpty) return 0;
    return getTotalPayroll() / employees.length;
  }
  
  double getHighestSalary() {
    if (employees.isEmpty) return 0;
    return employees.map((e) => e.calculateSalary()).reduce((a, b) => a > b ? a : b);
  }
  
  double getLowestSalary() {
    if (employees.isEmpty) return 0;
    return employees.map((e) => e.calculateSalary()).reduce((a, b) => a < b ? a : b);
  }
  
  Map<EmployeeStatus, int> getStatusDistribution() {
    Map<EmployeeStatus, int> distribution = {};
    for (var employee in employees) {
      distribution[employee.status] = (distribution[employee.status] ?? 0) + 1;
    }
    return distribution;
  }
}

/// Fonction helper pour parser le statut
EmployeeStatus _parseStatus(String? status) {
  switch (status) {
    case 'active':
      return EmployeeStatus.active;
    case 'inactive':
      return EmployeeStatus.inactive;
    case 'onLeave':
      return EmployeeStatus.onLeave;
    case 'terminated':
      return EmployeeStatus.terminated;
    default:
      return EmployeeStatus.active;
  }
}

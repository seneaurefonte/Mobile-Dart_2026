/// Service de gestion des employés
/// Architecture MVC - Layer: Service/Repository
/// Principe SOLID: Dependency Inversion, Single Responsibility

import 'employee.dart';

/// Interface pour le repository des employés
/// Principe SOLID: Dependency Inversion Principle (DIP)
abstract class EmployeeRepository {
  void addEmployee(Employee employee);
  void removeEmployee(String id);
  Employee? getEmployee(String id);
  List<Employee> getAllEmployees();
  List<Employee> getEmployeesByType(EmployeeType type);
  void updateEmployee(Employee employee);
  bool existsEmployee(String id);
}

/// Implémentation du repository
/// Cette classe gère le stockage et la récupération des employés
class EmployeeService implements EmployeeRepository {
  // Utiliser une Map pour un accès rapide par ID
  final Map<String, Employee> _employees = {};
  
  // Liste pour maintenir l'ordre d'insertion
  final List<String> _employeeIds = [];
  
  @override
  void addEmployee(Employee employee) {
    if (!_employees.containsKey(employee.id)) {
      _employees[employee.id] = employee;
      _employeeIds.add(employee.id);
    } else {
      throw Exception('Employé avec l\'ID ${employee.id} existe déjà');
    }
  }
  
  @override
  void removeEmployee(String id) {
    if (_employees.containsKey(id)) {
      _employees.remove(id);
      _employeeIds.remove(id);
    } else {
      throw Exception('Employé avec l\'ID $id non trouvé');
    }
  }
  
  @override
  Employee? getEmployee(String id) {
    return _employees[id];
  }
  
  @override
  List<Employee> getAllEmployees() {
    return _employeeIds.map((id) => _employees[id]!).toList();
  }
  
  @override
  List<Employee> getEmployeesByType(EmployeeType type) {
    return _employees.values
        .where((emp) => emp.employeeType == type)
        .toList();
  }
  
  @override
  void updateEmployee(Employee employee) {
    if (_employees.containsKey(employee.id)) {
      _employees[employee.id] = employee;
    } else {
      throw Exception('Employé avec l\'ID ${employee.id} non trouvé');
    }
  }
  
  @override
  bool existsEmployee(String id) {
    return _employees.containsKey(id);
  }
  
  /// Méthode supplémentaire : rechercher par nom
  List<Employee> searchByName(String query) {
    String lowerQuery = query.toLowerCase();
    return _employees.values
        .where((emp) => emp.fullName.toLowerCase().contains(lowerQuery))
        .toList();
  }
  
  /// Méthode supplémentaire : obtenir les employés actifs
  List<Employee> getActiveEmployees() {
    return _employees.values
        .where((emp) => emp.status == EmployeeStatus.active)
        .toList();
  }
  
  /// Méthode supplémentaire : obtenir les statistiques
  EmployeeStatistics getStatistics() {
    return EmployeeStatistics(getAllEmployees());
  }
  
  /// Méthode supplémentaire : exporter en liste de maps
  List<Map<String, dynamic>> exportToMapList() {
    return _employees.values.map((emp) {
      return {
        'id': emp.id,
        'firstName': emp.firstName,
        'lastName': emp.lastName,
        'email': emp.email,
        'baseSalary': emp.baseSalary,
        'hireDate': emp.hireDate.toIso8601String(),
        'status': emp.status.toString(),
        'type': emp.employeeType.toString(),
        if (emp is Developer) ...{
          'primaryLanguage': emp.primaryLanguage,
          'skills': emp.skills,
        },
        if (emp is Manager) ...{
          'department': emp.department,
          'teamSize': emp.teamSize,
        }
      };
    }).toList();
  }
}

/// Service de rapports pour analyser les employés
class ReportService {
  final EmployeeService employeeService;
  
  ReportService(this.employeeService);
  
  /// Générer un rapport de paie
  void generatePayrollReport() {
    print('╔════════════════════════════════════════════════════════════╗');
    print('║              RAPPORT DE PAIE DES EMPLOYÉS                  ║');
    print('╚════════════════════════════════════════════════════════════╝');
    
    List<Employee> employees = employeeService.getAllEmployees();
    EmployeeStatistics stats = employeeService.getStatistics();
    
    double totalPayroll = 0;
    
    for (Employee emp in employees) {
      double salary = emp.calculateSalary();
      totalPayroll += salary;
      print('${emp.fullName.padRight(30)} : ${salary.toStringAsFixed(2).padLeft(10)}€');
    }
    
    print('─' * 62);
    print('TOTAL PAYROLL: ${totalPayroll.toStringAsFixed(2).padLeft(40)}€');
    print('MOYENNE: ${stats.getAverageSalary().toStringAsFixed(2).padLeft(44)}€');
    print('PLUS HAUT: ${stats.getHighestSalary().toStringAsFixed(2).padLeft(43)}€');
    print('PLUS BAS: ${stats.getLowestSalary().toStringAsFixed(2).padLeft(44)}€');
    print();
  }
  
  /// Générer un rapport de ressources humaines
  void generateHRReport() {
    print('╔════════════════════════════════════════════════════════════╗');
    print('║         RAPPORT RESSOURCES HUMAINES                        ║');
    print('╚════════════════════════════════════════════════════════════╝');
    
    EmployeeStatistics stats = employeeService.getStatistics();
    
    print('TOTAL EMPLOYÉS: ${stats.getTotalCount()}');
    print('\nDISTRIBUTION PAR TYPE:');
    print('  • Développeurs: ${stats.getCountByType(EmployeeType.developer)}');
    print('  • Managers: ${stats.getCountByType(EmployeeType.manager)}');
    print('  • Designers: ${stats.getCountByType(EmployeeType.designer)}');
    print('  • Analystes: ${stats.getCountByType(EmployeeType.analyst)}');
    
    print('\nDISTRIBUTION PAR STATUT:');
    Map<EmployeeStatus, int> distribution = stats.getStatusDistribution();
    distribution.forEach((status, count) {
      print('  • $status: $count');
    });
    print();
  }
  
  /// Générer un rapport par département (pour les managers)
  void generateDepartmentReport() {
    print('╔════════════════════════════════════════════════════════════╗');
    print('║              RAPPORT PAR DÉPARTEMENT                       ║');
    print('╚════════════════════════════════════════════════════════════╝');
    
    Map<String, List<Manager>> departments = {};
    
    for (var emp in employeeService.getAllEmployees()) {
      if (emp is Manager) {
        if (!departments.containsKey(emp.department)) {
          departments[emp.department] = [];
        }
        departments[emp.department]!.add(emp);
      }
    }
    
    for (var dept in departments.entries) {
      print('\nDÉPARTEMENT: ${dept.key}');
      print('─' * 62);
      for (var manager in dept.value) {
        print('Manager: ${manager.fullName}');
        print('  Équipe: ${manager.teamSize} personnes');
        print('  Salaire: ${manager.calculateSalary().toStringAsFixed(2)}€');
      }
    }
    print();
  }
}

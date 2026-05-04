/// Contrôleur pour la gestion des employés
/// Architecture MVC - Layer: Controller
/// Principe SOLID: Single Responsibility, Open/Closed

import '../models/employee.dart';
import '../services/employee_service.dart';

/// Contrôleur principal pour gérer les employés
/// Interagit entre le service et la vue
class EmployeeController {
  final EmployeeService _employeeService;
  final ReportService _reportService;
  
  EmployeeController()
    : _employeeService = EmployeeService(),
      _reportService = ReportService(EmployeeService()) {
    // Initialiser le service de rapport avec le même service
    _reportService.employeeService = _employeeService;
  }
  
  /// Ajouter un nouvel employé
  void addEmployee(Employee employee) {
    try {
      _employeeService.addEmployee(employee);
      print('✅ Employé ajouté avec succès: ${employee.fullName}');
    } catch (e) {
      print('❌ Erreur: $e');
    }
  }
  
  /// Ajouter plusieurs employés
  void addMultipleEmployees(List<Employee> employees) {
    for (var emp in employees) {
      addEmployee(emp);
    }
  }
  
  /// Supprimer un employé
  void removeEmployee(String id) {
    try {
      Employee? emp = _employeeService.getEmployee(id);
      if (emp != null) {
        _employeeService.removeEmployee(id);
        print('✅ Employé supprimé: ${emp.fullName}');
      }
    } catch (e) {
      print('❌ Erreur: $e');
    }
  }
  
  /// Obtenir les détails d'un employé
  void displayEmployeeDetails(String id) {
    Employee? emp = _employeeService.getEmployee(id);
    if (emp != null) {
      print('\n╔════════════════════════════════════════════════════════════╗');
      print('║              DÉTAILS DE L\'EMPLOYÉ                        ║');
      print('╚════════════════════════════════════════════════════════════╝');
      print('ID: ${emp.id}');
      print('Nom: ${emp.fullName}');
      print('Email: ${emp.email}');
      print('Salaire de base: ${emp.baseSalary}€');
      print('Salaire calculé: ${emp.calculateSalary()}€');
      print('Date d\'embauche: ${emp.hireDate.toIso8601String()}');
      print('Années de service: ${emp.getYearsOfService()}');
      print('Statut: ${emp.status}');
      
      if (emp is Developer) {
        print('--- Informations Développeur ---');
        print('Langage principal: ${emp.primaryLanguage}');
        print('Compétences: ${emp.skills.join(", ")}');
        print('Lignes de code écrites: ${emp.linesOfCodeWritten}');
      } else if (emp is Manager) {
        print('--- Informations Manager ---');
        print('Département: ${emp.department}');
        print('Taille de l\'équipe: ${emp.teamSize}');
        print('Employés gérés: ${emp.managedEmployeeIds.join(", ")}');
      } else if (emp is Designer) {
        print('--- Informations Designer ---');
        print('Spécialité: ${emp.designSpecialty}');
        print('Projets complétés: ${emp.projectsCompleted}');
        print('Outils: ${emp.tools.join(", ")}');
      } else if (emp is Analyst) {
        print('--- Informations Analyst ---');
        print('Domaine d\'analyse: ${emp.analysisArea}');
        print('Rapports créés: ${emp.reportsCreated}');
      }
      print();
    } else {
      print('❌ Employé non trouvé avec l\'ID: $id');
    }
  }
  
  /// Afficher tous les employés
  void displayAllEmployees() {
    List<Employee> employees = _employeeService.getAllEmployees();
    
    if (employees.isEmpty) {
      print('Aucun employé dans le système.');
      return;
    }
    
    print('\n╔════════════════════════════════════════════════════════════╗');
    print('║              LISTE DE TOUS LES EMPLOYÉS                   ║');
    print('╚════════════════════════════════════════════════════════════╝');
    
    for (int i = 0; i < employees.length; i++) {
      print('${i + 1}. ${employees[i].fullName} (${employees[i].employeeType}) - Salaire: ${employees[i].calculateSalary()}€');
    }
    print();
  }
  
  /// Afficher les employés par type
  void displayEmployeesByType(EmployeeType type) {
    List<Employee> employees = _employeeService.getEmployeesByType(type);
    
    if (employees.isEmpty) {
      print('Aucun employé du type: $type');
      return;
    }
    
    print('\n╔════════════════════════════════════════════════════════════╗');
    print('║              EMPLOYÉS PAR TYPE: $type                     ║');
    print('╚════════════════════════════════════════════════════════════╝');
    
    for (var emp in employees) {
      emp.displayInfo();
    }
    print();
  }
  
  /// Rechercher des employés par nom
  void searchEmployees(String query) {
    List<Employee> results = _employeeService.searchByName(query);
    
    if (results.isEmpty) {
      print('Aucun employé trouvé correspondant à: $query');
      return;
    }
    
    print('\n╔════════════════════════════════════════════════════════════╗');
    print('║              RÉSULTATS DE LA RECHERCHE                    ║');
    print('╚════════════════════════════════════════════════════════════╝');
    
    for (var emp in results) {
      emp.displayInfo();
    }
    print();
  }
  
  /// Mettre à jour le statut d'un employé
  void updateEmployeeStatus(String id, EmployeeStatus newStatus) {
    try {
      Employee? emp = _employeeService.getEmployee(id);
      if (emp != null) {
        emp.status = newStatus;
        _employeeService.updateEmployee(emp);
        print('✅ Statut de ${emp.fullName} mis à jour: $newStatus');
      }
    } catch (e) {
      print('❌ Erreur: $e');
    }
  }
  
  /// Ajouter un skill à un développeur
  void addSkillToDeveloper(String id, String skill) {
    try {
      Employee? emp = _employeeService.getEmployee(id);
      if (emp is Developer) {
        emp.addSkill(skill);
        _employeeService.updateEmployee(emp);
        print('✅ Compétence "$skill" ajoutée à ${emp.fullName}');
      } else {
        print('❌ L\'employé n\'est pas un développeur');
      }
    } catch (e) {
      print('❌ Erreur: $e');
    }
  }
  
  /// Ajouter un employé à l'équipe d'un manager
  void addTeamMember(String managerId, String employeeId) {
    try {
      Employee? manager = _employeeService.getEmployee(managerId);
      if (manager is Manager) {
        manager.addTeamMember(employeeId);
        _employeeService.updateEmployee(manager);
        print('✅ Employé $employeeId ajouté à l\'équipe de ${manager.fullName}');
      } else {
        print('❌ L\'employé n\'est pas un manager');
      }
    } catch (e) {
      print('❌ Erreur: $e');
    }
  }
  
  /// Obtenir les statistiques
  void displayStatistics() {
    EmployeeStatistics stats = _employeeService.getStatistics();
    
    print('\n╔════════════════════════════════════════════════════════════╗');
    print('║              STATISTIQUES DES EMPLOYÉS                    ║');
    print('╚════════════════════════════════════════════════════════════╝');
    print('Total employés: ${stats.getTotalCount()}');
    print('Développeurs: ${stats.getCountByType(EmployeeType.developer)}');
    print('Managers: ${stats.getCountByType(EmployeeType.manager)}');
    print('Designers: ${stats.getCountByType(EmployeeType.designer)}');
    print('Analystes: ${stats.getCountByType(EmployeeType.analyst)}');
    print('\nMasse salariale totale: ${stats.getTotalPayroll().toStringAsFixed(2)}€');
    print('Salaire moyen: ${stats.getAverageSalary().toStringAsFixed(2)}€');
    print('Salaire le plus élevé: ${stats.getHighestSalary().toStringAsFixed(2)}€');
    print('Salaire le plus bas: ${stats.getLowestSalary().toStringAsFixed(2)}€');
    print();
  }
  
  /// Générer les rapports
  void generatePayrollReport() {
    _reportService.generatePayrollReport();
  }
  
  void generateHRReport() {
    _reportService.generateHRReport();
  }
  
  void generateDepartmentReport() {
    _reportService.generateDepartmentReport();
  }
  
  /// Exporter les données
  List<Map<String, dynamic>> exportEmployeesData() {
    return _employeeService.exportToMapList();
  }
}

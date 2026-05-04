/// Vue pour la gestion des employés
/// Architecture MVC - Layer: View
/// Affiche l'interface utilisateur et gère les interactions

import 'dart:io';
import '../models/employee.dart';
import '../controllers/employee_controller.dart';

/// Classe View pour gérer l'interface utilisateur
class EmployeeManagementView {
  final EmployeeController controller;
  
  EmployeeManagementView(this.controller);
  
  /// Afficher le menu principal
  void showMainMenu() {
    while (true) {
      print('\n╔════════════════════════════════════════════════════════════╗');
      print('║         SYSTÈME DE GESTION DES EMPLOYÉS                  ║');
      print('╚════════════════════════════════════════════════════════════╝');
      print('1. Afficher tous les employés');
      print('2. Rechercher un employé');
      print('3. Afficher les détails d\'un employé');
      print('4. Ajouter un nouvel employé');
      print('5. Supprimer un employé');
      print('6. Mettre à jour le statut d\'un employé');
      print('7. Ajouter une compétence à un développeur');
      print('8. Ajouter un employé à l\'équipe d\'un manager');
      print('9. Afficher les statistiques');
      print('10. Générer des rapports');
      print('11. Quitter');
      print('─' * 62);
      print('Choisissez une option (1-11): ');
      
      String? choice = stdin.readLineSync();
      
      switch (choice) {
        case '1':
          _handleViewAllEmployees();
          break;
        case '2':
          _handleSearchEmployee();
          break;
        case '3':
          _handleViewEmployeeDetails();
          break;
        case '4':
          _handleAddEmployee();
          break;
        case '5':
          _handleDeleteEmployee();
          break;
        case '6':
          _handleUpdateEmployeeStatus();
          break;
        case '7':
          _handleAddSkillToDeveloper();
          break;
        case '8':
          _handleAddTeamMember();
          break;
        case '9':
          _handleViewStatistics();
          break;
        case '10':
          _handleGenerateReports();
          break;
        case '11':
          print('\n👋 Au revoir!');
          return;
        default:
          print('❌ Option invalide. Veuillez réessayer.');
      }
    }
  }
  
  void _handleViewAllEmployees() {
    controller.displayAllEmployees();
  }
  
  void _handleSearchEmployee() {
    print('\nEntrez le nom à rechercher: ');
    String? query = stdin.readLineSync();
    if (query != null && query.isNotEmpty) {
      controller.searchEmployees(query);
    }
  }
  
  void _handleViewEmployeeDetails() {
    print('\nEntrez l\'ID de l\'employé: ');
    String? id = stdin.readLineSync();
    if (id != null && id.isNotEmpty) {
      controller.displayEmployeeDetails(id);
    }
  }
  
  void _handleAddEmployee() {
    print('\n╔════════════════════════════════════════════════════════════╗');
    print('║              AJOUTER UN NOUVEL EMPLOYÉ                    ║');
    print('╚════════════════════════════════════════════════════════════╝');
    
    print('Type d\'employé:');
    print('1. Développeur');
    print('2. Manager');
    print('3. Designer');
    print('4. Analyst');
    print('Choisissez le type: ');
    
    String? typeChoice = stdin.readLineSync();
    
    print('ID de l\'employé: ');
    String? id = stdin.readLineSync();
    print('Prénom: ');
    String? firstName = stdin.readLineSync();
    print('Nom: ');
    String? lastName = stdin.readLineSync();
    print('Email: ');
    String? email = stdin.readLineSync();
    print('Salaire de base: ');
    String? salaryStr = stdin.readLineSync();
    
    if (id == null || firstName == null || lastName == null || 
        email == null || salaryStr == null) {
      print('❌ Données invalides');
      return;
    }
    
    double salary = double.tryParse(salaryStr) ?? 0;
    
    Employee? employee;
    
    switch (typeChoice) {
      case '1':
        print('Langage principal: ');
        String? language = stdin.readLineSync();
        employee = Developer(
          id: id,
          firstName: firstName,
          lastName: lastName,
          email: email,
          baseSalary: salary,
          hireDate: DateTime.now(),
          primaryLanguage: language ?? 'Dart',
        );
        break;
        
      case '2':
        print('Département: ');
        String? department = stdin.readLineSync();
        employee = Manager(
          id: id,
          firstName: firstName,
          lastName: lastName,
          email: email,
          baseSalary: salary,
          hireDate: DateTime.now(),
          department: department ?? 'Unknown',
        );
        break;
        
      case '3':
        print('Spécialité de design: ');
        String? specialty = stdin.readLineSync();
        employee = Designer(
          id: id,
          firstName: firstName,
          lastName: lastName,
          email: email,
          baseSalary: salary,
          hireDate: DateTime.now(),
          designSpecialty: specialty ?? 'General',
        );
        break;
        
      case '4':
        print('Domaine d\'analyse: ');
        String? area = stdin.readLineSync();
        employee = Analyst(
          id: id,
          firstName: firstName,
          lastName: lastName,
          email: email,
          baseSalary: salary,
          hireDate: DateTime.now(),
          analysisArea: area ?? 'General',
        );
        break;
    }
    
    if (employee != null) {
      controller.addEmployee(employee);
    }
  }
  
  void _handleDeleteEmployee() {
    print('\nEntrez l\'ID de l\'employé à supprimer: ');
    String? id = stdin.readLineSync();
    if (id != null && id.isNotEmpty) {
      controller.removeEmployee(id);
    }
  }
  
  void _handleUpdateEmployeeStatus() {
    print('\nEntrez l\'ID de l\'employé: ');
    String? id = stdin.readLineSync();
    
    if (id == null || id.isEmpty) return;
    
    print('Nouveau statut:');
    print('1. active');
    print('2. inactive');
    print('3. onLeave');
    print('4. terminated');
    print('Choisissez: ');
    
    String? statusChoice = stdin.readLineSync();
    EmployeeStatus? status;
    
    switch (statusChoice) {
      case '1':
        status = EmployeeStatus.active;
        break;
      case '2':
        status = EmployeeStatus.inactive;
        break;
      case '3':
        status = EmployeeStatus.onLeave;
        break;
      case '4':
        status = EmployeeStatus.terminated;
        break;
    }
    
    if (status != null) {
      controller.updateEmployeeStatus(id, status);
    }
  }
  
  void _handleAddSkillToDeveloper() {
    print('\nEntrez l\'ID du développeur: ');
    String? id = stdin.readLineSync();
    print('Compétence à ajouter: ');
    String? skill = stdin.readLineSync();
    
    if (id != null && skill != null && id.isNotEmpty && skill.isNotEmpty) {
      controller.addSkillToDeveloper(id, skill);
    }
  }
  
  void _handleAddTeamMember() {
    print('\nEntrez l\'ID du manager: ');
    String? managerId = stdin.readLineSync();
    print('Entrez l\'ID de l\'employé à ajouter: ');
    String? employeeId = stdin.readLineSync();
    
    if (managerId != null && employeeId != null && 
        managerId.isNotEmpty && employeeId.isNotEmpty) {
      controller.addTeamMember(managerId, employeeId);
    }
  }
  
  void _handleViewStatistics() {
    controller.displayStatistics();
  }
  
  void _handleGenerateReports() {
    print('\nChoisissez le type de rapport:');
    print('1. Rapport de paie');
    print('2. Rapport RH');
    print('3. Rapport par département');
    print('Choisissez: ');
    
    String? choice = stdin.readLineSync();
    
    switch (choice) {
      case '1':
        controller.generatePayrollReport();
        break;
      case '2':
        controller.generateHRReport();
        break;
      case '3':
        controller.generateDepartmentReport();
        break;
      default:
        print('❌ Choix invalide');
    }
  }
}

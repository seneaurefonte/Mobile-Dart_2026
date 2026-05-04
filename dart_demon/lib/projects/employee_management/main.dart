/// Point d'entrée du système de gestion des employés
/// Architecture MVC - Main Entry Point

import '../models/employee.dart';
import '../controllers/employee_controller.dart';
import '../views/employee_view.dart';

/// Initialiser les données de démonstration
void _initializeDemo(EmployeeController controller) {
  print('🚀 Initialisation du système avec des données de démonstration...\n');
  
  // Ajouter des développeurs
  controller.addEmployee(Developer(
    id: 'DEV001',
    firstName: 'Alice',
    lastName: 'Martin',
    email: 'alice.martin@company.com',
    baseSalary: 40000,
    hireDate: DateTime(2020, 3, 15),
    primaryLanguage: 'Dart',
    skills: ['Dart', 'Flutter', 'OOP', 'REST API'],
    linesOfCodeWritten: 50000,
  ));
  
  controller.addEmployee(Developer.senior(
    'DEV002',
    'Bob',
    'Smith',
  ));
  
  controller.addEmployee(Developer.junior(
    'DEV003',
    'Charlie',
    'Brown',
  ));
  
  // Ajouter des managers
  controller.addEmployee(Manager(
    id: 'MGR001',
    firstName: 'Diana',
    lastName: 'Johnson',
    email: 'diana.johnson@company.com',
    baseSalary: 55000,
    hireDate: DateTime(2018, 6, 1),
    department: 'Development',
    teamSize: 5,
  ));
  
  controller.addEmployee(Manager.junior(
    'MGR002',
    'Eve',
    'Williams',
    'Design',
  ));
  
  // Ajouter des designers
  controller.addEmployee(Designer(
    id: 'DES001',
    firstName: 'Frank',
    lastName: 'Davis',
    email: 'frank.davis@company.com',
    baseSalary: 35000,
    hireDate: DateTime(2021, 1, 10),
    designSpecialty: 'UI/UX',
    projectsCompleted: 12,
    tools: ['Figma', 'Adobe XD', 'Sketch'],
  ));
  
  // Ajouter des analystes
  controller.addEmployee(Analyst(
    id: 'ANA001',
    firstName: 'Grace',
    lastName: 'Taylor',
    email: 'grace.taylor@company.com',
    baseSalary: 38000,
    hireDate: DateTime(2019, 8, 20),
    analysisArea: 'Data Analysis',
    reportsCreated: 25,
  ));
  
  print('✅ Données de démonstration chargées!\n');
}

/// Afficher les informations du projet
void _displayProjectInfo() {
  print('╔════════════════════════════════════════════════════════════╗');
  print('║   PROJET: SYSTÈME DE GESTION DES EMPLOYÉS (MVC + SOLID)   ║');
  print('╚════════════════════════════════════════════════════════════╝');
  print('\n📋 ARCHITECTURE:');
  print('   • Model Layer: Entités (Employee, Developer, Manager, etc.)');
  print('   • Service Layer: EmployeeService, ReportService');
  print('   • Controller Layer: EmployeeController');
  print('   • View Layer: EmployeeManagementView');
  print('\n🎯 PRINCIPES SOLID:');
  print('   • S: Single Responsibility - chaque classe a une responsabilité');
  print('   • O: Open/Closed - ouvert à l\'extension, fermé à la modification');
  print('   • L: Liskov Substitution - Employee est substituable par ses sous-classes');
  print('   • I: Interface Segregation - EmployeeRepository interface spécifique');
  print('   • D: Dependency Inversion - utilisation d\'interfaces abstraites');
  print('\n🎓 CONCEPTS DART UTILISÉS:');
  print('   • Classes abstraites et héritage');
  print('   • Factory constructors');
  print('   • Constructeurs nommés');
  print('   • Collections (List, Map)');
  print('   • Extensions avec les getters/setters');
  print('   • Énumérations (enum)');
  print('   • Gestion des types (null safety)');
  print('\n' + '─' * 62 + '\n');
}

/// Fonction principale
void main() {
  _displayProjectInfo();
  
  // Créer le contrôleur
  EmployeeController controller = EmployeeController();
  
  // Initialiser avec des données de démonstration
  _initializeDemo(controller);
  
  // Afficher quelques informations de démonstration
  print('📊 APERÇU DU SYSTÈME:\n');
  controller.displayAllEmployees();
  controller.displayStatistics();
  
  // Créer la vue
  EmployeeManagementView view = EmployeeManagementView(controller);
  
  // Lancer le menu interactif
  print('\n💡 Vous pouvez maintenant utiliser le système interactif.');
  print('Tapez 1-11 pour naviguer dans les menus.\n');
  
  view.showMainMenu();
}

import 'dart:io';

import 'package:dart_inventory/application/inventory_service.dart';
import 'package:dart_inventory/data/repositories/category_repository_impl.dart';
import 'package:dart_inventory/data/repositories/product_repository_impl.dart';

void main(List<String> arguments) {
  // Injection de dépendances (Couplage faible)
  final categoryRepository = CategoryRepositoryImpl();
  final productRepository = ProductRepositoryImpl();
  final inventoryService = InventoryService(categoryRepository, productRepository);

  while (true) {
    print('\n--- Gestion des Produits et Catégories ---');
    print('1- Ajouter Catégorie');
    print('2- Lister Catégories');
    print('3- Ajouter Produit');
    print('4- Lister les produits d\\'une catégorie');
    print('5- Quitter');
    stdout.write('Choisissez une option : ');

    final choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        stdout.write('ID de la catégorie : ');
        int? id = int.tryParse(stdin.readLineSync() ?? '');
        stdout.write('Nom de la catégorie : ');
        String name = stdin.readLineSync() ?? '';
        if (id != null && name.isNotEmpty) {
          inventoryService.addCategory(id, name);
          print('Catégorie ajoutée avec succès !');
        } else {
          print('Saisie invalide.');
        }
        break;
      case '2':
        print('\n--- Liste des Catégories ---');
        final categories = inventoryService.getCategories();
        if (categories.isEmpty) {
          print('Aucune catégorie disponible.');
        } else {
          for (var cat in categories) {
            print('Catégorie(id: ${cat['id']}, nom: ${cat['name']})');
          }
        }
        break;
      case '3':
        stdout.write('ID du produit : ');
        int? id = int.tryParse(stdin.readLineSync() ?? '');
        stdout.write('Nom du produit : ');
        String name = stdin.readLineSync() ?? '';
        stdout.write('ID de la catégorie du produit : ');
        int? catId = int.tryParse(stdin.readLineSync() ?? '');
        if (id != null && name.isNotEmpty && catId != null) {
          inventoryService.addProduct(id, name, catId);
          print('Produit ajouté avec succès !');
        } else {
          print('Saisie invalide.');
        }
        break;
      case '4':
        stdout.write('ID de la catégorie pour lister les produits : ');
        int? catId = int.tryParse(stdin.readLineSync() ?? '');
        if (catId != null) {
          print('\n--- Liste des Produits pour la catégorie $catId ---');
          final products = inventoryService.getProductsByCategory(catId);
          if (products.isEmpty) {
            print('Aucun produit dans cette catégorie.');
          } else {
            for (var prod in products) {
              print(prod);
            }
          }
        } else {
          print('ID invalide.');
        }
        break;
      case '5':
        print('Au revoir !');
        exit(0);
      default:
        print('Option invalide. Veuillez réessayer.');
    }
  }
}

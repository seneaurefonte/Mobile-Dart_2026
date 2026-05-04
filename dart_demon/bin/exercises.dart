/// Point d'entrée pour les exercices Dart
/// Ce fichier vous permet de lancer les différents exercices

import 'package:dart_demon/exercises/1_types.dart' as types;
import 'package:dart_demon/exercises/2_collections.dart' as collections;
import 'package:dart_demon/exercises/3_functions.dart' as functions;
import 'package:dart_demon/exercises/5_poo.dart' as poo;
import 'dart:io';

void main() {
  while (true) {
    print('\n╔════════════════════════════════════════════════════════════╗');
    print('║              EXERCICES DART - SÉLECTION                   ║');
    print('╚════════════════════════════════════════════════════════════╝');
    print('1. Exercices sur les Types');
    print('2. Exercices sur les Collections');
    print('3. Exercices sur les Fonctions');
    print('4. Exercices sur la POO');
    print('5. Quitter');
    print('─' * 62);
    print('Choisissez un exercice (1-5): ');
    
    String? choice = stdin.readLineSync();
    
    switch (choice) {
      case '1':
        print('\n🎯 Lancement des exercices sur les Types...\n');
        types.main();
        break;
        
      case '2':
        print('\n🎯 Lancement des exercices sur les Collections...\n');
        collections.main();
        break;
        
      case '3':
        print('\n🎯 Lancement des exercices sur les Fonctions...\n');
        functions.main();
        break;
        
      case '4':
        print('\n🎯 Lancement des exercices sur la POO...\n');
        poo.main();
        break;
        
      case '5':
        print('\n👋 Au revoir!');
        return;
        
      default:
        print('❌ Option invalide. Veuillez réessayer.');
    }
  }
}

import 'dart:io';
import '../controllers/etudiant_controller.dart';
import '../enums/appreciation.dart';

class EtudiantView {
  final EtudiantController _controller;

  EtudiantView(this._controller);

  void afficherMenu() {
    while (true) {
      print('\n--- Gestion des Notes des Étudiants ---');
      print('1. Ajouter un étudiant');
      print('2. Afficher les étudiants');
      print('3. Ajouter une note à un étudiant');
      print('4. Afficher les notes d\'un étudiant avec l\'appréciation');
      print('5. Supprimer un étudiant');
      print('6. Afficher le meilleur étudiant');
      print('7. Afficher la moyenne de la classe');
      print('8. Quitter');
      stdout.write('Que souhaitez-vous faire ? : ');

      String? choix = stdin.readLineSync();
      switch (choix) {
        case '1':
          _ajouterEtudiant();
          break;
        case '2':
          _afficherEtudiants();
          break;
        case '3':
          _ajouterNote();
          break;
        case '4':
          _afficherNotesEtudiant();
          break;
        case '5':
          _supprimerEtudiant();
          break;
        case '6':
          _afficherMeilleurEtudiant();
          break;
        case '7':
          _afficherMoyenneClasse();
          break;
        case '8':
          print('Au revoir !');
          return;
        default:
          print('Choix invalide, veuillez réessayer.');
      }
    }
  }

  void _ajouterEtudiant() {
    try {
      stdout.write('ID: ');
      int id = int.parse(stdin.readLineSync() ?? '');
      stdout.write('Nom: ');
      String nom = stdin.readLineSync() ?? '';
      stdout.write('Age: ');
      int age = int.parse(stdin.readLineSync() ?? '');

      _controller.ajouterEtudiant(id, nom, age);
      print('Étudiant ajouté avec succès.');
    } catch (e) {
      print('Erreur: Veuillez entrer des données valides. ($e)');
    }
  }

  void _afficherEtudiants() {
    final etudiants = _controller.listerEtudiants();
    if (etudiants.isEmpty) {
      print('Aucun étudiant enregistré.');
      return;
    }
    print('\nListe des étudiants:');
    for (var e in etudiants) {
      print('- ID: ${e.id}, Nom: ${e.nom}, Age: ${e.age}, Moyenne: ${e.moyenne.toStringAsFixed(2)}');
    }
  }

  void _ajouterNote() {
    try {
      stdout.write('ID de l\'étudiant: ');
      int id = int.parse(stdin.readLineSync() ?? '');
      stdout.write('Matière: ');
      String matiere = stdin.readLineSync() ?? '';
      stdout.write('Note: ');
      double valeur = double.parse(stdin.readLineSync() ?? '');

      _controller.ajouterNote(id, matiere, valeur);
      print('Note ajoutée avec succès.');
    } catch (e) {
      print('Erreur: Veuillez entrer des données valides. ($e)');
    }
  }

  void _afficherNotesEtudiant() {
    try {
      stdout.write('ID de l\'étudiant: ');
      int id = int.parse(stdin.readLineSync() ?? '');
      final etudiant = _controller.trouverEtudiant(id);
      
      if (etudiant == null) {
        print('Étudiant non trouvé.');
        return;
      }

      print('\nNotes de ${etudiant.nom} :');
      if (etudiant.notes.isEmpty) {
        print('Aucune note.');
      } else {
        for (var note in etudiant.notes) {
          Appreciation app = getAppreciation(note.valeur);
          print('- ${note.matiere}: ${note.valeur} (${app.description})');
        }
        print('Moyenne générale: ${etudiant.moyenne.toStringAsFixed(2)}');
      }
    } catch (e) {
      print('Erreur: Veuillez entrer des données valides. ($e)');
    }
  }

  void _supprimerEtudiant() {
    try {
      stdout.write('ID de l\'étudiant à supprimer: ');
      int id = int.parse(stdin.readLineSync() ?? '');
      _controller.supprimerEtudiant(id);
      print('Étudiant supprimé avec succès.');
    } catch (e) {
      print('Erreur: Veuillez entrer des données valides. ($e)');
    }
  }

  void _afficherMeilleurEtudiant() {
    final meilleur = _controller.getMeilleurEtudiant();
    if (meilleur == null) {
      print('Aucun étudiant avec des notes.');
    } else {
      print('Le meilleur étudiant est ${meilleur.nom} avec une moyenne de ${meilleur.moyenne.toStringAsFixed(2)}');
    }
  }

  void _afficherMoyenneClasse() {
    double moyenne = _controller.getMoyenneClasse();
    print('La moyenne de la classe est: ${moyenne.toStringAsFixed(2)}');
  }
}

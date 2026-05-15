import '../interfaces/etudiant_repository_interface.dart';
import '../models/etudiant.dart';
import '../models/note.dart';

class EtudiantController {
  final IEtudiantRepository _repository;

  EtudiantController(this._repository);

  void ajouterEtudiant(int id, String nom, int age) {
    if (_repository.trouverParId(id) != null) {
      throw Exception('Un étudiant avec cet ID existe déjà.');
    }
    final etudiant = Etudiant(id: id, nom: nom, age: age);
    _repository.ajouter(etudiant);
  }

  List<Etudiant> listerEtudiants() {
    return _repository.lister();
  }

  void ajouterNote(int id, String matiere, double valeur) {
    if (valeur < 0 || valeur > 20) {
      throw Exception('La note doit être comprise entre 0 et 20.');
    }
    final etudiant = _repository.trouverParId(id);
    if (etudiant == null) {
      throw Exception('Étudiant non trouvé.');
    }
    etudiant.ajouterNote(Note(matiere: matiere, valeur: valeur));
    _repository.mettreAJour(etudiant);
  }

  Etudiant? trouverEtudiant(int id) {
    return _repository.trouverParId(id);
  }

  void supprimerEtudiant(int id) {
    if (_repository.trouverParId(id) == null) {
      throw Exception('Étudiant non trouvé.');
    }
    _repository.supprimer(id);
  }

  Etudiant? getMeilleurEtudiant() {
    final etudiants = _repository.lister();
    if (etudiants.isEmpty) return null;
    
    // On cherche l'étudiant avec la meilleure moyenne parmi ceux qui ont au moins une note
    final etudiantsAvecNotes = etudiants.where((e) => e.notes.isNotEmpty).toList();
    if (etudiantsAvecNotes.isEmpty) return null;

    return etudiantsAvecNotes.reduce((a, b) => a.moyenne > b.moyenne ? a : b);
  }

  double getMoyenneClasse() {
    final etudiants = _repository.lister();
    final etudiantsAvecNotes = etudiants.where((e) => e.notes.isNotEmpty).toList();
    if (etudiantsAvecNotes.isEmpty) return 0.0;

    double somme = etudiantsAvecNotes.fold(0.0, (sum, e) => sum + e.moyenne);
    return somme / etudiantsAvecNotes.length;
  }
}

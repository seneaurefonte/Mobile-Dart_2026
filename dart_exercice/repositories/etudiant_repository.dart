import '../interfaces/etudiant_repository_interface.dart';
import '../models/etudiant.dart';

class EtudiantRepository implements IEtudiantRepository {
  final List<Etudiant> _etudiants = [];

  @override
  void ajouter(Etudiant etudiant) {
    _etudiants.add(etudiant);
  }

  @override
  List<Etudiant> lister() {
    return List.unmodifiable(_etudiants);
  }

  @override
  Etudiant? trouverParId(int id) {
    try {
      return _etudiants.firstWhere((e) => e.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  void supprimer(int id) {
    _etudiants.removeWhere((e) => e.id == id);
  }

  @override
  void mettreAJour(Etudiant etudiant) {
    int index = _etudiants.indexWhere((e) => e.id == etudiant.id);
    if (index != -1) {
      _etudiants[index] = etudiant;
    }
  }
}

import '../models/etudiant.dart';

abstract class IEtudiantRepository {
  void ajouter(Etudiant etudiant);
  List<Etudiant> lister();
  Etudiant? trouverParId(int id);
  void supprimer(int id);
  void mettreAJour(Etudiant etudiant);
}

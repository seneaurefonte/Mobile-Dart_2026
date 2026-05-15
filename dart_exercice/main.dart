import 'repositories/etudiant_repository.dart';
import 'controllers/etudiant_controller.dart';
import 'views/etudiant_view.dart';

void main() {
  final repository = EtudiantRepository();
  final controller = EtudiantController(repository);
  final view = EtudiantView(controller);

  view.afficherMenu();
}

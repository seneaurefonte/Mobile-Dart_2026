import 'personne.dart';
import 'note.dart';
import '../mixins/calculable.dart';

class Etudiant extends Personne with Calculable {
  final List<Note> _notes = [];

  Etudiant({
    required int id,
    required String nom,
    required int age,
  }) : super(id: id, nom: nom, age: age);

  List<Note> get notes => List.unmodifiable(_notes);

  void ajouterNote(Note note) {
    _notes.add(note);
  }

  double get moyenne {
    return calculerMoyenne(_notes.map((n) => n.valeur).toList());
  }
}

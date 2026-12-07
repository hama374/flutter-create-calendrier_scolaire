import '../models/devoir.dart';

class DevoirService {
  final List<Devoir> devoirs = [];

  // Ajouter un devoir
  void ajouterDevoir(Devoir devoir) {
    devoirs.add(devoir);
  }

  // Modifier un devoir
  void modifierDevoir(int index, Devoir devoir) {
    devoirs[index] = devoir;
  }

  // Supprimer un devoir
  void supprimerDevoir(int index) {
    devoirs.removeAt(index);
  }

  // Marquer un devoir comme termine
  void terminerDevoir(int index) {
    devoirs[index].termine = true;
  }

  // Calculer la progression
  double calculerProgression() {
    if (devoirs.isEmpty) {
      return 0;
    }

    int termines = devoirs.where((d) => d.termine).length;

    return (termines / devoirs.length) * 100;
  }
}

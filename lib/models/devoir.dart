class Devoir {
  String titre;
  String matiere;
  DateTime dateLimite;
  String priorite;
  String description;
  bool termine;

  Devoir({
    required this.titre,
    required this.matiere,
    required this.dateLimite,
    required this.priorite,
    required this.description,
    this.termine = false,
  });
}

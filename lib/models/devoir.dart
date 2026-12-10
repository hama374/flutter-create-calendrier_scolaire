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

  // Convertir un devoir en JSON
  Map<String, dynamic> toJson() {
    return {
      'titre': titre,
      'matiere': matiere,
      'dateLimite': dateLimite.toIso8601String(),
      'priorite': priorite,
      'description': description,
      'termine': termine,
    };
  }

  // Reconstruire un devoir depuis JSON
  factory Devoir.fromJson(Map<String, dynamic> json) {
    return Devoir(
      titre: json['titre'],
      matiere: json['matiere'],
      dateLimite: DateTime.parse(json['dateLimite']),
      priorite: json['priorite'],
      description: json['description'],
      termine: json['termine'] ?? false,
    );
  }
}

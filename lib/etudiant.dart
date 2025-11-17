class Etudiant {
  final int id;
  final String nom;
  final String prenom;
  final int age;
  final String dateNais;

  Etudiant({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.age,
    required this.dateNais,
  });

  factory Etudiant.fromJson(Map<String, dynamic> json) {
    return Etudiant(
      id: json['id'] as int? ?? 0,
      nom: json['nom'] as String? ?? "",
      prenom: json['prenom'] as String? ?? "",
      age: json['age'] as int? ?? 0,
      dateNais: json['dateNais'] as String? ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'prenom': prenom,
      'age': age,
      'dateNais': dateNais,
    };
  }
}

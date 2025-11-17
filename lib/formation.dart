class Formation {
  final int id;
  final String? libForm;  // correspond à 'nom' dans Spring
  final int? duree;

  Formation({
    required this.id,
    this.libForm,
    this.duree,
  });

  factory Formation.fromJson(Map<String, dynamic> json) {
    return Formation(
      id: json['id'] as int? ?? 0,
      libForm: json['nom'] as String?,   // 'nom' côté backend
      duree: json['duree'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': libForm,  // correspond au backend
      'duree': duree,
    };
  }
}

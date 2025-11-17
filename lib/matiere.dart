class Matiere {
  final int? codMat;
  final String intMat;
  final String description;

  Matiere({
    this.codMat,
    required this.intMat,
    required this.description,
  });

  factory Matiere.fromJson(Map<String, dynamic> json) {
    return Matiere(
      codMat: json['codMat'] as int?,
      intMat: json['intMat'] as String? ?? '',
      description: json['description'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'intMat': intMat,
      'description': description,
    };

    if (codMat != null && codMat! > 0) {
      map['codMat'] = codMat;
    }

    return map;
  }
}

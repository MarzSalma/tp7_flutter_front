class Classe {
  final int codClass;
  final String libClass;
  final int nbreEtud;

  Classe({
    required this.codClass,
    required this.libClass,
    required this.nbreEtud,
  });

  factory Classe.fromJson(Map<String, dynamic> json) {
    return Classe(
      codClass: json['codClass'] as int? ?? 0,
      libClass: json['libClass'] as String? ?? "",
      nbreEtud: json['nbreEtud'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'codClass': codClass,
      'libClass': libClass,
      'nbreEtud': nbreEtud,
    };
  }
}

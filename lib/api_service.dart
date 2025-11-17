import 'dart:convert';
import 'package:http/http.dart' as http;

import 'classe.dart';
import 'etudiant.dart';
import 'matiere.dart';
import 'formation.dart';

class ApiService {
  static const String baseUrl = "http://10.0.2.2:8081";

  // ---------------- CLASSES ----------------
  Future<List<Classe>> getAllClasses() async {
    final res = await http.get(Uri.parse("$baseUrl/class/all"));
    if (res.statusCode == 200) {
      List data = jsonDecode(res.body);
      return data.map((e) => Classe.fromJson(e)).toList();
    }
    throw Exception("Failed to load classes");
  }

  Future<Classe> addClasse(Classe c) async {
    final res = await http.post(
      Uri.parse("$baseUrl/class/add"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(c.toJson()),
    );
    if (res.statusCode == 200) return Classe.fromJson(jsonDecode(res.body));
    throw Exception("Failed to add class");
  }

  Future<Classe> updateClasse(Classe c) async {
    final res = await http.put(
      Uri.parse("$baseUrl/class/update/${c.codClass}"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(c.toJson()),
    );
    if (res.statusCode == 200) return Classe.fromJson(jsonDecode(res.body));
    throw Exception("Failed to update class");
  }

  Future<void> deleteClasse(int id) async {
    final res = await http.delete(Uri.parse("$baseUrl/class/delete/$id"));
    if (res.statusCode != 200) throw Exception("Failed to delete class");
  }

  // ---------------- ETUDIANTS ----------------
  Future<List<Etudiant>> getAllEtudiants() async {
    final res = await http.get(Uri.parse("$baseUrl/etudiant/all"));
    if (res.statusCode == 200) {
      List data = jsonDecode(res.body);
      return data.map((e) => Etudiant.fromJson(e)).toList();
    }
    throw Exception("Failed to load students");
  }

  Future<Etudiant> addEtudiant(Etudiant e) async {
    final res = await http.post(
      Uri.parse("$baseUrl/etudiant/add"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(e.toJson()),
    );
    if (res.statusCode == 200) return Etudiant.fromJson(jsonDecode(res.body));
    throw Exception("Failed to add student");
  }

  Future<Etudiant> updateEtudiant(Etudiant e) async {
    final res = await http.put(
      Uri.parse("$baseUrl/etudiant/update/${e.id}"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(e.toJson()),
    );
    if (res.statusCode == 200) return Etudiant.fromJson(jsonDecode(res.body));
    throw Exception("Failed to update student");
  }

  Future<void> deleteEtudiant(int id) async {
    final res = await http.delete(Uri.parse("$baseUrl/etudiant/delete/$id"));
    if (res.statusCode != 200) throw Exception("Failed to delete student");
  }

  // ---------------- MATIERES ----------------
  Future<List<Matiere>> getAllMatieres() async {
    final res = await http.get(Uri.parse("$baseUrl/matiere/all"));
    if (res.statusCode == 200) {
      List data = jsonDecode(res.body);
      return data.map((e) => Matiere.fromJson(e)).toList();
    }
    throw Exception("Failed to load subjects");
  }

  Future<Matiere> addMatiere(Matiere m) async {
    final res = await http.post(
      Uri.parse("$baseUrl/matiere/add"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(m.toJson()),
    );
    if (res.statusCode == 200) return Matiere.fromJson(jsonDecode(res.body));
    throw Exception("Failed to add subject");
  }

  Future<Matiere> updateMatiere(Matiere m) async {
    final res = await http.put(
      Uri.parse("$baseUrl/matiere/update/${m.codMat}"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(m.toJson()),
    );
    if (res.statusCode == 200) return Matiere.fromJson(jsonDecode(res.body));
    throw Exception("Failed to update subject");
  }

  Future<void> deleteMatiere(int? id) async {
    if (id == null) throw Exception("Cannot delete subject with null id");
    final res = await http.delete(Uri.parse("$baseUrl/matiere/delete/$id"));
    if (res.statusCode != 200) throw Exception("Failed to delete subject");
  }

  // ---------------- FORMATIONS ----------------
  Future<List<Formation>> getAllFormations() async {
    final res = await http.get(Uri.parse("$baseUrl/formation/all"));
    if (res.statusCode == 200) {
      List data = jsonDecode(res.body);
      return data.map((e) => Formation.fromJson(e)).toList();
    }
    throw Exception("Failed to load trainings");
  }

  Future<Formation> addFormation(Formation f) async {
    final res = await http.post(
      Uri.parse("$baseUrl/formation/add"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(f.toJson()),
    );
    if (res.statusCode == 200) return Formation.fromJson(jsonDecode(res.body));
    throw Exception("Failed to add training");
  }

  Future<Formation> updateFormation(Formation f) async {
    final res = await http.put(
      Uri.parse("$baseUrl/formation/update/${f.id}"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(f.toJson()),
    );
    if (res.statusCode == 200) return Formation.fromJson(jsonDecode(res.body));
    throw Exception("Failed to update training");
  }

  Future<void> deleteFormation(int id) async {
    final res = await http.delete(Uri.parse("$baseUrl/formation/delete/$id"));
    if (res.statusCode != 200) throw Exception("Failed to delete training");
  }
}

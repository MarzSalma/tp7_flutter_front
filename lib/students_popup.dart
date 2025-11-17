import 'package:flutter/material.dart';
import 'api_service.dart';
import 'etudiant.dart';

class StudentsPopup extends StatefulWidget {
  const StudentsPopup({super.key});

  @override
  State<StudentsPopup> createState() => _StudentsPopupState();
}

class _StudentsPopupState extends State<StudentsPopup> {
  final ApiService api = ApiService();
  List<Etudiant> students = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadStudents();
  }

  Future<void> loadStudents() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final data = await api.getAllEtudiants();
      setState(() {
        students = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Erreur de chargement: $e";
        isLoading = false;
      });
    }
  }

  Future<void> showForm({Etudiant? student}) async {
    final _formKey = GlobalKey<FormState>();

    final nomC = TextEditingController(text: student?.nom ?? "");
    final prenomC = TextEditingController(text: student?.prenom ?? "");
    final ageC = TextEditingController(text: student?.age.toString() ?? "");
    final dateC = TextEditingController(text: student?.dateNais ?? "");

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(student == null ? "Add Student" : "Update Student"),
        content: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: SizedBox(
              width: 300,
              child: Column(
                children: [
                  TextFormField(
                    controller: nomC,
                    decoration: const InputDecoration(labelText: "Nom"),
                    validator: (v) => v!.isEmpty ? "Required" : null,
                  ),
                  TextFormField(
                    controller: prenomC,
                    decoration: const InputDecoration(labelText: "Prénom"),
                    validator: (v) => v!.isEmpty ? "Required" : null,
                  ),
                  TextFormField(
                    controller: ageC,
                    decoration: const InputDecoration(labelText: "Age"),
                    keyboardType: TextInputType.number,
                    validator: (v) => v!.isEmpty ? "Required" : null,
                  ),
                  TextFormField(
                    controller: dateC,
                    decoration: const InputDecoration(labelText: "Date naissance"),
                    validator: (v) => v!.isEmpty ? "Required" : null,
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () async {
              if (!_formKey.currentState!.validate()) return;

              try {
                if (student == null) {
                  await api.addEtudiant(Etudiant(
                    id: 0,
                    nom: nomC.text,
                    prenom: prenomC.text,
                    age: int.tryParse(ageC.text) ?? 0,
                    dateNais: dateC.text,
                  ));
                } else {
                  await api.updateEtudiant(Etudiant(
                    id: student.id,
                    nom: nomC.text,
                    prenom: prenomC.text,
                    age: int.tryParse(ageC.text) ?? student.age,
                    dateNais: dateC.text,
                  ));
                }

                Navigator.pop(context);
                await loadStudents();
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Erreur: $e")),
                );
              }
            },
            child: Text(student == null ? "Add" : "Update"),
          )
        ],
      ),
    );
  }

  Future<void> deleteStudent(int id) async {
    await api.deleteEtudiant(id);
    await loadStudents();
  }

  @override
  Widget build(BuildContext context) {
    Widget content;

    if (isLoading) {
      content = const Center(child: CircularProgressIndicator());
    } else if (errorMessage != null) {
      content = Center(child: Text(errorMessage!, style: const TextStyle(color: Colors.red)));
    } else if (students.isEmpty) {
      content = const Center(child: Text("No students found"));
    } else {
      content = ListView.builder(
        itemCount: students.length,
        itemBuilder: (_, i) {
          final s = students[i];
          return ListTile(
            title: Text("${s.nom} ${s.prenom}"),
            subtitle: Text("Age: ${s.age} | Né le : ${s.dateNais}"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(icon: const Icon(Icons.edit), onPressed: () => showForm(student: s)),
                IconButton(icon: const Icon(Icons.delete), onPressed: () => deleteStudent(s.id)),
              ],
            ),
          );
        },
      );
    }

    return AlertDialog(
      title: const Text("Students"),
      content: SizedBox(width: 400, height: 400, child: content),
      actions: [
        ElevatedButton(onPressed: () => showForm(), child: const Text("Add")),
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close")),
      ],
    );
  }
}

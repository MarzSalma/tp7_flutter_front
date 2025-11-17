import 'package:flutter/material.dart';
import 'api_service.dart';
import 'matiere.dart';

class SubjectsPopup extends StatefulWidget {
  const SubjectsPopup({super.key});

  @override
  State<SubjectsPopup> createState() => _SubjectsPopupState();
}

class _SubjectsPopupState extends State<SubjectsPopup> {
  final ApiService api = ApiService();
  List<Matiere> subjects = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadSubjects();
  }

  Future<void> loadSubjects() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final data = await api.getAllMatieres();
      setState(() {
        subjects = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Erreur de chargement: $e";
        isLoading = false;
      });
    }
  }

  Future<void> showForm({Matiere? subject}) async {
    final _formKey = GlobalKey<FormState>();
    final intMatController =
    TextEditingController(text: subject?.intMat ?? "");
    final descController =
    TextEditingController(text: subject?.description ?? "");

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(subject == null ? "Add Subject" : "Update Subject"),
        content: SingleChildScrollView(  // ← Evite l'overflow clavier
          child: Form(
            key: _formKey,
            child: SizedBox(
              width: 300,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: intMatController,
                    decoration:
                    const InputDecoration(labelText: "Subject Name"),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Name is obligatory";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: descController,
                    decoration:
                    const InputDecoration(labelText: "Description"),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Description is obligatory";
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          ElevatedButton(
              onPressed: () async {
                if (!_formKey.currentState!.validate()) return;

                try {
                  if (subject == null) {
                    // Add
                    await api.addMatiere(Matiere(
                      intMat: intMatController.text,
                      description: descController.text,
                    ));
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text("Subject added successfully"),
                          ),
                      );
                    }
                  } else {
                    // Update
                    await api.updateMatiere(Matiere(
                      codMat: subject.codMat,
                      intMat: intMatController.text,
                      description: descController.text,
                    ));
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text("Subject updated successfully")),
                      );
                    }
                  }

                  Navigator.pop(context); // Ferme le popup
                  await loadSubjects(); // Recharge la liste
                } catch (e) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Erreur: $e")),
                    );
                  }
                }
              },
              child: Text(subject == null ? "Add" : "Update")),
        ],
      ),
    );
  }

  Future<void> deleteSubject(int id) async {
    try {
      await api.deleteMatiere(id);
      await loadSubjects();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Erreur de suppression: $e")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget content;

    if (isLoading) {
      content = const Center(child: CircularProgressIndicator());
    } else if (errorMessage != null) {
      content = Center(
        child: Text(
          errorMessage!,
          style: const TextStyle(color: Colors.red),
        ),
      );
    } else if (subjects.isEmpty) {
      content = const Center(child: Text("No subjects found"));
    } else {
      content = ListView.builder(
        shrinkWrap: true,
        itemCount: subjects.length,
        itemBuilder: (context, i) {
          final m = subjects[i];
          return ListTile(
            title: Text(m.intMat),
            subtitle: Text(m.description),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => showForm(subject: m),
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => deleteSubject(m.codMat ?? 0),
                ),
              ],
            ),
          );
        },
      );
    }

    return AlertDialog(
      title: const Text("Subjects"),
      content: SizedBox(width: 400, height: 400, child: content),
      actions: [
        ElevatedButton(onPressed: () => showForm(), child: const Text("Add")),
        TextButton(
            onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
      ],
    );
  }
}

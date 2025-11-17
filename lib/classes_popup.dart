import 'package:flutter/material.dart';
import 'api_service.dart';
import 'classe.dart';

class ClassesPopup extends StatefulWidget {
  const ClassesPopup({super.key});

  @override
  State<ClassesPopup> createState() => _ClassesPopupState();
}

class _ClassesPopupState extends State<ClassesPopup> {
  final ApiService api = ApiService();
  List<Classe> classes = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadClasses();
  }

  Future<void> loadClasses() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final data = await api.getAllClasses();
      setState(() {
        classes = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Erreur de chargement: $e";
        isLoading = false;
      });
    }
  }

  Future<void> showForm({Classe? classe}) async {
    final _formKey = GlobalKey<FormState>();
    final libController = TextEditingController(text: classe?.libClass ?? "");
    final nbreController = TextEditingController(text: classe?.nbreEtud.toString() ?? "");

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(classe == null ? "Add Class" : "Update Class"),
        content: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: SizedBox(
              width: 300,
              child: Column(
                children: [
                  TextFormField(
                    controller: libController,
                    decoration: const InputDecoration(labelText: "Class Name"),
                    validator: (v) => v!.isEmpty ? "Required" : null,
                  ),
                  TextFormField(
                    controller: nbreController,
                    decoration: const InputDecoration(labelText: "Number of Students"),
                    keyboardType: TextInputType.number,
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
                if (classe == null) {
                  await api.addClasse(Classe(
                    codClass: 0,
                    libClass: libController.text,
                    nbreEtud: int.tryParse(nbreController.text) ?? 0,
                  ));
                } else {
                  await api.updateClasse(Classe(
                    codClass: classe.codClass,
                    libClass: libController.text,
                    nbreEtud: int.tryParse(nbreController.text) ?? classe.nbreEtud,
                  ));
                }
                Navigator.pop(context);
                await loadClasses();
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Erreur: $e")));
              }
            },
            child: Text(classe == null ? "Add" : "Update"),
          )
        ],
      ),
    );
  }

  Future<void> deleteClasse(int id) async {
    try {
      await api.deleteClasse(id);
      await loadClasses();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Erreur: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget content;
    if (isLoading) {
      content = const Center(child: CircularProgressIndicator());
    } else if (errorMessage != null) {
      content = Center(child: Text(errorMessage!, style: const TextStyle(color: Colors.red)));
    } else if (classes.isEmpty) {
      content = const Center(child: Text("No classes found"));
    } else {
      content = ListView.builder(
        shrinkWrap: true,
        itemCount: classes.length,
        itemBuilder: (_, i) {
          final c = classes[i];
          return ListTile(
            title: Text(c.libClass),
            subtitle: Text("Students: ${c.nbreEtud}"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(icon: const Icon(Icons.edit), onPressed: () => showForm(classe: c)),
                IconButton(icon: const Icon(Icons.delete), onPressed: () => deleteClasse(c.codClass)),
              ],
            ),
          );
        },
      );
    }

    return AlertDialog(
      title: const Text("Classes"),
      content: SizedBox(width: 400, height: 400, child: content),
      actions: [
        ElevatedButton(onPressed: () => showForm(), child: const Text("Add")),
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close")),
      ],
    );
  }
}

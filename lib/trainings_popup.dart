import 'package:flutter/material.dart';
import 'api_service.dart';
import 'formation.dart';

class TrainingsPopup extends StatefulWidget {
  const TrainingsPopup({super.key});

  @override
  State<TrainingsPopup> createState() => _TrainingsPopupState();
}

class _TrainingsPopupState extends State<TrainingsPopup> {
  final ApiService api = ApiService();
  List<Formation> formations = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadFormations();
  }

  Future<void> loadFormations() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final data = await api.getAllFormations();
      setState(() {
        formations = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Erreur de chargement: $e";
        isLoading = false;
      });
    }
  }

  Future<void> showForm({Formation? formation}) async {
    final _formKey = GlobalKey<FormState>();

    final nameCtrl = TextEditingController(text: formation?.libForm ?? "");
    final dureeCtrl = TextEditingController(
        text: formation?.duree != null ? formation!.duree.toString() : "");

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(formation == null ? "Add Training" : "Update Training"),
        content: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: SizedBox(
              width: 300,
              child: Column(
                children: [
                  TextFormField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: "Training Name"),
                    validator: (v) =>
                    v == null || v.isEmpty ? "Required" : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: dureeCtrl,
                    decoration: const InputDecoration(labelText: "Duration"),
                    keyboardType: TextInputType.number,
                    validator: (v) =>
                    v == null || v.isEmpty ? "Required" : null,
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            child: Text(formation == null ? "Add" : "Update"),
            onPressed: () async {
              if (!_formKey.currentState!.validate()) return;

              try {
                if (formation == null) {
                  await api.addFormation(
                    Formation(id: 0, libForm: nameCtrl.text, duree: int.parse(dureeCtrl.text)),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Training added")),
                  );
                } else {
                  await api.updateFormation(
                    Formation(
                      id: formation.id,
                      libForm: nameCtrl.text,
                      duree: int.parse(dureeCtrl.text),
                    ),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Training updated")),
                  );
                }

                Navigator.pop(context);
                loadFormations();
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Error: $e"))
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Future<void> deleteFormation(int id) async {
    try {
      await api.deleteFormation(id);
      loadFormations();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error deleting: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget content;

    if (isLoading) {
      content = const Center(child: CircularProgressIndicator());
    } else if (errorMessage != null) {
      content = Center(
        child: Text(errorMessage!, style: const TextStyle(color: Colors.red)),
      );
    } else if (formations.isEmpty) {
      content = const Center(child: Text("No trainings found"));
    } else {
      content = ListView.builder(
        shrinkWrap: true,
        itemCount: formations.length,
        itemBuilder: (context, i) {
          final f = formations[i];
          return ListTile(
            title: Text(f.libForm ?? ""),
            subtitle: Text("Duration: ${f.duree} months"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(icon: const Icon(Icons.edit), onPressed: () => showForm(formation: f)),
                IconButton(icon: const Icon(Icons.delete), onPressed: () => deleteFormation(f.id)),
              ],
            ),
          );
        },
      );
    }

    return AlertDialog(
      title: const Text("Trainings"),
      content: SizedBox(width: 400, height: 400, child: content),
      actions: [
        ElevatedButton(onPressed: () => showForm(), child: const Text("Add")),
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close")),
      ],
    );
  }
}

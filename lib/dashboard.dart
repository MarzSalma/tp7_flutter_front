import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login.dart';
import 'students_popup.dart';
import 'classes_popup.dart';
import 'subjects_popup.dart';
import 'trainings_popup.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  void _showPopup(BuildContext context, Widget popup) {
    showDialog(
      context: context,
      builder: (context) => popup,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard", style: GoogleFonts.roboto()),
        backgroundColor: Colors.purple,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const Login()),
                    (route) => false,
              );
            },
            tooltip: "Logout",
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text("Welcome!", style: GoogleFonts.roboto(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            Text("Here you can manage students, classes, subjects and trainings.",
                style: GoogleFonts.roboto(fontSize: 18)),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => _showPopup(context, const StudentsPopup()),
              child: Text("Manage Students", style: GoogleFonts.roboto(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _showPopup(context, const ClassesPopup()),
              child: Text("Manage Classes", style: GoogleFonts.roboto(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _showPopup(context, const SubjectsPopup()),
              child: Text("Manage Subjects", style: GoogleFonts.roboto(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _showPopup(context, const TrainingsPopup()),
              child: Text("Manage Trainings", style: GoogleFonts.roboto(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

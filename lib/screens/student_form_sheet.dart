import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_management/Controllers/library_controller.dart';

class StudentFormSheet extends StatelessWidget {
  final Map<String, dynamic>? student;
  final LibraryController c = Get.find();
  
  final nameC = TextEditingController();
  final idC = TextEditingController();
  final emailC = TextEditingController();

  StudentFormSheet({super.key, this.student}) {
    if (student != null) {
      nameC.text = student!['name'];
      idC.text = student!['student_id'];
      emailC.text = student!['email'] ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(student == null ? "Add Student" : "Edit Student", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          TextField(controller: nameC, decoration: InputDecoration(labelText: "Full Name", filled: true, fillColor: Colors.grey[100], border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none))),
          const SizedBox(height: 12),
          TextField(controller: idC, decoration: InputDecoration(labelText: "Student ID (Roll No)", filled: true, fillColor: Colors.grey[100], border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none))),
          const SizedBox(height: 12),
          TextField(controller: emailC, decoration: InputDecoration(labelText: "Email Address", filled: true, fillColor: Colors.grey[100], border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none))),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo[900], foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              onPressed: () {
                if (student == null) {
                  c.addStudent(nameC.text, idC.text, emailC.text);
                } else {
                  c.updateStudent(student!['id'], {'name': nameC.text, 'student_id': idC.text, 'email': emailC.text});
                }
              },
              child: const Text("Save Student"),
            ),
          )
        ],
      ),
    );
  }
}
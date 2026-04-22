import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ComplaintFormPage extends StatefulWidget {
  const ComplaintFormPage({super.key});

  @override
  State<ComplaintFormPage> createState() => _ComplaintFormPageState();
}

class _ComplaintFormPageState extends State<ComplaintFormPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController issueController = TextEditingController();

  void submitComplaint() async {
    await FirebaseFirestore.instance.collection("complaints").add({
      "name": nameController.text,
      "issue": issueController.text,
      "status": "Pending",
      "time": Timestamp.now()
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Complaint Submitted")),
    );

    nameController.clear();
    issueController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Complaint Form")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Your Name",
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v!.isEmpty ? "Enter name" : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: issueController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: "Describe Issue",
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v!.isEmpty ? "Describe issue" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    submitComplaint();
                  }
                },
                child: const Text("Submit Complaint"),
              )
            ],
          ),
        ),
      ),
    );
  }
}

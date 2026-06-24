import 'package:flutter/material.dart';
import '../db/db_helper.dart';

class UpdateScreen extends StatefulWidget {
  final int id;
  final String name;
  final String email;

  const UpdateScreen({
    super.key,
    required this.id,
    required this.name,
    required this.email,
  });

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  late TextEditingController nameController;
  late TextEditingController emailController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    emailController = TextEditingController(text: widget.email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Update Data")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                await DBHelper().updatedata(
                  widget.id,
                  nameController.text,
                  emailController.text,
                );

                Navigator.pop(context,true);
              },
              child: const Text("Update"),
            ),
          ],
        ),
      ),
    );
  }
}